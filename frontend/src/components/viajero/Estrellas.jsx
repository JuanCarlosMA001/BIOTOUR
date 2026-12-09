/** Estrellas de solo lectura, con texto para lectores de pantalla. */
export default function Estrellas({ valor }) {
  return (
    <span className="bt-estrellas" aria-label={`${valor} de 5 estrellas`} role="img">
      {[1, 2, 3, 4, 5].map((n) => (
        <span key={n} aria-hidden="true" className={n <= valor ? "llena" : "vacia"}>★</span>
      ))}
    </span>
  );
}
