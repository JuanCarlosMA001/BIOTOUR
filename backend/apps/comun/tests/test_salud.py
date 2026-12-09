from unittest import mock

import pytest
from django.urls import reverse
from rest_framework.test import APIClient


@pytest.mark.django_db
def test_salud_responde_ok_con_ambas_bases():
    respuesta = APIClient().get(reverse("salud"))
    assert respuesta.status_code == 200
    datos = respuesta.json()
    assert datos["ok"] is True
    assert datos["mysql"]["ok"] is True
    assert datos["mongodb"]["ok"] is True


@pytest.mark.django_db
def test_salud_responde_503_si_mongo_falla():
    with mock.patch("apps.comun.views.get_db", side_effect=RuntimeError("sin conexión")):
        respuesta = APIClient().get(reverse("salud"))
    assert respuesta.status_code == 503
    assert respuesta.json()["mongodb"] == {"ok": False, "error": "RuntimeError"}


@pytest.mark.django_db
def test_documentacion_api_disponible():
    assert APIClient().get("/api/docs/").status_code == 200
    assert APIClient().get("/api/schema/").status_code == 200
