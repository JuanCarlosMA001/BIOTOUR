import { useEffect, useState } from "react";
import { Link, useNavigate } from "react-router";
import Cargando from "../../components/comunes/Cargando";
import TarjetaEmprendimiento from "../../components/viajero/TarjetaEmprendimiento";
import { buscarEmprendimientos, obtenerCatalogos } from "../../services/catalogoService";
import { hoyISO } from "../../utils/formato";

/** Portada sencilla (el menú principal oficial lo desarrolla el otro equipo). */
export default function Inicio() {
  const navigate = useNavigate();
  const [catalogos, setCatalogos] = useState(null);
  const [destacados, setDestacados] = useState(null);
  const [form, setForm] = useState({ comuna: "", categoria: "", fecha_inicio: "", personas: "" });

  useEffect(() => {
    obtenerCatalogos().then(setCatalogos).catch(() => {});
    buscarEmprendimientos({ orden: "calificacion" }).then((d) => setDestacados(d.results.slice(0, 3))).catch(() => setDestacados([]));
  }, []);

  const buscar = (e) => {
    e.preventDefault();
    const params = new URLSearchParams(Object.entries(form).filter(([, v]) => v));
    navigate(`/explorar?${params}`);
  };
  const cambiar = (e) => setForm({ ...form, [e.target.name]: e.target.value });

  return (
    <main>
      <section className="bt-hero py-5">
        <div className="container">
          <h1 className="display-5 text-white">Descubre el Biobío</h1>
          <p className="lead text-white mb-4">Cabañas, camping y experiencias con emprendedores locales. Revisa precios, disponibilidad y solicita tu reserva.</p>
          <form className="bt-buscador card card-body" onSubmit={buscar} aria-label="Buscar destinos">
            <div className="row g-2 align-items-end">
              <div className="col-12 col-md-3">
                <label htmlFor="b-comuna" className="form-label">Comuna</label>
                <select id="b-comuna" name="comuna" className="form-select" value={form.comuna} onChange={cambiar}>
                  <option value="">Todas</option>
                  {catalogos?.comunas.map((c) => <option key={c.valor} value={c.valor}>{c.nombre}</option>)}
                </select>
              </div>
              <div className="col-12 col-md-3">
                <label htmlFor="b-cat" className="form-label">¿Qué buscas?</label>
                <select id="b-cat" name="categoria" className="form-select" value={form.categoria} onChange={cambiar}>
                  <option value="">Todo</option>
                  {catalogos?.categorias.map((c) => <option key={c.valor} value={c.valor}>{c.nombre}</option>)}
                </select>
              </div>
              <div className="col-6 col-md-2">
                <label htmlFor="b-fecha" className="form-label">Fecha</label>
                <input id="b-fecha" type="date" name="fecha_inicio" min={hoyISO()} className="form-control" value={form.fecha_inicio} onChange={cambiar} />
              </div>
              <div className="col-6 col-md-2">
                <label htmlFor="b-pers" className="form-label">Personas</label>
                <input id="b-pers" type="number" min="1" name="personas" className="form-control" value={form.personas} onChange={cambiar} />
              </div>
              <div className="col-12 col-md-2 d-grid">
                <button type="submit" className="btn btn-accion">Buscar</button>
              </div>
            </div>
          </form>
        </div>
      </section>
      <section className="container py-5">
        <div className="d-flex justify-content-between align-items-end mb-3">
          <h2 className="mb-0">Mejor evaluados</h2>
          <Link to="/explorar">Ver todos</Link>
        </div>
        {!destacados ? <Cargando /> : (
          <div className="row g-4">
            {destacados.map((e) => <div key={e.id} className="col-12 col-md-6 col-lg-4"><TarjetaEmprendimiento emprendimiento={e} /></div>)}
          </div>
        )}
      </section>
    </main>
  );
}
