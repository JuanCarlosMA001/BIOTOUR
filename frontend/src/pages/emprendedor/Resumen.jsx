import { useEffect, useState } from "react";
import { Link } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import Cargando from "../../components/comunes/Cargando";
import Calificacion from "../../components/viajero/Calificacion";
import useAuth from "../../hooks/useAuth";
import { resumen } from "../../services/emprendedorService";
import { formatoFecha, formatoRango, mensajeError } from "../../utils/formato";

function Indicador({ valor, texto, a, alerta }) {
  return (
    <Link to={a} className={`card h-100 text-decoration-none bt-indicador ${alerta ? "alerta" : ""}`}>
      <div className="card-body">
        <p className="display-6 mb-0">{valor ?? "—"}</p>
        <p className="mb-0">{texto}</p>
      </div>
    </Link>
  );
}

export default function Resumen() {
  const { usuario } = useAuth();
  const [datos, setDatos] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => { resumen().then(setDatos).catch((e) => setError(mensajeError(e))); }, []);

  if (error) return <Alerta>{error}</Alerta>;
  if (!datos) return <Cargando />;

  return (
    <>
      <h1>Hola, {usuario.nombre.split(" ")[0]}</h1>
      <p className="lead">Esto es lo que necesita tu atención hoy.</p>

      {datos.pendientes_atrasadas > 0 && (
        <Alerta tipo="warning">
          Tienes {datos.pendientes_atrasadas} solicitud(es) con más de 48 horas sin respuesta.{" "}
          <Link to="/emprendedor/solicitudes">Respóndelas ahora</Link>: el viajero está esperando.
        </Alerta>
      )}

      <div className="row g-3 mb-4">
        <div className="col-6 col-lg-3"><Indicador valor={datos.pendientes} texto="Solicitudes por responder" a="/emprendedor/solicitudes" alerta={datos.pendientes > 0} /></div>
        <div className="col-6 col-lg-3"><Indicador valor={datos.proximas.length} texto="Próximas reservas" a="/emprendedor/solicitudes?vista=proximas" /></div>
        <div className="col-6 col-lg-3"><Indicador valor={datos.reembolsos_pendientes} texto="Reembolsos pendientes" a="/emprendedor/solicitudes?vista=reembolsos" alerta={datos.reembolsos_pendientes > 0} /></div>
        <div className="col-6 col-lg-3"><Indicador valor={datos.cambios_pendientes} texto="Cambios en revisión" a="/emprendedor/emprendimiento" /></div>
      </div>

      <div className="row g-4">
        <section className="col-lg-7" aria-labelledby="t-proximas">
          <h2 id="t-proximas" className="h4">Próximas reservas</h2>
          {datos.proximas.length === 0 ? (
            <p className="text-body-secondary">No tienes reservas aceptadas próximas.</p>
          ) : (
            <ul className="list-group">
              {datos.proximas.map((r) => (
                <li key={r.id} className="list-group-item d-flex justify-content-between flex-wrap gap-2">
                  <span><strong>{formatoRango(r.fecha_inicio, r.fecha_fin)}</strong> · {r.modalidad.nombre} · {r.viajero.nombre}</span>
                  <Link to={`/emprendedor/solicitudes/${r.id}`}>{r.codigo}</Link>
                </li>
              ))}
            </ul>
          )}
        </section>
        <section className="col-lg-5" aria-labelledby="t-estado">
          <h2 id="t-estado" className="h4">Tu estado en BioTour</h2>
          {datos.emprendimientos.map((e) => (
            <div key={e.id} className="card mb-2">
              <div className="card-body">
                <p className="fw-semibold mb-1">{e.nombre}</p>
                <Calificacion calificacion={e.calificacion} />
                <p className="small mb-0 mt-1">Publicación: {e.estado_nombre} · Permanencia: {e.permanencia}</p>
              </div>
            </div>
          ))}
          {datos.suscripcion && (
            <p className="small">
              Plan {datos.suscripcion.plan} · {datos.suscripcion.estado_nombre} · vence el{" "}
              {formatoFecha(datos.suscripcion.proximo_vencimiento)}. <Link to="/emprendedor/plan">Ver plan</Link>
            </p>
          )}
        </section>
      </div>
    </>
  );
}
