"""Planes y solicitud de cambio de plan del emprendedor (secciones 1.2, 7.12, 7.13).

BioTour no cobra en línea (D-15): el emprendedor SOLICITA el cambio y el administrador lo
aplica al registrar el pago. La solicitud viaja por la colección `solicitudes_cambio`
(tipo "cambio_plan"), la misma que el panel admin ya revisa.
"""
from django.conf import settings
from django.utils import timezone

from apps.comun.actividad import registrar
from apps.comun.mongo import get_db
from apps.comun.notificaciones import notificar
from apps.suscripciones.models import Plan, Suscripcion

from .cambios import ErrorCambio


def beneficios(plan):
    """"Título: detalle" por línea → [{"titulo", "detalle"}]."""
    lista = []
    for linea in (plan.beneficios or "").splitlines():
        if not linea.strip():
            continue
        titulo, _, detalle = linea.partition(":")
        detalle = detalle.strip()
        lista.append({"titulo": titulo.strip(), "detalle": detalle[:1].upper() + detalle[1:]})
    return lista


def plan_json(plan, actual_id=None):
    return {"id": plan.id, "numero": plan.orden, "nombre": plan.nombre,
            "descripcion": plan.descripcion, "beneficios": beneficios(plan),
            "precio_mensual": plan.precio_mensual, "a_convenir": plan.precio_mensual is None,
            "es_actual": plan.id == actual_id}


def suscripcion_de(usuario):
    return (Suscripcion.objects.filter(emprendedor=usuario).exclude(estado="CANCELADA")
            .select_related("plan").first())


def _pendiente(usuario):
    return get_db().solicitudes_cambio.find_one(
        {"emprendedor_id": usuario.id, "tipo": "cambio_plan", "estado": "pendiente"})


def solicitud_pendiente(usuario):
    try:
        doc = _pendiente(usuario)
    except Exception:  # noqa: BLE001 – si MongoDB cae, la página igual carga
        return None
    if not doc:
        return None
    return {"id": str(doc["_id"]), "plan_id": doc["datos_nuevos"]["plan_id"],
            "plan": doc["datos_nuevos"]["plan"], "creado_en": doc["creado_en"],
            "comentario": doc.get("comentario_emprendedor") or ""}


def listar(usuario):
    s = suscripcion_de(usuario)
    return {
        "planes": [plan_json(p, s.plan_id if s else None)
                   for p in Plan.objects.filter(activo=True).order_by("orden")],
        "solicitud_pendiente": solicitud_pendiente(usuario),
        "whatsapp": settings.BIOTOUR_WHATSAPP or None,
    }


def solicitar_cambio(usuario, plan_id, comentario=""):
    try:
        plan = Plan.objects.get(pk=plan_id, activo=True)
    except (Plan.DoesNotExist, ValueError, TypeError):
        raise ErrorCambio({"plan_id": ["Elige un plan disponible."]})
    s = suscripcion_de(usuario)
    if s and s.plan_id == plan.id:
        raise ErrorCambio({"plan_id": ["Ya tienes este plan."]})
    emp = usuario.emprendimientos.order_by("id").first()
    db = get_db()
    # Una sola solicitud de plan pendiente: la nueva reemplaza a la anterior.
    db.solicitudes_cambio.delete_many({"emprendedor_id": usuario.id, "tipo": "cambio_plan",
                                       "estado": "pendiente"})
    doc = {
        "emprendimiento_id": emp.id if emp else None, "emprendedor_id": usuario.id,
        "modalidad_id": None, "tipo": "cambio_plan",
        "datos_actuales": ({"plan_id": s.plan_id, "plan": s.plan.nombre,
                            "precio_acordado": s.precio_acordado} if s else None),
        "datos_nuevos": {"plan_id": plan.id, "plan": plan.nombre,
                         "precio_mensual": plan.precio_mensual},
        "comentario_emprendedor": (comentario or "").strip()[:1000],
        "estado": "pendiente", "comentario_admin": None, "creado_en": timezone.now(),
        "revisado_en": None, "revisado_por": None,
    }
    doc_id = db.solicitudes_cambio.insert_one(doc).inserted_id
    registrar(usuario, "suscripcion.cambio_plan_solicitado", "plan", plan.id)
    actual = s.plan.nombre if s else "sin plan"
    notificar("cambio_propuesto", "Solicitud de cambio de plan",
              f"{usuario.nombre} pide pasar de «{actual}» a «{plan.nombre}»"
              + (" (precio a convenir: contactar)." if plan.precio_mensual is None else "."),
              destinatario_rol="ADMIN", enlace="/administracion/suscripciones",
              datos={"solicitud_id": str(doc_id)})
    return solicitud_pendiente(usuario)


def cancelar_solicitud(usuario):
    borradas = get_db().solicitudes_cambio.delete_many(
        {"emprendedor_id": usuario.id, "tipo": "cambio_plan", "estado": "pendiente"}).deleted_count
    if borradas:
        registrar(usuario, "suscripcion.cambio_plan_cancelado", "suscripcion", None)
    return borradas
