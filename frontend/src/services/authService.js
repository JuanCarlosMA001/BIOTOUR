import api from "./api";

export const login = (email, password) => api.post("/auth/login/", { email, password }).then((r) => r.data);
export const registro = (datos) => api.post("/auth/registro/", datos).then((r) => r.data);
export const logout = (refresh) => api.post("/auth/logout/", { refresh });
export const obtenerMe = () => api.get("/auth/me/").then((r) => r.data);
export const actualizarMe = (datos) => api.patch("/auth/me/", datos).then((r) => r.data);
export const cambiarPassword = (datos) => api.post("/auth/cambiar-password/", datos).then((r) => r.data);
export const aceptarTerminos = (tipo, version) =>
  api.post("/auth/aceptar-terminos/", { tipo, version }).then((r) => r.data);
export const aceptarCompromisoCalidad = () =>
  api.post("/auth/compromiso-calidad/", { acepta: true }).then((r) => r.data);
