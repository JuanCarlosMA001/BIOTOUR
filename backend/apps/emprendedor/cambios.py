"""Propuestas de cambio que BioTour aprueba (sección 8.1, decisión D-01).

El panel de administrador (otro equipo) lee esta colección y aplica los cambios.
"""
import uuid
from pathlib import Path

from django.conf import settings
from django.utils import timezone
from PIL import Image, UnidentifiedImageError

from apps.comun.actividad import registrar
from apps.comun.cifrado import cifrar
from apps.comun.mongo import get_db
from apps.comun.notificaciones import notificar

CAMPOS_INFO = {"nombre", "descripcion", "categoria", "comuna", "sector", "direccion_exacta",
               "latitud", "longitud", "indicaciones_acceso", "accesible",
               "accesibilidad_detalle", "actividades"}
CAMPOS_BANCO = {"banco", "tipo_cuenta", "numero_cuenta", "titular", "rut_titular"}
FORMATOS = {"JPEG": ".jpg", "PNG": ".png", "WEBP": ".webp"}
MAX_BYTES = 5 * 1024 * 1024


class ErrorCambio(Exception):
    def __init__(self, errores):
        super().__init__(str(errores))
        self.errores = errores


def _datos_actuales(emp, campos):
    actuales = {}
    for c in campos:
        if c == "actividades":
            actuales[c] = list(emp.actividades.values_list("id", flat=True))
        else:
            valor = getattr(emp, c)
            actuales[c] = str(valor) if valor is not None and not isinstance(
                valor, (bool, int, str)) else valor
    return actuales


def _insertar(doc, usuario, emp):
    db = get_db()
    # Una propuesta pendiente por tipo: la nueva reemplaza a la anterior (sección 8.1).
    if doc["tipo"] in ("informacion_publica", "datos_bancarios"):
        db.solicitudes_cambio.delete_many({"emprendimiento_id": emp.id, "tipo": doc["tipo"],
                                           "estado": "pendiente"})
    doc.update({"emprendimiento_id": emp.id, "emprendedor_id": usuario.id, "estado": "pendiente",
                "comentario_admin": None, "creado_en": timezone.now(), "revisado_en": None,
                "revisado_por": None})
    doc_id = db.solicitudes_cambio.insert_one(doc).inserted_id
    registrar(usuario, f"cambio.propuesto.{doc['tipo']}", "emprendimiento", emp.id)
    notificar("cambio_propuesto", "Nueva propuesta de cambio",
              f"{emp.nombre} propone un cambio ({doc['tipo'].replace('_', ' ')}).",
              destinatario_rol="ADMIN", enlace="/administracion/cambios",
              datos={"solicitud_id": str(doc_id)})
    return str(doc_id)


def proponer(usuario, emp, tipo, datos_nuevos, comentario=""):
    if tipo == "informacion_publica":
        permitidos = CAMPOS_INFO
    elif tipo == "datos_bancarios":
        permitidos = CAMPOS_BANCO
    else:
        raise ErrorCambio({"tipo": ["Tipo de cambio no válido."]})
    datos = {k: v for k, v in (datos_nuevos or {}).items() if k in permitidos}
    if not datos:
        raise ErrorCambio({"datos_nuevos": ["No hay cambios que proponer."]})
    if tipo == "datos_bancarios":
        actuales = None  # nunca se copian datos bancarios en claro
        datos = {k: cifrar(str(v)) for k, v in datos.items()}
    else:
        actuales = _datos_actuales(emp, datos.keys())
    return _insertar({"tipo": tipo, "modalidad_id": None, "datos_actuales": actuales,
                      "datos_nuevos": datos, "comentario_emprendedor": comentario or ""},
                     usuario, emp)


def proponer_foto(usuario, emp, archivo, texto_alternativo, modalidad_id=None):
    if archivo is None:
        raise ErrorCambio({"imagen": ["Adjunta una imagen."]})
    if archivo.size > MAX_BYTES:
        raise ErrorCambio({"imagen": ["La imagen supera los 5 MB."]})
    try:
        img = Image.open(archivo)
        img.verify()  # comprueba el tipo REAL del archivo (CP-13)
        formato = img.format
    except (UnidentifiedImageError, OSError):
        raise ErrorCambio({"imagen": ["El archivo no es una imagen válida."]})
    if formato not in FORMATOS:
        raise ErrorCambio({"imagen": ["Formato permitido: JPG, PNG o WebP."]})
    if modalidad_id and not emp.modalidades.filter(pk=modalidad_id).exists():
        raise ErrorCambio({"modalidad_id": ["La modalidad no pertenece a tu emprendimiento."]})
    relativa = f"pendientes/{uuid.uuid4().hex}{FORMATOS[formato]}"
    destino = Path(settings.MEDIA_ROOT) / relativa
    destino.parent.mkdir(parents=True, exist_ok=True)
    archivo.seek(0)
    with open(destino, "wb") as salida:
        for trozo in archivo.chunks():
            salida.write(trozo)
    return _insertar({"tipo": "fotografia", "modalidad_id": int(modalidad_id) if modalidad_id
                      else None, "datos_actuales": None,
                      "datos_nuevos": {"archivo": relativa,
                                       "texto_alternativo": texto_alternativo or emp.nombre},
                      "comentario_emprendedor": ""}, usuario, emp)


def proponer_eliminar_foto(usuario, emp, foto_id):
    if not emp.fotos.filter(pk=foto_id).exists():
        raise ErrorCambio({"foto_id": ["La foto no pertenece a tu emprendimiento."]})
    return _insertar({"tipo": "eliminar_fotografia", "modalidad_id": None,
                      "datos_actuales": {"foto_id": foto_id}, "datos_nuevos": {"foto_id": foto_id},
                      "comentario_emprendedor": ""}, usuario, emp)


def listar(usuario):
    docs = get_db().solicitudes_cambio.find({"emprendedor_id": usuario.id}).sort("creado_en", -1)
    resultado = []
    for d in docs.limit(100):
        nuevos = d.get("datos_nuevos") or {}
        if d["tipo"] == "datos_bancarios":
            nuevos = {k: "••••" for k in nuevos}  # nunca se devuelven al navegador
        resultado.append({
            "id": str(d["_id"]), "emprendimiento_id": d.get("emprendimiento_id"),
            "tipo": d["tipo"], "estado": d["estado"], "datos_nuevos": nuevos,
            "datos_actuales": d.get("datos_actuales"),
            "comentario_admin": d.get("comentario_admin"), "creado_en": d["creado_en"],
            "revisado_en": d.get("revisado_en"),
        })
    return resultado


def pendientes(usuario):
    return get_db().solicitudes_cambio.count_documents({"emprendedor_id": usuario.id,
                                                        "estado": "pendiente"})
