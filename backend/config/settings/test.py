from .base import *  # noqa: F401,F403

# Base de MongoDB separada para pruebas (se borra al terminar la sesión de pytest).
MONGO_DB_NAME = "biotour_test"
PASSWORD_HASHERS = ["django.contrib.auth.hashers.MD5PasswordHasher"]  # solo acelera pruebas
