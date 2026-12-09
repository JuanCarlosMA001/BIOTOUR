"""Usuario personalizado de BioTour (sección 7.1). El correo es el login.

Se crea en la Fase 0 porque Django exige definir AUTH_USER_MODEL antes de la
primera migración. La tabla es compartida con el otro grupo (sección 14.1).
"""
from django.contrib.auth.models import AbstractBaseUser, BaseUserManager, PermissionsMixin
from django.db import models
from django.utils import timezone


class UsuarioManager(BaseUserManager):
    use_in_migrations = True

    def _crear(self, email, password, **extra):
        if not email:
            raise ValueError("El correo es obligatorio.")
        email = self.normalize_email(email).lower()
        usuario = self.model(email=email, **extra)
        usuario.set_password(password)
        usuario.save(using=self._db)
        return usuario

    def create_user(self, email, password=None, **extra):
        extra.setdefault("is_staff", False)
        extra.setdefault("is_superuser", False)
        return self._crear(email, password, **extra)

    def create_superuser(self, email, password=None, **extra):
        extra.setdefault("is_staff", True)
        extra.setdefault("is_superuser", True)
        extra.setdefault("rol", Usuario.Rol.ADMIN)
        extra.setdefault("nombre", "Administrador")
        return self._crear(email, password, **extra)


class Usuario(AbstractBaseUser, PermissionsMixin):
    class Rol(models.TextChoices):
        VIAJERO = "VIAJERO", "Viajero"
        EMPRENDEDOR = "EMPRENDEDOR", "Emprendedor"
        ADMIN = "ADMIN", "Administrador"

    email = models.EmailField("correo", unique=True)
    nombre = models.CharField(max_length=150)
    telefono = models.CharField(max_length=20, blank=True)
    rol = models.CharField(max_length=12, choices=Rol.choices, default=Rol.VIAJERO, db_index=True)

    bloqueado = models.BooleanField(default=False)
    motivo_bloqueo = models.TextField(blank=True)
    bloqueado_en = models.DateTimeField(null=True, blank=True)
    debe_cambiar_password = models.BooleanField(default=False)

    declara_mayor_edad = models.BooleanField(default=False)
    terminos_version = models.CharField(max_length=10, blank=True)
    terminos_aceptados_en = models.DateTimeField(null=True, blank=True)
    privacidad_aceptada_en = models.DateTimeField(null=True, blank=True)

    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    creado_en = models.DateTimeField(default=timezone.now)
    ultimo_acceso = models.DateTimeField(null=True, blank=True)
    eliminado_en = models.DateTimeField(null=True, blank=True)

    objects = UsuarioManager()

    USERNAME_FIELD = "email"
    EMAIL_FIELD = "email"
    REQUIRED_FIELDS = ["nombre"]

    class Meta:
        db_table = "usuario"
        verbose_name = "usuario"
        verbose_name_plural = "usuarios"

    def save(self, *args, **kwargs):
        self.email = (self.email or "").strip().lower()
        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.nombre} <{self.email}>"
