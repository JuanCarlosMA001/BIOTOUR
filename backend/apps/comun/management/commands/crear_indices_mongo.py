"""Crea las colecciones de MongoDB con validación JSON Schema e índices (sección 8).

Uso:  python manage.py crear_indices_mongo
Se puede ejecutar varias veces (actualiza el validador y no duplica índices).
Estas colecciones son el contrato con el panel principal / administrador del otro
grupo (sección 14.2): no cambiar nombres de campos sin acordarlo.
"""
from django.core.management.base import BaseCommand
from pymongo import ASCENDING, DESCENDING

from apps.comun.mongo import get_db
from apps.comun.notificaciones import TIPOS

ENTERO_O_NULO = {"bsonType": ["int", "long", "null"]}
FECHA = {"bsonType": "date"}
FECHA_O_NULA = {"bsonType": ["date", "null"]}
TEXTO = {"bsonType": "string"}
TEXTO_O_NULO = {"bsonType": ["string", "null"]}

COLECCIONES = {
    # 8.1 Propuestas de cambio del emprendedor que BioTour aprueba o rechaza.
    "solicitudes_cambio": {
        "validador": {
            "bsonType": "object",
            "required": ["emprendimiento_id", "emprendedor_id", "tipo", "datos_nuevos",
                         "estado", "creado_en"],
            "properties": {
                "emprendimiento_id": ENTERO_O_NULO,  # nulo: emprendimiento_nuevo, cambio_plan
                "modalidad_id": ENTERO_O_NULO,
                "emprendedor_id": {"bsonType": ["int", "long"]},
                "tipo": {"enum": ["fotografia", "eliminar_fotografia", "informacion_publica",
                                  "datos_bancarios", "emprendimiento_nuevo", "cambio_plan"]},
                "datos_actuales": {"bsonType": ["object", "null"]},
                "datos_nuevos": {"bsonType": "object"},
                "comentario_emprendedor": TEXTO_O_NULO,
                "estado": {"enum": ["pendiente", "aprobada", "rechazada"]},
                "comentario_admin": TEXTO_O_NULO,
                "creado_en": FECHA,
                "revisado_en": FECHA_O_NULA,
                "revisado_por": ENTERO_O_NULO,
            },
        },
        "indices": [
            [("estado", ASCENDING), ("creado_en", DESCENDING)],
            [("emprendedor_id", ASCENDING), ("estado", ASCENDING)],
            [("emprendimiento_id", ASCENDING)],
        ],
    },
    # 8.2 Trazabilidad (solo se agregan documentos).
    "registro_actividad": {
        "validador": {
            "bsonType": "object",
            "required": ["accion", "fecha"],
            "properties": {
                "usuario_id": ENTERO_O_NULO,
                "rol": TEXTO_O_NULO,
                "accion": TEXTO,
                "entidad": TEXTO_O_NULO,
                "entidad_id": ENTERO_O_NULO,
                "detalle": {"bsonType": ["object", "null"]},
                "ip": TEXTO_O_NULO,
                "fecha": FECHA,
            },
        },
        "indices": [
            [("fecha", DESCENDING)],
            [("usuario_id", ASCENDING), ("fecha", DESCENDING)],
            [("entidad", ASCENDING), ("entidad_id", ASCENDING)],
        ],
    },
    # 8.3 Avisos dentro de la plataforma (campana).
    "notificaciones": {
        "validador": {
            "bsonType": "object",
            "required": ["tipo", "titulo", "mensaje", "leida", "creado_en"],
            "properties": {
                "destinatario_id": ENTERO_O_NULO,
                "destinatario_rol": {"enum": ["ADMIN", "EMPRENDEDOR", "VIAJERO", None]},
                "tipo": {"enum": sorted(TIPOS)},
                "titulo": TEXTO,
                "mensaje": TEXTO,
                "enlace": TEXTO_O_NULO,
                "datos": {"bsonType": ["object", "null"]},
                "leida": {"bsonType": "bool"},
                "creado_en": FECHA,
            },
        },
        "indices": [
            [("destinatario_id", ASCENDING), ("leida", ASCENDING), ("creado_en", DESCENDING)],
            [("destinatario_rol", ASCENDING), ("leida", ASCENDING)],
        ],
    },
    # 8.4 [PODRÍA] Caché de calificación de Google.
    "cache_google_places": {
        "validador": {
            "bsonType": "object",
            "required": ["place_id", "obtenido_en"],
            "properties": {
                "place_id": TEXTO,
                "rating": {"bsonType": ["double", "int", "null"]},
                "cantidad": ENTERO_O_NULO,
                "resenas": {"bsonType": "array", "maxItems": 5},
                "obtenido_en": FECHA,
            },
        },
        "indices": [[("place_id", ASCENDING)]],
        "unicos": True,
    },
}


class Command(BaseCommand):
    help = "Crea/actualiza colecciones, validadores e índices de MongoDB."

    def handle(self, *args, **options):
        db = get_db()
        existentes = set(db.list_collection_names())
        for nombre, conf in COLECCIONES.items():
            esquema = {"$jsonSchema": conf["validador"]}
            if nombre in existentes:
                db.command("collMod", nombre, validator=esquema, validationLevel="moderate")
            else:
                db.create_collection(nombre, validator=esquema, validationLevel="moderate")
            for campos in conf["indices"]:
                db[nombre].create_index(campos, unique=conf.get("unicos", False))
            self.stdout.write(self.style.SUCCESS(f"  {nombre}: OK"))
        self.stdout.write(self.style.SUCCESS("MongoDB listo."))
