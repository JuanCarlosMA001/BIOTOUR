import { Route, Routes } from "react-router";
import RutaProtegida from "./components/comunes/RutaProtegida";
import AceptarTerminos from "./pages/auth/AceptarTerminos";
import BienvenidaPrestador from "./pages/auth/BienvenidaPrestador";
import Login from "./pages/auth/Login";
import MiCuenta from "./pages/auth/MiCuenta";
import Registro from "./pages/auth/Registro";
import Calendario from "./pages/emprendedor/Calendario";
import DetalleSolicitud from "./pages/emprendedor/DetalleSolicitud";
import EvaluacionesRecibidas from "./pages/emprendedor/Evaluaciones";
import GoogleCalendar from "./pages/emprendedor/GoogleCalendar";
import LayoutEmprendedor from "./pages/emprendedor/LayoutEmprendedor";
import MiEmprendimiento from "./pages/emprendedor/MiEmprendimiento";
import MiPlan from "./pages/emprendedor/MiPlan";
import Modalidades from "./pages/emprendedor/Modalidades";
import Resumen from "./pages/emprendedor/Resumen";
import Solicitudes from "./pages/emprendedor/Solicitudes";
import AccesoDenegado from "./pages/publico/AccesoDenegado";
import EstadoSistema from "./pages/publico/EstadoSistema";
import Explorar from "./pages/publico/Explorar";
import FichaEmprendimiento from "./pages/publico/FichaEmprendimiento";
import Inicio from "./pages/publico/Inicio";
import NoEncontrado from "./pages/publico/NoEncontrado";
import Terminos from "./pages/publico/Terminos";
import DetalleReserva from "./pages/viajero/DetalleReserva";
import EvaluarExperiencia from "./pages/viajero/EvaluarExperiencia";
import MisResenas from "./pages/viajero/MisResenas";
import MisReservas from "./pages/viajero/MisReservas";
import Perfil from "./pages/viajero/Perfil";
import SolicitarReserva from "./pages/viajero/SolicitarReserva";

function PanelAdministrador() {
  return (
    <main className="container py-5">
      <h1>Administración BioTour</h1>
      <p>El panel del administrador lo desarrolla el otro equipo (contrato en docs/base_de_datos/README.md).</p>
      <p>Mientras tanto, puedes usar el <a href="/admin/">admin de Django</a>.</p>
    </main>
  );
}

export default function Rutas() {
  return (
    <Routes>
      {/* Públicas: solo acceso (el menú principal lo desarrolla el otro equipo) */}
      <Route path="/" element={<Inicio />} />
      <Route path="/terminos/viajeros" element={<Terminos tipo="viajeros" />} />
      <Route path="/terminos/prestadores" element={<Terminos tipo="prestadores" />} />
      <Route path="/privacidad" element={<Terminos tipo="privacidad" />} />
      <Route path="/estado" element={<EstadoSistema />} />
      <Route path="/login" element={<Login />} />
      <Route path="/registro" element={<Registro />} />
      <Route path="/aceptar-terminos" element={<AceptarTerminos />} />
      <Route path="/bienvenida-prestador" element={<BienvenidaPrestador />} />
      <Route path="/403" element={<AccesoDenegado />} />

      {/* Cualquier usuario con sesión */}
      <Route element={<RutaProtegida />}>
        <Route path="/cuenta" element={<MiCuenta />} />
      </Route>

      {/* Ficha: el viajero para reservar; el emprendedor para ver cómo la ven */}
      <Route element={<RutaProtegida roles={["VIAJERO", "EMPRENDEDOR"]} />}>
        <Route path="/emprendimientos/:id" element={<FichaEmprendimiento />} />
      </Route>

      {/* Viajero */}
      <Route element={<RutaProtegida roles={["VIAJERO"]} />}>
        <Route path="/perfil" element={<Perfil />} />
        <Route path="/explorar" element={<Explorar />} />
        <Route path="/mis-resenas" element={<MisResenas />} />
        <Route path="/reservar/:modalidadId" element={<SolicitarReserva />} />
        <Route path="/mis-reservas" element={<MisReservas />} />
        <Route path="/mis-reservas/:id" element={<DetalleReserva />} />
        <Route path="/mis-reservas/:id/evaluar" element={<EvaluarExperiencia />} />
      </Route>

      {/* Emprendedor */}
      <Route element={<RutaProtegida roles={["EMPRENDEDOR"]} />}>
        <Route path="/emprendedor" element={<LayoutEmprendedor />}>
          <Route index element={<Resumen />} />
          <Route path="solicitudes" element={<Solicitudes />} />
          <Route path="solicitudes/:id" element={<DetalleSolicitud />} />
          <Route path="calendario" element={<Calendario />} />
          <Route path="emprendimiento" element={<MiEmprendimiento />} />
          <Route path="modalidades" element={<Modalidades />} />
          <Route path="evaluaciones" element={<EvaluacionesRecibidas />} />
          <Route path="google-calendar" element={<GoogleCalendar />} />
          <Route path="plan" element={<MiPlan />} />
        </Route>
      </Route>

      {/* Administrador (otro equipo) */}
      <Route element={<RutaProtegida roles={["ADMIN"]} />}>
        <Route path="/administracion/*" element={<PanelAdministrador />} />
      </Route>

      <Route path="*" element={<NoEncontrado />} />
    </Routes>
  );
}
