import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { MemoryRouter } from "react-router";
import Calendario from "../pages/emprendedor/Calendario";
import Solicitudes from "../pages/emprendedor/Solicitudes";
import * as srv from "../services/emprendedorService";

jest.mock("../services/emprendedorService", () => ({
  calendarioMes: jest.fn(),
  bloquear: jest.fn(),
  habilitar: jest.fn(),
  solicitudes: jest.fn(),
  aceptar: jest.fn(),
  rechazar: jest.fn(),
}));

const EMP = { id: 7, nombre: "Cabañas", modalidades: [{ id: 21, nombre: "Cabaña 2p", activo: true }] };
jest.mock("../hooks/usePanel", () => () => ({ emp: EMP, recargar: jest.fn() }));

const dia = (n, extra = {}) => ({ fecha: `2030-03-${String(n).padStart(2, "0")}`, estado: "LIBRE", origen: null, reserva: null, pendientes: 0, pasado: false, ...extra });

const SOLICITUD = {
  id: 5, codigo: "BT-2030-001", viajero: { nombre: "Alex Valdés", correo: null },
  emprendimiento: { id: 7, nombre: "Cabañas", tipo: "ALOJAMIENTO" }, modalidad: { id: 21, nombre: "Cabaña 2p" },
  fecha_inicio: "2030-03-10", fecha_fin: "2030-03-12", cantidad_personas: 2, total_estimado: 125000,
  estado: "PENDIENTE", estado_texto: "Pendiente de respuesta", atrasada: true, horas_sin_respuesta: 50,
  estado_reembolso: "NO_APLICA", pago_recibido: false, puede_cancelar: false, porcentaje_devolucion: null,
};

beforeEach(() => jest.clearAllMocks());

test("calendario: días reservados son enlaces y bloquear exige seleccionar días libres (CP-08)", async () => {
  srv.calendarioMes.mockResolvedValue({ dias: [dia(1), dia(2, { estado: "BLOQUEADA", origen: "MANUAL" }),
    dia(3, { estado: "RESERVADA", reserva: { id: 9, codigo: "BT-2030-009", viajero: "Alex V." } }), dia(4, { pendientes: 2 })] });
  srv.bloquear.mockResolvedValue({ bloqueados: 1, solicitudes_afectadas: ["BT-2030-004"] });
  render(<MemoryRouter><Calendario /></MemoryRouter>);

  const reservado = await screen.findByRole("gridcell", { name: /3 de marzo: Reservado \(BT-2030-009/ });
  expect(reservado.tagName).toBe("A");
  const bloquear = screen.getByRole("button", { name: "Bloquear días" });
  expect(bloquear).toBeDisabled();

  fireEvent.click(screen.getByRole("gridcell", { name: /4 de marzo: Disponible, 2 solicitud/ }));
  expect(bloquear).toBeEnabled();
  expect(screen.getByRole("button", { name: "Habilitar días" })).toBeDisabled();
  fireEvent.click(bloquear);
  await waitFor(() => expect(srv.bloquear).toHaveBeenCalledWith(21, ["2030-03-04"]));
  expect(await screen.findByText(/BT-2030-004 tiene\(n\) solicitudes pendientes/)).toBeInTheDocument();
});

test("bandeja: alerta de 48 h y rechazo exige motivo", async () => {
  srv.solicitudes.mockResolvedValue([SOLICITUD]);
  srv.rechazar.mockResolvedValue({ ...SOLICITUD, estado: "RECHAZADA" });
  render(<MemoryRouter><Solicitudes /></MemoryRouter>);

  expect(await screen.findByText(/50 h sin respuesta/)).toBeInTheDocument();
  fireEvent.click(screen.getByRole("button", { name: "Rechazar" }));
  const dialogo = screen.getByRole("dialog");
  fireEvent.click(screen.getAllByRole("button", { name: "Rechazar" }).at(-1));
  expect(await screen.findByText(/Escribe el motivo/)).toBeInTheDocument();
  expect(srv.rechazar).not.toHaveBeenCalled();

  fireEvent.click(screen.getByRole("button", { name: "Cierre por mantención o fuerza mayor." }));
  fireEvent.click(screen.getAllByRole("button", { name: "Rechazar" }).at(-1));
  await waitFor(() => expect(srv.rechazar).toHaveBeenCalledWith(5, "Cierre por mantención o fuerza mayor."));
  expect(dialogo).not.toBeInTheDocument();
  expect(await screen.findByText(/Solicitud BT-2030-001 rechazada/)).toBeInTheDocument();
});
