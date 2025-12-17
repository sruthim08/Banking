-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bank
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `AccountID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int DEFAULT NULL,
  `BranchID` int DEFAULT NULL,
  `AccountType` enum('Savings','Checking','Credit') DEFAULT NULL,
  `Balance` decimal(15,2) DEFAULT '0.00',
  `Status` enum('active','inactive','closed','frozen') DEFAULT 'active',
  `DateCreated` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `LastModified` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`AccountID`),
  KEY `fk_account_customer` (`CustomerID`),
  KEY `fk_account_branch` (`BranchID`),
  CONSTRAINT `account_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`),
  CONSTRAINT `account_ibfk_2` FOREIGN KEY (`BranchID`) REFERENCES `branch` (`BranchID`),
  CONSTRAINT `fk_account_branch` FOREIGN KEY (`BranchID`) REFERENCES `branch` (`BranchID`),
  CONSTRAINT `fk_account_customer` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES (1,1,1,'Savings',11892.50,'active','2025-04-22 22:15:20','2025-04-22 23:57:53'),(2,2,2,'Checking',19600.00,'active','2025-04-22 22:15:20','2025-04-22 22:15:20'),(3,3,1,'Savings',2562.50,'active','2025-04-22 22:29:39','2025-04-22 23:29:50'),(4,4,3,'Savings',200.00,'active','2025-04-22 22:39:21','2025-04-24 00:28:19');
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `active_accounts`
--

DROP TABLE IF EXISTS `active_accounts`;
/*!50001 DROP VIEW IF EXISTS `active_accounts`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `active_accounts` AS SELECT 
 1 AS `CustomerID`,
 1 AS `Name`,
 1 AS `Email`,
 1 AS `AccountID`,
 1 AS `AccountType`,
 1 AS `Balance`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `beneficiary`
--

DROP TABLE IF EXISTS `beneficiary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beneficiary` (
  `BeneficiaryID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int DEFAULT NULL,
  `BeneficiaryName` varchar(255) NOT NULL,
  `BeneficiaryAccountNumber` varchar(255) NOT NULL,
  `BankName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BeneficiaryID`),
  KEY `fk_beneficiary_customer` (`CustomerID`),
  CONSTRAINT `beneficiary_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`),
  CONSTRAINT `fk_beneficiary_customer` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `beneficiary`
--

LOCK TABLES `beneficiary` WRITE;
/*!40000 ALTER TABLE `beneficiary` DISABLE KEYS */;
INSERT INTO `beneficiary` VALUES (1,1,'Charlie Brown','111222333','Another Bank'),(2,1,'Jane Smith','987654321','Chase');
/*!40000 ALTER TABLE `beneficiary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `beneficiary_transfers`
--

DROP TABLE IF EXISTS `beneficiary_transfers`;
/*!50001 DROP VIEW IF EXISTS `beneficiary_transfers`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `beneficiary_transfers` AS SELECT 
 1 AS `TransactionID`,
 1 AS `CustomerID`,
 1 AS `Amount`,
 1 AS `TransactionDate`,
 1 AS `Direction`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `branch`
--

DROP TABLE IF EXISTS `branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch` (
  `BranchID` int NOT NULL AUTO_INCREMENT,
  `BranchName` varchar(255) NOT NULL,
  `Location` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch`
--

LOCK TABLES `branch` WRITE;
/*!40000 ALTER TABLE `branch` DISABLE KEYS */;
INSERT INTO `branch` VALUES (1,'Downtown Branch','100 Main St, Anytown'),(2,'Uptown Branch','200 Oak St, Anytown'),(3,'Main Branch','New York');
/*!40000 ALTER TABLE `branch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CustomerID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Alice Smith','alice.smith@email.com','555-1234','123 Main St, Anytown'),(2,'Bob Johnson','bob.johnson@email.com','555-5678','456 Elm St, Anytown'),(3,'John Doe','john.doe@email.com','123-7894','556 Elm St'),(4,'sruthi','sru@email.com','159-7530','123 Main St'),(5,'sru','abcc@email.com','555-9876','789 Oak St'),(6,'abcd','abd@email.com','555-9876','789 Oak St');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_audit`
--

DROP TABLE IF EXISTS `customer_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_audit` (
  `AuditID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int DEFAULT NULL,
  `Name` varchar(255) DEFAULT NULL,
  `Action` varchar(50) DEFAULT NULL,
  `ActionTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Email` varchar(255) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`AuditID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_audit`
--

LOCK TABLES `customer_audit` WRITE;
/*!40000 ALTER TABLE `customer_audit` DISABLE KEYS */;
INSERT INTO `customer_audit` VALUES (1,5,'sru','INSERT','2025-04-24 00:31:15',NULL,NULL,NULL),(3,6,'abcd','INSERT','2025-04-24 00:50:01','abd@email.com','555-9876','789 Oak St');
/*!40000 ALTER TABLE `customer_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `customer_beneficiaries`
--

DROP TABLE IF EXISTS `customer_beneficiaries`;
/*!50001 DROP VIEW IF EXISTS `customer_beneficiaries`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `customer_beneficiaries` AS SELECT 
 1 AS `CustomerID`,
 1 AS `CustomerName`,
 1 AS `BeneficiaryName`,
 1 AS `BeneficiaryAccountNumber`,
 1 AS `BankName`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `customeraccounts`
--

DROP TABLE IF EXISTS `customeraccounts`;
/*!50001 DROP VIEW IF EXISTS `customeraccounts`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `customeraccounts` AS SELECT 
 1 AS `CustomerID`,
 1 AS `Name`,
 1 AS `AccountID`,
 1 AS `AccountType`,
 1 AS `Balance`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `monthly_transactions`
--

DROP TABLE IF EXISTS `monthly_transactions`;
/*!50001 DROP VIEW IF EXISTS `monthly_transactions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `monthly_transactions` AS SELECT 
 1 AS `AccountID`,
 1 AS `Year`,
 1 AS `Month`,
 1 AS `TransactionType`,
 1 AS `TransactionCount`,
 1 AS `TotalAmount`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `transaction`
--

DROP TABLE IF EXISTS `transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction` (
  `TransactionID` int NOT NULL AUTO_INCREMENT,
  `AccountID` int DEFAULT NULL,
  `TransactionType` enum('Deposit','Withdrawal','Transfer') DEFAULT NULL,
  `Amount` decimal(15,2) NOT NULL,
  `TransactionDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`TransactionID`),
  KEY `fk_transaction_account` (`AccountID`),
  CONSTRAINT `fk_transaction_account` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`),
  CONSTRAINT `transaction_ibfk_1` FOREIGN KEY (`AccountID`) REFERENCES `account` (`AccountID`)
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction`
--

LOCK TABLES `transaction` WRITE;
/*!40000 ALTER TABLE `transaction` DISABLE KEYS */;
INSERT INTO `transaction` VALUES (1,1,'Deposit',2000.00,'2025-03-30 20:59:09'),(2,2,'Withdrawal',500.00,'2025-03-30 20:59:09'),(3,1,'Deposit',500.00,'2025-03-30 04:00:00'),(6,1,'Transfer',1000.00,'2025-03-30 21:34:30'),(7,2,'Transfer',1000.00,'2025-03-30 21:34:30'),(8,1,'Transfer',1000.00,'2025-03-30 21:50:34'),(9,2,'Transfer',1000.00,'2025-03-30 21:50:34'),(10,2,'Transfer',1000.00,'2025-03-30 21:51:18'),(11,1,'Transfer',1000.00,'2025-03-30 21:51:18'),(12,1,'Transfer',500.00,'2025-04-01 03:49:26'),(13,2,'Transfer',500.00,'2025-04-01 03:49:26'),(14,1,'Transfer',1000.00,'2025-04-01 03:50:16'),(15,2,'Transfer',1000.00,'2025-04-01 03:50:16'),(16,1,'Deposit',500.00,'2025-04-01 22:25:24'),(17,1,'Deposit',500.00,'2025-04-01 22:26:19'),(18,1,'Deposit',500.00,'2025-04-01 22:36:03'),(19,1,'Deposit',500.00,'2025-04-01 22:36:16'),(20,2,'Deposit',500.00,'2025-04-01 22:36:34'),(21,2,'Deposit',500.00,'2025-04-01 22:36:47'),(22,2,'Deposit',500.00,'2025-04-01 22:37:01'),(23,2,'Deposit',500.00,'2025-04-01 22:38:59'),(24,2,'Deposit',500.00,'2025-04-01 22:39:18'),(25,1,'Deposit',400.00,'2025-04-01 22:45:15'),(26,2,'Deposit',400.00,'2025-04-01 22:45:55'),(27,2,'Deposit',400.00,'2025-04-01 22:50:09'),(28,2,'Deposit',400.00,'2025-04-01 22:54:58'),(29,2,'Deposit',400.00,'2025-04-01 22:55:14'),(30,2,'Deposit',400.00,'2025-04-01 23:02:15'),(31,2,'Deposit',400.00,'2025-04-01 23:02:52'),(32,1,'Deposit',400.00,'2025-04-01 23:03:05'),(33,1,'Deposit',400.00,'2025-04-01 23:09:35'),(34,2,'Deposit',400.00,'2025-04-01 23:09:50'),(35,1,'Withdrawal',500.00,'2025-04-01 23:42:42'),(36,2,'Withdrawal',500.00,'2025-04-01 23:42:58'),(37,2,'Withdrawal',500.00,'2025-04-01 23:43:44'),(38,2,'Withdrawal',500.00,'2025-04-01 23:44:41'),(39,1,'Withdrawal',100.00,'2025-04-01 23:45:29'),(40,1,'Deposit',100.00,'2025-04-01 23:47:57'),(41,1,'Deposit',100.00,'2025-04-01 23:48:11'),(42,1,'Deposit',100.00,'2025-04-01 23:48:19'),(43,1,'Transfer',100.00,'2025-04-01 23:50:34'),(44,2,'Transfer',100.00,'2025-04-01 23:50:34'),(45,1,'Transfer',100.00,'2025-04-01 23:50:53'),(46,2,'Transfer',100.00,'2025-04-01 23:50:53'),(47,1,'Deposit',100.00,'2025-04-02 00:15:35'),(55,1,'Deposit',500.00,'2025-04-22 22:42:04'),(56,1,'Deposit',500.00,'2025-04-22 22:42:04'),(57,3,'Deposit',500.00,'2025-04-22 22:42:19'),(58,3,'Deposit',500.00,'2025-04-22 22:42:19'),(59,4,'Deposit',500.00,'2025-04-22 22:43:07'),(60,4,'Deposit',500.00,'2025-04-22 22:43:07'),(61,4,'Withdrawal',500.00,'2025-04-22 22:45:02'),(62,4,'Withdrawal',500.00,'2025-04-22 22:45:02'),(63,4,'Withdrawal',500.00,'2025-04-22 22:46:09'),(64,3,'Deposit',500.00,'2025-04-22 22:46:09'),(65,4,'Transfer',500.00,'2025-04-22 22:46:09'),(66,3,'Transfer',500.00,'2025-04-22 22:46:09'),(67,4,'Withdrawal',500.00,'2025-04-22 22:48:14'),(68,3,'Deposit',500.00,'2025-04-22 22:48:14'),(69,4,'Transfer',500.00,'2025-04-22 22:48:14'),(70,3,'Transfer',500.00,'2025-04-22 22:48:14'),(71,1,'Deposit',292.50,'2025-04-22 23:29:50'),(72,3,'Deposit',62.50,'2025-04-22 23:29:50'),(73,1,'Withdrawal',100.00,'2025-04-22 23:57:53'),(74,1,'Transfer',100.00,'2025-04-22 23:57:53'),(75,4,'Deposit',100.00,'2025-04-24 00:16:03'),(76,4,'Deposit',100.00,'2025-04-24 00:18:28'),(77,4,'Deposit',100.00,'2025-04-24 00:18:28'),(78,4,'Deposit',100.00,'2025-04-24 00:28:19'),(79,4,'Deposit',100.00,'2025-04-24 00:28:19');
/*!40000 ALTER TABLE `transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `active_accounts`
--

/*!50001 DROP VIEW IF EXISTS `active_accounts`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `active_accounts` AS select `c`.`CustomerID` AS `CustomerID`,`c`.`Name` AS `Name`,`c`.`Email` AS `Email`,`a`.`AccountID` AS `AccountID`,`a`.`AccountType` AS `AccountType`,`a`.`Balance` AS `Balance` from (`customer` `c` join `account` `a` on((`c`.`CustomerID` = `a`.`CustomerID`))) where (`a`.`Status` = 'active') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `beneficiary_transfers`
--

/*!50001 DROP VIEW IF EXISTS `beneficiary_transfers`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `beneficiary_transfers` AS select `t`.`TransactionID` AS `TransactionID`,`a`.`CustomerID` AS `CustomerID`,`t`.`Amount` AS `Amount`,`t`.`TransactionDate` AS `TransactionDate`,'Outgoing' AS `Direction` from (`transaction` `t` join `account` `a` on((`t`.`AccountID` = `a`.`AccountID`))) where (`t`.`TransactionType` = 'Transfer') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `customer_beneficiaries`
--

/*!50001 DROP VIEW IF EXISTS `customer_beneficiaries`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `customer_beneficiaries` AS select `c`.`CustomerID` AS `CustomerID`,`c`.`Name` AS `CustomerName`,`b`.`BeneficiaryName` AS `BeneficiaryName`,`b`.`BeneficiaryAccountNumber` AS `BeneficiaryAccountNumber`,`b`.`BankName` AS `BankName` from (`customer` `c` join `beneficiary` `b` on((`c`.`CustomerID` = `b`.`CustomerID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `customeraccounts`
--

/*!50001 DROP VIEW IF EXISTS `customeraccounts`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `customeraccounts` AS select `c`.`CustomerID` AS `CustomerID`,`c`.`Name` AS `Name`,`a`.`AccountID` AS `AccountID`,`a`.`AccountType` AS `AccountType`,`a`.`Balance` AS `Balance` from (`customer` `c` join `account` `a` on((`c`.`CustomerID` = `a`.`CustomerID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `monthly_transactions`
--

/*!50001 DROP VIEW IF EXISTS `monthly_transactions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `monthly_transactions` AS select `transaction`.`AccountID` AS `AccountID`,year(`transaction`.`TransactionDate`) AS `Year`,month(`transaction`.`TransactionDate`) AS `Month`,`transaction`.`TransactionType` AS `TransactionType`,count(0) AS `TransactionCount`,sum(`transaction`.`Amount`) AS `TotalAmount` from `transaction` group by `transaction`.`AccountID`,`Year`,`Month`,`transaction`.`TransactionType` */;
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

-- Dump completed on 2025-04-23 21:14:41
