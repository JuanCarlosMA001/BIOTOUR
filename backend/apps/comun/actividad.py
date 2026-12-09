"""Registro de actividad en MongoDB (sección 8.2). Solo agrega documentos.

Si MongoDB falla, la acción principal NO falla: se escribe el error en el log.
Nunca se guardan datos personales ni bancarios en "detalle".
"""
import logging

from django.utils import timezone

from .mongo import get_db

logger = logging.getLogger(__name__)


def registrar(usuario, accion, entidad="", entidad_id=None, detalle=None, ip=None):
    documento = {
        "usuario_id": getattr(usuario, "id", None),
        "rol": getattr(usuario, "rol", None),
        "accion": str(accion),
        "entidad": str(entidad),
        "entidad_id": int(entidad_id) if entidad_id is not None else None,
        "detalle": dict(detalle or {}),
        "ip": ip,
        "fecha": timezone.now(),
    }
    try:
        get_db().registro_actividad.insert_one(documento)
    except Exception:  # noqa: BLE001
        logger.exception("No se pudo registrar la actividad %s", accion)
