import { useCallback, useEffect, useState } from "react";
import { useSearchParams } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import Cargando from "../../components/comunes/Cargando";
import MensajeVacio from "../../components/comunes/MensajeVacio";
import BotonesReserva from "../../components/emprendedor/BotonesReserva";
import TarjetaSolicitud from "../../components/emprendedor/TarjetaSolicitud";
import useAccionesReserva from "../../components/emprendedor/useAccionesReserva";
import usePanel from "../../hooks/usePanel";
import { solicitudes } from "../../services/emprendedorService";
import { mensajeError } from "../../utils/formato";

const VISTAS = [
  { id: "pendientes", texto: "Por responder", vacio: "No tienes solicitudes por responder. ¡Estás al día!" },
  { id: "proximas", texto: "Próximas reservas", vacio: "No tienes reservas aceptadas próximas." },
  { id: "reembolsos", texto: "Reembolsos", vacio: "No tienes reembolsos pendientes." },
  { id: "todas", texto: "Historial", vacio: "Aún no recibes solicitudes." },
];

export default function Solicitudes() {
  const { emp } = usePanel();
  const [params, setParams] = useSearchParams();
  const vista = params.get("vista") || "pendientes";
  const [lista, setLista] = useState(null);
  const [error, setError] = useState("");

  const cargar = useCallback(() => {
    setLista(null);
    solicitudes({ vista, emprendimiento_id: emp.id }).then(setLista).catch((e) => setError(mensajeError(e)));
  }, [vista, emp.id]);

  useEffect(() => { cargar(); }, [cargar]);
  const { abrir, modal, mensaje } = useAccionesReserva(cargar);
  const info = VISTAS.find((v) => v.id === vista) || VISTAS[0];

  return (
    <>
      <h1>Solicitudes y reservas</h1>
      <div className="d-flex flex-wrap gap-2 mb-3" role="group" aria-label="Filtrar solicitudes">
        {VISTAS.map((v) => (
          <button key={v.id} type="button" aria-pressed={vista === v.id}
            className={`btn btn-sm ${vista === v.id ? "btn-primary" : "btn-outline-primary"}`}
            onClick={() => setParams({ vista: v.id })}>{v.texto}</button>
        ))}
      </div>
      <div aria-live="polite"><Alerta tipo="success">{mensaje}</Alerta></div>
      <Alerta>{error}</Alerta>
      {vista === "pendientes" && (
        <p className="small text-body-secondary">Responde dentro de 48 horas: las más antiguas aparecen primero.</p>
      )}
      {!lista ? <Cargando /> : lista.length === 0 ? <MensajeVacio titulo={info.vacio} /> : lista.map((s) => (
        <TarjetaSolicitud key={s.id} s={s}><BotonesReserva s={s} abrir={abrir} /></TarjetaSolicitud>
      ))}
      {modal}
    </>
  );
}
