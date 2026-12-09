import pytest
from django.conf import settings


@pytest.fixture(scope="session", autouse=True)
def limpiar_mongo_de_pruebas():
    """Borra la base de MongoDB de pruebas al terminar."""
    yield
    from apps.comun.mongo import get_cliente

    try:
        get_cliente().drop_database(settings.MONGO_DB_NAME)
    except Exception:  # noqa: BLE001 – si Mongo no está, no hay nada que limpiar
        pass


@pytest.fixture(autouse=True)
def limpiar_cache():
    """El throttling (5/min) guarda contadores en caché: se limpian entre pruebas."""
    from django.core.cache import cache

    cache.clear()
    yield
    cache.clear()
