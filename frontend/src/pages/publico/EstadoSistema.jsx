import { useEffect, useState } from "react";
import EstadoServicio from "../../components/comunes/EstadoServicio";
import { obtenerSalud } from "../../services/saludService";

// Fase 0: pantalla de prueba que confirma que React, Django, MySQL y MongoDB están conectados.
export default function EstadoSistema() {
  const [salud, setSalud] = useState(null);
  const [error, setError] = useState(false);

  useEffect(() => {
    obtenerSalud()
      .then(setSalud)
      .catch(() => setError(true));
  }, []);

  return (
    <main className="container py-5">
      <h1 className="mb-3">Estado del sistema</h1>
      <p className="lead">Turismo sustentable en la Región del Biobío.</p>

      <section className="card mt-4" style={{ maxWidth: 480 }} aria-live="polite">
        <div className="card-header fw-semibold">Estado del sistema</div>
        {!salud && !error && <div className="card-body">Comprobando conexión…</div>}
        {error && (
          <div className="card-body text-danger">No se pudo contactar a la API de BioTour.</div>
        )}
        {salud && (
          <ul className="list-group list-group-flush">
            <EstadoServicio nombre="Frontend (React)" estado={{ ok: true }} />
            <EstadoServicio nombre="API (Django)" estado={{ ok: salud.api === "ok" }} />
            <EstadoServicio nombre="MySQL" estado={salud.mysql} />
            <EstadoServicio nombre="MongoDB" estado={salud.mongodb} />
          </ul>
        )}
      </section>
    </main>
  );
}
