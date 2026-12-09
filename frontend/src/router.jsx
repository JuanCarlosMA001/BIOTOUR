import { Route, Routes } from "react-router";
import Inicio from "./pages/publico/Inicio";
import NoEncontrado from "./pages/publico/NoEncontrado";

// Las rutas por rol (viajero, emprendedor, admin) se agregan desde la Fase 2.
export default function Rutas() {
  return (
    <Routes>
      <Route path="/" element={<Inicio />} />
      <Route path="*" element={<NoEncontrado />} />
    </Routes>
  );
}
