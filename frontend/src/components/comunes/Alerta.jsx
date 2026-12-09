export default function Alerta({ tipo = "danger", children, className = "" }) {
  if (!children) return null;
  return (
    <div className={`alert alert-${tipo} ${className}`} role={tipo === "danger" ? "alert" : "status"}>
      {children}
    </div>
  );
}
