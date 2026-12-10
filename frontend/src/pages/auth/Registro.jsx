import { useState } from "react";
import { Link, Navigate, useLocation, useNavigate } from "react-router";
import Alerta from "../../components/comunes/Alerta";
import { destinoTrasIngresar, rutaSegura } from "../../utils/rutas";
import useAuth from "../../hooks/useAuth";
import { erroresPorCampo, mensajeError } from "../../utils/formato";

const VERSION_TERMINOS = "1.0";

function Campo({ id, etiqueta, error, ...props }) {
  return (
    <div className="mb-3">
      <label htmlFor={id} className="form-label">{etiqueta}</label>
      <input id={id} className={`form-control ${error ? "is-invalid" : ""}`} aria-describedby={error ? `${id}-error` : undefined} {...props} />
      {error && <div id={`${id}-error`} className="invalid-feedback">{error}</div>}
    </div>
  );
}

function Casilla({ id, error, children, ...props }) {
  return (
    <div className="form-check mb-2">
      <input id={id} type="checkbox" className={`form-check-input ${error ? "is-invalid" : ""}`} {...props} />
      <label htmlFor={id} className="form-check-label">{children}</label>
      {error && <div className="invalid-feedback">{error}</div>}
    </div>
  );
}

export default function Registro() {
  const { usuario, registrarse } = useAuth();
  const navigate = useNavigate();
  const desde = rutaSegura(useLocation().state?.desde);
  const [form, setForm] = useState({
    nombre: "", email: "", telefono: "", password: "", password2: "",
    declara_mayor_edad: false, acepta_terminos: false, acepta_privacidad: false,
  });
  const [errores, setErrores] = useState({});
  const [error, setError] = useState(null);
  const [enviando, setEnviando] = useState(false);

  if (usuario) {
    const d = destinoTrasIngresar(usuario, desde);
    return <Navigate to={d.to} state={d.state} replace />;
  }

  const cambiar = (e) => {
    const { name, value, type, checked } = e.target;
    setForm({ ...form, [name]: type === "checkbox" ? checked : value });
  };
  const completo = form.nombre && form.email && form.password && form.password2
    && form.declara_mayor_edad && form.acepta_terminos && form.acepta_privacidad;

  async function enviar(e) {
    e.preventDefault();
    setError(null);
    setErrores({});
    setEnviando(true);
    try {
      const u = await registrarse({ ...form, terminos_version: VERSION_TERMINOS });
      const d = destinoTrasIngresar(u, desde);
      navigate(d.to, { replace: true, state: d.state });
    } catch (err) {
      setErrores(erroresPorCampo(err));
      setError(mensajeError(err));
    } finally {
      setEnviando(false);
    }
  }

  return (
    <main className="container py-5" style={{ maxWidth: 560 }}>
      <h1 className="mb-1">Crea tu cuenta de viajero</h1>
      <p className="text-body-secondary">Solo te pedimos lo necesario para gestionar tus reservas.</p>
      <Alerta>{error}</Alerta>
      <form onSubmit={enviar} className="card card-body" noValidate>
        <Campo id="nombre" name="nombre" etiqueta="Nombre y apellido" autoComplete="name" value={form.nombre} onChange={cambiar} error={errores.nombre} required />
        <Campo id="email" name="email" type="email" etiqueta="Correo electrónico" autoComplete="email" value={form.email} onChange={cambiar} error={errores.email} required />
        <Campo id="telefono" name="telefono" type="tel" etiqueta="Teléfono (opcional)" autoComplete="tel" value={form.telefono} onChange={cambiar} error={errores.telefono} />
        <div className="row">
          <div className="col-md-6">
            <Campo id="password" name="password" type="password" etiqueta="Contraseña" autoComplete="new-password" value={form.password} onChange={cambiar} error={errores.password} required />
          </div>
          <div className="col-md-6">
            <Campo id="password2" name="password2" type="password" etiqueta="Repite la contraseña" autoComplete="new-password" value={form.password2} onChange={cambiar} error={errores.password2} required />
          </div>
        </div>
        <p className="small text-body-secondary mt-n2">Mínimo 8 caracteres, que no sea solo números ni una contraseña común.</p>
        <Casilla id="mayor" name="declara_mayor_edad" checked={form.declara_mayor_edad} onChange={cambiar} error={errores.declara_mayor_edad}>
          Declaro ser mayor de 18 años.
        </Casilla>
        <Casilla id="terminos" name="acepta_terminos" checked={form.acepta_terminos} onChange={cambiar} error={errores.acepta_terminos}>
          Acepto los <Link to="/terminos/viajeros" target="_blank">Términos y condiciones para viajeros</Link> (v{VERSION_TERMINOS}).
        </Casilla>
        <Casilla id="privacidad" name="acepta_privacidad" checked={form.acepta_privacidad} onChange={cambiar} error={errores.acepta_privacidad}>
          Acepto la <Link to="/privacidad" target="_blank">Política de privacidad</Link>.
        </Casilla>
        <button type="submit" className="btn btn-accion w-100 mt-3" disabled={!completo || enviando}>
          {enviando ? "Creando cuenta…" : "Crear cuenta"}
        </button>
      </form>
      <p className="mt-3 text-center">¿Ya tienes cuenta? <Link to="/login" state={{ desde }}>Inicia sesión</Link></p>
    </main>
  );
}
