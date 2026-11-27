CREATE DATABASE  IF NOT EXISTS `nena` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `nena`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: nena
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alimentacao`
--

DROP TABLE IF EXISTS `alimentacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alimentacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_alimentacao` datetime DEFAULT NULL,
  `tipo` varchar(255) DEFAULT NULL,
  `quantidade` varchar(255) DEFAULT NULL,
  `observacao` varchar(255) DEFAULT NULL,
  `seio` varchar(255) DEFAULT NULL,
  `duracao` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  `tipo_alimentacao_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_alimentacao_bebe_id` (`bebe_id`),
  KEY `fk_alimentacao_tipo_alimentacao_id` (`tipo_alimentacao_id`),
  CONSTRAINT `fk_alimentacao_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`),
  CONSTRAINT `fk_alimentacao_tipo_alimentacao_id` FOREIGN KEY (`tipo_alimentacao_id`) REFERENCES `tipo_alimentacao` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alimentacao`
--

LOCK TABLES `alimentacao` WRITE;
/*!40000 ALTER TABLE `alimentacao` DISABLE KEYS */;
INSERT INTO `alimentacao` VALUES (2,'2026-11-24 00:00:00',NULL,'180',NULL,NULL,NULL,2,1);
/*!40000 ALTER TABLE `alimentacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_amamentacao_valida` BEFORE INSERT ON `alimentacao` FOR EACH ROW BEGIN
		IF NEW.tipo_alimentacao_id = (SELECT id FROM tipo_alimentacao WHERE nome = 'Amamentação') THEN
			IF NEW.seio IS NULL THEN
				SIGNAL SQLSTATE '45000'
				SET MESSAGE_TEXT = 'Por favor, insira o lado do seio.';
			END IF;
		END IF;
	END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro_alimentacao` AFTER INSERT ON `alimentacao` FOR EACH ROW BEGIN
	INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, 'Novo registro de alimentação!'
        FROM relacao
        WHERE relacao.bebe_id = NEW.bebe_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro` AFTER INSERT ON `alimentacao` FOR EACH ROW BEGIN
		INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
			SELECT responsavel_id, bebe_id, 'Novo registro de alimentação!'
			FROM relacao
			WHERE relacao.bebe_id = NEW.bebe_id;
	END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `altura_peso`
--

DROP TABLE IF EXISTS `altura_peso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `altura_peso` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data` datetime DEFAULT NULL,
  `peso` decimal(10,2) DEFAULT NULL,
  `altura` decimal(10,2) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_altura_peso_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_altura_peso_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `altura_peso`
--

LOCK TABLES `altura_peso` WRITE;
/*!40000 ALTER TABLE `altura_peso` DISABLE KEYS */;
INSERT INTO `altura_peso` VALUES (1,'2026-08-01 09:00:00',3.60,51.00,2),(2,'2026-09-01 09:00:00',4.80,55.50,2),(3,'2026-10-01 09:00:00',5.90,59.00,2),(4,'2026-11-01 09:00:00',6.80,62.50,2);
/*!40000 ALTER TABLE `altura_peso` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_alturapeso_valida` BEFORE INSERT ON `altura_peso` FOR EACH ROW BEGIN
		IF NEW.altura <= 0 OR peso <= 0 THEN
			SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'A altura e/ou o peso devem ser maiores do que 0';
		END IF;
	END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `bebe`
--

DROP TABLE IF EXISTS `bebe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bebe` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `sexo` varchar(255) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `criado_por_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_bebe_criado_por_id` (`criado_por_id`),
  CONSTRAINT `fk_bebe_criado_por_id` FOREIGN KEY (`criado_por_id`) REFERENCES `responsaveis` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bebe`
--

LOCK TABLES `bebe` WRITE;
/*!40000 ALTER TABLE `bebe` DISABLE KEYS */;
INSERT INTO `bebe` VALUES (2,'Elena Herreira','Feminino','2026-09-11',NULL);
/*!40000 ALTER TABLE `bebe` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_bebe_delete` BEFORE DELETE ON `bebe` FOR EACH ROW BEGIN
	IF @responsavel_id IS NULL OR NOT EXISTS ( SELECT * FROM bebe
											   WHERE id = OLD.id
                                               AND criado_por_id = @responsavel_id) THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Apenas quem cadastrou o usuário pode exclui-lo!';
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `documento`
--

DROP TABLE IF EXISTS `documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `url` varchar(255) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `upload` datetime DEFAULT NULL,
  `tipo_documento_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_documento_tipo_documento_id` (`tipo_documento_id`),
  CONSTRAINT `fk_documento_tipo_documento_id` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipo_documento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento`
--

LOCK TABLES `documento` WRITE;
/*!40000 ALTER TABLE `documento` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_evento` datetime DEFAULT NULL,
  `local` varchar(255) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_eventos_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_eventos_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro_evento` AFTER INSERT ON `eventos` FOR EACH ROW BEGIN
	INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, 'Um novo evento foi registrado'
        FROM relacao
        WHERE relacao.bebe_id = NEW.bebe_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `fraldas`
--

DROP TABLE IF EXISTS `fraldas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fraldas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data` datetime DEFAULT NULL,
  `coco` tinyint(1) DEFAULT NULL,
  `observacao` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_fraldas_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_fraldas_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fraldas`
--

LOCK TABLES `fraldas` WRITE;
/*!40000 ALTER TABLE `fraldas` DISABLE KEYS */;
INSERT INTO `fraldas` VALUES (1,'2026-11-24 06:00:00',0,'xixi',2),(2,'2026-11-24 09:30:00',1,'coco',2),(3,'2026-11-24 13:15:00',0,'xixi',2),(4,'2026-11-24 16:00:00',0,'xixi',2);
/*!40000 ALTER TABLE `fraldas` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro_fralda` AFTER INSERT ON `fraldas` FOR EACH ROW BEGIN
	INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, 'Novo registro de troca de fralda!'
        FROM relacao
        WHERE relacao.bebe_id = NEW.bebe_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `leite_armazenado`
--

DROP TABLE IF EXISTS `leite_armazenado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leite_armazenado` (
  `id` int NOT NULL AUTO_INCREMENT,
  `quantidade` decimal(10,2) DEFAULT NULL,
  `situacao` tinyint(1) DEFAULT NULL,
  `data_extracao` datetime DEFAULT NULL,
  `data_validade` datetime DEFAULT NULL,
  `data_utilizacao` datetime DEFAULT NULL,
  `responsaveis_id` int DEFAULT NULL,
  `tipo_armazenamento_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_leite_armazenado_responsaveis_id` (`responsaveis_id`),
  KEY `fk_leite_armazenado_tipo_armazenamento_id` (`tipo_armazenamento_id`),
  CONSTRAINT `fk_leite_armazenado_responsaveis_id` FOREIGN KEY (`responsaveis_id`) REFERENCES `responsaveis` (`id`),
  CONSTRAINT `fk_leite_armazenado_tipo_armazenamento_id` FOREIGN KEY (`tipo_armazenamento_id`) REFERENCES `tipo_armazenamento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leite_armazenado`
--

LOCK TABLES `leite_armazenado` WRITE;
/*!40000 ALTER TABLE `leite_armazenado` DISABLE KEYS */;
INSERT INTO `leite_armazenado` VALUES (1,100.00,NULL,'2026-11-26 22:04:00','2026-12-11 22:04:00',NULL,1,1),(2,100.00,NULL,'2026-10-06 22:04:00','2026-10-07 10:04:00',NULL,1,2),(3,100.00,NULL,'2026-11-24 22:05:00','2026-11-25 10:05:00',NULL,1,2),(4,100.00,NULL,'2026-11-26 22:50:00','2026-11-27 10:50:00',NULL,1,2),(5,250.00,NULL,'2026-11-26 22:53:00','2026-11-27 10:53:00',NULL,1,2),(6,200.00,NULL,'2026-11-26 23:16:00','2026-12-11 23:16:00',NULL,1,1);
/*!40000 ALTER TABLE `leite_armazenado` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_leite_validade` BEFORE INSERT ON `leite_armazenado` FOR EACH ROW BEGIN 
		IF NEW.tipo_armazenamento_id = (SELECT id FROM tipo_armazenamento
										WHERE nome = 'Freezer/Congelador') THEN
			SET NEW.data_validade = ADDDATE(NEW.data_extracao, INTERVAL 15 DAY);
		END IF;
		
		IF NEW.tipo_armazenamento_id = (SELECT id FROM tipo_armazenamento
										WHERE nome = 'Geladeira') THEN
		   SET NEW.data_validade = ADDDATE(NEW.data_extracao, INTERVAL 12 HOUR);
		END IF;
	END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `mae`
--

DROP TABLE IF EXISTS `mae`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mae` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `saldo_leite` decimal(10,2) DEFAULT NULL,
  `ultima_atualizacao` datetime DEFAULT NULL,
  `tipo_armazenamento_id` int DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_mae_tipo_armazenamento_id` (`tipo_armazenamento_id`),
  KEY `fk_mae_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_mae_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`),
  CONSTRAINT `fk_mae_tipo_armazenamento_id` FOREIGN KEY (`tipo_armazenamento_id`) REFERENCES `tipo_armazenamento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mae`
--

LOCK TABLES `mae` WRITE;
/*!40000 ALTER TABLE `mae` DISABLE KEYS */;
/*!40000 ALTER TABLE `mae` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicamentos`
--

DROP TABLE IF EXISTS `medicamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicamentos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `dose` varchar(255) DEFAULT NULL,
  `frequencia` varchar(255) DEFAULT NULL,
  `inicio` date DEFAULT NULL,
  `horario` time DEFAULT NULL,
  `fim` date DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  `tipo_medicamento_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_medicamentos_bebe_id` (`bebe_id`),
  KEY `fk_medicamentos_tipo_medicamento_id` (`tipo_medicamento_id`),
  CONSTRAINT `fk_medicamentos_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`),
  CONSTRAINT `fk_medicamentos_tipo_medicamento_id` FOREIGN KEY (`tipo_medicamento_id`) REFERENCES `tipo_medicamento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicamentos`
--

LOCK TABLES `medicamentos` WRITE;
/*!40000 ALTER TABLE `medicamentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `medicamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacao`
--

DROP TABLE IF EXISTS `notificacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `responsavel_id` int NOT NULL,
  `bebe_id` int NOT NULL,
  `mensagem` varchar(255) NOT NULL,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `lida` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `fk_notificacao_responsavel` (`responsavel_id`),
  KEY `fk_notificacao_bebe` (`bebe_id`),
  CONSTRAINT `fk_notificacao_bebe` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`),
  CONSTRAINT `fk_notificacao_responsavel` FOREIGN KEY (`responsavel_id`) REFERENCES `responsaveis` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacao`
--

LOCK TABLES `notificacao` WRITE;
/*!40000 ALTER TABLE `notificacao` DISABLE KEYS */;
INSERT INTO `notificacao` VALUES (1,2,2,'Novo registro de alimentação!','2026-11-24 08:47:35',0),(2,2,2,'Novo registro de troca de fralda!','2026-11-24 10:18:42',0),(3,2,2,'Novo registro de troca de fralda!','2026-11-24 10:18:42',0),(4,2,2,'Novo registro de troca de fralda!','2026-11-24 10:18:42',0),(5,2,2,'Novo registro de troca de fralda!','2026-11-24 10:18:42',0),(6,2,2,'Novo registro de sono!','2026-11-26 21:08:53',0),(7,2,2,'Novo registro de sono!','2026-11-26 23:47:45',0);
/*!40000 ALTER TABLE `notificacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relacao`
--

DROP TABLE IF EXISTS `relacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  `responsavel_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_relacao_bebe_id` (`bebe_id`),
  KEY `fk_relacao_responsavel_id` (`responsavel_id`),
  CONSTRAINT `fk_relacao_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`),
  CONSTRAINT `fk_relacao_responsavel_id` FOREIGN KEY (`responsavel_id`) REFERENCES `responsaveis` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relacao`
--

LOCK TABLES `relacao` WRITE;
/*!40000 ALTER TABLE `relacao` DISABLE KEYS */;
INSERT INTO `relacao` VALUES (6,'Pai',2,2);
/*!40000 ALTER TABLE `relacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responsaveis`
--

DROP TABLE IF EXISTS `responsaveis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `responsaveis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responsaveis`
--

LOCK TABLES `responsaveis` WRITE;
/*!40000 ALTER TABLE `responsaveis` DISABLE KEYS */;
INSERT INTO `responsaveis` VALUES (1,'Ana Carolina Herreira','ana.herreira@email.com','11 987654321'),(2,'Paulo Pedro Herreira','pedroherreira@email.com','11 987654321');
/*!40000 ALTER TABLE `responsaveis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responsaveis_documento`
--

DROP TABLE IF EXISTS `responsaveis_documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `responsaveis_documento` (
  `responsaveis_id` int NOT NULL,
  `documento_id` int NOT NULL,
  PRIMARY KEY (`responsaveis_id`,`documento_id`),
  KEY `fk_responsaveis_documento_documento_id` (`documento_id`),
  CONSTRAINT `fk_responsaveis_documento_documento_id` FOREIGN KEY (`documento_id`) REFERENCES `documento` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_responsaveis_documento_responsaveis_id` FOREIGN KEY (`responsaveis_id`) REFERENCES `responsaveis` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responsaveis_documento`
--

LOCK TABLES `responsaveis_documento` WRITE;
/*!40000 ALTER TABLE `responsaveis_documento` DISABLE KEYS */;
/*!40000 ALTER TABLE `responsaveis_documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sintomas`
--

DROP TABLE IF EXISTS `sintomas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sintomas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data` datetime DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_sintomas_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_sintomas_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sintomas`
--

LOCK TABLES `sintomas` WRITE;
/*!40000 ALTER TABLE `sintomas` DISABLE KEYS */;
/*!40000 ALTER TABLE `sintomas` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro_sintoma` AFTER INSERT ON `sintomas` FOR EACH ROW BEGIN
	INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, 'Um novo registro de sintoma foi feito.'
        FROM relacao
        WHERE relacao.bebe_id = NEW.bebe_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sono`
--

DROP TABLE IF EXISTS `sono`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sono` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inicio_do_sono` datetime DEFAULT NULL,
  `fim_do_sono` datetime DEFAULT NULL,
  `observacao` varchar(255) DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_sono_bebe_id` (`bebe_id`),
  CONSTRAINT `fk_sono_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sono`
--

LOCK TABLES `sono` WRITE;
/*!40000 ALTER TABLE `sono` DISABLE KEYS */;
INSERT INTO `sono` VALUES (3,'2026-11-26 20:00:00','2026-11-26 21:00:00','Acordou para mamar.',2),(4,'2026-11-26 22:00:00','2026-11-27 00:30:00','',2);
/*!40000 ALTER TABLE `sono` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_sono_validacao` BEFORE INSERT ON `sono` FOR EACH ROW BEGIN
    IF NEW.fim_do_sono <= NEW.inicio_do_sono THEN
       SIGNAL SQLSTATE '45000'
       SET MESSAGE_TEXT = 'O fim do sono deve ser maior que o inicio.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_notifica_registro_sono` AFTER INSERT ON `sono` FOR EACH ROW BEGIN
	INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, 'Novo registro de sono!'
        FROM relacao
        WHERE relacao.bebe_id = NEW.bebe_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tipo_alimentacao`
--

DROP TABLE IF EXISTS `tipo_alimentacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_alimentacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_alimentacao`
--

LOCK TABLES `tipo_alimentacao` WRITE;
/*!40000 ALTER TABLE `tipo_alimentacao` DISABLE KEYS */;
INSERT INTO `tipo_alimentacao` VALUES (1,'Fórmula');
/*!40000 ALTER TABLE `tipo_alimentacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_tipo_alimentacao_unico` BEFORE INSERT ON `tipo_alimentacao` FOR EACH ROW BEGIN 
	IF NEW.nome IN (SELECT nome FROM tipo_alimentacao) THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Este tipo de alimentação já está cadastrado.';
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tipo_armazenamento`
--

DROP TABLE IF EXISTS `tipo_armazenamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_armazenamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `prazo` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_armazenamento`
--

LOCK TABLES `tipo_armazenamento` WRITE;
/*!40000 ALTER TABLE `tipo_armazenamento` DISABLE KEYS */;
INSERT INTO `tipo_armazenamento` VALUES (1,'Freezer/Congelador',15),(2,'Geladeira',12);
/*!40000 ALTER TABLE `tipo_armazenamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_documento`
--

DROP TABLE IF EXISTS `tipo_documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_documento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_documento`
--

LOCK TABLES `tipo_documento` WRITE;
/*!40000 ALTER TABLE `tipo_documento` DISABLE KEYS */;
/*!40000 ALTER TABLE `tipo_documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_eventos`
--

DROP TABLE IF EXISTS `tipo_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_eventos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `eventos_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_tipo_eventos_eventos_id` (`eventos_id`),
  CONSTRAINT `fk_tipo_eventos_eventos_id` FOREIGN KEY (`eventos_id`) REFERENCES `eventos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_eventos`
--

LOCK TABLES `tipo_eventos` WRITE;
/*!40000 ALTER TABLE `tipo_eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tipo_eventos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_tipo_evento_unico` BEFORE INSERT ON `tipo_eventos` FOR EACH ROW BEGIN 
	IF NEW.nome IN (SELECT nome FROM tipo_evento) THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Este tipo de evento já está cadastrado.';
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `tipo_medicamento`
--

DROP TABLE IF EXISTS `tipo_medicamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_medicamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_medicamento`
--

LOCK TABLES `tipo_medicamento` WRITE;
/*!40000 ALTER TABLE `tipo_medicamento` DISABLE KEYS */;
/*!40000 ALTER TABLE `tipo_medicamento` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_tipo_medicamento_unico` BEFORE INSERT ON `tipo_medicamento` FOR EACH ROW BEGIN 
	IF NEW.nome IN (SELECT nome FROM tipo_medicamento) THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Este tipo de medicamento já está cadastrado.';
	END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `vacina`
--

DROP TABLE IF EXISTS `vacina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vacina` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `dose` varchar(255) DEFAULT NULL,
  `data_prevista` datetime DEFAULT NULL,
  `data_aplicacao` datetime DEFAULT NULL,
  `bebe_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_vacina_bebe_nome_dose` (`bebe_id`,`nome`,`dose`),
  CONSTRAINT `fk_vacina_bebe_id` FOREIGN KEY (`bebe_id`) REFERENCES `bebe` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vacina`
--

LOCK TABLES `vacina` WRITE;
/*!40000 ALTER TABLE `vacina` DISABLE KEYS */;
/*!40000 ALTER TABLE `vacina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_acesso_bebe`
--

DROP TABLE IF EXISTS `vw_acesso_bebe`;
/*!50001 DROP VIEW IF EXISTS `vw_acesso_bebe`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_acesso_bebe` AS SELECT 
 1 AS `bebe_id`,
 1 AS `bebe`,
 1 AS `responsavel_id`,
 1 AS `responsavel`,
 1 AS `tipo`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_carteira_vacinacao`
--

DROP TABLE IF EXISTS `vw_carteira_vacinacao`;
/*!50001 DROP VIEW IF EXISTS `vw_carteira_vacinacao`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_carteira_vacinacao` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `nome`,
 1 AS `dose`,
 1 AS `data_prevista`,
 1 AS `data_aplicacao`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_documentos_responsavel`
--

DROP TABLE IF EXISTS `vw_documentos_responsavel`;
/*!50001 DROP VIEW IF EXISTS `vw_documentos_responsavel`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_documentos_responsavel` AS SELECT 
 1 AS `responsaveis_id`,
 1 AS `responsavel`,
 1 AS `documento_id`,
 1 AS `titulo`,
 1 AS `url`,
 1 AS `upload`,
 1 AS `tipo_documento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_duracao_sono`
--

DROP TABLE IF EXISTS `vw_duracao_sono`;
/*!50001 DROP VIEW IF EXISTS `vw_duracao_sono`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_duracao_sono` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `inicio_do_sono`,
 1 AS `fim_do_sono`,
 1 AS `duracao_min`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_eventos_proximos`
--

DROP TABLE IF EXISTS `vw_eventos_proximos`;
/*!50001 DROP VIEW IF EXISTS `vw_eventos_proximos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_eventos_proximos` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `data_evento`,
 1 AS `local`,
 1 AS `descricao`,
 1 AS `nome`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_imc`
--

DROP TABLE IF EXISTS `vw_imc`;
/*!50001 DROP VIEW IF EXISTS `vw_imc`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_imc` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `data`,
 1 AS `peso`,
 1 AS `altura`,
 1 AS `imc`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_intervalo_fraldas`
--

DROP TABLE IF EXISTS `vw_intervalo_fraldas`;
/*!50001 DROP VIEW IF EXISTS `vw_intervalo_fraldas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_intervalo_fraldas` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `data`,
 1 AS `troca_anterior`,
 1 AS `intervalo_min`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_leite_vencendo`
--

DROP TABLE IF EXISTS `vw_leite_vencendo`;
/*!50001 DROP VIEW IF EXISTS `vw_leite_vencendo`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_leite_vencendo` AS SELECT 
 1 AS `id`,
 1 AS `responsaveis_id`,
 1 AS `tipo_armazenamento_id`,
 1 AS `tipo_armazenamento`,
 1 AS `quantidade`,
 1 AS `data_validade`,
 1 AS `horas_restantes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_medicamentos_ativos`
--

DROP TABLE IF EXISTS `vw_medicamentos_ativos`;
/*!50001 DROP VIEW IF EXISTS `vw_medicamentos_ativos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_medicamentos_ativos` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `nome`,
 1 AS `tipo_medicamento`,
 1 AS `dose`,
 1 AS `frequencia`,
 1 AS `horario`,
 1 AS `inicio`,
 1 AS `fim`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_rotina_bebe`
--

DROP TABLE IF EXISTS `vw_rotina_bebe`;
/*!50001 DROP VIEW IF EXISTS `vw_rotina_bebe`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_rotina_bebe` AS SELECT 
 1 AS `bebe_id`,
 1 AS `tipo_registro`,
 1 AS `data_hora`,
 1 AS `detalhe`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_saldo_leite`
--

DROP TABLE IF EXISTS `vw_saldo_leite`;
/*!50001 DROP VIEW IF EXISTS `vw_saldo_leite`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_saldo_leite` AS SELECT 
 1 AS `responsaveis_id`,
 1 AS `tipo_armazenamento_id`,
 1 AS `tipo_armazenamento`,
 1 AS `saldo_leite`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_sono_duracao`
--

DROP TABLE IF EXISTS `vw_sono_duracao`;
/*!50001 DROP VIEW IF EXISTS `vw_sono_duracao`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_sono_duracao` AS SELECT 
 1 AS `id`,
 1 AS `bebe_id`,
 1 AS `inicio_do_sono`,
 1 AS `fim_do_sono`,
 1 AS `duracao_min`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'nena'
--

--
-- Dumping routines for database 'nena'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_cadastrar_bebe` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cadastrar_bebe`(
		IN  p_nome 			  VARCHAR(255),
		IN  p_sexo 			  VARCHAR(255),
		IN  p_data_nascimento DATE,
		IN  p_responsavel_id  INT,
		OUT p_bebe_id 		  INT)
BEGIN
		DECLARE EXIT HANDLER FOR SQLEXCEPTION -- ESSE BLOCO ACONTECE SE ACONTECER ALGUM ERRO
		BEGIN
			ROLLBACK; -- DESFAZ TUDO O QUE FOI CRIADO
			RESIGNAL; -- DESTINA O ERRO A QUEM CHAMOU A PROCEDURE
		END;
		
	START TRANSACTION;
		INSERT INTO bebe (nome, sexo, data_nascimento)
		VALUES (p_nome, p_sexo, p_data_nascimento);
		SET p_bebe_id = last_insert_id(); -- atribui para a variável p_bebe_id o id do bebe que foi acabado de criar
		
		INSERT INTO relacao (tipo, bebe_id, responsavel_id)
		VALUES ('Primário', p_bebe_id, p_responsavel_id);
	COMMIT;
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_compartilhar_bebe` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_compartilhar_bebe`(
		IN p_bebe_id 				INT,
        IN p_responsavel_origem_id  INT,
        IN p_responsavel_destino_id INT)
BEGIN
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
			BEGIN
				ROLLBACK;
                RESIGNAL;
			END;
		
        START TRANSACTION;
			IF NOT EXISTS (SELECT * FROM bebe WHERE id = p_bebe_id) THEN
				SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bebê não encontrado.';
			END IF;
            
            IF NOT EXISTS (SELECT * FROM responsaveis WHERE  id = p_responsavel_destino_id) THEN
				SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Usuário não encontrado';
			END IF;
			
            IF NOT EXISTS (SELECT * FROM relacao
						   WHERE bebe_id = p_bebe_id
                             AND responsavel_id = p_responsavel_origem_id
                             AND tipo = 'Primário') THEN
				SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Apenas o usuário que cadastrou o bebê pode compartilhá-lo!';
            END IF;
            
			INSERT INTO relacao (tipo, bebe_id, responsavel_id)
            VALUES ('Secundário', p_bebe_id, p_responsavel_id);
		COMMIT;
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_excluir_bebe` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_excluir_bebe`(
		IN p_responsavel_id INT,
        IN p_bebe_id INT)
BEGIN
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
			ROLLBACK;
            RESIGNAL;
		END;
        
        SET @responsavel_id = p_responsavel_id; -- Crio uma variável que vai ser passada para a trigger de excluir bebe
        
		IF NOT EXISTS (SELECT * FROM relacao WHERE bebe_id = p_bebe_id 
										     AND responsavel_id = p_responsavel_id
                                             AND tipo = 'Primário') THEN
			SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Apenas quem cadastrou o bebê pode exclui-lo!';
		END IF; 
        
        START TRANSACTION;
			DELETE FROM sono 			   WHERE bebe_id = p_bebe_id;
            DELETE FROM sintomas		   WHERE bebe_id = p_bebe_id;
			DELETE FROM alimentacao 	   WHERE bebe_id = p_bebe_id;
			DELETE FROM altura_peso 	   WHERE bebe_id = p_bebe_id;
			DELETE FROM eventos     	   WHERE bebe_id = p_bebe_id;
			DELETE FROM fraldas	 	       WHERE bebe_id = p_bebe_id;
			DELETE FROM mae		    	   WHERE bebe_id = p_bebe_id;
            DELETE FROM medicamentos 	   WHERE bebe_id = p_bebe_id;
            DELETE FROM relacao     	   WHERE bebe_id = p_bebe_id;
            DELETE FROM vacina      	   WHERE bebe_id = p_bebe_id;
            DELETE FROM bebe        	   WHERE id = p_bebe_id;
		COMMIT;
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_gerar_vacinas_bebe` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_gerar_vacinas_bebe`(IN p_bebe_id INT)
BEGIN
		DECLARE v_nasc DATE;
		SELECT data_nascimento INTO v_nasc FROM bebe WHERE id = p_bebe_id;

		IF v_nasc IS NOT NULL THEN
			INSERT INTO vacina (nome, dose, data_prevista, bebe_id) VALUES
				('BCG',            'Dose única', v_nasc,                              p_bebe_id),
				('Hepatite B',     'Dose única', v_nasc,                              p_bebe_id),
				('Pentavalente',   '1ª dose',    DATE_ADD(v_nasc, INTERVAL 2 MONTH),  p_bebe_id),
				('Pentavalente',   '2ª dose',    DATE_ADD(v_nasc, INTERVAL 4 MONTH),  p_bebe_id),
				('Pentavalente',   '3ª dose',    DATE_ADD(v_nasc, INTERVAL 6 MONTH),  p_bebe_id),
				('Tríplice viral', '1ª dose',    DATE_ADD(v_nasc, INTERVAL 12 MONTH), p_bebe_id)
			ON DUPLICATE KEY UPDATE id = id;
		END IF;
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_notificar_eventos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_notificar_eventos`()
BEGIN
		INSERT INTO notificacao (responsavel_id, bebe_id, mensagem)
		SELECT responsavel_id, bebe_id, CONCAT('Evento próximo: ', descricao, ' em ',
												DATE_FORMAT(data_evento, '%d/%m às %H:%i'))
		FROM vw_eventos_proximos JOIN relacao ON relacao.bebe_id = vw_eventos_proximos.bebe_id
        WHERE NOT EXISTS (SELECT * FROM notificacao 
						   WHERE notificacao.responsavel_id = relacao.responsavel_id
							 AND notificacao.bebe_id = vw_eventos_proximos.bebe_id
							 AND mensagem = CONCAT('Evento próximo: ', v.descricao, ' em ',
												    DATE_FORMAT(v.data_evento, '%d/%m às %H:%i')));
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_alimentacao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_alimentacao`(
		IN p_bebe_id             INT,
		IN p_tipo_alimentacao_id INT,
		IN p_data_alimentacao    DATETIME,
		IN p_quantidade          VARCHAR(255),
		IN p_observacao          VARCHAR(255),
		IN p_seio                VARCHAR(255),
		IN p_duracao             VARCHAR(255))
BEGIN
		DECLARE v_nome_tipo VARCHAR(255);

		IF NOT EXISTS (SELECT 1 FROM bebe WHERE id = p_bebe_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bebê não encontrado.';
		END IF;

		SELECT nome INTO v_nome_tipo FROM tipo_alimentacao WHERE id = p_tipo_alimentacao_id;
		IF v_nome_tipo IS NULL THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tipo de alimentação não encontrado.';
		END IF;

		IF p_data_alimentacao > NOW() THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A data da alimentação não pode ser futura.';
		END IF;

		IF v_nome_tipo = 'Amamentação' AND (p_seio IS NULL OR p_duracao IS NULL) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Na amamentação, informe o seio e a duração.';
		END IF;

		INSERT INTO alimentacao (data_alimentacao, tipo, quantidade, observacao, seio, duracao,
								 bebe_id, tipo_alimentacao_id)
		VALUES (p_data_alimentacao, v_nome_tipo, p_quantidade, p_observacao, p_seio, p_duracao,
				p_bebe_id, p_tipo_alimentacao_id);
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_documento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_documento`(
		IN  p_responsavel_id    INT,
		IN  p_url               VARCHAR(255),
		IN  p_titulo            VARCHAR(255),
		IN  p_descricao         VARCHAR(255),
		IN  p_upload            DATETIME,
		IN  p_tipo_documento_id INT,
		OUT p_documento_id      INT)
BEGIN
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			RESIGNAL;
		END;

		IF NOT EXISTS (SELECT * FROM responsaveis WHERE id = p_responsavel_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Responsável não encontrado.';
		END IF;

		IF NOT EXISTS (SELECT * FROM tipo_documento WHERE id = p_tipo_documento_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tipo de documento não encontrado.';
		END IF;

		START TRANSACTION;

			INSERT INTO documento (url, titulo, descricao, upload, tipo_documento_id)
			VALUES (p_url, p_titulo, p_descricao, NOW(), p_tipo_documento_id);

			SET p_documento_id = LAST_INSERT_ID();

			INSERT INTO responsaveis_documento (responsaveis_id, documento_id)
			VALUES (p_responsavel_id, p_documento_id);

		COMMIT;
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_evento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_evento`(
		IN p_data_evento DATETIME,
        IN p_descricao   VARCHAR(255),
        IN p_local 		 VARCHAR(255),
        IN p_bebe_id 	 INT)
BEGIN
		IF p_data_evento < NOW() THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data e horário do evento devem ser futuros!';
		END IF;
        
        IF NOT EXISTS (SELECT * FROM bebe WHERE id = p_bebe_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bebê não encontrado!';
		END IF;
	
		INSERT INTO eventos (data_evento, descricao, local, bebe_id)
        VALUES (p_data_evento, p_descricao, p_local, p_bebe_id);
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_leite` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_leite`(
  IN p_quantidade FLOAT,
  IN p_data_extracao DATETIME,
  IN p_responsavel_id INT,
  IN p_tipo_armazenamento_id INT)
BEGIN
  IF p_data_extracao > NOW() THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A data de extração não pode ser futura.';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM tipo_armazenamento WHERE id = p_tipo_armazenamento_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tipo de armazenamento não encontrado.';
  END IF;
  INSERT INTO leite_armazenado (quantidade, data_extracao, responsaveis_id, tipo_armazenamento_id)
  VALUES (p_quantidade, p_data_extracao, p_responsavel_id, p_tipo_armazenamento_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_registrar_medicamento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_medicamento`(
		IN  p_bebe_id             INT,
		IN  p_tipo_medicamento_id INT,
		IN  p_nome                VARCHAR(255),
		IN  p_dose                VARCHAR(255),
		IN  p_frequencia          VARCHAR(255),
		IN  p_inicio              DATE,
		IN  p_horario             TIME,
		IN  p_fim                 DATE,
		OUT p_medicamento_id      INT
	)
BEGIN
		IF NOT EXISTS (SELECT * FROM bebe WHERE id = p_bebe_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bebê não encontrado';
		END IF;

		IF p_tipo_medicamento_id IS NOT NULL
		   AND NOT EXISTS (SELECT 1 FROM tipo_medicamento WHERE id = p_tipo_medicamento_id) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tipo de medicamento não encontrado';
		END IF;

		IF p_nome IS NULL OR TRIM(p_nome) = '' THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Nome do medicamento obrigatório';
		END IF;

		IF p_dose IS NULL OR TRIM(p_dose) = '' THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dose obrigatória';
		END IF;

		IF p_inicio IS NULL THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data de início obrigatória';
		END IF;

		IF p_fim IS NOT NULL AND p_fim < p_inicio THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data de fim não pode ser antes do início';
		END IF;

		INSERT INTO medicamentos (nome, dose, frequencia, inicio, horario, fim, bebe_id, tipo_medicamento_id)
		VALUES (p_nome, p_dose, p_frequencia, p_inicio, p_horario, p_fim, p_bebe_id, p_tipo_medicamento_id);

		SET p_medicamento_id = LAST_INSERT_ID();
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_acesso_bebe`
--

/*!50001 DROP VIEW IF EXISTS `vw_acesso_bebe`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_acesso_bebe` AS select `b`.`id` AS `bebe_id`,`b`.`nome` AS `bebe`,`r`.`responsavel_id` AS `responsavel_id`,`resp`.`nome` AS `responsavel`,`r`.`tipo` AS `tipo` from ((`bebe` `b` join `relacao` `r` on((`r`.`bebe_id` = `b`.`id`))) join `responsaveis` `resp` on((`resp`.`id` = `r`.`responsavel_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_carteira_vacinacao`
--

/*!50001 DROP VIEW IF EXISTS `vw_carteira_vacinacao`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_carteira_vacinacao` AS select `vacina`.`id` AS `id`,`vacina`.`bebe_id` AS `bebe_id`,`vacina`.`nome` AS `nome`,`vacina`.`dose` AS `dose`,`vacina`.`data_prevista` AS `data_prevista`,`vacina`.`data_aplicacao` AS `data_aplicacao`,(case when (`vacina`.`data_aplicacao` is not null) then 'aplicada' when (`vacina`.`data_prevista` < curdate()) then 'atrasada' else 'pendente' end) AS `status` from `vacina` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_documentos_responsavel`
--

/*!50001 DROP VIEW IF EXISTS `vw_documentos_responsavel`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_documentos_responsavel` AS select `rd`.`responsaveis_id` AS `responsaveis_id`,`resp`.`nome` AS `responsavel`,`rd`.`documento_id` AS `documento_id`,`d`.`titulo` AS `titulo`,`d`.`url` AS `url`,`d`.`upload` AS `upload`,`td`.`nome` AS `tipo_documento` from (((`responsaveis_documento` `rd` join `responsaveis` `resp` on((`resp`.`id` = `rd`.`responsaveis_id`))) join `documento` `d` on((`d`.`id` = `rd`.`documento_id`))) left join `tipo_documento` `td` on((`td`.`id` = `d`.`tipo_documento_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_duracao_sono`
--

/*!50001 DROP VIEW IF EXISTS `vw_duracao_sono`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_duracao_sono` AS select `sono`.`id` AS `id`,`sono`.`bebe_id` AS `bebe_id`,`sono`.`inicio_do_sono` AS `inicio_do_sono`,`sono`.`fim_do_sono` AS `fim_do_sono`,timestampdiff(MINUTE,`sono`.`inicio_do_sono`,`sono`.`fim_do_sono`) AS `duracao_min` from `sono` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_eventos_proximos`
--

/*!50001 DROP VIEW IF EXISTS `vw_eventos_proximos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_eventos_proximos` AS select `eventos`.`id` AS `id`,`eventos`.`bebe_id` AS `bebe_id`,`eventos`.`data_evento` AS `data_evento`,`eventos`.`local` AS `local`,`eventos`.`descricao` AS `descricao`,`tipo_eventos`.`nome` AS `nome` from (`eventos` join `tipo_eventos` on((`tipo_eventos`.`eventos_id` = `eventos`.`id`))) where (`eventos`.`data_evento` between now() and (now() + interval 24 hour)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_imc`
--

/*!50001 DROP VIEW IF EXISTS `vw_imc`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_imc` AS select `altura_peso`.`id` AS `id`,`altura_peso`.`bebe_id` AS `bebe_id`,`altura_peso`.`data` AS `data`,`altura_peso`.`peso` AS `peso`,`altura_peso`.`altura` AS `altura`,round((`altura_peso`.`peso` / ((`altura_peso`.`altura` / 100) * (`altura_peso`.`altura` / 100))),2) AS `imc` from `altura_peso` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_intervalo_fraldas`
--

/*!50001 DROP VIEW IF EXISTS `vw_intervalo_fraldas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_intervalo_fraldas` AS select `fraldas`.`id` AS `id`,`fraldas`.`bebe_id` AS `bebe_id`,`fraldas`.`data` AS `data`,lag(`fraldas`.`data`) OVER (PARTITION BY `fraldas`.`bebe_id` ORDER BY `fraldas`.`data` )  AS `troca_anterior`,timestampdiff(MINUTE,lag(`fraldas`.`data`) OVER (PARTITION BY `fraldas`.`bebe_id` ORDER BY `fraldas`.`data` ) ,`fraldas`.`data`) AS `intervalo_min` from `fraldas` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_leite_vencendo`
--

/*!50001 DROP VIEW IF EXISTS `vw_leite_vencendo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_leite_vencendo` AS select `l`.`id` AS `id`,`l`.`responsaveis_id` AS `responsaveis_id`,`l`.`tipo_armazenamento_id` AS `tipo_armazenamento_id`,`t`.`nome` AS `tipo_armazenamento`,`l`.`quantidade` AS `quantidade`,`l`.`data_validade` AS `data_validade`,timestampdiff(HOUR,now(),`l`.`data_validade`) AS `horas_restantes` from (`leite_armazenado` `l` join `tipo_armazenamento` `t` on((`t`.`id` = `l`.`tipo_armazenamento_id`))) where ((`l`.`data_validade` >= now()) and (`l`.`data_validade` <= (now() + interval 3 day)) and (`l`.`data_utilizacao` is null)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_medicamentos_ativos`
--

/*!50001 DROP VIEW IF EXISTS `vw_medicamentos_ativos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_medicamentos_ativos` AS select `m`.`id` AS `id`,`m`.`bebe_id` AS `bebe_id`,`m`.`nome` AS `nome`,`t`.`nome` AS `tipo_medicamento`,`m`.`dose` AS `dose`,`m`.`frequencia` AS `frequencia`,`m`.`horario` AS `horario`,`m`.`inicio` AS `inicio`,`m`.`fim` AS `fim` from (`medicamentos` `m` left join `tipo_medicamento` `t` on((`t`.`id` = `m`.`tipo_medicamento_id`))) where ((`m`.`inicio` <= curdate()) and ((`m`.`fim` is null) or (`m`.`fim` >= curdate()))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_rotina_bebe`
--

/*!50001 DROP VIEW IF EXISTS `vw_rotina_bebe`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_rotina_bebe` AS select `alimentacao`.`bebe_id` AS `bebe_id`,'alimentacao' AS `tipo_registro`,`alimentacao`.`data_alimentacao` AS `data_hora`,`alimentacao`.`tipo` AS `detalhe` from `alimentacao` union all select `sono`.`bebe_id` AS `bebe_id`,'sono' AS `sono`,`sono`.`inicio_do_sono` AS `inicio_do_sono`,`sono`.`observacao` AS `observacao` from `sono` union all select `fraldas`.`bebe_id` AS `bebe_id`,'fralda' AS `fralda`,`fraldas`.`data` AS `data`,(case when `fraldas`.`coco` then 'com cocô' else 'só xixi' end) AS `CASE WHEN coco THEN 'com cocô' ELSE 'só xixi' END` from `fraldas` union all select `sintomas`.`bebe_id` AS `bebe_id`,'sintoma' AS `sintoma`,`sintomas`.`data` AS `data`,`sintomas`.`descricao` AS `descricao` from `sintomas` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_saldo_leite`
--

/*!50001 DROP VIEW IF EXISTS `vw_saldo_leite`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_saldo_leite` AS select `l`.`responsaveis_id` AS `responsaveis_id`,`l`.`tipo_armazenamento_id` AS `tipo_armazenamento_id`,`t`.`nome` AS `tipo_armazenamento`,sum(`l`.`quantidade`) AS `saldo_leite` from (`leite_armazenado` `l` join `tipo_armazenamento` `t` on((`t`.`id` = `l`.`tipo_armazenamento_id`))) where ((`l`.`data_validade` >= now()) and (`l`.`data_utilizacao` is null)) group by `l`.`responsaveis_id`,`l`.`tipo_armazenamento_id`,`t`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_sono_duracao`
--

/*!50001 DROP VIEW IF EXISTS `vw_sono_duracao`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_sono_duracao` AS select `sono`.`id` AS `id`,`sono`.`bebe_id` AS `bebe_id`,`sono`.`inicio_do_sono` AS `inicio_do_sono`,`sono`.`fim_do_sono` AS `fim_do_sono`,timestampdiff(MINUTE,`sono`.`inicio_do_sono`,`sono`.`fim_do_sono`) AS `duracao_min` from `sono` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27  0:58:57
