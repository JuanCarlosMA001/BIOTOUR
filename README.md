# BioTour

Plataforma web de reservas de turismo sustentable en la Región del Biobío (Proyecto Integrado).
Interfaces: Viajero, Emprendedor y Administrador.

- **Backend:** Python 3.12, Django 5.2 + Django REST Framework, JWT.
- **Frontend:** React 19 + Vite, React Router 7, Bootstrap 5.
- **Bases de datos:** MySQL 8.4 (estructurada) y MongoDB 8 (no estructurada).
- **Plan completo de construcción:** `INSTRUCCIONES_BIOTOUR.txt`.

## Levantar el proyecto en local (sin Docker, macOS)

Requisito: [Homebrew](https://brew.sh).

```bash
./instalar_mac.sh   # SOLO la primera vez: instala lo que falte, crea .env, la base y las dependencias
./iniciar.sh        # cada vez que quieras trabajar (Ctrl + C para detener)
```

`instalar_mac.sh` usa el MariaDB o MySQL que ya tengas (si no hay ninguno instala MySQL 8.4)
y el MongoDB que ya tengas (si no hay, instala MongoDB 8). Crea la base `biotour` y el usuario
`biotour_app` (sin privilegios de root), el entorno de Python en `backend/.venv` y los paquetes
de npm.

| Servicio | URL |
|---|---|
| Aplicación (React) | http://localhost:5173 |
| API – documentación | http://localhost:8000/api/docs/ |
| API – estado de las bases | http://localhost:8000/api/v1/salud/ |
| Admin de Django | http://localhost:8000/admin/ |

Comandos útiles:

```bash
source backend/.venv/bin/activate          # activar Python del proyecto
cd backend && python manage.py createsuperuser
cd backend && python manage.py makemigrations   # tras cambiar modelos
cd backend && pytest && flake8                  # pruebas y estilo backend
cd frontend && npm test && npm run lint         # pruebas y estilo frontend
```

### Alternativa: Docker Compose

Si prefieres no instalar nada en tu equipo (o usas Windows/Linux), con Docker Desktop abierto:

```bash
cp .env.example .env
docker compose up --build
```

Levanta MySQL 8.4, MongoDB 8, el backend, el frontend, Adminer (http://localhost:8080) y
mongo-express (http://localhost:8081). No usar al mismo tiempo que `./iniciar.sh` (mismos puertos).
GitHub Actions prueba siempre contra MySQL 8.4 y MongoDB 8.

## Estructura

- `backend/` – Django (`config/` y `apps/`: usuarios, catalogo, reservas, emprendedor,
  calificaciones, suscripciones, integraciones, administracion, comun).
- `frontend/` – React (`src/pages`, `src/components`, `src/services`, ...).
- `docs/` – informes, términos legales, información del cliente, pruebas y despliegue.
- `docker/` – scripts de inicialización de MySQL (solo para Docker Compose).

## Base de datos

```bash
cd backend && source .venv/bin/activate
python manage.py migrate               # 30 tablas MySQL/MariaDB
python manage.py crear_indices_mongo   # colecciones MongoDB con validación e índices
python manage.py cargar_datos_demo     # datos demo (--borrar para recargar)
```

Cuentas demo (contraseña = `DEMO_PASSWORD` del `.env`): `admin@demo.biotour.cl`,
`cabanas@demo.biotour.cl`, `canopy@demo.biotour.cl`, `camping@demo.biotour.cl`,
`alex@demo.biotour.cl`, `camila@demo.biotour.cl`.

Modelo, diagrama E-R y contrato con el equipo del menú principal / administrador:
[`docs/base_de_datos/README.md`](docs/base_de_datos/README.md).

## Estado

- Fase 0 (entorno) completa.
- Fase 1 (modelo de datos, MongoDB, datos demo, reglas de negocio probadas) completa.
- Login, registro, roles, T&C y primer ingreso del prestador: completos.
- Sin sesión solo se muestran «Iniciar sesión» y «Crear cuenta» (la portada y el menú
  principal los desarrolla el otro equipo).
- Interfaz del Viajero completa: Explorar con filtros, ficha con total en vivo,
  solicitar reserva, Mis reservas, detalle (datos revelados al aceptar), cancelación con
  porcentaje de devolución y evaluación de la experiencia.
- Espacio Emprendedor completo: resumen, bandeja de solicitudes (aceptar con rechazo
  automático de cruzadas, rechazar, cancelar, pago y reembolso), calendario por modalidad,
  mi emprendimiento (condiciones, política, propuestas de cambio, fotos, datos bancarios),
  modalidades y adicionales, evaluaciones recibidas, enlace ICS para Google Calendar y mi plan.
- Mi plan con pestañas (plan actual, cambiar plan, pagos) y los 3 planes: Presencia Digital
  ($24.990), Impulso BioTour ($119.990) y BioTour a tu Medida (a convenir). El cambio de plan
  es una solicitud que aprueba BioTour (`solicitudes_cambio`, tipo `cambio_plan`).
- Campana de notificaciones para todos los roles (MongoDB).
- Pendiente: wireframes en Figma (paso 2), plan de pruebas formal (15) e integración con el
  equipo del administrador (16), según
  [`docs/PLAN_INTERFACES_VIAJERO_EMPRENDEDOR.md`](docs/PLAN_INTERFACES_VIAJERO_EMPRENDEDOR.md).
