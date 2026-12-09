from django.contrib import admin
from django.contrib.auth.admin import UserAdmin

from .models import PerfilEmprendedor, Usuario


@admin.register(Usuario)
class UsuarioAdmin(UserAdmin):
    ordering = ("email",)
    list_display = ("email", "nombre", "rol", "bloqueado", "is_active", "creado_en")
    list_filter = ("rol", "bloqueado", "is_active")
    search_fields = ("email", "nombre")
    readonly_fields = ("creado_en", "last_login", "ultimo_acceso")
    fieldsets = (
        (None, {"fields": ("email", "password")}),
        ("Datos", {"fields": ("nombre", "telefono", "rol")}),
        ("Bloqueo", {"fields": ("bloqueado", "motivo_bloqueo", "bloqueado_en",
                                "debe_cambiar_password")}),
        ("Términos", {"fields": ("declara_mayor_edad", "terminos_version",
                                 "terminos_aceptados_en", "privacidad_aceptada_en")}),
        ("Permisos", {"fields": ("is_active", "is_staff", "is_superuser", "groups",
                                 "user_permissions")}),
        ("Fechas", {"fields": ("creado_en", "last_login", "ultimo_acceso", "eliminado_en")}),
    )
    add_fieldsets = (
        (None, {"classes": ("wide",),
                "fields": ("email", "nombre", "rol", "password1", "password2")}),
    )


@admin.register(PerfilEmprendedor)
class PerfilEmprendedorAdmin(admin.ModelAdmin):
    list_display = ("razon_social", "usuario", "telefono_contacto",
                    "compromiso_calidad_aceptado_en")
    search_fields = ("razon_social", "usuario__email")
