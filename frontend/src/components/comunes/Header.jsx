import { useState } from "react";
import { Link, NavLink, useNavigate } from "react-router";
import logo from "../../assets/imagenes/logo-biotour.jpg";
import useAuth from "../../hooks/useAuth";
import Campana from "./Campana";

const claseLink = ({ isActive }) => `nav-link px-2 ${isActive ? "activo" : ""}`;

export default function Header() {
  const { usuario, cerrarSesion } = useAuth();
  const [abierto, setAbierto] = useState(false);
  const navigate = useNavigate();
  const cerrarMenu = () => setAbierto(false);

  async function salir() {
    cerrarMenu();
    await cerrarSesion();
    navigate("/login");
  }

  return (
    <header className="bt-header">
      <nav className="container navbar navbar-expand-md py-2" aria-label="Principal">
        <Link to="/" className="navbar-brand d-flex align-items-center gap-2" onClick={cerrarMenu}>
          <img src={logo} alt="BioTour – Discover · Travel · Experience" className="logo" />
        </Link>
        <button className="navbar-toggler bt-toggler" type="button" aria-controls="menu-principal"
          aria-expanded={abierto} aria-label="Abrir menú" onClick={() => setAbierto(!abierto)}>
          <span className="navbar-toggler-icon" />
        </button>
        <div id="menu-principal" className={`collapse navbar-collapse ${abierto ? "show" : ""}`}>
          <ul className="navbar-nav me-auto">
            {usuario?.rol === "VIAJERO" && (
              <>
                <li className="nav-item"><NavLink to="/perfil" className={claseLink} onClick={cerrarMenu}>Mi perfil</NavLink></li>
                <li className="nav-item"><NavLink to="/mis-reservas" className={claseLink} onClick={cerrarMenu}>Gestionar reservas</NavLink></li>
                <li className="nav-item"><NavLink to="/mis-resenas" className={claseLink} onClick={cerrarMenu}>Mis reseñas</NavLink></li>
              </>
            )}
            {usuario?.rol === "EMPRENDEDOR" && (
              <li className="nav-item"><NavLink to="/emprendedor" className={claseLink} onClick={cerrarMenu}>Espacio Emprendedor</NavLink></li>
            )}
          </ul>
          <ul className="navbar-nav align-items-md-center gap-md-2">
            {usuario ? (
              <>
                <li className="nav-item"><Campana /></li>
                <li className="nav-item">
                  <NavLink to={usuario.rol === "VIAJERO" ? "/perfil" : "/cuenta"} end className={claseLink} onClick={cerrarMenu}>
                    <span aria-hidden="true">👤</span> {usuario.nombre.split(" ")[0]}
                  </NavLink>
                </li>
                <li className="nav-item">
                  <button type="button" className="btn btn-sm btn-outline-light" onClick={salir}>Cerrar sesión</button>
                </li>
              </>
            ) : (
              <>
                <li className="nav-item"><NavLink to="/login" className={claseLink} onClick={cerrarMenu}>Iniciar sesión</NavLink></li>
                <li className="nav-item"><Link to="/registro" className="btn btn-sm btn-accion" onClick={cerrarMenu}>Crear cuenta</Link></li>
              </>
            )}
          </ul>
        </div>
      </nav>
    </header>
  );
}
