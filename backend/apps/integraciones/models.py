"""Integraciones con Google Calendar (sección 7.14)."""
import secrets

from django.conf import settings
from django.db import models

from apps.catalogo.models import Disponibilidad, Emprendimiento
from apps.comun.cifrado import CampoCifrado
from apps.reservas.models import Reserva


def nuevo_token():
    return secrets.token_urlsafe(32)


class CalendarioIcs(models.Model):
    """Enlace secreto que Google Calendar lee: /api/v1/calendario/{token}.ics (DEBE)."""

    emprendimiento = models.OneToOneField(Emprendimiento, on_delete=models.CASCADE,
                                          related_name="calendario_ics")
    token = models.CharField(max_length=64, unique=True, default=nuevo_token)
    creado_en = models.DateTimeField(auto_now_add=True)
    regenerado_en = models.DateTimeField(null=True, blank=True)

    class Meta:
        db_table = "calendario_ics"

    def __str__(self):
        return f"ICS {self.emprendimiento}"


class ConexionGoogle(models.Model):
    """[PODRÍA] Conexión OAuth con la API de Google Calendar."""

    usuario = models.OneToOneField(settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
                                   related_name="conexion_google")
    refresh_token = CampoCifrado()
    calendario_destino_id = models.CharField(max_length=255, blank=True)
    calendario_origen_id = models.CharField(max_length=255, blank=True)
    importar_ocupados = models.BooleanField(default=False)
    conectado_en = models.DateTimeField(auto_now_add=True)
    ultima_sincronizacion = models.DateTimeField(null=True, blank=True)
    estado = models.CharField(max_length=20, default="CONECTADA")

    class Meta:
        db_table = "conexion_google"


class EventoGoogle(models.Model):
    """[PODRÍA] Relación entre una reserva/bloqueo y el evento creado en Google."""

    reserva = models.ForeignKey(Reserva, on_delete=models.CASCADE, null=True, blank=True,
                                related_name="eventos_google")
    disponibilidad = models.ForeignKey(Disponibilidad, on_delete=models.CASCADE, null=True,
                                       blank=True, related_name="eventos_google")
    google_event_id = models.CharField(max_length=255, unique=True)
    creado_en = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "evento_google"
