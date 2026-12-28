-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: wadiz_db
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
-- Table structure for table `wadiz_admin_audit_log`
--

DROP TABLE IF EXISTS `wadiz_admin_audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_admin_audit_log` (
  `audit_id` int NOT NULL AUTO_INCREMENT,
  `admin_id` varchar(50) DEFAULT 'admin',
  `action_type` varchar(40) DEFAULT NULL,
  `target_type` varchar(30) DEFAULT NULL,
  `target_id` varchar(50) DEFAULT NULL,
  `detail` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5078 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_admin_auto_config`
--

DROP TABLE IF EXISTS `wadiz_admin_auto_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_admin_auto_config` (
  `config_key` varchar(50) NOT NULL,
  `config_val` varchar(255) DEFAULT 'ON',
  `label` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`config_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_admin_push`
--

DROP TABLE IF EXISTS `wadiz_admin_push`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_admin_push` (
  `push_id` int NOT NULL AUTO_INCREMENT,
  `target_group` varchar(40) DEFAULT 'ALL',
  `title` varchar(150) DEFAULT NULL,
  `message` text,
  `sent_by` varchar(50) DEFAULT 'admin',
  `sent_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`push_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4554 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_banner`
--

DROP TABLE IF EXISTS `wadiz_banner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_banner` (
  `banner_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `display_order` int DEFAULT '1',
  `is_active` int DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`banner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_cart`
--

DROP TABLE IF EXISTS `wadiz_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_cart` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `product_id` int NOT NULL,
  `reward_name` varchar(200) NOT NULL,
  `unit_price` int NOT NULL,
  `quantity` int DEFAULT '1',
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_comment`
--

DROP TABLE IF EXISTS `wadiz_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_comment` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `rating` int DEFAULT '5',
  PRIMARY KEY (`comment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_comments`
--

DROP TABLE IF EXISTS `wadiz_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_comments` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `rating` int DEFAULT '5',
  `content` text NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`comment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_delivery`
--

DROP TABLE IF EXISTS `wadiz_delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_delivery` (
  `order_id` int NOT NULL,
  `carrier_code` varchar(50) NOT NULL,
  `tracking_number` varchar(50) NOT NULL,
  PRIMARY KEY (`order_id`),
  CONSTRAINT `fk_wadiz_delivery_order_cascade` FOREIGN KEY (`order_id`) REFERENCES `wadiz_orders` (`order_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_notice`
--

DROP TABLE IF EXISTS `wadiz_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT,
  `notice_type` varchar(20) DEFAULT 'NOTICE',
  `title` varchar(200) DEFAULT NULL,
  `content` text,
  `is_pinned` int DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_order_shipping_status`
--

DROP TABLE IF EXISTS `wadiz_order_shipping_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_order_shipping_status` (
  `order_id` int NOT NULL,
  `ship_status` varchar(20) DEFAULT 'FUNDING',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_orders`
--

DROP TABLE IF EXISTS `wadiz_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `reward_name` varchar(200) NOT NULL,
  `quantity` int DEFAULT '1',
  `amount` bigint NOT NULL,
  `receiver_name` varchar(50) DEFAULT NULL,
  `receiver_phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT 'CARD',
  `payment_status` varchar(20) DEFAULT 'SUCCESS',
  `funded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_uid` varchar(100) DEFAULT NULL,
  `merchant_uid` varchar(100) DEFAULT NULL,
  `imp_uid` varchar(100) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `pg_provider` varchar(30) DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `schedule_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `uq_funding_merchant_uid` (`merchant_uid`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_product`
--

DROP TABLE IF EXISTS `wadiz_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `maker` varchar(100) DEFAULT NULL,
  `total_amount` bigint DEFAULT '0',
  `achievement_rate` int DEFAULT '0',
  `supporters` int DEFAULT '0',
  `remaining_day` int DEFAULT '0',
  `product_type` varchar(30) DEFAULT NULL,
  `core_message` text,
  `thumbnail_url` longtext,
  `funding_end_at` datetime DEFAULT NULL,
  `funding_state` varchar(20) NOT NULL DEFAULT 'OPEN',
  `price` int NOT NULL DEFAULT '25000',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=997678 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_project_history`
--

DROP TABLE IF EXISTS `wadiz_project_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_project_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `action_type` varchar(30) NOT NULL,
  `actor_id` varchar(50) DEFAULT NULL,
  `prev_title` varchar(255) DEFAULT NULL,
  `new_title` varchar(255) DEFAULT NULL,
  `prev_target_amount` bigint DEFAULT '0',
  `new_target_amount` bigint DEFAULT '0',
  `prev_total_amount` bigint DEFAULT '0',
  `new_total_amount` bigint DEFAULT '0',
  `prev_remaining_day` int DEFAULT '0',
  `new_remaining_day` int DEFAULT '0',
  `prev_end_date` varchar(20) DEFAULT NULL,
  `new_end_date` varchar(20) DEFAULT NULL,
  `note` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`)
) ENGINE=InnoDB AUTO_INCREMENT=268 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_project_meta`
--

DROP TABLE IF EXISTS `wadiz_project_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_project_meta` (
  `product_id` int NOT NULL,
  `maker_id` varchar(50) NOT NULL,
  `target_amount` bigint DEFAULT '1000000',
  `stock` int DEFAULT '100',
  `status` varchar(20) DEFAULT 'PENDING',
  `reject_reason` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `end_date` date DEFAULT NULL,
  `change_reason` varchar(500) DEFAULT '',
  `updated_at` datetime DEFAULT NULL,
  `prod_step` varchar(20) DEFAULT 'STEP1',
  `settle_status` varchar(20) DEFAULT 'READY',
  `settled_at` datetime DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_project_news`
--

DROP TABLE IF EXISTS `wadiz_project_news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_project_news` (
  `news_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `category` varchar(30) DEFAULT '공지',
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`news_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_project_story`
--

DROP TABLE IF EXISTS `wadiz_project_story`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_project_story` (
  `product_id` int NOT NULL,
  `story_content` text NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_qna`
--

DROP TABLE IF EXISTS `wadiz_qna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_qna` (
  `qna_id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(40) DEFAULT '결제/환불',
  `user_id` varchar(50) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` text,
  `is_secret` int DEFAULT '0',
  `answer` text,
  `status` varchar(20) DEFAULT 'WAITING',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `answered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`qna_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_refund_request`
--

DROP TABLE IF EXISTS `wadiz_refund_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_refund_request` (
  `refund_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `refund_type` varchar(20) NOT NULL DEFAULT 'USER',
  `reason` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING',
  `reject_category` varchar(50) DEFAULT NULL,
  `reject_reason` varchar(500) DEFAULT NULL,
  `handled_by` varchar(50) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `handled_at` datetime DEFAULT NULL,
  `refund_amount` bigint DEFAULT NULL,
  `payment_ref` varchar(100) DEFAULT NULL,
  `refunded_at` datetime DEFAULT NULL,
  PRIMARY KEY (`refund_id`),
  KEY `idx_wadiz_refund_order` (`order_id`),
  KEY `idx_wadiz_refund_status` (`status`),
  CONSTRAINT `fk_wadiz_refund_order` FOREIGN KEY (`order_id`) REFERENCES `wadiz_orders` (`order_id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_report`
--

DROP TABLE IF EXISTS `wadiz_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_report` (
  `report_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `reason` varchar(500) NOT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`report_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_search_log`
--

DROP TABLE IF EXISTS `wadiz_search_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_search_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `keyword` varchar(100) NOT NULL,
  `searched_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_search_time` (`searched_at`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_shipping_address`
--

DROP TABLE IF EXISTS `wadiz_shipping_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_shipping_address` (
  `user_id` varchar(50) NOT NULL,
  `address_id` int NOT NULL AUTO_INCREMENT,
  `address_name` varchar(50) NOT NULL,
  `receiver_name` varchar(50) NOT NULL,
  `receiver_phone` varchar(30) NOT NULL,
  `address` varchar(255) NOT NULL,
  `detail_address` varchar(100) DEFAULT NULL,
  `zipcode` char(5) NOT NULL,
  `delivery_request` varchar(255) NOT NULL,
  `is_default` tinyint NOT NULL DEFAULT '0',
  `default_guard` tinyint GENERATED ALWAYS AS ((case when (`is_default` = 1) then 1 else NULL end)) STORED,
  PRIMARY KEY (`user_id`,`address_id`),
  UNIQUE KEY `uk_default_address` (`user_id`,`default_guard`),
  KEY `idx_address_id` (`address_id`),
  CONSTRAINT `wadiz_shipping_address_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `wadiz_user` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `wadiz_shipping_address_chk_1` CHECK ((`is_default` in (0,1)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_user`
--

DROP TABLE IF EXISTS `wadiz_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_user` (
  `user_id` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT 'user@wadiz.kr',
  `phone` varchar(30) DEFAULT '010-1234-5678',
  `address` varchar(255) DEFAULT '경기도 수원시 팔달구',
  `role` varchar(20) DEFAULT 'SUPPORTER',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `user_status` varchar(20) DEFAULT 'ACTIVE',
  `point` int DEFAULT '0',
  `coupon_count` int DEFAULT '0',
  `withdrawn_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_view_log`
--

DROP TABLE IF EXISTS `wadiz_view_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_view_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `viewed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=273 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_wish`
--

DROP TABLE IF EXISTS `wadiz_wish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_wish` (
  `wish_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `product_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`wish_id`),
  UNIQUE KEY `uk_user_product` (`user_id`,`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wadiz_withdrawn_user`
--

DROP TABLE IF EXISTS `wadiz_withdrawn_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wadiz_withdrawn_user` (
  `withdraw_id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `role` varchar(30) DEFAULT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `withdrawn_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`withdraw_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 16:37:38
