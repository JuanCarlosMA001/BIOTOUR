import { useEffect, useState } from "react";
import Alerta from "../../components/comunes/Alerta";
import Cargando from "../../components/comunes/Cargando";
import MensajeVacio from "../../components/comunes/MensajeVacio";
import ModalConfirmacion from "../../components/comunes/ModalConfirmacion";
import { noRenovar, suscripcion } from "../../services/emprendedorService";
import { formatoCLP, formatoFecha, mensajeError } from "../../utils/formato";

export default function MiPlan() {
  const [s, setS] = useState(undefined);
  const [error, setError] = useState("");
  const [confirmar, setConfirmar] = useState(false);
  const [ocupado, setOcupado] = useState(false);

  useEffect(() => { suscripcion().then(setS).catch((e) => setError(mensajeError(e))); }, []);

  async function cancelarRenovacion() {
    setOcupado(true);
    try { setS(await noRenovar()); } catch (e) { setError(mensajeError(e)); } finally { setOcupado(false); setConfirmar(false); }
  }

  if (error) return <Alerta>{error}</Alerta>;
  if (s === undefined) return <Cargando />;
  if (!s) return <MensajeVacio titulo="No tienes un plan activo">BioTour activa tu plan cuando registra tu primer pago.</MensajeVacio>;

  return (
    <>
      <h1>Mi plan</h1>
      <div className="row g-4">
        <section className="col-lg-6" aria-labelledby="t-plan">
          <div className="card h-100"><div className="card-body">
            <h2 id="t-plan" className="h4">Plan {s.plan.nombre}</h2>
            <p className="bt-total mb-1">{formatoCLP(s.precio_acordado)} <span className="small fw-normal">/ mes</span></p>
            <p className="mb-1">Estado: <strong>{s.estado_nombre}</strong></p>
            <p className="mb-1">Próximo vencimiento: <strong>{formatoFecha(s.proximo_vencimiento)}</strong></p>
            <p className="small">Activo desde el {formatoFecha(s.fecha_activacion)}. El pago se realiza por transferencia a BioTour.</p>
            {s.plan.beneficios && <p className="small mb-3" style={{ whiteSpace: "pre-line" }}>{s.plan.beneficios}</p>}
            {s.renovacion_automatica ? (
              <button type="button" className="btn btn-outline-danger btn-sm" onClick={() => setConfirmar(true)}>No renovar al vencimiento</button>
            ) : (
              <Alerta tipo="warning">Pediste no renovar: tu plan termina el {formatoFecha(s.proximo_vencimiento)}.</Alerta>
            )}
          </div></div>
        </section>
        <section className="col-lg-6" aria-labelledby="t-pagos">
          <h2 id="t-pagos" className="h4">Pagos registrados</h2>
          {!s.pagos.length ? <p className="text-body-secondary">Sin pagos registrados.</p> : (
            <table className="table table-sm">
              <thead><tr><th scope="col">Período</th><th scope="col">Monto</th><th scope="col">Pagado el</th></tr></thead>
              <tbody>
                {s.pagos.map((p) => (
                  <tr key={p.periodo_desde}><td>{formatoFecha(p.periodo_desde)} – {formatoFecha(p.periodo_hasta)}</td><td>{formatoCLP(p.monto)}</td><td>{formatoFecha(p.fecha_pago)}</td></tr>
                ))}
              </tbody>
            </table>
          )}
        </section>
      </div>
      <ModalConfirmacion abierto={confirmar} titulo="¿No renovar tu plan?" textoConfirmar="No renovar" peligro ocupado={ocupado}
        onCancelar={() => setConfirmar(false)} onConfirmar={cancelarRenovacion}>
        Seguirás publicado hasta el {formatoFecha(s.proximo_vencimiento)}. Después tu emprendimiento dejará de aparecer en BioTour.
      </ModalConfirmacion>
    </>
  );
}
