-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: shop_db
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Sara El Amrani','sara@example.com','2026-12-25 19:41:48'),(2,'Youssef Benali','youssef@example.com','2026-12-25 19:41:48'),(3,'Imane Alaoui','imane@example.com','2026-12-25 19:41:48'),(4,'Hamza Idrissi','hamza@example.com','2026-12-25 19:41:48'),(5,'Nour Berrada','nour@example.com','2026-12-25 19:41:48'),(6,'Anas Tahiri','anas@example.com','2026-12-25 19:41:48');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,150.50,'delivered','2026-12-25 19:41:48'),(2,2,200.00,'shipped','2026-12-25 19:41:48'),(3,3,75.25,'pending','2026-12-25 19:41:48'),(4,4,320.00,'delivered','2026-12-25 19:41:48'),(5,5,450.00,'shipped','2026-12-25 19:41:48'),(6,6,120.00,'pending','2026-12-25 19:41:48'),(7,1,250.00,'delivered','2026-12-25 19:41:48'),(8,2,180.00,'delivered','2026-12-25 19:41:48'),(9,3,95.00,'shipped','2026-12-25 19:41:48'),(10,4,600.00,'delivered','2026-12-25 19:41:48'),(11,5,85.50,'pending','2026-12-25 19:41:48'),(12,6,350.00,'delivered','2026-12-25 19:41:48');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-25 21:07:28
