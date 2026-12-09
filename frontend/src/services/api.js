import axios from "axios";

// Todas las peticiones van a /api/v1 (en desarrollo, el proxy de Vite las envía a Django).
const api = axios.create({
  baseURL: "/api/v1",
  timeout: 10000,
});

export default api;
