#!/usr/bin/env bash
# BioTour – instalación SIN Docker en macOS (se ejecuta UNA sola vez).
# Uso:  ./instalar_mac.sh
# Requiere Homebrew (https://brew.sh). Se puede volver a ejecutar sin problema.
set -euo pipefail
cd "$(dirname "$0")"

echo "==> 1/6 Programas (Homebrew)"
# Base relacional: se usa la que ya exista (MariaDB o MySQL); si no hay ninguna, MySQL 8.4.
if brew list mariadb >/dev/null 2>&1; then
  MOTOR=mariadb; CLIENTE="mariadb"
elif brew list mysql >/dev/null 2>&1; then
  MOTOR=mysql; CLIENTE="mysql -uroot"
else
  brew list mysql@8.4 >/dev/null 2>&1 || brew install mysql@8.4
  MOTOR=mysql@8.4; CLIENTE="$(brew --prefix mysql@8.4)/bin/mysql -uroot"
  export PKG_CONFIG_PATH="$(brew --prefix mysql@8.4)/lib/pkgconfig"
fi
brew list pkgconf >/dev/null 2>&1 || brew install pkgconf
brew list node    >/dev/null 2>&1 || brew install node
MONGO=$(brew list --formula | grep -m1 '^mongodb-community' || true)
if [ -z "$MONGO" ] && ! nc -z 127.0.0.1 27017 2>/dev/null; then
  brew tap mongodb/brew
  brew install mongodb-community@8.0
  MONGO=mongodb-community@8.0
fi

echo "==> 2/6 Iniciar $MOTOR y MongoDB (quedan activos al reiniciar el Mac)"
nc -z 127.0.0.1 3306  2>/dev/null || brew services start "$MOTOR" >/dev/null
nc -z 127.0.0.1 27017 2>/dev/null || brew services start "$MONGO" >/dev/null
for _ in $(seq 1 30); do nc -z 127.0.0.1 3306 2>/dev/null && break; sleep 1; done

echo "==> 3/6 Archivo .env"
if [ ! -f .env ]; then
  gen() { python3 -c "import secrets;print(secrets.token_urlsafe($1))"; }
  FK=$(python3 -c "import base64,os;print(base64.urlsafe_b64encode(os.urandom(32)).decode())")
  sed -e "s|^DJANGO_SECRET_KEY=.*|DJANGO_SECRET_KEY=$(gen 50)|" \
      -e "s|^DB_PASSWORD=.*|DB_PASSWORD=$(gen 18)|" \
      -e "s|^MYSQL_ROOT_PASSWORD=.*|MYSQL_ROOT_PASSWORD=$(gen 18)|" \
      -e "s|^MONGO_ROOT_PASSWORD=.*|MONGO_ROOT_PASSWORD=$(gen 18)|" \
      -e "s|^MONGO_EXPRESS_PASSWORD=.*|MONGO_EXPRESS_PASSWORD=$(gen 12)|" \
      -e "s|^FERNET_KEY=.*|FERNET_KEY=$FK|" .env.example > .env
  echo "    .env creado con claves aleatorias"
fi
set -a; source .env; set +a

echo "==> 4/6 Base de datos y usuario ($MOTOR) ($DB_USER, sin privilegios de root)"
for HOST in localhost 127.0.0.1; do
$CLIENTE <<SQL
CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '$DB_USER'@'$HOST' IDENTIFIED BY '$DB_PASSWORD';
ALTER USER '$DB_USER'@'$HOST' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$DB_USER'@'$HOST';
GRANT ALL PRIVILEGES ON \`test\\_$DB_NAME\`.* TO '$DB_USER'@'$HOST';
FLUSH PRIVILEGES;
SQL
done

echo "==> 5/6 Backend (entorno virtual de Python + dependencias + migraciones)"
cd backend
[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
pip install -q --upgrade pip
pip install -q -r requirements-dev.txt
python manage.py migrate --noinput
python manage.py crear_indices_mongo
python manage.py cargar_datos_demo 2>/dev/null || echo "    (datos demo ya cargados)"
deactivate
cd ..

echo "==> 6/6 Frontend (dependencias de npm)"
(cd frontend && npm install --no-audit --no-fund)

echo
echo "Listo. Para levantar BioTour:  ./iniciar.sh"
