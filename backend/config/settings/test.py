from .base import *  # noqa: F401,F403

PASSWORD_HASHERS = ["django.contrib.auth.hashers.MD5PasswordHasher"]  # solo acelera pruebas

# Las pruebas no deben depender del .env local (en el CI no existe).
# Clave Fernet fija y pública, válida SOLO para pruebas: nunca usarla en un entorno real.
FERNET_KEY = env("FERNET_KEY", default="Y2xhdmUtc29sby1wYXJhLXBydWViYXMtYmlvdG91ciE=")  # noqa: F405
