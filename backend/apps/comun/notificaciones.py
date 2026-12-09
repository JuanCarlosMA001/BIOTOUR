"""Notificaciones dentro de la plataforma (sección 8.3), en MongoDB.

Formato compartido con el panel del administrador del otro grupo (sección 14.2).
"""
import logging

from django.utils import timezone

from .mongo import get_db

logger = logging.getLogger(__name__)

TIPOS = {
    "nueva_solicitud", "solicitud_aceptada", "solicitud_rechazada", "reserva_cancelada",
    "reembolso_pendiente", "evaluacion_por_moderar", "evaluacion_publicada",
    "evaluacion_rechazada", "respuesta_publicada", "revision_solicitada",
    "permanencia_bajo_minimo", "suscripcion_en_gracia", "suscripcion_suspendida",
    "cambio_propuesto", "cambio_aprobado", "cambio_rechazado", "evaluar_experiencia",
}


def notificar(tipo, titulo, mensaje, destinatario_id=None, destinatario_rol=None,
              enlace="", datos=None):
    """Crea una notificación para un usuario o para todos los de un rol ("ADMIN")."""
    if tipo not in TIPOS:
        raise ValueError(f"Tipo de notificación desconocido: {tipo}")
    if destinatario_id is None and destinatario_rol is None:
        raise ValueError("Se necesita destinatario_id o destinatario_rol.")
    documento = {
        "destinatario_id": destinatario_id,
        "destinatario_rol": destinatario_rol,
        "tipo": tipo,
        "titulo": titulo,
        "mensaje": mensaje,
        "enlace": enlace,
        "datos": dict(datos or {}),
        "leida": False,
        "creado_en": timezone.now(),
    }
    try:
        return get_db().notificaciones.insert_one(documento).inserted_id
    except Exception:  # noqa: BLE001
        logger.exception("No se pudo crear la notificación %s", tipo)
        return None
