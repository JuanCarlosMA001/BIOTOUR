from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import include, path
from drf_spectacular.views import SpectacularAPIView, SpectacularSwaggerView

urlpatterns = [
    path("admin/", admin.site.urls),
    path("api/schema/", SpectacularAPIView.as_view(), name="schema"),
    path("api/docs/", SpectacularSwaggerView.as_view(url_name="schema"), name="docs"),
    path("api/v1/", include("apps.comun.urls")),
    path("api/v1/", include("apps.usuarios.urls")),
    path("api/v1/", include("apps.catalogo.urls")),
    path("api/v1/", include("apps.reservas.urls")),
    path("api/v1/", include("apps.emprendedor.urls")),
    path("api/v1/", include("apps.integraciones.urls")),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
