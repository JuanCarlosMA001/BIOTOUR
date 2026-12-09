#!/usr/bin/env bash
# BioTour – levanta backend (Django) y frontend (React) SIN Docker.
# Uso:  ./iniciar.sh      (Ctrl + C detiene ambos)
# La primera vez ejecuta antes:  ./instalar_mac.sh
set -euo pipefail
cd "$(dirname "$0")"

nc -z 127.0.0.1 3306  2>/dev/null || brew services start "$(brew list --formula | grep -m1 -E '^(mariadb|mysql)')" >/dev/null
nc -z 127.0.0.1 27017 2>/dev/null || brew services start "$(brew list --formula | grep -m1 '^mongodb-community')" >/dev/null

source backend/.venv/bin/activate
(cd backend && python manage.py migrate --noinput >/dev/null)

(cd backend && python manage.py runserver 8000) &
BACKEND_PID=$!
trap 'kill $BACKEND_PID 2>/dev/null' EXIT INT TERM

echo
echo "  Aplicación:  http://localhost:5173"
echo "  API docs:    http://localhost:8000/api/docs/"
echo "  Admin:       http://localhost:8000/admin/"
echo
cd frontend && npm run dev
