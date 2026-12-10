-- BioTour – base completa (31 tablas + datos demo) para importar sin Django.
-- Uso:  mysql -u <usuario> -p -e 'CREATE DATABASE biotour CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci'
--       mysql -u <usuario> -p biotour < biotour_completa_con_demo.sql
-- Cuentas demo: contraseña BioTour.Demo2026 (solo desarrollo). Generado: 2026-12-10.

/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;
DROP TABLE IF EXISTS `actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `actividad` WRITE;
/*!40000 ALTER TABLE `actividad` DISABLE KEYS */;
INSERT INTO `actividad` VALUES
(1,'Trekking',1),
(2,'Pesca',1),
(3,'Kayak',1),
(4,'Avistamiento de aves',1),
(5,'Termas',1),
(6,'Cabalgata',1),
(7,'Canopy',1),
(8,'Fogata',1),
(9,'Gastronomía local',1),
(10,'Río y playa',1);
/*!40000 ALTER TABLE `actividad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `adicional_modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `adicional_modalidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `servicioadicional_id` bigint(20) NOT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `adicional_modalidad_servicioadicional_id_mod_50337315_uniq` (`servicioadicional_id`,`modalidad_id`),
  KEY `adicional_modalidad_modalidad_id_f13178e0_fk_modalidad_id` (`modalidad_id`),
  CONSTRAINT `adicional_modalidad_modalidad_id_f13178e0_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `adicional_modalidad_servicioadicional_id_2ce07f2b_fk_servicio_` FOREIGN KEY (`servicioadicional_id`) REFERENCES `servicio_adicional` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `adicional_modalidad` WRITE;
/*!40000 ALTER TABLE `adicional_modalidad` DISABLE KEYS */;
INSERT INTO `adicional_modalidad` VALUES
(81,25,81),
(82,25,82),
(83,25,83),
(84,25,84),
(85,26,81),
(86,26,82),
(87,26,83),
(88,26,84),
(89,27,86),
(90,27,87);
/*!40000 ALTER TABLE `adicional_modalidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add content type',4,'add_contenttype'),
(14,'Can change content type',4,'change_contenttype'),
(15,'Can delete content type',4,'delete_contenttype'),
(16,'Can view content type',4,'view_contenttype'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add Blacklisted Token',6,'add_blacklistedtoken'),
(22,'Can change Blacklisted Token',6,'change_blacklistedtoken'),
(23,'Can delete Blacklisted Token',6,'delete_blacklistedtoken'),
(24,'Can view Blacklisted Token',6,'view_blacklistedtoken'),
(25,'Can add Outstanding Token',7,'add_outstandingtoken'),
(26,'Can change Outstanding Token',7,'change_outstandingtoken'),
(27,'Can delete Outstanding Token',7,'delete_outstandingtoken'),
(28,'Can view Outstanding Token',7,'view_outstandingtoken'),
(29,'Can add usuario',8,'add_usuario'),
(30,'Can change usuario',8,'change_usuario'),
(31,'Can delete usuario',8,'delete_usuario'),
(32,'Can view usuario',8,'view_usuario'),
(33,'Can add perfil de emprendedor',9,'add_perfilemprendedor'),
(34,'Can change perfil de emprendedor',9,'change_perfilemprendedor'),
(35,'Can delete perfil de emprendedor',9,'delete_perfilemprendedor'),
(36,'Can view perfil de emprendedor',9,'view_perfilemprendedor'),
(37,'Can add actividad',10,'add_actividad'),
(38,'Can change actividad',10,'change_actividad'),
(39,'Can delete actividad',10,'delete_actividad'),
(40,'Can view actividad',10,'view_actividad'),
(41,'Can add disponibilidad',11,'add_disponibilidad'),
(42,'Can change disponibilidad',11,'change_disponibilidad'),
(43,'Can delete disponibilidad',11,'delete_disponibilidad'),
(44,'Can view disponibilidad',11,'view_disponibilidad'),
(45,'Can add emprendimiento',12,'add_emprendimiento'),
(46,'Can change emprendimiento',12,'change_emprendimiento'),
(47,'Can delete emprendimiento',12,'delete_emprendimiento'),
(48,'Can view emprendimiento',12,'view_emprendimiento'),
(49,'Can add foto',13,'add_foto'),
(50,'Can change foto',13,'change_foto'),
(51,'Can delete foto',13,'delete_foto'),
(52,'Can view foto',13,'view_foto'),
(53,'Can add modalidad',14,'add_modalidad'),
(54,'Can change modalidad',14,'change_modalidad'),
(55,'Can delete modalidad',14,'delete_modalidad'),
(56,'Can view modalidad',14,'view_modalidad'),
(57,'Can add servicio adicional',15,'add_servicioadicional'),
(58,'Can change servicio adicional',15,'change_servicioadicional'),
(59,'Can delete servicio adicional',15,'delete_servicioadicional'),
(60,'Can view servicio adicional',15,'view_servicioadicional'),
(61,'Can add reserva',16,'add_reserva'),
(62,'Can change reserva',16,'change_reserva'),
(63,'Can delete reserva',16,'delete_reserva'),
(64,'Can view reserva',16,'view_reserva'),
(65,'Can add reserva adicional',17,'add_reservaadicional'),
(66,'Can change reserva adicional',17,'change_reservaadicional'),
(67,'Can delete reserva adicional',17,'delete_reservaadicional'),
(68,'Can view reserva adicional',17,'view_reservaadicional'),
(69,'Can add evaluación',18,'add_evaluacion'),
(70,'Can change evaluación',18,'change_evaluacion'),
(71,'Can delete evaluación',18,'delete_evaluacion'),
(72,'Can view evaluación',18,'view_evaluacion'),
(73,'Can add plan',19,'add_plan'),
(74,'Can change plan',19,'change_plan'),
(75,'Can delete plan',19,'delete_plan'),
(76,'Can view plan',19,'view_plan'),
(77,'Can add suscripción',20,'add_suscripcion'),
(78,'Can change suscripción',20,'change_suscripcion'),
(79,'Can delete suscripción',20,'delete_suscripcion'),
(80,'Can view suscripción',20,'view_suscripcion'),
(81,'Can add pago suscripcion',21,'add_pagosuscripcion'),
(82,'Can change pago suscripcion',21,'change_pagosuscripcion'),
(83,'Can delete pago suscripcion',21,'delete_pagosuscripcion'),
(84,'Can view pago suscripcion',21,'view_pagosuscripcion'),
(85,'Can add calendario ics',22,'add_calendarioics'),
(86,'Can change calendario ics',22,'change_calendarioics'),
(87,'Can delete calendario ics',22,'delete_calendarioics'),
(88,'Can view calendario ics',22,'view_calendarioics'),
(89,'Can add conexion google',23,'add_conexiongoogle'),
(90,'Can change conexion google',23,'change_conexiongoogle'),
(91,'Can delete conexion google',23,'delete_conexiongoogle'),
(92,'Can view conexion google',23,'view_conexiongoogle'),
(93,'Can add evento google',24,'add_eventogoogle'),
(94,'Can change evento google',24,'change_eventogoogle'),
(95,'Can delete evento google',24,'delete_eventogoogle'),
(96,'Can view evento google',24,'view_eventogoogle'),
(97,'Can add notificacion',25,'add_notificacion'),
(98,'Can change notificacion',25,'change_notificacion'),
(99,'Can delete notificacion',25,'delete_notificacion'),
(100,'Can view notificacion',25,'view_notificacion'),
(101,'Can add registro actividad',26,'add_registroactividad'),
(102,'Can change registro actividad',26,'change_registroactividad'),
(103,'Can delete registro actividad',26,'delete_registroactividad'),
(104,'Can view registro actividad',26,'view_registroactividad'),
(105,'Can add solicitud cambio',27,'add_solicitudcambio'),
(106,'Can change solicitud cambio',27,'change_solicitudcambio'),
(107,'Can delete solicitud cambio',27,'delete_solicitudcambio'),
(108,'Can view solicitud cambio',27,'view_solicitudcambio');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `calendario_ics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendario_ics` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` varchar(64) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `regenerado_en` datetime(6) DEFAULT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  UNIQUE KEY `emprendimiento_id` (`emprendimiento_id`),
  CONSTRAINT `calendario_ics_emprendimiento_id_8482fd9f_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `calendario_ics` WRITE;
/*!40000 ALTER TABLE `calendario_ics` DISABLE KEYS */;
INSERT INTO `calendario_ics` VALUES
(25,'MKRYKewUyHSjdS71Cd_BaUOfxkvfXItm6504nSZPZdA','2026-12-10 22:47:23.822024',NULL,25),
(26,'CdmX_2sYBmczxkQRWL1fSKOTpxY0zhRWxmnADeGGqro','2026-12-10 22:47:23.823463',NULL,26),
(27,'T_RqMHqYOxVkYsvUrPt5C-uV2ER0YCMoyWCX7rfT7rg','2026-12-10 22:47:23.824671',NULL,27);
/*!40000 ALTER TABLE `calendario_ics` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `disponibilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `disponibilidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `estado` varchar(10) NOT NULL,
  `origen` varchar(8) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `reserva_id` bigint(20) DEFAULT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `disp_modalidad_fecha_uniq` (`modalidad_id`,`fecha`),
  KEY `disponibilidad_reserva_id_4bf7e503_fk_reserva_id` (`reserva_id`),
  CONSTRAINT `disponibilidad_modalidad_id_a40039c2_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `disponibilidad_reserva_id_4bf7e503_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `disponibilidad` WRITE;
/*!40000 ALTER TABLE `disponibilidad` DISABLE KEYS */;
INSERT INTO `disponibilidad` VALUES
(104,'2027-01-09','RESERVADA','RESERVA','2026-12-10 22:47:23.830283',116,81),
(105,'2027-01-10','RESERVADA','RESERVA','2026-12-10 22:47:23.830479',116,81),
(106,'2026-12-20','RESERVADA','RESERVA','2026-12-10 22:47:23.831415',117,86),
(107,'2026-11-20','RESERVADA','RESERVA','2026-12-10 22:47:23.833705',121,82),
(108,'2026-11-21','RESERVADA','RESERVA','2026-12-10 22:47:23.833839',121,82),
(109,'2026-10-31','RESERVADA','RESERVA','2026-12-10 22:47:23.834559',122,81),
(110,'2026-10-11','RESERVADA','RESERVA','2026-12-10 22:47:23.835216',123,81),
(111,'2026-10-12','RESERVADA','RESERVA','2026-12-10 22:47:23.835328',123,81),
(112,'2026-12-02','RESERVADA','RESERVA','2026-12-10 22:47:23.836290',124,82),
(113,'2026-11-25','RESERVADA','RESERVA','2026-12-10 22:47:23.837221',125,86),
(114,'2026-11-15','RESERVADA','RESERVA','2026-12-10 22:47:23.838056',126,85),
(115,'2026-12-07','RESERVADA','RESERVA','2026-12-10 22:47:23.838950',127,82);
/*!40000 ALTER TABLE `disponibilidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_usuario_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(18,'calificaciones','evaluacion'),
(10,'catalogo','actividad'),
(11,'catalogo','disponibilidad'),
(12,'catalogo','emprendimiento'),
(13,'catalogo','foto'),
(14,'catalogo','modalidad'),
(15,'catalogo','servicioadicional'),
(25,'comun','notificacion'),
(26,'comun','registroactividad'),
(4,'contenttypes','contenttype'),
(27,'emprendedor','solicitudcambio'),
(22,'integraciones','calendarioics'),
(23,'integraciones','conexiongoogle'),
(24,'integraciones','eventogoogle'),
(16,'reservas','reserva'),
(17,'reservas','reservaadicional'),
(5,'sessions','session'),
(21,'suscripciones','pagosuscripcion'),
(19,'suscripciones','plan'),
(20,'suscripciones','suscripcion'),
(6,'token_blacklist','blacklistedtoken'),
(7,'token_blacklist','outstandingtoken'),
(9,'usuarios','perfilemprendedor'),
(8,'usuarios','usuario');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-12-09 02:24:06.608623'),
(2,'contenttypes','0002_remove_content_type_name','2026-12-09 02:24:06.700906'),
(3,'auth','0001_initial','2026-12-09 02:24:06.971742'),
(4,'auth','0002_alter_permission_name_max_length','2026-12-09 02:24:07.021915'),
(5,'auth','0003_alter_user_email_max_length','2026-12-09 02:24:07.027764'),
(6,'auth','0004_alter_user_username_opts','2026-12-09 02:24:07.033579'),
(7,'auth','0005_alter_user_last_login_null','2026-12-09 02:24:07.037560'),
(8,'auth','0006_require_contenttypes_0002','2026-12-09 02:24:07.038401'),
(9,'auth','0007_alter_validators_add_error_messages','2026-12-09 02:24:07.042661'),
(10,'auth','0008_alter_user_username_max_length','2026-12-09 02:24:07.048023'),
(11,'auth','0009_alter_user_last_name_max_length','2026-12-09 02:24:07.051762'),
(12,'auth','0010_alter_group_name_max_length','2026-12-09 02:24:07.094646'),
(13,'auth','0011_update_proxy_permissions','2026-12-09 02:24:07.099836'),
(14,'auth','0012_alter_user_first_name_max_length','2026-12-09 02:24:07.104289'),
(15,'usuarios','0001_initial','2026-12-09 02:24:07.465888'),
(16,'admin','0001_initial','2026-12-09 02:24:07.598707'),
(17,'admin','0002_logentry_remove_auto_add','2026-12-09 02:24:07.604712'),
(18,'admin','0003_logentry_add_action_flag_choices','2026-12-09 02:24:07.610882'),
(19,'catalogo','0001_initial','2026-12-09 02:24:07.995645'),
(20,'reservas','0001_initial','2026-12-09 02:24:08.886414'),
(21,'calificaciones','0001_initial','2026-12-09 02:24:08.906693'),
(22,'calificaciones','0002_initial','2026-12-09 02:24:09.354603'),
(23,'catalogo','0002_initial','2026-12-09 02:24:10.525556'),
(24,'integraciones','0001_initial','2026-12-09 02:24:10.925400'),
(25,'sessions','0001_initial','2026-12-09 02:24:11.022386'),
(26,'suscripciones','0001_initial','2026-12-09 02:24:11.423612'),
(27,'token_blacklist','0001_initial','2026-12-09 02:24:11.706940'),
(28,'token_blacklist','0002_outstandingtoken_jti_hex','2026-12-09 02:24:11.809227'),
(29,'token_blacklist','0003_auto_20171017_2007','2026-12-09 02:24:11.824996'),
(30,'token_blacklist','0004_auto_20171017_2013','2026-12-09 02:24:11.915715'),
(31,'token_blacklist','0005_remove_outstandingtoken_jti','2026-12-09 02:24:11.965972'),
(32,'token_blacklist','0006_auto_20171017_2113','2026-12-09 02:24:12.034939'),
(33,'token_blacklist','0007_auto_20171017_2214','2026-12-09 02:24:12.461760'),
(34,'token_blacklist','0008_migrate_to_bigautofield','2026-12-09 02:24:12.764657'),
(35,'token_blacklist','0010_fix_migrate_to_bigautofield','2026-12-09 02:24:12.793335'),
(36,'token_blacklist','0011_linearizes_history','2026-12-09 02:24:12.794085'),
(37,'token_blacklist','0012_alter_outstandingtoken_user','2026-12-09 02:24:12.806391'),
(38,'token_blacklist','0013_alter_blacklistedtoken_options_and_more','2026-12-09 02:24:12.815690'),
(39,'usuarios','0002_perfilemprendedor','2026-12-09 02:24:12.892483'),
(40,'comun','0001_initial','2026-12-10 22:45:10.444661'),
(41,'emprendedor','0001_initial','2026-12-10 22:45:10.762775'),
(42,'integraciones','0002_quitar_api_google','2026-12-10 22:45:11.084431');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `emprendimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `descripcion` longtext NOT NULL,
  `tipo` varchar(12) NOT NULL,
  `categoria` varchar(20) NOT NULL,
  `comuna` varchar(25) NOT NULL,
  `sector` varchar(120) NOT NULL,
  `direccion_exacta` varchar(255) NOT NULL,
  `latitud` decimal(9,6) DEFAULT NULL,
  `longitud` decimal(9,6) DEFAULT NULL,
  `indicaciones_acceso` longtext NOT NULL,
  `hora_ingreso` time(6) NOT NULL,
  `hora_salida` time(6) NOT NULL,
  `incluye` longtext NOT NULL,
  `no_incluye` longtext NOT NULL,
  `restricciones` longtext NOT NULL,
  `requisitos_participacion` longtext NOT NULL,
  `condiciones_seguridad` longtext NOT NULL,
  `normas` longtext NOT NULL,
  `politica_cancelacion` varchar(10) NOT NULL,
  `accesible` tinyint(1) NOT NULL,
  `accesibilidad_detalle` longtext NOT NULL,
  `estado` varchar(24) NOT NULL,
  `calificacion_promedio` decimal(3,2) DEFAULT NULL,
  `cantidad_evaluaciones` int(10) unsigned NOT NULL CHECK (`cantidad_evaluaciones` >= 0),
  `estado_permanencia` varchar(18) NOT NULL,
  `en_seguimiento_hasta` date DEFAULT NULL,
  `precio_desde` int(10) unsigned DEFAULT NULL CHECK (`precio_desde` >= 0),
  `google_place_id` varchar(255) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendedor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `emprendimiento_categoria_20b4a764` (`categoria`),
  KEY `emprendimiento_comuna_28391265` (`comuna`),
  KEY `emprendimiento_estado_e99c432d` (`estado`),
  KEY `emprendimiento_precio_desde_dcb6ec6d` (`precio_desde`),
  KEY `emprendimiento_emprendedor_id_4a1c158a_fk_usuario_id` (`emprendedor_id`),
  KEY `emp_estado_comuna_idx` (`estado`,`comuna`),
  KEY `emp_estado_categoria_idx` (`estado`,`categoria`),
  KEY `emp_estado_calif_idx` (`estado`,`calificacion_promedio`),
  CONSTRAINT `emprendimiento_emprendedor_id_4a1c158a_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `emprendimiento` WRITE;
/*!40000 ALTER TABLE `emprendimiento` DISABLE KEYS */;
INSERT INTO `emprendimiento` VALUES
(25,'Cabañas Bosque Nativo','Complejo de cabañas rodeado de bosque nativo, a pasos del río.','ALOJAMIENTO','CABANAS','SANTA_JUANA','Sector Tanahuillín','Camino a Tanahuillín km 4,5',-37.170000,-72.940000,'Desde la plaza de Santa Juana, 4,5 km por camino de ripio.','15:00:00.000000','12:00:00.000000','Ropa de cama, toallas, leña para la estufa, estacionamiento.','Alimentación (salvo desayuno adicional).','','','','No se permiten fiestas. Silencio desde las 23:00.','MODERADA',1,'Cabaña 2p con rampa y baño adaptado.','PUBLICADO',4.67,3,'ACTIVO_DESTACADO',NULL,45000,'','2026-12-10 22:47:23.438522','2026-12-10 22:47:23.839717',53),
(26,'Canopy Valle de Antuco','Circuitos de canopy sobre el bosque con vista al volcán Antuco.','EXPERIENCIA','CANOPY','ANTUCO','Ruta Q-45','Ruta Q-45 km 82',NULL,NULL,'Portón verde a la derecha.','15:00:00.000000','12:00:00.000000','','','','Edad mínima 8 años. Peso máximo 110 kg.','Arnés certificado, casco y guía en cada plataforma.','','FLEXIBLE',0,'','PUBLICADO',4.50,2,'ACTIVO_DESTACADO',NULL,12000,'','2026-12-10 22:47:23.630117','2026-12-10 22:47:23.840441',54),
(27,'Camping Ribera del Biobío','Sitios de camping a orillas del río Biobío, con baños y quinchos.','ALOJAMIENTO','CAMPING','SANTA_BARBARA','Ribera norte','Camino Santa Bárbara–Quilaco km 3',NULL,NULL,'','15:00:00.000000','12:00:00.000000','','','','','','','ESTRICTA',0,'','PUBLICADO',NULL,0,'NUEVO',NULL,12000,'','2026-12-10 22:47:23.813788','2026-12-10 22:47:23.841112',55);
/*!40000 ALTER TABLE `emprendimiento` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `emprendimiento_actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprendimiento_actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `emprendimiento_id` bigint(20) NOT NULL,
  `actividad_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `emprendimiento_actividad_emprendimiento_id_activi_e03b8c60_uniq` (`emprendimiento_id`,`actividad_id`),
  KEY `emprendimiento_actividad_actividad_id_d6de5f56_fk_actividad_id` (`actividad_id`),
  CONSTRAINT `emprendimiento_activ_emprendimiento_id_8f40a0ba_fk_emprendim` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `emprendimiento_actividad_actividad_id_d6de5f56_fk_actividad_id` FOREIGN KEY (`actividad_id`) REFERENCES `actividad` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `emprendimiento_actividad` WRITE;
/*!40000 ALTER TABLE `emprendimiento_actividad` DISABLE KEYS */;
INSERT INTO `emprendimiento_actividad` VALUES
(66,25,1),
(65,25,8),
(67,25,10),
(68,26,1),
(69,26,7),
(71,27,2),
(72,27,3),
(70,27,10);
/*!40000 ALTER TABLE `emprendimiento_actividad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `evaluacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluacion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `calificacion_general` smallint(5) unsigned NOT NULL CHECK (`calificacion_general` >= 0),
  `atencion` smallint(5) unsigned DEFAULT NULL CHECK (`atencion` >= 0),
  `limpieza` smallint(5) unsigned DEFAULT NULL CHECK (`limpieza` >= 0),
  `cumplimiento` smallint(5) unsigned DEFAULT NULL CHECK (`cumplimiento` >= 0),
  `calidad_seguridad` smallint(5) unsigned DEFAULT NULL CHECK (`calidad_seguridad` >= 0),
  `precio_calidad` smallint(5) unsigned DEFAULT NULL CHECK (`precio_calidad` >= 0),
  `comentario` longtext NOT NULL,
  `estado_moderacion` varchar(10) NOT NULL,
  `motivo_moderacion` longtext NOT NULL,
  `moderada_en` datetime(6) DEFAULT NULL,
  `alerta_palabras` tinyint(1) NOT NULL,
  `respuesta_prestador` longtext NOT NULL,
  `respuesta_estado` varchar(10) NOT NULL,
  `respuesta_en` datetime(6) DEFAULT NULL,
  `revision_solicitada` tinyint(1) NOT NULL,
  `motivo_revision` longtext NOT NULL,
  `revision_resuelta_en` datetime(6) DEFAULT NULL,
  `creada_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  `moderada_por_id` bigint(20) DEFAULT NULL,
  `reserva_id` bigint(20) NOT NULL,
  `viajero_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reserva_id` (`reserva_id`),
  KEY `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id` (`moderada_por_id`),
  KEY `evaluacion_viajero_id_db2e4fe2_fk_usuario_id` (`viajero_id`),
  KEY `eval_emp_estado_idx` (`emprendimiento_id`,`estado_moderacion`),
  KEY `eval_estado_creada_idx` (`estado_moderacion`,`creada_en`),
  CONSTRAINT `evaluacion_emprendimiento_id_6b181360_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `evaluacion_moderada_por_id_055b0e1f_fk_usuario_id` FOREIGN KEY (`moderada_por_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `evaluacion_reserva_id_ac8f6a4b_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`),
  CONSTRAINT `evaluacion_viajero_id_db2e4fe2_fk_usuario_id` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `eval_general_1_5` CHECK (`calificacion_general` >= 1 and `calificacion_general` <= 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `evaluacion` WRITE;
/*!40000 ALTER TABLE `evaluacion` DISABLE KEYS */;
INSERT INTO `evaluacion` VALUES
(50,5,5,4,5,NULL,NULL,'Hermoso lugar, la tinaja fue lo mejor.','PUBLICADA','','2026-12-10 22:47:23.824952',0,'¡Gracias por visitarnos, Alex!','PUBLICADA',NULL,0,'',NULL,'2026-12-10 22:47:23.834025',25,NULL,121,51),
(51,4,4,3,4,NULL,NULL,'Muy limpio y tranquilo.','PUBLICADA','','2026-12-10 22:47:23.824952',0,'','',NULL,0,'',NULL,'2026-12-10 22:47:23.834692',25,NULL,122,52),
(52,5,5,4,5,NULL,NULL,'','PUBLICADA','','2026-12-10 22:47:23.824952',0,'','',NULL,0,'',NULL,'2026-12-10 22:47:23.835468',25,NULL,123,51),
(53,3,3,2,3,NULL,NULL,'Bien, aunque el camino estaba difícil.','PENDIENTE','',NULL,0,'','',NULL,0,'',NULL,'2026-12-10 22:47:23.836498',25,NULL,124,52),
(54,5,5,4,5,NULL,NULL,'Adrenalina pura y guías muy atentos.','PUBLICADA','','2026-12-10 22:47:23.824952',0,'','',NULL,0,'',NULL,'2026-12-10 22:47:23.837377',26,NULL,125,51),
(55,4,4,3,4,NULL,NULL,'Corto pero entretenido.','PUBLICADA','','2026-12-10 22:47:23.824952',0,'','',NULL,0,'',NULL,'2026-12-10 22:47:23.838227',26,NULL,126,52);
/*!40000 ALTER TABLE `evaluacion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `foto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `foto` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `imagen` varchar(255) NOT NULL,
  `texto_alternativo` varchar(200) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  `es_portada` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  `modalidad_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `foto_emprendimiento_id_01fb0bdd_fk_emprendimiento_id` (`emprendimiento_id`),
  KEY `foto_modalidad_id_67120183_fk_modalidad_id` (`modalidad_id`),
  CONSTRAINT `foto_emprendimiento_id_01fb0bdd_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `foto_modalidad_id_67120183_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `foto` WRITE;
/*!40000 ALTER TABLE `foto` DISABLE KEYS */;
INSERT INTO `foto` VALUES
(57,'servicios/25/e98423aeaa6449c8a52e8aebbab627f2.jpg','Cabañas Bosque Nativo entre árboles',0,1,'2026-12-10 22:47:23.455283',25,NULL),
(58,'servicios/25/81a61f3c4b054cb38e0c7ae8322e0583.jpg','Interior Cabaña 2 personas',1,0,'2026-12-10 22:47:23.457267',25,81),
(59,'servicios/25/40d52daaa29e4531be3ce37f894fb278.jpg','Interior Cabaña 4 personas',2,0,'2026-12-10 22:47:23.459214',25,82),
(60,'servicios/25/f6dd0cc4a97540f1ba5736feddaaf73f.jpg','Interior Cabaña 6 personas',3,0,'2026-12-10 22:47:23.461146',25,83),
(61,'servicios/25/cec960e3a3f94b98998070494e88fa67.jpg','Interior Cabaña 8 personas',4,0,'2026-12-10 22:47:23.462869',25,84),
(62,'servicios/26/0aba10f69f6842518a8dde361aa096fb.jpg','Canopy sobre el bosque de Antuco',0,1,'2026-12-10 22:47:23.637177',26,NULL),
(63,'servicios/27/e0db09c5750e4b3e95a6af22130fef28.jpg','Camping a orillas del río Biobío',0,1,'2026-12-10 22:47:23.820670',27,NULL);
/*!40000 ALTER TABLE `foto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `modalidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `modalidad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` longtext NOT NULL,
  `caracteristicas` longtext NOT NULL,
  `precio` int(10) unsigned NOT NULL CHECK (`precio` >= 0),
  `tipo_precio` varchar(18) NOT NULL,
  `capacidad_minima` smallint(5) unsigned NOT NULL CHECK (`capacidad_minima` >= 0),
  `capacidad_maxima` smallint(5) unsigned NOT NULL CHECK (`capacidad_maxima` >= 0),
  `duracion_minutos` int(10) unsigned DEFAULT NULL CHECK (`duracion_minutos` >= 0),
  `hora_inicio` time(6) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `modalidad_precio_9c1c0df9` (`precio`),
  KEY `mod_emp_activo_idx` (`emprendimiento_id`,`activo`),
  CONSTRAINT `modalidad_emprendimiento_id_b0bb2e97_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `mod_precio_positivo` CHECK (`precio` > 0),
  CONSTRAINT `mod_capacidad_valida` CHECK (`capacidad_minima` <= `capacidad_maxima`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `modalidad` WRITE;
/*!40000 ALTER TABLE `modalidad` DISABLE KEYS */;
INSERT INTO `modalidad` VALUES
(81,'Cabaña 2 personas','Cabaña equipada para 2 personas con cocina y terraza.','',45000,'POR_NOCHE',1,2,NULL,NULL,1,0,'2026-12-10 22:47:23.440081','2026-12-10 22:47:23.440086',25),
(82,'Cabaña 4 personas','Cabaña equipada para 4 personas con cocina y terraza.','',65000,'POR_NOCHE',1,4,NULL,NULL,1,1,'2026-12-10 22:47:23.441281','2026-12-10 22:47:23.441284',25),
(83,'Cabaña 6 personas','Cabaña equipada para 6 personas con cocina y terraza.','',85000,'POR_NOCHE',1,6,NULL,NULL,1,2,'2026-12-10 22:47:23.443116','2026-12-10 22:47:23.443119',25),
(84,'Cabaña 8 personas','Cabaña equipada para 8 personas con cocina y terraza.','',110000,'POR_NOCHE',1,8,NULL,NULL,1,3,'2026-12-10 22:47:23.443841','2026-12-10 22:47:23.443844',25),
(85,'Circuito 200 m','Recorrido de 200 metros con 4 plataformas.','',12000,'POR_PERSONA',1,10,30,'10:00:00.000000',1,0,'2026-12-10 22:47:23.631363','2026-12-10 22:47:23.631367',26),
(86,'Circuito 300 m','Recorrido de 300 metros con 6 plataformas.','',18000,'POR_PERSONA',1,10,45,'10:00:00.000000',1,1,'2026-12-10 22:47:23.632418','2026-12-10 22:47:23.632421',26),
(87,'Circuito 500 m','Recorrido de 500 metros con 10 plataformas.','',25000,'POR_PERSONA',1,10,75,'10:00:00.000000',1,2,'2026-12-10 22:47:23.633330','2026-12-10 22:47:23.633333',26),
(88,'Sitio de camping N°1','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,1,'2026-12-10 22:47:23.815786','2026-12-10 22:47:23.815791',27),
(89,'Sitio de camping N°2','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,2,'2026-12-10 22:47:23.816869','2026-12-10 22:47:23.816873',27),
(90,'Sitio de camping N°3','Sitio para carpa con mesa y punto de luz.','',12000,'POR_PERSONA_NOCHE',1,6,NULL,NULL,1,3,'2026-12-10 22:47:23.817722','2026-12-10 22:47:23.817726',27);
/*!40000 ALTER TABLE `modalidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `destinatario_rol` varchar(12) NOT NULL,
  `tipo` varchar(40) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `mensaje` longtext NOT NULL,
  `enlace` varchar(255) NOT NULL,
  `datos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`datos`)),
  `leida` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `destinatario_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notif_usuario_idx` (`destinatario_id`,`leida`,`creado_en` DESC),
  KEY `notif_rol_idx` (`destinatario_rol`,`leida`,`creado_en` DESC),
  CONSTRAINT `notificacion_destinatario_id_20ab7bfa_fk_usuario_id` FOREIGN KEY (`destinatario_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `notif_con_destinatario` CHECK (`destinatario_id` is not null or `destinatario_rol` <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `pago_suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_suscripcion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `periodo_desde` date NOT NULL,
  `periodo_hasta` date NOT NULL,
  `monto` int(10) unsigned NOT NULL CHECK (`monto` >= 0),
  `fecha_pago` date NOT NULL,
  `medio` varchar(30) NOT NULL,
  `observacion` longtext NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `registrado_por_id` bigint(20) DEFAULT NULL,
  `suscripcion_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_id` (`registrado_por_id`),
  KEY `pago_suscripcion_suscripcion_id_81d0165a_fk_suscripcion_id` (`suscripcion_id`),
  CONSTRAINT `pago_suscripcion_registrado_por_id_97cfc024_fk_usuario_id` FOREIGN KEY (`registrado_por_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `pago_suscripcion_suscripcion_id_81d0165a_fk_suscripcion_id` FOREIGN KEY (`suscripcion_id`) REFERENCES `suscripcion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pago_suscripcion` WRITE;
/*!40000 ALTER TABLE `pago_suscripcion` DISABLE KEYS */;
INSERT INTO `pago_suscripcion` VALUES
(25,'2026-11-20','2026-12-20',119990,'2026-11-20','transferencia','','2026-12-10 22:47:23.821229',50,25),
(26,'2026-11-20','2026-12-20',24990,'2026-11-20','transferencia','','2026-12-10 22:47:23.822909',50,26),
(27,'2026-11-20','2026-12-20',24990,'2026-11-20','transferencia','','2026-12-10 22:47:23.823984',50,27);
/*!40000 ALTER TABLE `pago_suscripcion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `perfil_emprendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil_emprendedor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `razon_social` varchar(200) NOT NULL,
  `rut` varchar(12) NOT NULL,
  `registro_sernatur` varchar(60) NOT NULL,
  `telefono_contacto` varchar(20) NOT NULL,
  `correo_contacto` varchar(254) NOT NULL,
  `banco` longtext NOT NULL,
  `tipo_cuenta` longtext NOT NULL,
  `numero_cuenta` longtext NOT NULL,
  `titular` longtext NOT NULL,
  `rut_titular` longtext NOT NULL,
  `terminos_prestador_version` varchar(10) NOT NULL,
  `terminos_prestador_aceptados_en` datetime(6) DEFAULT NULL,
  `compromiso_calidad_aceptado_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `usuario_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `perfil_emprendedor_usuario_id_cb86aa14_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `perfil_emprendedor` WRITE;
/*!40000 ALTER TABLE `perfil_emprendedor` DISABLE KEYS */;
INSERT INTO `perfil_emprendedor` VALUES
(25,'Cabañas Bosque Nativo SpA','','','+56922222222','cabanas@demo.biotour.cl','gAAAAABrGyv7r80KNxFUFn70xJHrL1t6jw5T_ZhLMEOzU23KESkCL1tKnusamSgEJYCpGB9LnlHP8IPdsfElAU_wvu03PTXw1A==','gAAAAABrGyv7UF03KsBCl7eBVHzAmD8hT4lh51H5lCES71oKAIQnyd6ywR8SxlON2Q1Msyxj1KmYHhm5T7dAf3EeMjFhvjezewFOG-uZVPcJoLZ87xsoR_M=','gAAAAABrGyv79_zbipwYuNtQMTjVWPNOw0hdFIss0E7RXbJ3ihR5IG7-wniTAkL-sSRzJjcAD005is-G1wBNrXW2xRjxbKMcAQ==','gAAAAABrGyv7BZy1ckFyX1euWai4kCO1NJ4Rumpful19uczaDLH6yX5kIIymeT3McfDw87eykoqtJtaAfMPqYnJjlPdPsYOhhg==','gAAAAABrGyv72nDWEsLY76In1bOMsU_vy2_Ko18tLvspokIAuKCOe6iFB-EvHQYqD4FvG1KAxUU1F-zArMTkazTy-SwRDYZJ5A==','1.0','2026-12-10 22:47:23.437367','2026-12-10 22:47:23.437367','2026-12-10 22:47:23.438009','2026-12-10 22:47:23.438013',53),
(26,'Aventura Antuco Ltda.','','','+56933333333','canopy@demo.biotour.cl','gAAAAABrGyv7ONYrwkx9a7D2l5gFZjbiDfW1ICx6Uq2tfS-SOTw7T6vvsLtvIpkhYKIVB7BIiVsNwGUnZbEJWlTHgcAJBDp9Zg==','gAAAAABrGyv7zjRVi28jDfHRsCpxe2abf8hgheOEkyUP40k6cckv04t4lPc0L-6AapcprblBZHL58IfSItaPHGmKMc7cKwiy6W9-NTWjxEAmA9OfoGVdVls=','gAAAAABrGyv7yynuNz726kdTY6M-xoHUH0TNOvyONVhhQqbVBBZPBtFNgaA3od9NcvDudFkb2cCbL8g0AtmVV0SDAtnfw30xfg==','gAAAAABrGyv7BPvMbvQCl5tij0yjGoDQSy7kZGkdUGV557GPtfH4utB4vLc565qQbgAmKAlQ1U76gsfE3NC9R9vxcEoDV_yS3A==','gAAAAABrGyv7L9GAYDoZ6yOzOgl5bm7N6WDULPWOZmH65-TrFK7k0QhDCzhDoXRPUMKKgutmx_GGAc6pevgCKGZmX2kTV0B4wA==','1.0','2026-12-10 22:47:23.629609','2026-12-10 22:47:23.629609','2026-12-10 22:47:23.629735','2026-12-10 22:47:23.629738',54),
(27,'Pedro Sandoval','','','+56944444444','camping@demo.biotour.cl','gAAAAABrGyv7Hq4A_GZkxl7iSwR7Zt0zNDFOx8yNEvd7P39mjLuDcQzPDvIOb8TDQKoKSid5GVMHQiEOECUIAgqz1ec91GTCXg==','gAAAAABrGyv7PVy_Z8fxFSgmgX97XsK80-MOehdLVdUKQVNx-uMXmdpeKoaRmTGW1q9F_r7EsugVQXgvcDR4Z2mM_3ZpV-bV8Pz8rm5DZ2Xkif3KkarwsXY=','gAAAAABrGyv7PQiom4ePjCSiMBXoXqZQ93wjZI74VgR1GUd3xU8tg21zCLeRV5-U12hZ45OUPJ0fsJymt02XmB0Y4HLWjQnsJQ==','gAAAAABrGyv7Gr4Q0VFFXKNMaZF79fnPa1ssSNrNK7L9JdPLKOBhoLGLBI-vn506wDdqBaZJc9vF9UPk-CsAp8cHtkDrLGa7CQ==','gAAAAABrGyv7FHaLpR2oJv1GNDfmnTWLvEQOaml13PbswAQz4kydW8Obf4MuSXLQY5CwCppXhsqkA7r99KkYHBbzvsjxmUJN0Q==','1.0','2026-12-10 22:47:23.813252','2026-12-10 22:47:23.813252','2026-12-10 22:47:23.813385','2026-12-10 22:47:23.813388',55);
/*!40000 ALTER TABLE `perfil_emprendedor` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `descripcion` longtext NOT NULL,
  `beneficios` longtext NOT NULL,
  `precio_mensual` int(10) unsigned DEFAULT NULL CHECK (`precio_mensual` >= 0),
  `activo` tinyint(1) NOT NULL,
  `orden` smallint(5) unsigned NOT NULL CHECK (`orden` >= 0),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `plan` WRITE;
/*!40000 ALTER TABLE `plan` DISABLE KEYS */;
INSERT INTO `plan` VALUES
(1,'Presencia Digital','Tu emprendimiento visible, reservable y siempre disponible en BioTour.','Perfil completo: galería de fotos, descripción, servicios, ubicación y más.\nGestiona tus reservas: recibe, confirma y administra tus reservas desde tu calendario.\nMayor visibilidad: sé parte de la red turística de BioTour y llega a más viajeros.\nSin costo de comisión: recibe el 100 % del valor de tus reservas.',24990,1,1),
(2,'Impulso BioTour','Presencia en la plataforma + difusión mensual para atraer más reservas y visitantes.','Todo lo del Plan 1: tu perfil, gestión de reservas, calendario y 0 % de comisión.\n1 video mensual: producción y difusión de tu emprendimiento en las redes de BioTour (Instagram, Facebook, YouTube y TikTok).\nMayor alcance y reservas: aumenta tu visibilidad, genera confianza y atrae más clientes.',119990,1,2),
(3,'BioTour a tu Medida','Una solución integral, flexible y personalizada para potenciar al máximo tu emprendimiento.','Estrategia personalizada: diseñamos junto a ti un plan según tus objetivos y temporada.\nMayor producción audiovisual: más videos, reels o coberturas especiales (según tus necesidades).\nCampañas de alto impacto: difusión destacada en la plataforma y en nuestras redes.\nAcompañamiento continuo: asesoría estratégica y seguimiento para mejorar tus resultados.',NULL,1,3);
/*!40000 ALTER TABLE `plan` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `registro_actividad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_actividad` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `rol` varchar(12) NOT NULL,
  `accion` varchar(60) NOT NULL,
  `entidad` varchar(40) NOT NULL,
  `entidad_id` bigint(20) unsigned DEFAULT NULL CHECK (`entidad_id` >= 0),
  `detalle` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`detalle`)),
  `ip` char(39) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `usuario_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `registro_actividad_usuario_id_0ed607e9_fk_usuario_id` (`usuario_id`),
  KEY `actividad_accion_idx` (`accion`,`fecha` DESC),
  KEY `actividad_entidad_idx` (`entidad`,`entidad_id`),
  CONSTRAINT `registro_actividad_usuario_id_0ed607e9_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `registro_actividad` WRITE;
/*!40000 ALTER TABLE `registro_actividad` DISABLE KEYS */;
INSERT INTO `registro_actividad` VALUES
(1,'EMPRENDEDOR','login.exitoso','usuario',53,'{}','127.0.0.1','2026-12-10 22:48:59.261340',53),
(2,'EMPRENDEDOR','login.exitoso','usuario',53,'{}','127.0.0.1','2026-12-10 22:49:03.919693',53),
(3,'EMPRENDEDOR','cambio.propuesto.cambio_plan','solicitud_cambio',1,'{}',NULL,'2026-12-10 22:49:03.939052',53),
(4,'EMPRENDEDOR','suscripcion.cambio_plan_cancelado','suscripcion',NULL,'{}',NULL,'2026-12-10 22:49:03.957486',53),
(5,'ADMIN','login.exitoso','usuario',50,'{}','127.0.0.1','2026-12-10 22:49:04.134266',50);
/*!40000 ALTER TABLE `registro_actividad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(20) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `cantidad_personas` smallint(5) unsigned NOT NULL CHECK (`cantidad_personas` >= 0),
  `precio_unitario` int(10) unsigned NOT NULL CHECK (`precio_unitario` >= 0),
  `tipo_precio` varchar(18) NOT NULL,
  `politica_cancelacion` varchar(10) NOT NULL,
  `hora_inicio_servicio` time(6) NOT NULL,
  `subtotal_modalidad` int(10) unsigned NOT NULL CHECK (`subtotal_modalidad` >= 0),
  `total_adicionales` int(10) unsigned NOT NULL CHECK (`total_adicionales` >= 0),
  `total_estimado` int(10) unsigned NOT NULL CHECK (`total_estimado` >= 0),
  `mensaje_viajero` varchar(500) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `motivo_rechazo` longtext NOT NULL,
  `respondida_en` datetime(6) DEFAULT NULL,
  `cancelada_en` datetime(6) DEFAULT NULL,
  `motivo_cancelacion` longtext NOT NULL,
  `porcentaje_devolucion` smallint(5) unsigned DEFAULT NULL CHECK (`porcentaje_devolucion` >= 0),
  `estado_reembolso` varchar(10) NOT NULL,
  `reembolso_marcado_en` datetime(6) DEFAULT NULL,
  `pago_recibido` tinyint(1) NOT NULL,
  `pago_recibido_en` datetime(6) DEFAULT NULL,
  `creada_en` datetime(6) NOT NULL,
  `actualizada_en` datetime(6) NOT NULL,
  `modalidad_id` bigint(20) NOT NULL,
  `viajero_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `res_modalidad_estado_idx` (`modalidad_id`,`estado`),
  KEY `res_viajero_creada_idx` (`viajero_id`,`creada_en`),
  KEY `res_estado_inicio_idx` (`estado`,`fecha_inicio`),
  CONSTRAINT `reserva_modalidad_id_18635f56_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `reserva_viajero_id_3deb29c4_fk_usuario_id` FOREIGN KEY (`viajero_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `res_fechas_validas` CHECK (`fecha_fin` >= `fecha_inicio`),
  CONSTRAINT `res_personas_positivas` CHECK (`cantidad_personas` >= 1),
  CONSTRAINT `res_porcentaje_valido` CHECK (`porcentaje_devolucion` is null or `porcentaje_devolucion` in (0,50,100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES
(114,'BT-2026-001','2026-12-25','2026-12-27',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,15000,145000,'Llegamos cerca de las 18:00.','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.828157','2026-12-10 22:47:23.828162',82,51),
(115,'BT-2026-002','2026-12-26','2026-12-28',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','PENDIENTE','',NULL,NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.829027','2026-12-10 22:47:23.829030',82,52),
(116,'BT-2026-003','2027-01-09','2027-01-11',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,35000,125000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.829610','2026-12-10 22:47:23.829612',81,51),
(117,'BT-2026-004','2026-12-20','2026-12-20',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,8000,44000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.830940','2026-12-10 22:47:23.830942',86,52),
(118,'BT-2026-005','2026-12-30','2027-01-02',2,12000,'POR_PERSONA_NOCHE','ESTRICTA','15:00:00.000000',72000,0,72000,'','RECHAZADA','Ese fin de semana el camping está cerrado por mantención.','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.831958','2026-12-10 22:47:23.831960',88,51),
(119,'BT-2026-006','2027-01-19','2027-01-20',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','CANCELADA_VIAJERO','',NULL,'2026-12-10 22:47:23.824952','',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.832518','2026-12-10 22:47:23.832520',81,52),
(120,'BT-2026-007','2026-12-15','2026-12-15',3,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','CANCELADA_PRESTADOR','',NULL,'2026-12-10 22:47:23.824952','Alerta meteorológica por viento.',100,'PENDIENTE',NULL,0,NULL,'2026-12-10 22:47:23.833063','2026-12-10 22:47:23.833065',85,51),
(121,'BT-2026-008','2026-11-20','2026-11-22',4,65000,'POR_NOCHE','MODERADA','15:00:00.000000',130000,0,130000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.833546','2026-12-10 22:47:23.833549',82,51),
(122,'BT-2026-009','2026-10-31','2026-11-01',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',45000,0,45000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.834398','2026-12-10 22:47:23.834400',81,52),
(123,'BT-2026-010','2026-10-11','2026-10-13',2,45000,'POR_NOCHE','MODERADA','15:00:00.000000',90000,0,90000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.835051','2026-12-10 22:47:23.835054',81,51),
(124,'BT-2026-011','2026-12-02','2026-12-03',3,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.835973','2026-12-10 22:47:23.835976',82,52),
(125,'BT-2026-012','2026-11-25','2026-11-25',2,18000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',36000,0,36000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.836999','2026-12-10 22:47:23.837002',86,51),
(126,'BT-2026-013','2026-11-15','2026-11-15',2,12000,'POR_PERSONA','FLEXIBLE','10:00:00.000000',24000,0,24000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,1,'2026-12-10 22:47:23.824952','2026-12-10 22:47:23.837855','2026-12-10 22:47:23.837858',85,52),
(127,'BT-2026-014','2026-12-07','2026-12-08',2,65000,'POR_NOCHE','MODERADA','15:00:00.000000',65000,0,65000,'','ACEPTADA','','2026-12-10 22:47:23.824952',NULL,'',NULL,'NO_APLICA',NULL,0,NULL,'2026-12-10 22:47:23.838662','2026-12-10 22:47:23.838664',82,52);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `reserva_adicional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva_adicional` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cantidad` smallint(5) unsigned NOT NULL CHECK (`cantidad` >= 0),
  `precio_unitario` int(10) unsigned NOT NULL CHECK (`precio_unitario` >= 0),
  `tipo_cobro` varchar(18) NOT NULL,
  `subtotal` int(10) unsigned NOT NULL CHECK (`subtotal` >= 0),
  `adicional_id` bigint(20) NOT NULL,
  `reserva_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `resadic_uniq` (`reserva_id`,`adicional_id`),
  KEY `reserva_adicional_adicional_id_89073875_fk_servicio_adicional_id` (`adicional_id`),
  CONSTRAINT `reserva_adicional_adicional_id_89073875_fk_servicio_adicional_id` FOREIGN KEY (`adicional_id`) REFERENCES `servicio_adicional` (`id`),
  CONSTRAINT `reserva_adicional_reserva_id_f97e1a77_fk_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reserva_adicional` WRITE;
/*!40000 ALTER TABLE `reserva_adicional` DISABLE KEYS */;
INSERT INTO `reserva_adicional` VALUES
(35,1,15000,'POR_RESERVA',15000,25,114),
(36,1,15000,'POR_RESERVA',15000,25,116),
(37,1,5000,'POR_PERSONA_NOCHE',20000,26,116),
(38,1,8000,'POR_UNIDAD',8000,27,117);
/*!40000 ALTER TABLE `reserva_adicional` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `servicio_adicional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio_adicional` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` longtext NOT NULL,
  `precio` int(10) unsigned NOT NULL CHECK (`precio` >= 0),
  `tipo_cobro` varchar(18) NOT NULL,
  `cantidad_maxima` smallint(5) unsigned DEFAULT NULL CHECK (`cantidad_maxima` >= 0),
  `activo` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `emprendimiento_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `servicio_adicional_emprendimiento_id_83103aef_fk_emprendim` (`emprendimiento_id`),
  CONSTRAINT `servicio_adicional_emprendimiento_id_83103aef_fk_emprendim` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `adic_precio_positivo` CHECK (`precio` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `servicio_adicional` WRITE;
/*!40000 ALTER TABLE `servicio_adicional` DISABLE KEYS */;
INSERT INTO `servicio_adicional` VALUES
(25,'Tinaja caliente','',15000,'POR_RESERVA',NULL,1,'2026-12-10 22:47:23.444373','2026-12-10 22:47:23.444376',25),
(26,'Desayuno campestre','',5000,'POR_PERSONA_NOCHE',NULL,1,'2026-12-10 22:47:23.444664','2026-12-10 22:47:23.444667',25),
(27,'Arriendo de equipo GoPro','',8000,'POR_UNIDAD',3,1,'2026-12-10 22:47:23.634149','2026-12-10 22:47:23.634153',26);
/*!40000 ALTER TABLE `servicio_adicional` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `solicitud_cambio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_cambio` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) NOT NULL,
  `datos_actuales` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_actuales`)),
  `datos_nuevos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`datos_nuevos`)),
  `comentario_emprendedor` longtext NOT NULL,
  `estado` varchar(10) NOT NULL,
  `comentario_admin` longtext NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `revisado_en` datetime(6) DEFAULT NULL,
  `emprendedor_id` bigint(20) NOT NULL,
  `emprendimiento_id` bigint(20) DEFAULT NULL,
  `modalidad_id` bigint(20) DEFAULT NULL,
  `revisado_por_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_emprendimiento_id` (`emprendimiento_id`),
  KEY `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` (`modalidad_id`),
  KEY `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id` (`revisado_por_id`),
  KEY `cambio_estado_idx` (`estado`,`creado_en` DESC),
  KEY `cambio_emprendedor_idx` (`emprendedor_id`,`tipo`,`estado`),
  CONSTRAINT `solicitud_cambio_emprendedor_id_08bd7b6c_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `solicitud_cambio_emprendimiento_id_c5dce2c9_fk_emprendimiento_id` FOREIGN KEY (`emprendimiento_id`) REFERENCES `emprendimiento` (`id`),
  CONSTRAINT `solicitud_cambio_modalidad_id_58aca874_fk_modalidad_id` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidad` (`id`),
  CONSTRAINT `solicitud_cambio_revisado_por_id_173c0011_fk_usuario_id` FOREIGN KEY (`revisado_por_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `solicitud_cambio` WRITE;
/*!40000 ALTER TABLE `solicitud_cambio` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_cambio` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `suscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `suscripcion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `precio_acordado` int(10) unsigned NOT NULL CHECK (`precio_acordado` >= 0),
  `fecha_activacion` date NOT NULL,
  `dia_renovacion` smallint(5) unsigned NOT NULL CHECK (`dia_renovacion` >= 0),
  `proximo_vencimiento` date NOT NULL,
  `estado` varchar(24) NOT NULL,
  `renovacion_automatica` tinyint(1) NOT NULL,
  `cancelacion_solicitada_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `emprendedor_id` bigint(20) NOT NULL,
  `plan_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `suscripcion_emprendedor_id_0bd3a3fe_fk_usuario_id` (`emprendedor_id`),
  KEY `suscripcion_plan_id_1321714a_fk_plan_id` (`plan_id`),
  KEY `suscripcion_proximo_vencimiento_7a96ca9b` (`proximo_vencimiento`),
  KEY `suscripcion_estado_b18ca817` (`estado`),
  CONSTRAINT `suscripcion_emprendedor_id_0bd3a3fe_fk_usuario_id` FOREIGN KEY (`emprendedor_id`) REFERENCES `usuario` (`id`),
  CONSTRAINT `suscripcion_plan_id_1321714a_fk_plan_id` FOREIGN KEY (`plan_id`) REFERENCES `plan` (`id`),
  CONSTRAINT `susc_dia_renovacion_valido` CHECK (`dia_renovacion` >= 1 and `dia_renovacion` <= 31)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `suscripcion` WRITE;
/*!40000 ALTER TABLE `suscripcion` DISABLE KEYS */;
INSERT INTO `suscripcion` VALUES
(25,119990,'2026-11-20',20,'2026-12-20','ACTIVA',1,NULL,'2026-12-10 22:47:23.820962',53,2),
(26,24990,'2026-11-20',20,'2026-12-20','ACTIVA',1,NULL,'2026-12-10 22:47:23.822346',54,1),
(27,24990,'2026-11-20',20,'2026-12-20','ACTIVA',1,NULL,'2026-12-10 22:47:23.823764',55,1);
/*!40000 ALTER TABLE `suscripcion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `token_blacklist_blacklistedtoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist_blacklistedtoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `blacklisted_at` datetime(6) NOT NULL,
  `token_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_id` (`token_id`),
  CONSTRAINT `token_blacklist_blacklistedtoken_token_id_3cc7fe56_fk` FOREIGN KEY (`token_id`) REFERENCES `token_blacklist_outstandingtoken` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `token_blacklist_outstandingtoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist_outstandingtoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` longtext NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `expires_at` datetime(6) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `jti` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_blacklist_outstandingtoken_jti_hex_d9bdf6f7_uniq` (`jti`),
  KEY `token_blacklist_outstandingtoken_user_id_83bc629a_fk_usuario_id` (`user_id`),
  CONSTRAINT `token_blacklist_outstandingtoken_user_id_83bc629a_fk_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `email` varchar(254) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `rol` varchar(12) NOT NULL,
  `bloqueado` tinyint(1) NOT NULL,
  `motivo_bloqueo` longtext NOT NULL,
  `bloqueado_en` datetime(6) DEFAULT NULL,
  `debe_cambiar_password` tinyint(1) NOT NULL,
  `declara_mayor_edad` tinyint(1) NOT NULL,
  `terminos_version` varchar(10) NOT NULL,
  `terminos_aceptados_en` datetime(6) DEFAULT NULL,
  `privacidad_aceptada_en` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `ultimo_acceso` datetime(6) DEFAULT NULL,
  `eliminado_en` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `usuario_rol_7df0c658` (`rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
(50,'pbkdf2_sha256$1000000$Dl2rYMAVI3XJLlIUwBJd2X$7oQI7wqjPE9Ht+y7FIdMQxD1A7cvS6hZg3JC/wHyEPA=',NULL,1,'admin@demo.biotour.cl','Administración BioTour','','ADMIN',0,'',NULL,0,1,'1.0','2026-12-10 22:47:22.756662','2026-12-10 22:47:22.756662',1,1,'2026-12-10 22:47:22.756687','2026-12-10 22:49:04.132770',NULL),
(51,'pbkdf2_sha256$1000000$W9iRUadA28GgJ3Axbm5zPH$sT/7hKeZw3zqp1RlwUhB9TqbbccgXZTSFQBEmA7b8i4=',NULL,0,'alex@demo.biotour.cl','Alex Valdés','+56911111111','VIAJERO',0,'',NULL,0,1,'1.0','2026-12-10 22:47:22.927716','2026-12-10 22:47:22.927716',1,0,'2026-12-10 22:47:22.927739',NULL,NULL),
(52,'pbkdf2_sha256$1000000$sPGll0MqVi59PzojxxcBea$IwdpExXdXk1LhrinIJ+H525PGtSb5Yk7mRskWUjyBsA=',NULL,0,'camila@demo.biotour.cl','Camila Rojas','','VIAJERO',0,'',NULL,0,1,'1.0','2026-12-10 22:47:23.100209','2026-12-10 22:47:23.100209',1,0,'2026-12-10 22:47:23.100225',NULL,NULL),
(53,'pbkdf2_sha256$1000000$FLFqRWpfx3UiJS25ucElwr$b3K6qOTpvTN0SpBdUvK0ka71sF39eFf5PNxyR1mbRxk=',NULL,0,'cabanas@demo.biotour.cl','Rosa Fuentealba','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-10 22:47:23.268285','2026-12-10 22:47:23.268285',1,0,'2026-12-10 22:47:23.268307','2026-12-10 22:49:03.917896',NULL),
(54,'pbkdf2_sha256$1000000$Hbc3eYGeSnKuc14I7NOzeG$xtg0S7YAGoiyEkyd52smgvMU9+bo7lWfYRe+I/kAPdI=',NULL,0,'canopy@demo.biotour.cl','Diego Muñoz','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-10 22:47:23.463050','2026-12-10 22:47:23.463050',1,0,'2026-12-10 22:47:23.463072',NULL,NULL),
(55,'pbkdf2_sha256$1000000$7GPNAQW34PFK70Wp6OSNsG$BG9ujcUbI2QQAxfFtsdxIgceed1MAT+rqN0ozfiXeQs=',NULL,0,'camping@demo.biotour.cl','Pedro Sandoval','','EMPRENDEDOR',0,'',NULL,0,1,'1.0','2026-12-10 22:47:23.637406','2026-12-10 22:47:23.637406',1,0,'2026-12-10 22:47:23.637424',NULL,NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `usuario_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_groups_usuario_id_group_id_2e3cd638_uniq` (`usuario_id`,`group_id`),
  KEY `usuario_groups_group_id_c67c8651_fk_auth_group_id` (`group_id`),
  CONSTRAINT `usuario_groups_group_id_c67c8651_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `usuario_groups_usuario_id_161fc80c_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario_groups` WRITE;
/*!40000 ALTER TABLE `usuario_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
DROP TABLE IF EXISTS `usuario_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_user_permissions_usuario_id_permission_id_3db58b8c_uniq` (`usuario_id`,`permission_id`),
  KEY `usuario_user_permiss_permission_id_a8893ce7_fk_auth_perm` (`permission_id`),
  CONSTRAINT `usuario_user_permiss_permission_id_a8893ce7_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `usuario_user_permissions_usuario_id_693d9c50_fk_usuario_id` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario_user_permissions` WRITE;
/*!40000 ALTER TABLE `usuario_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

