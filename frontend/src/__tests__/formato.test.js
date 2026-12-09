import { formatoCLP, formatoPromedio, formatoRango } from "../utils/formato";
import { rutaInicial } from "../utils/rutas";

test("formatea montos en CLP", () => {
  expect(formatoCLP(83000)).toBe("$83.000");
});

test("promedio con coma decimal", () => {
  expect(formatoPromedio(4.7)).toBe("4,7");
  expect(formatoPromedio(3)).toBe("3,0");
});

test("rango de fechas", () => {
  expect(formatoRango("2026-12-12", "2026-12-13")).toBe("12 → 13 dic 2026");
});

test("redirección por rol después del login (sección 3.3)", () => {
  expect(rutaInicial({ rol: "VIAJERO" })).toBe("/explorar");
  expect(rutaInicial({ rol: "VIAJERO" }, "/reservar/3")).toBe("/reservar/3");
  expect(rutaInicial({ rol: "EMPRENDEDOR", debe_cambiar_password: true })).toBe("/bienvenida-prestador");
  expect(rutaInicial({ rol: "EMPRENDEDOR" })).toBe("/emprendedor");
  expect(rutaInicial({ rol: "ADMIN" })).toBe("/administracion");
});
