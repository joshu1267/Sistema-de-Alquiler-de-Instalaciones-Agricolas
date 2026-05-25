-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: alquiler_agricola
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `articulo`
--

DROP TABLE IF EXISTS `articulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articulo` (
  `id` varchar(10) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `tipo` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articulo`
--

LOCK TABLES `articulo` WRITE;
/*!40000 ALTER TABLE `articulo` DISABLE KEYS */;
INSERT INTO `articulo` VALUES ('ART001','Alimento Cerdo','Insumo'),('ART002','Vacuna A','Medicamento'),('ART003','Vacuna B','Medicamento'),('ART004','Desinfectante','Limpieza'),('ART005','Comedero plastico','Equipamiento');
/*!40000 ALTER TABLE `articulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bodega`
--

DROP TABLE IF EXISTS `bodega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bodega` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bodega`
--

LOCK TABLES `bodega` WRITE;
/*!40000 ALTER TABLE `bodega` DISABLE KEYS */;
INSERT INTO `bodega` VALUES (1,'Bodega Norte'),(2,'Bodega Sur'),(3,'Bodega Central'),(4,'Bodega Este'),(5,'Bodega Oeste');
/*!40000 ALTER TABLE `bodega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bodega_articulo`
--

DROP TABLE IF EXISTS `bodega_articulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bodega_articulo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipo_movimiento` enum('Entrada','Salida') NOT NULL,
  `fecha` date NOT NULL,
  `cantidad` int NOT NULL,
  `id_bodega` varchar(10) NOT NULL,
  `id_articulo` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_articulo` (`id_articulo`),
  CONSTRAINT `bodega_articulo_ibfk_1` FOREIGN KEY (`id_articulo`) REFERENCES `articulo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bodega_articulo`
--

LOCK TABLES `bodega_articulo` WRITE;
/*!40000 ALTER TABLE `bodega_articulo` DISABLE KEYS */;
INSERT INTO `bodega_articulo` VALUES (1,'Entrada','2025-01-05',100,'1','ART001'),(2,'Entrada','2025-01-10',50,'1','ART002'),(3,'Salida','2025-02-01',20,'1','ART001'),(4,'Entrada','2025-02-10',80,'2','ART003'),(5,'Salida','2025-03-05',15,'2','ART003'),(6,'Entrada','2025-03-01',30,'3','ART004'),(7,'Entrada','2025-04-01',10,'4','ART005'),(8,'Salida','2025-04-15',5,'4','ART005');
/*!40000 ALTER TABLE `bodega_articulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cerdo`
--

DROP TABLE IF EXISTS `cerdo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cerdo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `arete` varchar(10) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `raza` varchar(10) DEFAULT NULL,
  `ci_cliente` varchar(10) NOT NULL,
  `id_chanchera` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `arete` (`arete`),
  KEY `ci_cliente` (`ci_cliente`),
  CONSTRAINT `cerdo_ibfk_1` FOREIGN KEY (`ci_cliente`) REFERENCES `cliente` (`ci`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cerdo`
--

LOCK TABLES `cerdo` WRITE;
/*!40000 ALTER TABLE `cerdo` DISABLE KEYS */;
INSERT INTO `cerdo` VALUES (1,'225566','2024-03-10','Landrace','1104567890','2'),(2,'223344','2024-05-22','Duroc','1104567890','2'),(3,'220099','2023-11-01','Yorkshire','1104567891','4'),(4,'223377','2024-01-15','Pietrain','1104567892','2'),(5,'228899','2024-07-08','Landrace','1104567893','4');
/*!40000 ALTER TABLE `cerdo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chanchera`
--

DROP TABLE IF EXISTS `chanchera`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chanchera` (
  `id` int NOT NULL AUTO_INCREMENT,
  `capacidad` int NOT NULL,
  `estado` enum('Libre','Ocupada') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chanchera`
--

LOCK TABLES `chanchera` WRITE;
/*!40000 ALTER TABLE `chanchera` DISABLE KEYS */;
INSERT INTO `chanchera` VALUES (1,20,'Libre'),(2,15,'Ocupada'),(3,30,'Libre'),(4,25,'Ocupada'),(5,10,'Libre');
/*!40000 ALTER TABLE `chanchera` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `ci` varchar(10) NOT NULL,
  `nombres` varchar(20) NOT NULL,
  `apellidos` varchar(20) NOT NULL,
  `calle_principal` varchar(25) DEFAULT NULL,
  `calle_secundaria` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`ci`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES ('1104567890','Carlos','Rios','Av. Loja','Sucre'),('1104567891','Maria','Gutierrez','Av. Iberia','Bolivar'),('1104567892','Pedro','Salinas','Calle 10 de Agosto',NULL),('1104567893','Ana','Morocho','Av. universitaria','Olmedo'),('1104567894','Luis','Fernandez','Calle Colon','Sucre');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_articulo`
--

DROP TABLE IF EXISTS `cliente_articulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_articulo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cantidad` int NOT NULL,
  `id_articulo` varchar(10) NOT NULL,
  `ci_cliente` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_articulo` (`id_articulo`),
  KEY `ci_cliente` (`ci_cliente`),
  CONSTRAINT `cliente_articulo_ibfk_1` FOREIGN KEY (`id_articulo`) REFERENCES `articulo` (`id`),
  CONSTRAINT `cliente_articulo_ibfk_2` FOREIGN KEY (`ci_cliente`) REFERENCES `cliente` (`ci`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_articulo`
--

LOCK TABLES `cliente_articulo` WRITE;
/*!40000 ALTER TABLE `cliente_articulo` DISABLE KEYS */;
INSERT INTO `cliente_articulo` VALUES (1,10,'ART001','1104567890'),(2,5,'ART002','1104567890'),(3,8,'ART001','1104567891'),(4,3,'ART003','1104567892'),(5,6,'ART004','1104567893'),(6,2,'ART005','1104567894');
/*!40000 ALTER TABLE `cliente_articulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_bodega`
--

DROP TABLE IF EXISTS `cliente_bodega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_bodega` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `renta_total` float NOT NULL,
  `ci_cliente` varchar(10) NOT NULL,
  `id_bodega` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ci_cliente` (`ci_cliente`),
  CONSTRAINT `cliente_bodega_ibfk_1` FOREIGN KEY (`ci_cliente`) REFERENCES `cliente` (`ci`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_bodega`
--

LOCK TABLES `cliente_bodega` WRITE;
/*!40000 ALTER TABLE `cliente_bodega` DISABLE KEYS */;
INSERT INTO `cliente_bodega` VALUES (1,'2025-01-01','2025-12-31',1200,'1104567890','1'),(2,'2025-02-01','2025-08-01',600,'1104567891','2'),(3,'2025-03-15','2025-09-15',700,'1104567892','3'),(4,'2025-01-20','2025-07-20',550,'1104567893','4'),(5,'2025-05-01','2025-11-01',800,'1104567894','5');
/*!40000 ALTER TABLE `cliente_bodega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_chanchera`
--

DROP TABLE IF EXISTS `cliente_chanchera`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_chanchera` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `renta_total` float NOT NULL,
  `ci_cliente` varchar(10) NOT NULL,
  `id_chanchera` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ci_cliente` (`ci_cliente`),
  CONSTRAINT `cliente_chanchera_ibfk_1` FOREIGN KEY (`ci_cliente`) REFERENCES `cliente` (`ci`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_chanchera`
--

LOCK TABLES `cliente_chanchera` WRITE;
/*!40000 ALTER TABLE `cliente_chanchera` DISABLE KEYS */;
INSERT INTO `cliente_chanchera` VALUES (1,'2025-01-01','2025-06-30',600,'1104567890','2'),(2,'2025-03-01','2025-09-01',750,'1104567891','4'),(3,'2025-05-01','2025-12-31',900,'1104567892','2'),(4,'2025-02-15','2025-08-15',500,'1104567893','4'),(5,'2025-04-01','2025-10-01',650,'1104567894','2');
/*!40000 ALTER TABLE `cliente_chanchera` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_telefono`
--

DROP TABLE IF EXISTS `cliente_telefono`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_telefono` (
  `telefono` varchar(15) NOT NULL,
  `ci_cliente` varchar(10) NOT NULL,
  PRIMARY KEY (`telefono`,`ci_cliente`),
  UNIQUE KEY `telefono` (`telefono`),
  KEY `ci_cliente` (`ci_cliente`),
  CONSTRAINT `cliente_telefono_ibfk_1` FOREIGN KEY (`ci_cliente`) REFERENCES `cliente` (`ci`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_telefono`
--

LOCK TABLES `cliente_telefono` WRITE;
/*!40000 ALTER TABLE `cliente_telefono` DISABLE KEYS */;
INSERT INTO `cliente_telefono` VALUES ('0991234567','1104567890'),('0976543210','1104567891'),('0987654321','1104567891'),('0965432109','1104567892'),('0954321098','1104567893'),('0943210987','1104567894');
/*!40000 ALTER TABLE `cliente_telefono` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-24 21:55:16
