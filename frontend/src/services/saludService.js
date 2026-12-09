import api from "./api";

// Devuelve el estado de la API y de las bases aun cuando el backend responde 503.
export async function obtenerSalud() {
  const respuesta = await api.get("/salud/", { validateStatus: (s) => s === 200 || s === 503 });
  return respuesta.data;
}
