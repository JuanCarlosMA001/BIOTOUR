import { useState } from "react";
import { Link, Navigate, useLocation, useNavigate, useSearchParams } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import { destinoTrasIngresar, rutaSegura } from "../../utils/rutas";
import useAuth from "../../hooks/useAuth";
import { mensajeError } from "../../utils/formato";

export default function Login() {
  const { usuario, iniciarSesion } = useAuth();
  const navigate = useNavigate();
  const [params] = useSearchParams();
  // Desde el menú principal (otro equipo): /login?siguiente=/emprendimientos/7
  const desde = rutaSegura(useLocation().state?.desde) || rutaSegura(params.get("siguiente"));
  const [form, setForm] = useState({ email: "", password: "" });
  const [error, setError] = useState(null);
  const [motivo, setMotivo] = useState(null);
  const [enviando, setEnviando] = useState(false);

  if (usuario) {
    const d = destinoTrasIngresar(usuario, desde);
    return <Navigate to={d.to} state={d.state} replace />;
  }

  async function enviar(e) {
    e.preventDefault();
    setError(null);
    setMotivo(null);
    setEnviando(true);
    try {
      const u = await iniciarSesion(form.email.trim(), form.password);
      const d = destinoTrasIngresar(u, desde);
      navigate(d.to, { replace: true, state: d.state });
    } catch (err) {
      setError(mensajeError(err));
      if (err.response?.data?.codigo === "cuenta_bloqueada") setMotivo(err.response.data.detalle?.motivo?.[0]);
    } finally {
      setEnviando(false);
    }
  }

  return (
    <main className="container py-5" style={{ maxWidth: 460 }}>
      <h1 className="mb-1">Iniciar sesión</h1>
      {desde ? (
        <div className="alert bt-aviso" role="status">Para reservar, inicia sesión o crea tu cuenta de viajero. Es gratis.</div>
      ) : (
        <p className="text-body-secondary">Viajeros, emprendedores y equipo BioTour.</p>
      )}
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
          {enviando ? "Ingresando…" : "Iniciar sesión"}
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
