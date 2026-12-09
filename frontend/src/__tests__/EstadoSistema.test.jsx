import { render, screen } from "@testing-library/react";
import EstadoSistema from "../pages/publico/EstadoSistema";
import { obtenerSalud } from "../services/saludService";

jest.mock("../services/saludService", () => ({ obtenerSalud: jest.fn() }));

describe("Estado del sistema", () => {
  test("muestra MySQL y MongoDB conectados", async () => {
    obtenerSalud.mockResolvedValue({
      api: "ok",
      ok: true,
      mysql: { ok: true, version: "8.4.5" },
      mongodb: { ok: true, version: "8.0.10" },
    });
    render(<EstadoSistema />);
    expect(await screen.findByText("Conectado (v8.4.5)")).toBeInTheDocument();
    expect(screen.getByText("Conectado (v8.0.10)")).toBeInTheDocument();
  });

  test("muestra 'Sin conexión' si MongoDB falla", async () => {
    obtenerSalud.mockResolvedValue({
      api: "ok",
      ok: false,
      mysql: { ok: true, version: "8.4.5" },
      mongodb: { ok: false, error: "ServerSelectionTimeoutError" },
    });
    render(<EstadoSistema />);
    expect(await screen.findByText("Sin conexión")).toBeInTheDocument();
  });

  test("muestra un error si la API no responde", async () => {
    obtenerSalud.mockRejectedValue(new Error("red"));
    render(<EstadoSistema />);
    expect(await screen.findByText(/No se pudo contactar/)).toBeInTheDocument();
  });
});
