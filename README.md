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

## Estado

Fase 0 (entorno) completa. Siguiente: Fase 1 – modelo de datos y datos demo.
