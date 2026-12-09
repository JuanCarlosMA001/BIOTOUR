export default function EstadoServicio({ nombre, estado }) {
  const ok = estado?.ok;
  return (
    <li className="list-group-item d-flex justify-content-between align-items-center">
      <span>{nombre}</span>
      <span className={`badge ${ok ? "text-bg-success" : "text-bg-danger"}`}>
        {ok ? `Conectado${estado.version ? ` (v${estado.version})` : ""}` : "Sin conexión"}
      </span>
    </li>
  );
}
