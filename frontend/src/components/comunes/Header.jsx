import { Link } from "react-router";
import logo from "../../assets/imagenes/logo-biotour.jpg";

export default function Header() {
  return (
    <header className="bt-header py-2">
      <nav className="container d-flex align-items-center justify-content-between" aria-label="Principal">
        <Link to="/" className="d-flex align-items-center gap-2 text-decoration-none">
          <img src={logo} alt="BioTour" className="logo" />
        </Link>
      </nav>
    </header>
  );
}
