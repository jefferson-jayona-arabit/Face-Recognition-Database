-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: facerecognition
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
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `department_id` int DEFAULT NULL,
  `date` date NOT NULL DEFAULT (curdate()),
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `status` enum('present','late','half-day') DEFAULT 'present',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  KEY `fk_attendance_department` (`department_id`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_attendance_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (4,3,NULL,'2026-06-30','14:13:45','14:15:21','present','2026-06-30 06:13:45'),(5,3,NULL,'2026-07-02','06:45:12',NULL,'present','2026-07-01 22:45:12'),(6,4,NULL,'2026-07-02','07:35:35',NULL,'present','2026-07-01 23:35:35');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Human Resources','2026-06-29 06:39:48'),(2,'Information Technology','2026-06-29 06:39:48'),(3,'Finance','2026-06-29 06:39:48'),(4,'Operations','2026-06-29 06:39:48');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_no` varchar(50) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `department_id` int DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_no` (`employee_no`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (3,'15','Jboy','Arabit',2,'Software Eng.','active','2026-06-30 06:09:17'),(4,'16','Cyrusa','Arabit',4,'Rescuer','active','2026-07-01 23:25:37'),(5,'3','sd','a',3,'sd','active','2026-07-02 01:30:38');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `face_encodings`
--

DROP TABLE IF EXISTS `face_encodings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `face_encodings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `encoding` blob NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `face_encodings_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `face_encodings`
--

LOCK TABLES `face_encodings` WRITE;
/*!40000 ALTER TABLE `face_encodings` DISABLE KEYS */;
INSERT INTO `face_encodings` VALUES (4,3,_binary 'Äïå\0\0\0\0\0\0ånumpy._core.multiarrayîå_reconstructîìîånumpyîåndarrayîìîK\0ÖîCbîáîRî(KKÄÖîhådtypeîìîåf8îâàáîRî(Kå<îNNNJˇˇˇˇJˇˇˇˇK\0tîbâB\0\0\0333ì^ïøø\0\0\0¿üπ®?\Õ\Ã\Ã\Ã*â≤?öôôπhÔ¥øöôô9\ÍGøø\0\0\0@\◊aµø\0\0\0@\Í\·ü?fff¶r¢ƒø333s>¿?\0\0\0 \‹@æø3333ôK\«?333\”)ªø\Õ\ÃÃ¨˛UÃø\0\0\0\0:+ºø\Õ\ÃÃº±\Áì?öôô˘C9\«?333ÛY0ªø333≥	\ƒƒøöôôYæŸºø\Õ\ÃÃú[Ä≥øfff\Ê¯´øfff»áúø\Õ\ÃÃ¨Él™?333só‘ïø\Õ\Ã\Ã∏ïéø\Õ\Ã\ÃL\r7ÿøöôô\ŸD∏ø\0\0\0†\ÊØøöôôYsDü?\Õ\Ã\Ã$±°|?\Õ\Ã\Ã\Ã\Ÿx?333\√Aº?\0\0\0 CäŒø\0\0\0`B≤øfff6˙@†?333ÛV¨∫?öôôy≥ﬂªøfff.ÑŸúø\0\0\0\‡>u\À?öôôYn˝õø\Õ\Ã\Ãl?\“∆øöôôôj”¶øöôôÁ±∑?\0\0\0¿ã\∆\√?\Õ\ÃÃ¨\n\ƒ?öôôπûUØ?\Õ\Ã\Ã‹¶—ó?fff&\ŒÁ≠øfffQ≤?öôôπèI ø\Õ\Ã\Ã/ö?\Õ\Ã\Ã\Ãu≤ª?333\”HIº?ffff••?\Õ\Ã\Ãlf∂?\0\0\0†Õ∫ºø\0\0\0\‡îŒì?\Õ\ÃÃºi\n±?fff¶\— ø333s\√”Äø333\„∑8ß?\Õ\ÃÃåÿªø333s©˝ªø\Õ\ÃÃºkp±øöôôY\rû\—?333S˝\„\√?öôôâ\'±øfffÜô◊ºø333≥:H\Õ?\Õ\Ã\ÃV\–¬ø\0\0\0¯bÿòøfff\Êa\Ô¶?\0\0\0¿#≥Øøfff\∆˛¥µøfff¶i\'Œø\0\0\0\‡π‰ûø\Õ\ÃÃås\n\◊?333\ﬂv†?öôôy\ÿ@æø333)ëøfff&µø\0\0\0¿†≠≥ø\Õ\Ã\Ã\ÃDÛ!?öôôI4*è?ffff±ªøöôôô¢;zø\Õ\Ã\Ã,\'$Æø\Õ\Ã\ÃLW)ëø\Õ\ÃÃåö\Î\…?fff\Êvm≤ø\0\0\0†\‡Wu?fff&ìZ\≈?\Õ\Ã\Ã\Ï?ZÑø333Ûßû?ffff\0@qøfff∂sNúøöôô9†™ø\Õ\Ã\ÃÚùø\Õ\Ã\Ã,Ø\Ï¿ø333#%≠ø\0\0\0pgŸ§?fff∂N\'¡ø333cmBçøöôôYY•Æ?333Û¢¡ ø333\”s\Á∫?\Õ\ÃÃúΩ√íøfff\∆5†ø\Õ\Ã\Ãl\‚l†ø333{}íøffff∂Øø\Õ\ÃÃÜíõøöôôYæ?333Sû\0Õøfff\‹\Ã?\Õ\Ã\Ãlní\≈?öôô…Øá∞ø333ì*™ø?333z¶?3333st≠?öôô\Ÿ\nπâø\0\0\0\0ÚÁ™ø\0\0\0PÚ\–¿øfffÜ¿øø333£\Ó\Ê±?\Õ\ÃÃº–É?öôô˘t5¶?öôôâ ¶≥?îtîb.','2026-07-01 23:33:31'),(5,4,_binary 'Äïå\0\0\0\0\0\0ånumpy._core.multiarrayîå_reconstructîìîånumpyîåndarrayîìîK\0ÖîCbîáîRî(KKÄÖîhådtypeîìîåf8îâàáîRî(Kå<îNNNJˇˇˇˇJˇˇˇˇK\0tîbâB\0\0\0\0\0\0 ˆjΩø\Õ\Ã\Ãé\Ë∫?fffˆ“≠?\Õ\ÃÃ¨πòø333#¿äu?\0\0\0ÄP$¥øfff6√´ñ?3333\÷\Ô≈ø333\”\»\√?\0\0\0PX-±ø\Õ\ÃÃå%™\“?\Õ\ÃÃ¨\‡@∑ø\Õ\Ã\Ãt˝¬øffff`\—ƒø\Õ\Ã\Ã\‘\Ã+¢?333\"	\≈?fffF\„Ø…ø\0\0\0†\Ïv¿ø\0\0\0†7•≤ø\0\0\0Äï®ø\Õ\Ã\Ã\Ã‘Çñ?fffÜ|·úøfff\Êt©≠?333c,:£?öôô\√›∂ø333ìhÿø\Õ\Ã\Ã\Ï≠Oºø\Õ\Ã\Ã\Ã1∫ø\0\0\0p\◊>•?\0\0\0∞Åqúø\0\0\0@q∂øöôô\…L8§?\0\0\0`†—øffffñ¬¥ø\Õ\ÃÃå˜™~øöôôôI´?333Éy¯è?333ìlSØøfff\∆(±\ ?\0\0\0†Ÿ£?fff\Ê\‚2«øffff≥«ù?öôô\Ÿ[\Zç?öôôô\Í\À\Œ?fffFI^\ƒ?fff¯∫ñ?333≥(hà?öôôâ\ÓTµø33331¢µ?fffÜ\»m∏ø\Õ\ÃÃåΩ˝Æ?333V\¬?öôôŸå∏ø?öôô98ì?öôôyZêøöôôYb¡øfffˆ\Á+óø333Sâ9≤?fffv£D¿ø\0\0\0ÿáÛêøffff\—rµ?öôô©\À‘¥ø\0\0\0ò†h£ø333\”@fµøfff\Êµ\€\–?3333ïSæ?fffÜDÛ∑ø333#ñ\’¿ø\0\0\0Ä\Áª?\Õ\Ã\Ãec¨ø\0\0\0@…µÖøfffv\∆ñ?fffKù∆øöôô˘ãæ¬ø333≥*f‘ø\Õ\Ã\ÃL\Í…∂?\Õ\Ã\ÃL4\Ÿ?öôô\Ÿ@Jy?\Õ\Ã\ÃÛñÀøfff\ÊQaø333π√ø\0\0\0†˘\⁄~øöôôπqΩ?3333\È^¿?fffñ0•øöôô˘¡Y§?\0\0\0†!†∏øffff“ïCøöôôπa/\ ?fff&Gp¶ø\Õ\Ã\Ã\Ïª≠øöôôYóâ\≈?öôôy™¥ø\0\0\0xÇr•?333#\'∂åø\0\0\0xµ¢øöôô8ßø\Õ\Ã\ÃL\Œ ¶?\Õ\ÃÃºA1≥ø\Õ\Ã\Ã\ÏC¨ï?\Õ\Ã\ÃÃñ∫Ö?öôô^≥ø\0\0\0ÄsR≠øöôô>¯º?öôô\ŸO≤Ãø333£Ä£?\0\0\0 	±©?öôôˇêø333Éìô?\Õ\Ã\Ã\‹ˆcx?\0\0\0\‡å≥ø\Õ\Ã\Ã,;,ºø\Õ\ÃÃº\’)≥?öôôô3ò—øfff¶(2\Ã?fff&Û\·\»?333Û\√|i?fff¶\·≥\√?fffFæO•?\Õ\Ã\Ã›≤æ?\0\0\0\0/Ù§ø\Õ\Ã\Ãªw§?\Õ\Ã\Ã|ò∆ø\0\0\0∏\”Çø333ìH\·æ?333≤/ß?öôôY\Ÿf≤?\0\0\0\»M@ê?îtîb.','2026-07-01 23:34:21');
/*!40000 ALTER TABLE `face_encodings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `time_logs`
--

DROP TABLE IF EXISTS `time_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `time_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `time_in` time NOT NULL,
  `time_out` time DEFAULT NULL,
  `log_date` date NOT NULL DEFAULT (curdate()),
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_timelogs_employee` (`employee_id`),
  CONSTRAINT `fk_timelogs_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `time_logs`
--

LOCK TABLES `time_logs` WRITE;
/*!40000 ALTER TABLE `time_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `time_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','hr','employee') NOT NULL DEFAULT 'employee',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_users_employee` (`employee_id`),
  CONSTRAINT `fk_users_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'admin','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9','admin','2026-06-30 04:23:18'),(2,NULL,'Lorema','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92','admin','2026-07-01 23:24:40');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_schedule`
--

DROP TABLE IF EXISTS `work_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_schedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `label` varchar(100) NOT NULL DEFAULT 'Default Schedule',
  `time_in_start` time NOT NULL DEFAULT '06:00:00',
  `time_in_end` time NOT NULL DEFAULT '08:00:00',
  `late_cutoff` time NOT NULL DEFAULT '08:01:00',
  `time_out_start` time NOT NULL DEFAULT '17:00:00',
  `time_out_end` time NOT NULL DEFAULT '20:00:00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_schedule`
--

LOCK TABLES `work_schedule` WRITE;
/*!40000 ALTER TABLE `work_schedule` DISABLE KEYS */;
INSERT INTO `work_schedule` VALUES (1,'Default Schedule','07:00:00','08:00:00','08:01:00','13:00:00','20:00:00',1,'2026-06-30 05:28:06');
/*!40000 ALTER TABLE `work_schedule` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-02 10:55:22
