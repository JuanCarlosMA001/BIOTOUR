import Icono from "../comunes/Icono";

export default function BotonesReserva({ s, abrir }) {
  return (
    <>
      {s.estado === "PENDIENTE" && (
        <>
          <button type="button" className="btn btn-primary" onClick={() => abrir("aceptar", s)}>Aceptar</button>
          <button type="button" className="btn btn-outline-danger" onClick={() => abrir("rechazar", s)}>Rechazar</button>
        </>
      )}
      {s.estado === "ACEPTADA" && !s.pago_recibido && (
        <button type="button" className="btn btn-outline-primary" onClick={() => abrir("pago", s)}>Marcar pago recibido</button>
      )}
      {s.estado === "ACEPTADA" && s.pago_recibido && <span className="small text-success"><Icono nombre="check-circle" className="me-1" />Pago recibido</span>}
      {s.puede_cancelar && (
        <button type="button" className="btn btn-link text-danger btn-sm" onClick={() => abrir("cancelar", s)}>Cancelar reserva</button>
      )}
      {s.estado_reembolso === "PENDIENTE" && (
        <button type="button" className="btn btn-accion" onClick={() => abrir("reembolso", s)}>Marcar reembolso realizado</button>
      )}
    </>
  );
}
