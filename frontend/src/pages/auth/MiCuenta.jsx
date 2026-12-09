import { useEffect, useState } from "react";
import { Link } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import useAuth from "../../hooks/useAuth";
import { actualizarMe } from "../../services/authService";
import { misEvaluaciones } from "../../services/reservasService";
import { formatoFecha, mensajeError } from "../../utils/formato";
import Estrellas from "../../components/viajero/Estrellas";

export default function MiCuenta() {
  const { usuario, setUsuario } = useAuth();
  const [form, setForm] = useState({ nombre: usuario.nombre, telefono: usuario.telefono || "" });
  const [mensaje, setMensaje] = useState(null);
  const [error, setError] = useState(null);
  const [evaluaciones, setEvaluaciones] = useState([]);

  useEffect(() => {
    if (usuario.rol === "VIAJERO") misEvaluaciones().then(setEvaluaciones).catch(() => {});
  }, [usuario.rol]);

  async function guardar(e) {
    e.preventDefault();
    setMensaje(null);
    setError(null);
    try {
      setUsuario(await actualizarMe(form));
      setMensaje("Datos actualizados.");
    } catch (err) {
      setError(mensajeError(err));
    }
  }

  return (
    <main className="container py-5" style={{ maxWidth: 720 }}>
      <h1>Mi cuenta</h1>
      <Alerta tipo="success">{mensaje}</Alerta>
      <Alerta>{error}</Alerta>
      <form className="card card-body mb-4" onSubmit={guardar}>
        <p className="mb-2"><strong>Correo:</strong> {usuario.email}</p>
        <div className="mb-3">
          <label htmlFor="nombre" className="form-label">Nombre</label>
          <input id="nombre" className="form-control" value={form.nombre} onChange={(e) => setForm({ ...form, nombre: e.target.value })} />
        </div>
        <div className="mb-3">
          <label htmlFor="telefono" className="form-label">Teléfono</label>
          <input id="telefono" className="form-control" value={form.telefono} onChange={(e) => setForm({ ...form, telefono: e.target.value })} />
        </div>
        <button type="submit" className="btn btn-primary align-self-start">Guardar</button>
      </form>
      {usuario.rol === "VIAJERO" && (
        <section>
          <h2 className="h4">Mis evaluaciones</h2>
          {!evaluaciones.length && <p className="text-body-secondary">Aún no has evaluado experiencias. <Link to="/mis-reservas">Ver mis reservas</Link></p>}
          <ul className="list-unstyled">
            {evaluaciones.map((e) => (
              <li key={e.id} className="card card-body mb-2">
                <div className="d-flex justify-content-between flex-wrap">
                  <strong>{e.emprendimiento}</strong>
                  <span className="small">{e.reserva} · {formatoFecha(e.creada_en)}</span>
                </div>
                <Estrellas valor={e.calificacion_general} />
                <span className="small">Estado: <strong>{e.estado_texto}</strong>{e.motivo_moderacion ? ` – ${e.motivo_moderacion}` : ""}</span>
              </li>
            ))}
          </ul>
        </section>
      )}
    </main>
  );
}
