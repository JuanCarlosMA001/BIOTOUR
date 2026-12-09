/** Ruta a la que va cada rol después de iniciar sesión (sección 3.3). */
export function rutaInicial(usuario, desde) {
  if (!usuario) return "/login";
  if (usuario.rol === "EMPRENDEDOR") {
    const pendiente =
      usuario.debe_cambiar_password || usuario.requiere_aceptar_terminos || usuario.requiere_compromiso_calidad;
    return pendiente ? "/bienvenida-prestador" : "/emprendedor";
  }
  if (usuario.rol === "ADMIN") return "/administracion";
  if (usuario.requiere_aceptar_terminos) return "/aceptar-terminos";
  return desde || "/explorar";
}
