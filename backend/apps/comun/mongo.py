"""Acceso único a MongoDB (sección 8). Un cliente por proceso, creado al primer uso."""
from django.conf import settings
from pymongo import MongoClient

_cliente = None


def get_cliente():
    global _cliente
    if _cliente is None:
        _cliente = MongoClient(settings.MONGO_URI, serverSelectionTimeoutMS=3000, tz_aware=True)
    return _cliente


def get_db():
    return get_cliente()[settings.MONGO_DB_NAME]
