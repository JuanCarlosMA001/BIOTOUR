from django.db import connection
from drf_spectacular.utils import extend_schema
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView

from .mongo import get_db


def _estado_mysql():
    try:
        with connection.cursor() as cursor:
            cursor.execute("SELECT VERSION()")
            return {"ok": True, "version": cursor.fetchone()[0]}
    except Exception as exc:  # noqa: BLE001 – se informa cualquier falla de conexión
        return {"ok": False, "error": exc.__class__.__name__}


def _estado_mongo():
    try:
        db = get_db()
        version = db.client.server_info()["version"]
        return {"ok": True, "version": version}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": exc.__class__.__name__}


class SaludView(APIView):
    """Comprueba que la API, MySQL y MongoDB responden (pantalla de prueba de la Fase 0)."""

    permission_classes = [AllowAny]
    authentication_classes = []

    @extend_schema(summary="Estado de la API y de las bases de datos", tags=["salud"])
    def get(self, request):
        mysql = _estado_mysql()
        mongo = _estado_mongo()
        ok = mysql["ok"] and mongo["ok"]
        return Response(
            {"api": "ok", "mysql": mysql, "mongodb": mongo, "ok": ok},
            status=200 if ok else 503,
        )
