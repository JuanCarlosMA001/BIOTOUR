"""Los comandos de la Fase 1 cargan datos coherentes y crean las colecciones de MongoDB."""
import pytest
from django.core.management import call_command

from apps.catalogo.models import Emprendimiento
from apps.comun.mongo import get_db
from apps.reservas.models import Reserva


@pytest.mark.django_db
def test_cargar_datos_demo(settings, tmp_path):
    settings.DEMO_PASSWORD = "Clave.Demo.123"
    settings.MEDIA_ROOT = tmp_path
    call_command("cargar_datos_demo")
    assert Emprendimiento.objects.filter(estado="PUBLICADO").count() == 3
    camping = Emprendimiento.objects.get(nombre="Camping Ribera del Biobío")
    assert camping.estado_permanencia == "NUEVO" and camping.precio_desde == 12000
    estados = set(Reserva.objects.values_list("estado", flat=True))
    assert estados == {"PENDIENTE", "ACEPTADA", "RECHAZADA", "CANCELADA_VIAJERO",
                       "CANCELADA_PRESTADOR"}
    call_command("cargar_datos_demo", "--borrar")  # se puede recargar
    assert Emprendimiento.objects.count() == 3


def test_crear_indices_mongo():
    call_command("crear_indices_mongo")
    db = get_db()
    assert {"solicitudes_cambio", "registro_actividad", "notificaciones"} <= set(
        db.list_collection_names())
    from apps.comun.notificaciones import notificar
    assert notificar("nueva_solicitud", "Nueva solicitud", "Tienes una solicitud",
                     destinatario_id=1, enlace="/emprendedor/solicitudes") is not None
