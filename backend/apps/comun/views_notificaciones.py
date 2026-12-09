"""Campana de notificaciones (sección 9.4), para todos los roles."""
from bson import ObjectId
from bson.errors import InvalidId
from drf_spectacular.utils import extend_schema
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView

from .mongo import get_db


def _filtro(usuario):
    destinatarios = [{"destinatario_id": usuario.id}]
    if usuario.rol == "ADMIN":
        destinatarios.append({"destinatario_rol": "ADMIN"})
    return {"$or": destinatarios}


def _serializar(d):
    return {"id": str(d["_id"]), "tipo": d["tipo"], "titulo": d["titulo"],
            "mensaje": d["mensaje"], "enlace": d.get("enlace") or "", "leida": d["leida"],
            "creado_en": d["creado_en"]}


@extend_schema(tags=["notificaciones"])
class NotificacionesView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        filtro = _filtro(request.user)
        if request.query_params.get("no_leidas") == "1":
            filtro = {**filtro, "leida": False}
        try:
            db = get_db()
            docs = db.notificaciones.find(filtro).sort("creado_en", -1).limit(30)
            no_leidas = db.notificaciones.count_documents({**_filtro(request.user),
                                                           "leida": False})
            return Response({"no_leidas": no_leidas, "resultados": [_serializar(d) for d in docs]})
        except Exception:  # noqa: BLE001 – si MongoDB cae, la campana queda vacía
            return Response({"no_leidas": 0, "resultados": []})


@extend_schema(tags=["notificaciones"])
class MarcarLeidaView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request, pk):
        try:
            oid = ObjectId(pk)
        except InvalidId:
            return Response({"error": "No encontrado.", "detalle": {}}, status=404)
        get_db().notificaciones.update_one({"_id": oid, **_filtro(request.user)},
                                           {"$set": {"leida": True}})
        return Response(status=204)


@extend_schema(tags=["notificaciones"])
class MarcarTodasView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        get_db().notificaciones.update_many({**_filtro(request.user), "leida": False},
                                            {"$set": {"leida": True}})
        return Response(status=204)
