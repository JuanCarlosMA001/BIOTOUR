import { useState } from "react";
import { Link, Navigate, useLocation, useNavigate } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import { rutaInicial } from "../../utils/rutas";
import useAuth from "../../hooks/useAuth";
import { mensajeError } from "../../utils/formato";

export default function Login() {
  const { usuario, iniciarSesion } = useAuth();
  const navigate = useNavigate();
  const desde = useLocation().state?.desde;
  const [form, setForm] = useState({ email: "", password: "" });
  const [error, setError] = useState(null);
  const [motivo, setMotivo] = useState(null);
  const [enviando, setEnviando] = useState(false);

  if (usuario) return <Navigate to={rutaInicial(usuario, desde)} replace />;

  async function enviar(e) {
    e.preventDefault();
    setError(null);
    setMotivo(null);
    setEnviando(true);
    try {
      const u = await iniciarSesion(form.email.trim(), form.password);
      navigate(rutaInicial(u, desde), { replace: true });
    } catch (err) {
      setError(mensajeError(err));
      if (err.response?.data?.codigo === "cuenta_bloqueada") setMotivo(err.response.data.detalle?.motivo?.[0]);
    } finally {
      setEnviando(false);
    }
  }

  return (
    <main className="container py-5" style={{ maxWidth: 460 }}>
      <h1 className="mb-1">Ingresar</h1>
      <p className="text-body-secondary">Viajeros, emprendedores y equipo BioTour.</p>
      <Alerta>
        {error}
        {motivo && <><br />Motivo: {motivo}. Puedes solicitar revisión a BioTour.</>}
      </Alerta>
      <form onSubmit={enviar} className="card card-body" noValidate>
        <div className="mb-3">
          <label htmlFor="email" className="form-label">Correo electrónico</label>
          <input id="email" type="email" autoComplete="email" required className="form-control"
            value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} />
        </div>
        <div className="mb-3">
          <label htmlFor="password" className="form-label">Contraseña</label>
          <input id="password" type="password" autoComplete="current-password" required className="form-control"
            value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} />
        </div>
        <button type="submit" className="btn btn-primary w-100" disabled={enviando || !form.email || !form.password}>
          {enviando ? "Ingresando…" : "Ingresar"}
        </button>
      </form>
      <p className="mt-3 text-center">
        ¿Eres viajero y no tienes cuenta? <Link to="/registro" state={{ desde }}>Crea tu cuenta</Link>
      </p>
      <p className="small text-center text-body-secondary">
        Las cuentas de emprendedor las crea BioTour. Si eres prestador turístico, contáctanos.
      </p>
    </main>
  );
}
