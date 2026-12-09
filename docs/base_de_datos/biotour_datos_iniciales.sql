/*M!999999\- enable the sandbox mode */ 
SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
INSERT INTO `plan` VALUES
(1,'Presencia Digital','','Perfil completo, gestión de reservas y calendario, visibilidad en la plataforma, 0 % de comisión.',24990,1,1),
(2,'Impulso BioTour','','Todo el Plan 1 + 1 video mensual difundido en las redes de BioTour + mayor alcance.',119990,1,2),
(3,'BioTour a tu Medida','','Estrategia personalizada, más producción audiovisual, campañas y acompañamiento.',NULL,1,3);
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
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
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
