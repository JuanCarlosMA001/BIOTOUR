import { ESTADOS_RESERVA } from "../../utils/estados";

export default function EstadoBadge({ estado, texto }) {
  const info = ESTADOS_RESERVA[estado] || { texto: estado, clase: "", icono: "" };
  return (
    <span className={`bt-badge ${info.clase}`}>
      <span aria-hidden="true">{info.icono}</span> {texto || info.texto}
    </span>
  );
}
