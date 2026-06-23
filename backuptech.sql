-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: edutech_mdc
-- ------------------------------------------------------
-- Server version	12.3.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `asignatura`
--

DROP TABLE IF EXISTS `asignatura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asignatura` (
  `id_asignatura` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_asignatura` varchar(50) NOT NULL,
  PRIMARY KEY (`id_asignatura`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignatura`
--

LOCK TABLES `asignatura` WRITE;
/*!40000 ALTER TABLE `asignatura` DISABLE KEYS */;
INSERT INTO `asignatura` VALUES (1,'Lengua Espanola'),(2,'Matematicas'),(3,'Ciencias Naturales'),(4,'Sociales');
/*!40000 ALTER TABLE `asignatura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asistencia`
--

DROP TABLE IF EXISTS `asistencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `asistencia` (
  `id_asistencia` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `fecha` date NOT NULL,
  `estado_asistencia` char(1) NOT NULL,
  PRIMARY KEY (`id_asistencia`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencia`
--

LOCK TABLES `asistencia` WRITE;
/*!40000 ALTER TABLE `asistencia` DISABLE KEYS */;
/*!40000 ALTER TABLE `asistencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aulas`
--

DROP TABLE IF EXISTS `aulas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aulas` (
  `id_aula` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_aula` varchar(50) NOT NULL,
  `capacidad` int(11) NOT NULL,
  PRIMARY KEY (`id_aula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aulas`
--

LOCK TABLES `aulas` WRITE;
/*!40000 ALTER TABLE `aulas` DISABLE KEYS */;
/*!40000 ALTER TABLE `aulas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bitacora`
--

DROP TABLE IF EXISTS `bitacora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bitacora` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `accion` varchar(255) NOT NULL,
  `tabla_afectada` varchar(100) NOT NULL,
  `fecha_hora` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_log`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=221 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bitacora`
--

LOCK TABLES `bitacora` WRITE;
/*!40000 ALTER TABLE `bitacora` DISABLE KEYS */;
INSERT INTO `bitacora` VALUES (1,1,'Accedió al módulo: admin_dashboard','N/A','2026-06-20 18:16:26'),(2,1,'Accedió al módulo: estudiantes','N/A','2026-06-20 18:17:19'),(3,1,'Accedió al módulo: estudiantes','N/A','2026-06-20 18:17:45'),(4,1,'Navegó al módulo: estudiantes','N/A','2026-06-20 18:23:42'),(5,1,'Navegó al módulo: calificaciones','N/A','2026-06-20 18:23:55'),(6,1,'Navegó al módulo: calificaciones','N/A','2026-06-20 18:23:55'),(7,1,'Navegó al módulo: admin_dashboard','N/A','2026-06-20 18:23:58'),(8,1,'Navegó al módulo: estudiantes','N/A','2026-06-20 18:23:59'),(9,1,'Navegó al módulo: calificaciones','N/A','2026-06-20 18:23:59'),(10,1,'Navegó al módulo: usuarios','N/A','2026-06-20 18:24:01'),(11,1,'Navegó al módulo: calificaciones','N/A','2026-06-20 18:24:03'),(12,1,'Navegó al módulo: estudiantes','N/A','2026-06-20 18:24:04'),(13,1,'Navegó al módulo: estudiantes','N/A','2026-06-20 18:24:06'),(14,1,'Accedió a: estudiantes','N/A','2026-06-20 18:25:41'),(15,1,'Accedió a: logout','N/A','2026-06-20 18:25:43'),(16,1,'Accedió a: admin_dashboard','N/A','2026-06-20 18:25:56'),(17,1,'Accedió a: usuarios','N/A','2026-06-20 18:26:01'),(18,1,'Accedió a: calificaciones','N/A','2026-06-20 18:26:04'),(19,1,'Accedió a: estudiantes','N/A','2026-06-20 18:26:06'),(20,1,'Accedió a: admin_dashboard','N/A','2026-06-20 18:26:10'),(21,1,'Accedió a: logout','N/A','2026-06-20 18:26:25'),(22,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:26:37'),(23,3,'Accedió a: logout','N/A','2026-06-20 18:26:39'),(24,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:26:42'),(25,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:26:42'),(26,3,'Accedió a: estudiantes','N/A','2026-06-20 18:26:44'),(27,3,'Accedió a: calificaciones','N/A','2026-06-20 18:26:46'),(28,3,'Accedió a: usuarios','N/A','2026-06-20 18:26:47'),(29,3,'Accedió a: calificaciones','N/A','2026-06-20 18:26:51'),(30,3,'Accedió a: estudiantes','N/A','2026-06-20 18:26:53'),(31,3,'Accedió a: estudiantes','N/A','2026-06-20 18:26:54'),(32,3,'Accedió a: calificaciones','N/A','2026-06-20 18:26:54'),(33,3,'Accedió a: calificaciones','N/A','2026-06-20 18:27:03'),(34,3,'Accedió a: calificaciones','N/A','2026-06-20 18:36:55'),(35,3,'Accedió a: calificaciones','N/A','2026-06-20 18:40:45'),(36,3,'Accedió a: calificaciones','N/A','2026-06-20 18:41:46'),(37,3,'Accedió a: calificaciones','N/A','2026-06-20 18:42:34'),(38,3,'Accedió a: calificaciones','N/A','2026-06-20 18:42:37'),(39,3,'Accedió a: calificaciones','N/A','2026-06-20 18:42:38'),(40,3,'Accedió a: calificaciones','N/A','2026-06-20 18:43:50'),(41,3,'Accedió a: estudiantes','N/A','2026-06-20 18:43:51'),(42,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:43:54'),(43,3,'Accedió a: estudiantes','N/A','2026-06-20 18:43:55'),(44,3,'Accedió a: calificaciones','N/A','2026-06-20 18:43:55'),(45,3,'Accedió a: estudiantes','N/A','2026-06-20 18:43:56'),(46,3,'Accedió a: estudiantes','N/A','2026-06-20 18:43:58'),(47,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:00'),(48,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:01'),(49,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:03'),(50,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:03'),(51,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:05'),(52,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:14'),(53,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:16'),(54,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:17'),(55,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:30'),(56,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:36'),(57,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:40'),(58,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:42'),(59,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:43'),(60,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:43'),(61,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:44:44'),(62,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:44'),(63,3,'Accedió a: usuarios','N/A','2026-06-20 18:44:45'),(64,3,'Accedió a: estudiantes','N/A','2026-06-20 18:44:47'),(65,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:49'),(66,3,'Accedió a: calificaciones','N/A','2026-06-20 18:44:50'),(67,3,'Accedió a: calificaciones','N/A','2026-06-20 18:45:18'),(68,3,'Accedió a: calificaciones','N/A','2026-06-20 18:45:43'),(69,3,'Accedió a: calificaciones','N/A','2026-06-20 18:46:33'),(70,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:34'),(71,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:37'),(72,3,'Accedió a: estudiantes','N/A','2026-06-20 18:47:39'),(73,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:39'),(74,3,'Accedió a: usuarios','N/A','2026-06-20 18:47:40'),(75,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:41'),(76,3,'Accedió a: estudiantes','N/A','2026-06-20 18:47:44'),(77,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:46'),(78,3,'Accedió a: calificaciones','N/A','2026-06-20 18:47:48'),(79,3,'Accedió a: estudiantes','N/A','2026-06-20 18:48:01'),(80,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:48:02'),(81,3,'Accedió a: calificaciones','N/A','2026-06-20 18:48:02'),(82,3,'Accedió a: estudiantes','N/A','2026-06-20 18:48:03'),(83,3,'Accedió a: estudiantes','N/A','2026-06-20 18:48:40'),(84,3,'Accedió a: calificaciones','N/A','2026-06-20 18:48:42'),(85,3,'Accedió a: calificaciones','N/A','2026-06-20 18:48:44'),(86,3,'Accedió a: calificaciones','N/A','2026-06-20 18:48:49'),(87,3,'Accedió a: calificaciones','N/A','2026-06-20 18:49:41'),(88,3,'Accedió a: calificaciones','N/A','2026-06-20 18:49:54'),(89,3,'Accedió a: calificaciones','N/A','2026-06-20 18:49:57'),(90,3,'Accedió a: calificaciones','N/A','2026-06-20 18:49:59'),(91,3,'Accedió a: calificaciones','N/A','2026-06-20 18:50:01'),(92,3,'Accedió a: estudiantes','N/A','2026-06-20 18:50:02'),(93,3,'Accedió a: calificaciones','N/A','2026-06-20 18:50:02'),(94,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:50:04'),(95,3,'Accedió a: estudiantes','N/A','2026-06-20 18:50:04'),(96,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:03'),(97,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:25'),(98,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:27'),(99,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:57'),(100,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:58'),(101,3,'Accedió a: estudiantes','N/A','2026-06-20 18:51:58'),(102,3,'Accedió a: admin_dashboard','N/A','2026-06-20 18:52:05'),(103,3,'Accedió a: calificaciones','N/A','2026-06-20 18:52:07'),(104,3,'Accedió a: estudiantes','N/A','2026-06-20 18:52:08'),(105,3,'Accedió a: estudiantes','N/A','2026-06-20 18:52:59'),(106,3,'Accedió a: estudiantes','N/A','2026-06-20 18:53:52'),(107,3,'Accedió a: estudiantes','N/A','2026-06-20 18:53:53'),(108,3,'Accedió a: estudiantes','N/A','2026-06-20 18:54:27'),(109,3,'Accedió a: estudiantes','N/A','2026-06-20 18:54:33'),(110,3,'Accedió a: estudiantes','N/A','2026-06-20 18:54:34'),(111,3,'Accedió a: estudiantes','N/A','2026-06-20 18:54:34'),(112,3,'Accedió a: estudiantes','N/A','2026-06-20 18:55:05'),(113,3,'Accedió a: estudiantes','N/A','2026-06-20 18:55:08'),(114,3,'Accedió a: estudiantes','N/A','2026-06-20 18:55:43'),(115,3,'Accedió a: estudiantes','N/A','2026-06-20 18:56:30'),(116,3,'Accedió a: estudiantes','N/A','2026-06-20 18:57:03'),(117,3,'Accedió a: calificaciones','N/A','2026-06-20 18:57:09'),(118,3,'Accedió a: calificaciones','N/A','2026-06-20 18:57:53'),(119,3,'Accedió a: calificaciones','N/A','2026-06-20 18:57:55'),(120,3,'Accedió a: calificaciones','N/A','2026-06-20 18:58:00'),(121,3,'Accedió a: calificaciones','N/A','2026-06-20 18:58:01'),(122,3,'Accedió a: calificaciones','N/A','2026-06-20 18:58:07'),(123,3,'Accedió a: calificaciones','N/A','2026-06-20 18:58:13'),(124,3,'Accedió a: calificaciones','N/A','2026-06-20 18:59:25'),(125,3,'Accedió a: calificaciones','N/A','2026-06-20 18:59:28'),(126,3,'Accedió a: calificaciones','N/A','2026-06-20 18:59:37'),(127,3,'Accedió a: calificaciones','N/A','2026-06-20 18:59:42'),(128,3,'Accedió a: calificaciones','N/A','2026-06-20 18:59:44'),(129,3,'Accedió a: estudiantes','N/A','2026-06-20 18:59:45'),(130,3,'Accedió a: usuarios','N/A','2026-06-20 18:59:46'),(131,3,'Accedió a: estudiantes','N/A','2026-06-20 18:59:47'),(132,3,'Accedió a: logout','N/A','2026-06-20 18:59:49'),(133,2,'Accedió a: admin_dashboard','N/A','2026-06-20 18:59:59'),(134,2,'Accedió a: estudiantes','N/A','2026-06-20 19:00:01'),(135,2,'Accedió a: calificaciones','N/A','2026-06-20 19:00:02'),(136,2,'Accedió a: usuarios','N/A','2026-06-20 19:00:03'),(137,2,'Accedió a: calificaciones','N/A','2026-06-20 19:00:04'),(138,2,'Accedió a: calificaciones','N/A','2026-06-20 19:06:29'),(139,2,'Accedió a: calificaciones','N/A','2026-06-20 19:06:31'),(140,2,'Accedió a: estudiantes','N/A','2026-06-20 19:06:32'),(141,2,'Accedió a: calificaciones','N/A','2026-06-20 19:06:33'),(142,2,'Accedió a: calificaciones','N/A','2026-06-20 19:06:36'),(143,2,'Accedió a: estudiantes','N/A','2026-06-20 19:06:37'),(144,2,'Accedió a: logout','N/A','2026-06-20 19:06:43'),(145,3,'Accedió a: admin_dashboard','N/A','2026-06-20 19:06:46'),(146,3,'Accedió a: estudiantes','N/A','2026-06-20 19:06:48'),(147,3,'Accedió a: calificaciones','N/A','2026-06-20 19:06:49'),(148,3,'Accedió a: logout','N/A','2026-06-20 19:06:50'),(149,3,'Accedió a: admin_dashboard','N/A','2026-06-21 03:22:20'),(150,3,'Accedió a: estudiantes','N/A','2026-06-21 03:22:30'),(151,3,'Accedió a: calificaciones','N/A','2026-06-21 03:22:37'),(152,3,'Accedió a: calificaciones','N/A','2026-06-21 03:22:40'),(153,3,'Accedió a: usuarios','N/A','2026-06-21 03:22:44'),(154,3,'Accedió a: logout','N/A','2026-06-21 03:22:51'),(155,1,'Accedió a: admin_dashboard','N/A','2026-06-21 03:23:09'),(156,1,'Accedió a: estudiantes','N/A','2026-06-21 03:23:19'),(157,1,'Accedió a: calificaciones','N/A','2026-06-21 03:23:27'),(158,1,'Accedió a: usuarios','N/A','2026-06-21 03:23:28'),(159,1,'Accedió a: usuarios','N/A','2026-06-21 03:23:53'),(160,1,'Accedió a: admin_dashboard','N/A','2026-06-21 03:24:01'),(161,1,'Accedió a: estudiantes','N/A','2026-06-21 03:24:02'),(162,1,'Accedió a: calificaciones','N/A','2026-06-21 03:24:03'),(163,1,'Accedió a: usuarios','N/A','2026-06-21 03:24:04'),(164,1,'Accedió a: logout','N/A','2026-06-21 03:24:05'),(165,1,'Accedió a: admin_dashboard','N/A','2026-06-21 03:26:00'),(166,1,'Accedió a: admin_dashboard','N/A','2026-06-21 03:26:02'),(167,1,'Accedió a: usuarios','N/A','2026-06-21 03:26:03'),(168,1,'Accedió a: usuarios','N/A','2026-06-21 03:26:12'),(169,1,'Accedió a: logout','N/A','2026-06-21 03:26:18'),(170,1,'Accedió a: admin_dashboard','N/A','2026-06-21 03:32:37'),(171,1,'Accedió a: usuarios','N/A','2026-06-21 03:32:39'),(172,1,'Accedió a: usuarios','N/A','2026-06-21 03:32:43'),(173,1,'Accedió a: logout','N/A','2026-06-21 03:33:09'),(174,2,'Accedió a: admin_dashboard','N/A','2026-06-21 03:33:12'),(175,2,'Accedió a: calificaciones','N/A','2026-06-21 03:33:14'),(176,2,'Accedió a: calificaciones','N/A','2026-06-21 03:33:19'),(177,2,'Accedió a: calificaciones','N/A','2026-06-21 03:33:22'),(178,2,'Accedió a: usuarios','N/A','2026-06-21 03:33:22'),(179,2,'Accedió a: calificaciones','N/A','2026-06-21 03:33:23'),(180,2,'Accedió a: estudiantes','N/A','2026-06-21 03:33:23'),(181,2,'Accedió a: calificaciones','N/A','2026-06-21 03:33:24'),(182,2,'Accedió a: calificaciones','N/A','2026-06-21 03:34:24'),(183,2,'Accedió a: calificaciones','N/A','2026-06-21 03:34:27'),(184,2,'Accedió a: calificaciones','N/A','2026-06-21 03:37:16'),(185,2,'Accedió a: usuarios','N/A','2026-06-21 03:37:17'),(186,2,'Accedió a: usuarios','N/A','2026-06-21 03:38:47'),(187,2,'Accedió a: estudiantes','N/A','2026-06-21 03:38:48'),(188,1,'Accedió a: estudiantes','N/A','2026-06-21 04:25:48'),(189,1,'Accedió a: estudiantes','N/A','2026-06-21 04:25:50'),(190,1,'Accedió a: calificaciones','N/A','2026-06-21 04:25:51'),(191,1,'Accedió a: usuarios','N/A','2026-06-21 04:25:52'),(192,1,'Accedió a: admin_dashboard','N/A','2026-06-21 04:25:54'),(193,1,'Accedió a: usuarios','N/A','2026-06-21 04:25:55'),(194,1,'Accedió a: logout','N/A','2026-06-21 04:25:56'),(195,2,'Accedió a: admin_dashboard','N/A','2026-06-21 04:25:59'),(196,2,'Accedió a: estudiantes','N/A','2026-06-21 04:26:00'),(197,2,'Accedió a: calificaciones','N/A','2026-06-21 04:26:01'),(198,2,'Accedió a: estudiantes','N/A','2026-06-21 04:26:02'),(199,2,'Accedió a: calificaciones','N/A','2026-06-21 04:26:03'),(200,2,'Accedió a: logout','N/A','2026-06-21 04:26:50'),(201,2,'Accedió a: admin_dashboard','N/A','2026-06-21 04:26:53'),(202,2,'Accedió a: logout','N/A','2026-06-21 04:26:53'),(203,3,'Accedió a: admin_dashboard','N/A','2026-06-21 04:26:56'),(204,3,'Accedió a: logout','N/A','2026-06-21 04:26:57'),(205,3,'Accedió a: admin_dashboard','N/A','2026-06-22 01:18:35'),(206,3,'Accedió a: logout','N/A','2026-06-22 01:18:36'),(207,3,'Accedió a: admin_dashboard','N/A','2026-06-22 01:19:32'),(208,1,'Accedió a: admin_dashboard','N/A','2026-06-22 01:21:56'),(209,1,'Accedió a: estudiantes','N/A','2026-06-22 01:21:58'),(210,1,'Accedió a: usuarios','N/A','2026-06-22 01:21:59'),(211,1,'Accedió a: usuarios','N/A','2026-06-22 01:23:11'),(212,1,'Accedió a: admin_dashboard','N/A','2026-06-22 01:24:57'),(213,1,'Accedió a: admin_dashboard','N/A','2026-06-22 01:27:17'),(214,1,'Accedió a: logout','N/A','2026-06-22 01:27:18'),(215,2,'Accedió a: admin_dashboard','N/A','2026-06-22 01:27:22'),(216,2,'Accedió a: logout','N/A','2026-06-22 01:27:23'),(217,3,'Accedió a: admin_dashboard','N/A','2026-06-22 01:27:29'),(218,3,'Accedió a: logout','N/A','2026-06-22 01:27:30'),(219,3,'Accedió a: admin_dashboard','N/A','2026-06-22 01:28:08'),(220,3,'Accedió a: logout','N/A','2026-06-22 01:28:09');
/*!40000 ALTER TABLE `bitacora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calificaciones`
--

DROP TABLE IF EXISTS `calificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `calificaciones` (
  `id_calificacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `id_asignatura` int(11) DEFAULT NULL,
  `id_periodo` int(11) DEFAULT NULL,
  `nota` decimal(5,2) NOT NULL,
  `asistencia` int(11) DEFAULT 0,
  `faltas` int(11) DEFAULT 0,
  `tardanzas` int(11) DEFAULT 0,
  PRIMARY KEY (`id_calificacion`),
  UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_asignatura`,`id_periodo`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calificaciones`
--

LOCK TABLES `calificaciones` WRITE;
/*!40000 ALTER TABLE `calificaciones` DISABLE KEYS */;
INSERT INTO `calificaciones` VALUES (1,0,NULL,NULL,85.00,NULL,NULL,NULL),(2,0,NULL,NULL,85.00,0,0,0),(3,1,NULL,NULL,0.00,80,0,0),(4,2,NULL,NULL,0.00,0,10,0),(5,3,NULL,NULL,0.00,0,0,10),(8,5,1,NULL,85.00,85,0,0),(9,6,1,NULL,85.00,85,0,0),(10,5,1,NULL,85.00,85,0,0),(11,6,1,NULL,85.00,85,0,0),(12,5,1,NULL,85.00,85,0,0),(13,6,1,NULL,85.00,85,0,0),(14,5,1,NULL,85.00,85,0,0),(15,6,1,NULL,85.00,85,0,0),(16,5,2,NULL,85.00,0,0,0),(17,6,2,NULL,85.00,0,0,0);
/*!40000 ALTER TABLE `calificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curso`
--

DROP TABLE IF EXISTS `curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `curso` (
  `id_curso` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_curso` varchar(50) NOT NULL,
  PRIMARY KEY (`id_curso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curso`
--

LOCK TABLES `curso` WRITE;
/*!40000 ALTER TABLE `curso` DISABLE KEYS */;
/*!40000 ALTER TABLE `curso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_calificaciones`
--

DROP TABLE IF EXISTS `detalle_calificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_calificaciones` (
  `id_calificacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `lengua_es` decimal(5,2) DEFAULT NULL,
  `matematicas` decimal(5,2) DEFAULT NULL,
  `nat_ciencias` decimal(5,2) DEFAULT NULL,
  `sociales` decimal(5,2) DEFAULT NULL,
  `periodo` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_calificacion`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_calificaciones`
--

LOCK TABLES `detalle_calificaciones` WRITE;
/*!40000 ALTER TABLE `detalle_calificaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_calificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `nom_emp` varchar(50) NOT NULL,
  `ape_emp` varchar(50) NOT NULL,
  `cedula_emp` varchar(15) DEFAULT NULL,
  `tel_emp` varchar(20) DEFAULT NULL,
  `cargo_emp` varchar(50) NOT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `cedula_emp` (`cedula_emp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enfermeria`
--

DROP TABLE IF EXISTS `enfermeria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `enfermeria` (
  `id_atencion` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `fecha_aten` datetime NOT NULL,
  `sintomas` text NOT NULL,
  `medicamento` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_atencion`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enfermeria`
--

LOCK TABLES `enfermeria` WRITE;
/*!40000 ALTER TABLE `enfermeria` DISABLE KEYS */;
/*!40000 ALTER TABLE `enfermeria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiantes`
--

DROP TABLE IF EXISTS `estudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estudiantes` (
  `id_estudiante` int(11) NOT NULL AUTO_INCREMENT,
  `nom_estudiante` varchar(50) NOT NULL,
  `ape_estudiante` varchar(50) NOT NULL,
  `fech_nac` date NOT NULL,
  `grado` varchar(20) DEFAULT NULL,
  `genero` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_estudiante`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiantes`
--

LOCK TABLES `estudiantes` WRITE;
/*!40000 ALTER TABLE `estudiantes` DISABLE KEYS */;
INSERT INTO `estudiantes` VALUES (5,'Carlos','Bustamante','2008-02-12','5to Grado',NULL),(6,'Pedro','Sánchez','2009-04-05','5to Grado',NULL);
/*!40000 ALTER TABLE `estudiantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_medico`
--

DROP TABLE IF EXISTS `historial_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `historial_medico` (
  `id_historial` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `tipo_sangre` varchar(5) DEFAULT NULL,
  `alergias` text DEFAULT NULL,
  `condiciones_cronicas` text DEFAULT NULL,
  `contacto_emergencia` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_historial`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_medico`
--

LOCK TABLES `historial_medico` WRITE;
/*!40000 ALTER TABLE `historial_medico` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `horarios`
--

DROP TABLE IF EXISTS `horarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `horarios` (
  `id_horario` int(11) NOT NULL AUTO_INCREMENT,
  `id_curso` int(11) DEFAULT NULL,
  `id_asignatura` int(11) DEFAULT NULL,
  `id_maestro` int(11) DEFAULT NULL,
  `id_aula` int(11) DEFAULT NULL,
  `id_periodo` int(11) DEFAULT NULL,
  `dia_semana` enum('Lunes','Martes','Mi?rcoles','Jueves','Viernes') NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  PRIMARY KEY (`id_horario`),
  KEY `id_curso` (`id_curso`),
  KEY `id_asignatura` (`id_asignatura`),
  KEY `id_maestro` (`id_maestro`),
  KEY `id_aula` (`id_aula`),
  KEY `id_periodo` (`id_periodo`),
  CONSTRAINT `1` FOREIGN KEY (`id_curso`) REFERENCES `curso` (`id_curso`),
  CONSTRAINT `2` FOREIGN KEY (`id_asignatura`) REFERENCES `asignatura` (`id_asignatura`),
  CONSTRAINT `3` FOREIGN KEY (`id_maestro`) REFERENCES `maestros` (`id_maestro`),
  CONSTRAINT `4` FOREIGN KEY (`id_aula`) REFERENCES `aulas` (`id_aula`),
  CONSTRAINT `5` FOREIGN KEY (`id_periodo`) REFERENCES `periodos_academicos` (`id_periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `horarios`
--

LOCK TABLES `horarios` WRITE;
/*!40000 ALTER TABLE `horarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `horarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maestros`
--

DROP TABLE IF EXISTS `maestros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `maestros` (
  `id_maestro` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_maestro`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maestros`
--

LOCK TABLES `maestros` WRITE;
/*!40000 ALTER TABLE `maestros` DISABLE KEYS */;
/*!40000 ALTER TABLE `maestros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mobiliario`
--

DROP TABLE IF EXISTS `mobiliario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mobiliario` (
  `id_mobiliario` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `estado_conservacion` varchar(50) DEFAULT NULL,
  `ubicacion` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_mobiliario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mobiliario`
--

LOCK TABLES `mobiliario` WRITE;
/*!40000 ALTER TABLE `mobiliario` DISABLE KEYS */;
/*!40000 ALTER TABLE `mobiliario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periodos_academicos`
--

DROP TABLE IF EXISTS `periodos_academicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `periodos_academicos` (
  `id_periodo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_periodo` varchar(50) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  PRIMARY KEY (`id_periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periodos_academicos`
--

LOCK TABLES `periodos_academicos` WRITE;
/*!40000 ALTER TABLE `periodos_academicos` DISABLE KEYS */;
/*!40000 ALTER TABLE `periodos_academicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos_bano`
--

DROP TABLE IF EXISTS `permisos_bano`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permisos_bano` (
  `id_permiso_bano` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `fecha_hora` datetime NOT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_permiso_bano`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos_bano`
--

LOCK TABLES `permisos_bano` WRITE;
/*!40000 ALTER TABLE `permisos_bano` DISABLE KEYS */;
/*!40000 ALTER TABLE `permisos_bano` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `psicologia`
--

DROP TABLE IF EXISTS `psicologia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `psicologia` (
  `id_psicologia` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `fecha_consulta` date NOT NULL,
  `motivo_consulta` text NOT NULL,
  `cciones_tomadas` text DEFAULT NULL,
  PRIMARY KEY (`id_psicologia`),
  KEY `id_estudiante` (`id_estudiante`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `psicologia`
--

LOCK TABLES `psicologia` WRITE;
/*!40000 ALTER TABLE `psicologia` DISABLE KEYS */;
/*!40000 ALTER TABLE `psicologia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reportes_disciplina`
--

DROP TABLE IF EXISTS `reportes_disciplina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reportes_disciplina` (
  `id_reporte` int(11) NOT NULL AUTO_INCREMENT,
  `id_estudiante` int(11) DEFAULT NULL,
  `id_maestro` int(11) DEFAULT NULL,
  `fecha` date NOT NULL,
  `descripcion` text NOT NULL,
  `sancion_propuesta` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_reporte`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_maestro` (`id_maestro`),
  CONSTRAINT `1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`),
  CONSTRAINT `2` FOREIGN KEY (`id_maestro`) REFERENCES `maestros` (`id_maestro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reportes_disciplina`
--

LOCK TABLES `reportes_disciplina` WRITE;
/*!40000 ALTER TABLE `reportes_disciplina` DISABLE KEYS */;
/*!40000 ALTER TABLE `reportes_disciplina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(50) NOT NULL,
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tutores`
--

DROP TABLE IF EXISTS `tutores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tutores` (
  `id_tutor` int(11) NOT NULL AUTO_INCREMENT,
  `nom_tutor` varchar(50) NOT NULL,
  `ape_tutor` varchar(50) NOT NULL,
  `cedula_tutor` varchar(15) NOT NULL,
  `tel_tutor` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_tutor`),
  UNIQUE KEY `cedula_tutor` (`cedula_tutor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tutores`
--

LOCK TABLES `tutores` WRITE;
/*!40000 ALTER TABLE `tutores` DISABLE KEYS */;
/*!40000 ALTER TABLE `tutores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_rol` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `id_referencia_persona` int(11) NOT NULL,
  `estado` enum('Activo','Inactivo') DEFAULT 'Activo',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,1,'Admin','administracion2026','admin@edutech.edu.do',1,'Activo'),(2,2,'Estudiantes','estudiantes2026','estudiante@edutech.edu.do',2,'Activo'),(3,3,'Profesores','profesores2026','profesor@edutech.edu.do',3,'Activo');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-21 22:12:02
