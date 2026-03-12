/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: canary
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB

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

--
-- Table structure for table `account_ban_history`
--

DROP TABLE IF EXISTS `account_ban_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_ban_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) unsigned NOT NULL,
  `reason` varchar(255) NOT NULL,
  `banned_at` bigint(20) NOT NULL,
  `expired_at` bigint(20) NOT NULL,
  `banned_by` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `account_id` (`account_id`),
  KEY `banned_by` (`banned_by`),
  CONSTRAINT `account_bans_history_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `account_bans_history_player_fk` FOREIGN KEY (`banned_by`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_ban_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_ban_history` WRITE;
/*!40000 ALTER TABLE `account_ban_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_ban_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `account_bans`
--

DROP TABLE IF EXISTS `account_bans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_bans` (
  `account_id` int(11) unsigned NOT NULL,
  `reason` varchar(255) NOT NULL,
  `banned_at` bigint(20) NOT NULL,
  `expires_at` bigint(20) NOT NULL,
  `banned_by` int(11) NOT NULL,
  PRIMARY KEY (`account_id`),
  KEY `banned_by` (`banned_by`),
  CONSTRAINT `account_bans_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `account_bans_player_fk` FOREIGN KEY (`banned_by`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_bans`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_bans` WRITE;
/*!40000 ALTER TABLE `account_bans` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_bans` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `account_sessions`
--

DROP TABLE IF EXISTS `account_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_sessions` (
  `id` varchar(191) NOT NULL,
  `account_id` int(10) unsigned NOT NULL,
  `expires` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_sessions` WRITE;
/*!40000 ALTER TABLE `account_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `account_vipgrouplist`
--

DROP TABLE IF EXISTS `account_vipgrouplist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_vipgrouplist` (
  `account_id` int(11) unsigned NOT NULL COMMENT 'id of account whose viplist entry it is',
  `player_id` int(11) NOT NULL COMMENT 'id of target player of viplist entry',
  `vipgroup_id` int(11) unsigned NOT NULL COMMENT 'id of vip group that player belongs',
  UNIQUE KEY `account_vipgrouplist_unique` (`account_id`,`player_id`,`vipgroup_id`),
  KEY `account_id` (`account_id`),
  KEY `player_id` (`player_id`),
  KEY `vipgroup_id` (`vipgroup_id`),
  KEY `account_vipgrouplist_vipgroup_fk` (`vipgroup_id`,`account_id`),
  CONSTRAINT `account_vipgrouplist_player_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_vipgrouplist_vipgroup_fk` FOREIGN KEY (`vipgroup_id`, `account_id`) REFERENCES `account_vipgroups` (`id`, `account_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_vipgrouplist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_vipgrouplist` WRITE;
/*!40000 ALTER TABLE `account_vipgrouplist` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_vipgrouplist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `account_vipgroups`
--

DROP TABLE IF EXISTS `account_vipgroups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_vipgroups` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int(11) unsigned NOT NULL COMMENT 'id of account whose vip group entry it is',
  `name` varchar(128) NOT NULL,
  `customizable` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`,`account_id`),
  KEY `account_vipgroups_accounts_fk` (`account_id`),
  CONSTRAINT `account_vipgroups_accounts_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_vipgroups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_vipgroups` WRITE;
/*!40000 ALTER TABLE `account_vipgroups` DISABLE KEYS */;
INSERT INTO `account_vipgroups` VALUES
(1,1,'Enemies',0),
(2,1,'Friends',0),
(3,1,'Trading Partner',0),
(4,2,'Enemies',0),
(5,2,'Friends',0),
(6,2,'Trading Partner',0),
(7,3,'Enemies',0),
(8,3,'Friends',0),
(9,3,'Trading Partner',0),
(10,4,'Enemies',0),
(11,4,'Friends',0),
(12,4,'Trading Partner',0),
(13,5,'Enemies',0),
(14,5,'Friends',0),
(15,5,'Trading Partner',0),
(16,6,'Enemies',0),
(17,6,'Friends',0),
(18,6,'Trading Partner',0),
(19,7,'Enemies',0),
(20,7,'Friends',0),
(21,7,'Trading Partner',0);
/*!40000 ALTER TABLE `account_vipgroups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `account_viplist`
--

DROP TABLE IF EXISTS `account_viplist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_viplist` (
  `account_id` int(11) unsigned NOT NULL COMMENT 'id of account whose viplist entry it is',
  `player_id` int(11) NOT NULL COMMENT 'id of target player of viplist entry',
  `description` varchar(128) NOT NULL DEFAULT '',
  `icon` tinyint(2) unsigned NOT NULL DEFAULT 0,
  `notify` tinyint(1) NOT NULL DEFAULT 0,
  UNIQUE KEY `account_viplist_unique` (`account_id`,`player_id`),
  KEY `account_id` (`account_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `account_viplist_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_viplist_player_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_viplist`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `account_viplist` WRITE;
/*!40000 ALTER TABLE `account_viplist` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_viplist` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `password` text NOT NULL,
  `email` varchar(255) NOT NULL DEFAULT '',
  `created` int(11) NOT NULL DEFAULT 0,
  `rlname` varchar(255) NOT NULL DEFAULT '',
  `location` varchar(255) NOT NULL DEFAULT '',
  `country` varchar(3) NOT NULL DEFAULT '',
  `web_lastlogin` int(11) NOT NULL DEFAULT 0,
  `web_flags` int(11) NOT NULL DEFAULT 0,
  `email_hash` varchar(32) NOT NULL DEFAULT '',
  `email_new` varchar(255) NOT NULL DEFAULT '',
  `email_new_time` int(11) NOT NULL DEFAULT 0,
  `email_code` varchar(255) NOT NULL DEFAULT '',
  `email_next` int(11) NOT NULL DEFAULT 0,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `phone` varchar(15) DEFAULT NULL,
  `key` varchar(64) NOT NULL DEFAULT '',
  `premdays` int(11) NOT NULL DEFAULT 0,
  `premdays_purchased` int(11) NOT NULL DEFAULT 0,
  `lastday` int(10) unsigned NOT NULL DEFAULT 0,
  `type` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `coins` int(12) unsigned NOT NULL DEFAULT 0,
  `coins_transferable` int(12) unsigned NOT NULL DEFAULT 0,
  `tournament_coins` int(12) unsigned NOT NULL DEFAULT 0,
  `creation` int(11) unsigned NOT NULL DEFAULT 0,
  `recruiter` int(6) DEFAULT 0,
  `house_bid_id` int(11) NOT NULL DEFAULT 0,
  `vote` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES
(1,'god','87aea4779f9520da3ce014252f74becb425814db','@god',0,'','','pl',1772992968,0,'','',0,'',0,0,'','',27,30,1775349393,6,0,4850,0,1772719165,0,0,0),
(2,'admin','87aea4779f9520da3ce014252f74becb425814db','tibia98tibia@gmail.com',1772752109,'','','us',1773281243,3,'','',0,'',0,0,'','',0,0,0,5,0,0,0,1772752565,0,0,0),
(3,'allah','3e2428b7de1728e59611d46d438be7a8118c90f0','allah@gmail.com',1772754425,'','','pl',0,0,'','',0,'',0,0,NULL,'',0,0,0,1,0,240,0,1772754456,0,0,0),
(4,'213323','bd59182b0be579c5cf9ad1785b994b3afa05020d','1@o2.pl',1772802495,'','','ga',0,0,'','',0,'',0,0,NULL,'',0,0,0,1,0,0,0,0,0,0,0),
(5,'cwelcyk','32e4c68cc0f303943034175921e806567c24a3fb','cwel@gmail.com',1772842176,'','','pl',0,0,'','',0,'',0,0,NULL,'',0,0,0,1,0,0,0,0,0,0,0),
(6,'polskatest','32e4c68cc0f303943034175921e806567c24a3fb','1cwel@gmail.com',1772842338,'','','pl',0,0,'','',0,'',0,0,NULL,'',0,0,0,1,0,0,0,0,0,0,0),
(7,'cwelcyki','32e4c68cc0f303943034175921e806567c24a3fb','cwele@gmail.com',1772842376,'','','pl',0,0,'','',0,'',0,0,NULL,'',0,0,0,1,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `oncreate_accounts` AFTER INSERT ON `accounts` FOR EACH ROW BEGIN
    INSERT INTO `account_vipgroups` (`account_id`, `name`, `customizable`) VALUES (NEW.`id`, 'Enemies', 0);
    INSERT INTO `account_vipgroups` (`account_id`, `name`, `customizable`) VALUES (NEW.`id`, 'Friends', 0);
    INSERT INTO `account_vipgroups` (`account_id`, `name`, `customizable`) VALUES (NEW.`id`, 'Trading Partner', 0);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `boosted_boss`
--

DROP TABLE IF EXISTS `boosted_boss`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `boosted_boss` (
  `boostname` text DEFAULT NULL,
  `date` varchar(250) NOT NULL DEFAULT '',
  `raceid` varchar(250) NOT NULL DEFAULT '',
  `looktypeEx` int(11) NOT NULL DEFAULT 0,
  `looktype` int(11) NOT NULL DEFAULT 136,
  `lookfeet` int(11) NOT NULL DEFAULT 0,
  `looklegs` int(11) NOT NULL DEFAULT 0,
  `lookhead` int(11) NOT NULL DEFAULT 0,
  `lookbody` int(11) NOT NULL DEFAULT 0,
  `lookaddons` int(11) NOT NULL DEFAULT 0,
  `lookmount` int(11) DEFAULT 0,
  PRIMARY KEY (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boosted_boss`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `boosted_boss` WRITE;
/*!40000 ALTER TABLE `boosted_boss` DISABLE KEYS */;
INSERT INTO `boosted_boss` VALUES
('Ahau','8','2346',0,1591,0,0,0,0,0,0);
/*!40000 ALTER TABLE `boosted_boss` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `boosted_creature`
--

DROP TABLE IF EXISTS `boosted_creature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `boosted_creature` (
  `boostname` text DEFAULT NULL,
  `date` varchar(250) NOT NULL DEFAULT '',
  `raceid` varchar(250) NOT NULL DEFAULT '',
  `looktype` int(11) NOT NULL DEFAULT 136,
  `lookfeet` int(11) NOT NULL DEFAULT 0,
  `looklegs` int(11) NOT NULL DEFAULT 0,
  `lookhead` int(11) NOT NULL DEFAULT 0,
  `lookbody` int(11) NOT NULL DEFAULT 0,
  `lookaddons` int(11) NOT NULL DEFAULT 0,
  `lookmount` int(11) DEFAULT 0,
  PRIMARY KEY (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boosted_creature`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `boosted_creature` WRITE;
/*!40000 ALTER TABLE `boosted_creature` DISABLE KEYS */;
INSERT INTO `boosted_creature` VALUES
('Honour Guard','8','712',298,0,0,0,0,0,0);
/*!40000 ALTER TABLE `boosted_creature` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `coins_transactions`
--

DROP TABLE IF EXISTS `coins_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `coins_transactions` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int(11) unsigned NOT NULL,
  `type` tinyint(1) unsigned NOT NULL,
  `coin_type` tinyint(1) unsigned NOT NULL DEFAULT 1,
  `amount` int(12) unsigned NOT NULL,
  `description` varchar(3500) NOT NULL,
  `timestamp` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `account_id` (`account_id`),
  CONSTRAINT `coins_transactions_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coins_transactions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `coins_transactions` WRITE;
/*!40000 ALTER TABLE `coins_transactions` DISABLE KEYS */;
INSERT INTO `coins_transactions` VALUES
(1,1,2,3,900,'REMOVE Coins','2026-03-05 23:29:27'),
(2,1,2,3,250,'REMOVE Coins','2026-03-05 23:35:11'),
(3,3,1,3,500,'ADD Coins','2026-03-06 01:13:58'),
(4,3,2,3,260,'REMOVE Coins','2026-03-06 01:33:48');
/*!40000 ALTER TABLE `coins_transactions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `daily_reward_history`
--

DROP TABLE IF EXISTS `daily_reward_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `daily_reward_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `daystreak` smallint(2) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL,
  `timestamp` int(11) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `daily_reward_history_player_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `daily_reward_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `daily_reward_history` WRITE;
/*!40000 ALTER TABLE `daily_reward_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `daily_reward_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `forge_history`
--

DROP TABLE IF EXISTS `forge_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `forge_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `action_type` int(11) NOT NULL DEFAULT 0,
  `description` text NOT NULL,
  `is_success` tinyint(4) NOT NULL DEFAULT 0,
  `bonus` tinyint(4) NOT NULL DEFAULT 0,
  `done_at` bigint(20) NOT NULL,
  `done_at_date` datetime DEFAULT current_timestamp(),
  `cost` bigint(20) unsigned NOT NULL DEFAULT 0,
  `gained` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_player_done_at` (`player_id`,`done_at`),
  CONSTRAINT `1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forge_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `forge_history` WRITE;
/*!40000 ALTER TABLE `forge_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `forge_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `global_storage`
--

DROP TABLE IF EXISTS `global_storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `global_storage` (
  `key` varchar(32) NOT NULL,
  `value` text NOT NULL,
  UNIQUE KEY `global_storage_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `global_storage`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `global_storage` WRITE;
/*!40000 ALTER TABLE `global_storage` DISABLE KEYS */;
INSERT INTO `global_storage` VALUES
('14110','1773032700'),
('40000','4');
/*!40000 ALTER TABLE `global_storage` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guild_invites`
--

DROP TABLE IF EXISTS `guild_invites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guild_invites` (
  `player_id` int(11) NOT NULL DEFAULT 0,
  `guild_id` int(11) NOT NULL DEFAULT 0,
  `date` int(11) NOT NULL,
  PRIMARY KEY (`player_id`,`guild_id`),
  KEY `guild_id` (`guild_id`),
  CONSTRAINT `guild_invites_guild_fk` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE,
  CONSTRAINT `guild_invites_player_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_invites`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guild_invites` WRITE;
/*!40000 ALTER TABLE `guild_invites` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_invites` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guild_membership`
--

DROP TABLE IF EXISTS `guild_membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guild_membership` (
  `player_id` int(11) NOT NULL,
  `guild_id` int(11) NOT NULL,
  `rank_id` int(11) NOT NULL,
  `nick` varchar(15) NOT NULL DEFAULT '',
  PRIMARY KEY (`player_id`),
  KEY `guild_id` (`guild_id`),
  KEY `rank_id` (`rank_id`),
  CONSTRAINT `guild_membership_guild_fk` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `guild_membership_player_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `guild_membership_rank_fk` FOREIGN KEY (`rank_id`) REFERENCES `guild_ranks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_membership`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guild_membership` WRITE;
/*!40000 ALTER TABLE `guild_membership` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_membership` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guild_ranks`
--

DROP TABLE IF EXISTS `guild_ranks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guild_ranks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `guild_id` int(11) NOT NULL COMMENT 'guild',
  `name` varchar(255) NOT NULL COMMENT 'rank name',
  `level` int(11) NOT NULL COMMENT 'rank level - leader, vice, member, maybe something else',
  PRIMARY KEY (`id`),
  KEY `guild_id` (`guild_id`),
  CONSTRAINT `guild_ranks_fk` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_ranks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guild_ranks` WRITE;
/*!40000 ALTER TABLE `guild_ranks` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_ranks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guild_wars`
--

DROP TABLE IF EXISTS `guild_wars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guild_wars` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `guild1` int(11) NOT NULL DEFAULT 0,
  `guild2` int(11) NOT NULL DEFAULT 0,
  `name1` varchar(255) NOT NULL,
  `name2` varchar(255) NOT NULL,
  `status` tinyint(2) unsigned NOT NULL DEFAULT 0,
  `started` bigint(15) NOT NULL DEFAULT 0,
  `ended` bigint(15) NOT NULL DEFAULT 0,
  `frags_limit` smallint(4) unsigned NOT NULL DEFAULT 0,
  `payment` bigint(13) unsigned NOT NULL DEFAULT 0,
  `duration_days` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `guild1` (`guild1`),
  KEY `guild2` (`guild2`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_wars`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guild_wars` WRITE;
/*!40000 ALTER TABLE `guild_wars` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_wars` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guilds`
--

DROP TABLE IF EXISTS `guilds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guilds` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `level` int(11) NOT NULL DEFAULT 1,
  `name` varchar(255) NOT NULL,
  `ownerid` int(11) NOT NULL,
  `creationdata` int(11) NOT NULL,
  `motd` varchar(255) NOT NULL DEFAULT '',
  `residence` int(11) NOT NULL DEFAULT 0,
  `balance` bigint(20) unsigned NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `description` text NOT NULL,
  `logo_name` varchar(255) NOT NULL DEFAULT 'default.gif',
  PRIMARY KEY (`id`),
  UNIQUE KEY `guilds_name_unique` (`name`),
  UNIQUE KEY `guilds_owner_unique` (`ownerid`),
  CONSTRAINT `guilds_ownerid_fk` FOREIGN KEY (`ownerid`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guilds`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guilds` WRITE;
/*!40000 ALTER TABLE `guilds` DISABLE KEYS */;
/*!40000 ALTER TABLE `guilds` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `oncreate_guilds` AFTER INSERT ON `guilds` FOR EACH ROW BEGIN
    INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('The Leader', 3, NEW.`id`);
    INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Vice-Leader', 2, NEW.`id`);
    INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Member', 1, NEW.`id`);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `guildwar_kills`
--

DROP TABLE IF EXISTS `guildwar_kills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guildwar_kills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `killer` varchar(50) NOT NULL,
  `target` varchar(50) NOT NULL,
  `killerguild` int(11) NOT NULL DEFAULT 0,
  `targetguild` int(11) NOT NULL DEFAULT 0,
  `warid` int(11) NOT NULL DEFAULT 0,
  `time` bigint(15) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `warid` (`warid`),
  CONSTRAINT `guildwar_kills_warid_fk` FOREIGN KEY (`warid`) REFERENCES `guild_wars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guildwar_kills`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guildwar_kills` WRITE;
/*!40000 ALTER TABLE `guildwar_kills` DISABLE KEYS */;
/*!40000 ALTER TABLE `guildwar_kills` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `house_lists`
--

DROP TABLE IF EXISTS `house_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `house_lists` (
  `house_id` int(11) NOT NULL,
  `listid` int(11) NOT NULL,
  `version` bigint(20) NOT NULL DEFAULT 0,
  `list` text NOT NULL,
  PRIMARY KEY (`house_id`,`listid`),
  KEY `house_id_index` (`house_id`),
  KEY `version` (`version`),
  CONSTRAINT `houses_list_house_fk` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_lists`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `house_lists` WRITE;
/*!40000 ALTER TABLE `house_lists` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_lists` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `houses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` int(11) NOT NULL,
  `new_owner` int(11) NOT NULL DEFAULT -1,
  `paid` int(10) unsigned NOT NULL DEFAULT 0,
  `warnings` int(11) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `rent` int(11) NOT NULL DEFAULT 0,
  `town_id` int(11) NOT NULL DEFAULT 0,
  `size` int(11) NOT NULL DEFAULT 0,
  `guildid` int(11) DEFAULT NULL,
  `beds` int(11) NOT NULL DEFAULT 0,
  `bidder` int(11) NOT NULL DEFAULT 0,
  `bidder_name` varchar(255) NOT NULL DEFAULT '',
  `highest_bid` int(11) NOT NULL DEFAULT 0,
  `internal_bid` int(11) NOT NULL DEFAULT 0,
  `bid_end_date` int(11) NOT NULL DEFAULT 0,
  `state` smallint(5) unsigned NOT NULL DEFAULT 0,
  `transfer_status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `owner` (`owner`),
  KEY `town_id` (`town_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3697 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES
(2628,0,-1,0,0,'Castle of the Winds',500000,5,493,NULL,0,0,'',0,0,0,0,0),
(2629,0,-1,0,0,'Ab\'Dendriel Clanhall',250000,5,310,NULL,0,0,'',0,0,0,0,0),
(2630,0,-1,0,0,'Underwood 9',50000,5,13,NULL,0,0,'',0,0,0,0,0),
(2631,0,-1,0,0,'Treetop 13',100000,5,26,NULL,0,0,'',0,0,0,0,0),
(2632,0,-1,0,0,'Underwood 8',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2633,0,-1,0,0,'Treetop 11',50000,5,16,NULL,0,0,'',0,0,0,0,0),
(2635,0,-1,0,0,'Great Willow 2a',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2637,0,-1,0,0,'Great Willow 2b',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2638,0,-1,0,0,'Great Willow Western Wing',100000,5,53,NULL,0,0,'',0,0,0,0,0),
(2640,0,-1,0,0,'Great Willow 1',100000,5,28,NULL,0,0,'',0,0,0,0,0),
(2642,0,-1,0,0,'Great Willow 3a',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2644,0,-1,0,0,'Great Willow 3b',80000,5,32,NULL,0,0,'',0,0,0,0,0),
(2645,0,-1,0,0,'Great Willow 4a',25000,5,17,NULL,0,0,'',0,0,0,0,0),
(2648,0,-1,0,0,'Great Willow 4b',25000,5,17,NULL,0,0,'',0,0,0,0,0),
(2649,0,-1,0,0,'Underwood 6',100000,5,31,NULL,0,0,'',0,0,0,0,0),
(2650,0,-1,0,0,'Underwood 3',100000,5,33,NULL,0,0,'',0,0,0,0,0),
(2651,0,-1,0,0,'Underwood 5',80000,5,26,NULL,0,0,'',0,0,0,0,0),
(2652,0,-1,0,0,'Underwood 2',100000,5,31,NULL,0,0,'',0,0,0,0,0),
(2653,0,-1,0,0,'Underwood 1',100000,5,31,NULL,0,0,'',0,0,0,0,0),
(2654,0,-1,0,0,'Prima Arbor',400000,5,197,NULL,0,0,'',0,0,0,0,0),
(2655,0,-1,0,0,'Underwood 7',200000,5,28,NULL,0,0,'',0,0,0,0,0),
(2656,0,-1,0,0,'Underwood 10',25000,5,13,NULL,0,0,'',0,0,0,0,0),
(2657,0,-1,0,0,'Underwood 4',100000,5,43,NULL,0,0,'',0,0,0,0,0),
(2658,0,-1,0,0,'Treetop 9',50000,5,21,NULL,0,0,'',0,0,0,0,0),
(2659,0,-1,0,0,'Treetop 10',80000,5,21,NULL,0,0,'',0,0,0,0,0),
(2660,0,-1,0,0,'Treetop 8',25000,5,16,NULL,0,0,'',0,0,0,0,0),
(2661,0,-1,0,0,'Treetop 7',50000,5,16,NULL,0,0,'',0,0,0,0,0),
(2662,0,-1,0,0,'Treetop 6',25000,5,9,NULL,0,0,'',0,0,0,0,0),
(2663,0,-1,0,0,'Treetop 5 (Shop)',80000,5,27,NULL,0,0,'',0,0,0,0,0),
(2664,0,-1,0,0,'Treetop 12 (Shop)',100000,5,27,NULL,0,0,'',0,0,0,0,0),
(2665,0,-1,0,0,'Treetop 4 (Shop)',80000,5,25,NULL,0,0,'',0,0,0,0,0),
(2666,0,-1,0,0,'Treetop 3 (Shop)',80000,5,25,NULL,0,0,'',0,0,0,0,0),
(2687,0,-1,0,0,'Northern Street 1a',100000,6,21,NULL,0,0,'',0,0,0,0,0),
(2688,0,-1,0,0,'Park Lane 3a',100000,6,25,NULL,0,0,'',0,0,0,0,0),
(2689,0,-1,0,0,'Park Lane 1a',150000,6,28,NULL,0,0,'',0,0,0,0,0),
(2690,0,-1,0,0,'Park Lane 4',150000,6,22,NULL,0,0,'',0,0,0,0,0),
(2691,0,-1,0,0,'Park Lane 2',150000,6,22,NULL,0,0,'',0,0,0,0,0),
(2692,0,-1,0,0,'Theater Avenue 7, Flat 04',50000,6,11,NULL,0,0,'',0,0,0,0,0),
(2693,0,-1,0,0,'Theater Avenue 7, Flat 03',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2694,0,-1,0,0,'Theater Avenue 7, Flat 05',50000,6,9,NULL,0,0,'',0,0,0,0,0),
(2695,0,-1,0,0,'Theater Avenue 7, Flat 06',25000,6,7,NULL,0,0,'',0,0,0,0,0),
(2696,0,-1,0,0,'Theater Avenue 7, Flat 02',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2697,0,-1,0,0,'Theater Avenue 7, Flat 01',25000,6,7,NULL,0,0,'',0,0,0,0,0),
(2698,0,-1,0,0,'Northern Street 5',200000,6,47,NULL,0,0,'',0,0,0,0,0),
(2699,0,-1,0,0,'Northern Street 7',150000,6,40,NULL,0,0,'',0,0,0,0,0),
(2700,0,-1,0,0,'Theater Avenue 6e',80000,6,16,NULL,0,0,'',0,0,0,0,0),
(2701,0,-1,0,0,'Theater Avenue 6c',25000,6,5,NULL,0,0,'',0,0,0,0,0),
(2702,0,-1,0,0,'Theater Avenue 6a',80000,6,16,NULL,0,0,'',0,0,0,0,0),
(2703,0,-1,0,0,'Theater Avenue, Tower',300000,6,70,NULL,0,0,'',0,0,0,0,0),
(2705,0,-1,0,0,'East Lane 2',300000,6,108,NULL,0,0,'',0,0,0,0,0),
(2706,0,-1,0,0,'Harbour Lane 2a (Shop)',80000,6,17,NULL,0,0,'',0,0,0,0,0),
(2707,0,-1,0,0,'Harbour Lane 2b (Shop)',80000,6,17,NULL,0,0,'',0,0,0,0,0),
(2708,0,-1,0,0,'Harbour Lane 3',400000,6,84,NULL,0,0,'',0,0,0,0,0),
(2709,0,-1,0,0,'Magician\'s Alley 8',150000,6,26,NULL,0,0,'',0,0,0,0,0),
(2710,0,-1,0,0,'Lonely Sea Side Hostel',400000,6,281,NULL,0,0,'',0,0,0,0,0),
(2711,0,-1,0,0,'Suntower',500000,6,232,NULL,0,0,'',0,0,0,0,0),
(2712,0,-1,0,0,'House of Recreation',500000,6,401,NULL,0,0,'',0,0,0,0,0),
(2713,0,-1,0,0,'Carlin Clanhall',250000,6,211,NULL,0,0,'',0,0,0,0,0),
(2714,0,-1,0,0,'Magician\'s Alley 4',200000,6,49,NULL,0,0,'',0,0,0,0,0),
(2715,0,-1,0,0,'Theater Avenue 14 (Shop)',200000,6,47,NULL,0,0,'',0,0,0,0,0),
(2716,0,-1,0,0,'Theater Avenue 12',80000,6,19,NULL,0,0,'',0,0,0,0,0),
(2717,0,-1,0,0,'Magician\'s Alley 1',100000,6,19,NULL,0,0,'',0,0,0,0,0),
(2718,0,-1,0,0,'Theater Avenue 10',100000,6,22,NULL,0,0,'',0,0,0,0,0),
(2719,0,-1,0,0,'Magician\'s Alley 1b',25000,6,13,NULL,0,0,'',0,0,0,0,0),
(2720,0,-1,0,0,'Magician\'s Alley 1a',25000,6,12,NULL,0,0,'',0,0,0,0,0),
(2721,0,-1,0,0,'Magician\'s Alley 1c',25000,6,10,NULL,0,0,'',0,0,0,0,0),
(2722,0,-1,0,0,'Magician\'s Alley 1d',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2723,0,-1,0,0,'Magician\'s Alley 5c',100000,6,21,NULL,0,0,'',0,0,0,0,0),
(2724,0,-1,0,0,'Magician\'s Alley 5f',80000,6,21,NULL,0,0,'',0,0,0,0,0),
(2725,0,-1,0,0,'Magician\'s Alley 5b',50000,6,19,NULL,0,0,'',0,0,0,0,0),
(2727,0,-1,0,0,'Magician\'s Alley 5a',50000,6,22,NULL,0,0,'',0,0,0,0,0),
(2729,0,-1,0,0,'Central Plaza 3 (Shop)',50000,6,17,NULL,0,0,'',0,0,0,0,0),
(2730,0,-1,0,0,'Central Plaza 2 (Shop)',25000,6,17,NULL,0,0,'',0,0,0,0,0),
(2731,0,-1,0,0,'Central Plaza 1 (Shop)',50000,6,17,NULL,0,0,'',0,0,0,0,0),
(2732,0,-1,0,0,'Theater Avenue 8b',100000,6,26,NULL,0,0,'',0,0,0,0,0),
(2733,0,-1,0,0,'Harbour Lane 1 (Shop)',100000,6,26,NULL,0,0,'',0,0,0,0,0),
(2734,0,-1,0,0,'Theater Avenue 6f',80000,6,16,NULL,0,0,'',0,0,0,0,0),
(2735,0,-1,0,0,'Theater Avenue 6d',25000,6,5,NULL,0,0,'',0,0,0,0,0),
(2736,0,-1,0,0,'Theater Avenue 6b',50000,6,16,NULL,0,0,'',0,0,0,0,0),
(2737,0,-1,0,0,'Northern Street 3a',80000,6,16,NULL,0,0,'',0,0,0,0,0),
(2738,0,-1,0,0,'Northern Street 3b',80000,6,17,NULL,0,0,'',0,0,0,0,0),
(2739,0,-1,0,0,'Northern Street 1b',80000,6,21,NULL,0,0,'',0,0,0,0,0),
(2740,0,-1,0,0,'Northern Street 1c',80000,6,16,NULL,0,0,'',0,0,0,0,0),
(2741,0,-1,0,0,'Theater Avenue 7, Flat 14',25000,6,11,NULL,0,0,'',0,0,0,0,0),
(2742,0,-1,0,0,'Theater Avenue 7, Flat 13',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2743,0,-1,0,0,'Theater Avenue 7, Flat 15',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2744,0,-1,0,0,'Theater Avenue 7, Flat 12',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2745,0,-1,0,0,'Theater Avenue 7, Flat 11',50000,6,11,NULL,0,0,'',0,0,0,0,0),
(2746,0,-1,0,0,'Theater Avenue 7, Flat 16',25000,6,9,NULL,0,0,'',0,0,0,0,0),
(2747,0,-1,0,0,'Theater Avenue 5',200000,6,81,NULL,0,0,'',0,0,0,0,0),
(2751,0,-1,0,0,'Harbour Flats, Flat 11',25000,6,13,NULL,0,0,'',0,0,0,0,0),
(2752,0,-1,0,0,'Harbour Flats, Flat 13',25000,6,13,NULL,0,0,'',0,0,0,0,0),
(2753,0,-1,0,0,'Harbour Flats, Flat 15',50000,6,21,NULL,0,0,'',0,0,0,0,0),
(2755,0,-1,0,0,'Harbour Flats, Flat 12',50000,6,22,NULL,0,0,'',0,0,0,0,0),
(2757,0,-1,0,0,'Harbour Flats, Flat 16',50000,6,22,NULL,0,0,'',0,0,0,0,0),
(2759,0,-1,0,0,'Harbour Flats, Flat 21',50000,6,19,NULL,0,0,'',0,0,0,0,0),
(2760,0,-1,0,0,'Harbour Flats, Flat 22',80000,6,22,NULL,0,0,'',0,0,0,0,0),
(2761,0,-1,0,0,'Harbour Flats, Flat 23',25000,6,10,NULL,0,0,'',0,0,0,0,0),
(2763,0,-1,0,0,'Park Lane 1b',200000,6,32,NULL,0,0,'',0,0,0,0,0),
(2764,0,-1,0,0,'Theater Avenue 8a',100000,6,26,NULL,0,0,'',0,0,0,0,0),
(2765,0,-1,0,0,'Theater Avenue 11a',100000,6,29,NULL,0,0,'',0,0,0,0,0),
(2767,0,-1,0,0,'Theater Avenue 11b',100000,6,29,NULL,0,0,'',0,0,0,0,0),
(2768,0,-1,0,0,'Caretaker\'s Residence',600000,6,231,NULL,0,0,'',0,0,0,0,0),
(2769,0,-1,0,0,'Moonkeep',250000,6,289,NULL,0,0,'',0,0,0,0,0),
(2770,0,-1,0,0,'Mangrove 1',80000,5,31,NULL,0,0,'',0,0,0,0,0),
(2771,0,-1,0,0,'Coastwood 2',50000,5,16,NULL,0,0,'',0,0,0,0,0),
(2772,0,-1,0,0,'Coastwood 1',50000,5,16,NULL,0,0,'',0,0,0,0,0),
(2773,0,-1,0,0,'Coastwood 3',50000,5,22,NULL,0,0,'',0,0,0,0,0),
(2774,0,-1,0,0,'Coastwood 4',50000,5,19,NULL,0,0,'',0,0,0,0,0),
(2775,0,-1,0,0,'Mangrove 4',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2776,0,-1,0,0,'Coastwood 10',80000,5,26,NULL,0,0,'',0,0,0,0,0),
(2777,0,-1,0,0,'Coastwood 5',50000,5,26,NULL,0,0,'',0,0,0,0,0),
(2778,0,-1,0,0,'Coastwood 6 (Shop)',80000,5,29,NULL,0,0,'',0,0,0,0,0),
(2779,0,-1,0,0,'Coastwood 7',25000,5,12,NULL,0,0,'',0,0,0,0,0),
(2780,0,-1,0,0,'Coastwood 8',50000,5,21,NULL,0,0,'',0,0,0,0,0),
(2781,0,-1,0,0,'Coastwood 9',50000,5,17,NULL,0,0,'',0,0,0,0,0),
(2782,0,-1,0,0,'Treetop 2',25000,5,13,NULL,0,0,'',0,0,0,0,0),
(2783,0,-1,0,0,'Treetop 1',25000,5,13,NULL,0,0,'',0,0,0,0,0),
(2784,0,-1,0,0,'Mangrove 3',80000,5,21,NULL,0,0,'',0,0,0,0,0),
(2785,0,-1,0,0,'Mangrove 2',50000,5,25,NULL,0,0,'',0,0,0,0,0),
(2786,0,-1,0,0,'The Hideout',250000,5,378,NULL,0,0,'',0,0,0,0,0),
(2787,0,-1,0,0,'Shadow Towers',250000,5,402,NULL,0,0,'',0,0,0,0,0),
(2788,0,-1,0,0,'Druids Retreat A',50000,6,31,NULL,0,0,'',0,0,0,0,0),
(2789,0,-1,0,0,'Druids Retreat C',50000,6,22,NULL,0,0,'',0,0,0,0,0),
(2790,0,-1,0,0,'Druids Retreat B',50000,6,29,NULL,0,0,'',0,0,0,0,0),
(2791,0,-1,0,0,'Druids Retreat D',80000,6,27,NULL,0,0,'',0,0,0,0,0),
(2792,0,-1,0,0,'East Lane 1b',150000,6,40,NULL,0,0,'',0,0,0,0,0),
(2793,0,-1,0,0,'East Lane 1a',200000,6,54,NULL,0,0,'',0,0,0,0,0),
(2794,0,-1,0,0,'Senja Village 11',80000,6,56,NULL,0,0,'',0,0,0,0,0),
(2795,0,-1,0,0,'Senja Village 10',50000,6,33,NULL,0,0,'',0,0,0,0,0),
(2796,0,-1,0,0,'Senja Village 9',80000,6,55,NULL,0,0,'',0,0,0,0,0),
(2797,0,-1,0,0,'Senja Village 8',50000,6,35,NULL,0,0,'',0,0,0,0,0),
(2798,0,-1,0,0,'Senja Village 7',25000,6,17,NULL,0,0,'',0,0,0,0,0),
(2799,0,-1,0,0,'Senja Village 6b',25000,6,17,NULL,0,0,'',0,0,0,0,0),
(2800,0,-1,0,0,'Senja Village 6a',50000,6,17,NULL,0,0,'',0,0,0,0,0),
(2801,0,-1,0,0,'Senja Village 5',50000,6,25,NULL,0,0,'',0,0,0,0,0),
(2802,0,-1,0,0,'Senja Village 4',50000,6,34,NULL,0,0,'',0,0,0,0,0),
(2803,0,-1,0,0,'Senja Village 3',50000,6,37,NULL,0,0,'',0,0,0,0,0),
(2804,0,-1,0,0,'Senja Village 1b',50000,6,34,NULL,0,0,'',0,0,0,0,0),
(2805,0,-1,0,0,'Senja Village 1a',25000,6,17,NULL,0,0,'',0,0,0,0,0),
(2806,0,-1,0,0,'Rosebud C',100000,6,31,NULL,0,0,'',0,0,0,0,0),
(2807,0,-1,0,0,'Rosebud B',80000,6,25,NULL,0,0,'',0,0,0,0,0),
(2808,0,-1,0,0,'Rosebud A',50000,6,25,NULL,0,0,'',0,0,0,0,0),
(2809,0,-1,0,0,'Park Lane 3b',100000,6,25,NULL,0,0,'',0,0,0,0,0),
(2810,0,-1,0,0,'Northport Village 6',80000,6,37,NULL,0,0,'',0,0,0,0,0),
(2811,0,-1,0,0,'Northport Village 5',80000,6,31,NULL,0,0,'',0,0,0,0,0),
(2812,0,-1,0,0,'Northport Village 4',100000,6,47,NULL,0,0,'',0,0,0,0,0),
(2813,0,-1,0,0,'Northport Village 3',150000,6,97,NULL,0,0,'',0,0,0,0,0),
(2814,0,-1,0,0,'Northport Village 2',50000,6,25,NULL,0,0,'',0,0,0,0,0),
(2815,0,-1,0,0,'Northport Village 1',50000,6,25,NULL,0,0,'',0,0,0,0,0),
(2816,0,-1,0,0,'Nautic Observer',200000,6,156,NULL,0,0,'',0,0,0,0,0),
(2817,0,-1,0,0,'Nordic Stronghold',250000,6,410,NULL,0,0,'',0,0,0,0,0),
(2818,0,-1,0,0,'Senja Clanhall',250000,6,215,NULL,0,0,'',0,0,0,0,0),
(2819,0,-1,0,0,'Seawatch',250000,6,422,NULL,0,0,'',0,0,0,0,0),
(2820,0,-1,0,0,'Dwarven Magnate\'s Estate',300000,7,248,NULL,0,0,'',0,0,0,0,0),
(2821,0,-1,0,0,'Forge Master\'s Quarters',300000,7,352,NULL,0,0,'',0,0,0,0,0),
(2822,0,-1,0,0,'Upper Barracks 13',25000,7,16,NULL,0,0,'',0,0,0,0,0),
(2823,0,-1,0,0,'Upper Barracks 5',80000,7,27,NULL,0,0,'',0,0,0,0,0),
(2824,0,-1,0,0,'Upper Barracks 3',80000,7,16,NULL,0,0,'',0,0,0,0,0),
(2825,0,-1,0,0,'Upper Barracks 4',50000,7,16,NULL,0,0,'',0,0,0,0,0),
(2826,0,-1,0,0,'Upper Barracks 2',80000,7,27,NULL,0,0,'',0,0,0,0,0),
(2827,0,-1,0,0,'Upper Barracks 1',50000,7,16,NULL,0,0,'',0,0,0,0,0),
(2828,0,-1,0,0,'Tunnel Gardens 9',150000,7,81,NULL,0,0,'',0,0,0,0,0),
(2829,0,-1,0,0,'Tunnel Gardens 8',25000,7,21,NULL,0,0,'',0,0,0,0,0),
(2830,0,-1,0,0,'Tunnel Gardens 7',50000,7,21,NULL,0,0,'',0,0,0,0,0),
(2831,0,-1,0,0,'Tunnel Gardens 6',25000,7,21,NULL,0,0,'',0,0,0,0,0),
(2832,0,-1,0,0,'Tunnel Gardens 5',25000,7,21,NULL,0,0,'',0,0,0,0,0),
(2835,0,-1,0,0,'Tunnel Gardens 4',80000,7,30,NULL,0,0,'',0,0,0,0,0),
(2836,0,-1,0,0,'Tunnel Gardens 2',80000,7,27,NULL,0,0,'',0,0,0,0,0),
(2837,0,-1,0,0,'Tunnel Gardens 1',80000,7,27,NULL,0,0,'',0,0,0,0,0),
(2838,0,-1,0,0,'Tunnel Gardens 3',80000,7,30,NULL,0,0,'',0,0,0,0,0),
(2839,0,-1,0,0,'The Market 4 (Shop)',80000,7,36,NULL,0,0,'',0,0,0,0,0),
(2840,0,-1,0,0,'The Market 3 (Shop)',80000,7,29,NULL,0,0,'',0,0,0,0,0),
(2841,0,-1,0,0,'The Market 2 (Shop)',50000,7,22,NULL,0,0,'',0,0,0,0,0),
(2842,0,-1,0,0,'The Market 1 (Shop)',25000,7,13,NULL,0,0,'',0,0,0,0,0),
(2843,0,-1,0,0,'The Farms 6, Fishing Hut',50000,7,21,NULL,0,0,'',0,0,0,0,0),
(2844,0,-1,0,0,'The Farms 5',50000,7,26,NULL,0,0,'',0,0,0,0,0),
(2845,0,-1,0,0,'The Farms 4',25000,7,26,NULL,0,0,'',0,0,0,0,0),
(2846,0,-1,0,0,'The Farms 3',80000,7,26,NULL,0,0,'',0,0,0,0,0),
(2847,0,-1,0,0,'The Farms 2',50000,7,26,NULL,0,0,'',0,0,0,0,0),
(2849,0,-1,0,0,'The Farms 1',80000,7,42,NULL,0,0,'',0,0,0,0,0),
(2850,0,-1,0,0,'Outlaw Camp 14 (Shop)',25000,7,16,NULL,0,0,'',0,0,0,0,0),
(2852,0,-1,0,0,'Outlaw Camp 13 (Shop)',50000,7,17,NULL,0,0,'',0,0,0,0,0),
(2853,0,-1,0,0,'Outlaw Camp 9',80000,7,17,NULL,0,0,'',0,0,0,0,0),
(2854,0,-1,0,0,'Outlaw Camp 7',25000,7,17,NULL,0,0,'',0,0,0,0,0),
(2855,0,-1,0,0,'Outlaw Camp 4',50000,7,17,NULL,0,0,'',0,0,0,0,0),
(2856,0,-1,0,0,'Outlaw Camp 2',50000,7,14,NULL,0,0,'',0,0,0,0,0),
(2857,0,-1,0,0,'Outlaw Camp 3',50000,7,16,NULL,0,0,'',0,0,0,0,0),
(2858,0,-1,0,0,'Outlaw Camp 1',80000,7,39,NULL,0,0,'',0,0,0,0,0),
(2859,0,-1,0,0,'Nobility Quarter 5',100000,7,79,NULL,0,0,'',0,0,0,0,0),
(2860,0,-1,0,0,'Nobility Quarter 4',50000,7,37,NULL,0,0,'',0,0,0,0,0),
(2861,0,-1,0,0,'Nobility Quarter 3',80000,7,37,NULL,0,0,'',0,0,0,0,0),
(2862,0,-1,0,0,'Nobility Quarter 2',50000,7,37,NULL,0,0,'',0,0,0,0,0),
(2863,0,-1,0,0,'Nobility Quarter 1',80000,7,37,NULL,0,0,'',0,0,0,0,0),
(2864,0,-1,0,0,'Lower Barracks 10',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2865,0,-1,0,0,'Lower Barracks 9',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2866,0,-1,0,0,'Lower Barracks 8',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2867,0,-1,0,0,'Lower Barracks 1',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2868,0,-1,0,0,'Lower Barracks 2',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2869,0,-1,0,0,'Lower Barracks 3',80000,7,25,NULL,0,0,'',0,0,0,0,0),
(2870,0,-1,0,0,'Lower Barracks 4',50000,7,26,NULL,0,0,'',0,0,0,0,0),
(2871,0,-1,0,0,'Lower Barracks 5',100000,7,58,NULL,0,0,'',0,0,0,0,0),
(2872,0,-1,0,0,'Lower Barracks 6',100000,7,58,NULL,0,0,'',0,0,0,0,0),
(2873,0,-1,0,0,'Lower Barracks 7',80000,7,26,NULL,0,0,'',0,0,0,0,0),
(2874,0,-1,0,0,'Wolftower',500000,7,387,NULL,0,0,'',0,0,0,0,0),
(2875,0,-1,0,0,'Riverspring',250000,7,353,NULL,0,0,'',0,0,0,0,0),
(2876,0,-1,0,0,'Outlaw Castle',250000,7,180,NULL,0,0,'',0,0,0,0,0),
(2877,0,-1,0,0,'Marble Guildhall',250000,7,338,NULL,0,0,'',0,0,0,0,0),
(2878,0,-1,0,0,'Iron Guildhall',250000,7,308,NULL,0,0,'',0,0,0,0,0),
(2879,0,-1,0,0,'Hill Hideout',250000,7,251,NULL,0,0,'',0,0,0,0,0),
(2880,0,-1,0,0,'Granite Guildhall',250000,7,361,NULL,0,0,'',0,0,0,0,0),
(2881,0,-1,0,0,'Alai Flats, Flat 01',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2882,0,-1,0,0,'Alai Flats, Flat 02',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2883,0,-1,0,0,'Alai Flats, Flat 03',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2884,0,-1,0,0,'Alai Flats, Flat 04',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2885,0,-1,0,0,'Alai Flats, Flat 05',100000,8,25,NULL,0,0,'',0,0,0,0,0),
(2886,0,-1,0,0,'Alai Flats, Flat 06',100000,8,25,NULL,0,0,'',0,0,0,0,0),
(2887,0,-1,0,0,'Alai Flats, Flat 07',25000,8,17,NULL,0,0,'',0,0,0,0,0),
(2888,0,-1,0,0,'Alai Flats, Flat 08',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2889,0,-1,0,0,'Alai Flats, Flat 11',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2890,0,-1,0,0,'Alai Flats, Flat 12',25000,8,17,NULL,0,0,'',0,0,0,0,0),
(2891,0,-1,0,0,'Alai Flats, Flat 13',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2892,0,-1,0,0,'Alai Flats, Flat 14',80000,8,20,NULL,0,0,'',0,0,0,0,0),
(2893,0,-1,0,0,'Alai Flats, Flat 15',100000,8,30,NULL,0,0,'',0,0,0,0,0),
(2894,0,-1,0,0,'Alai Flats, Flat 16',100000,8,30,NULL,0,0,'',0,0,0,0,0),
(2895,0,-1,0,0,'Alai Flats, Flat 17',80000,8,20,NULL,0,0,'',0,0,0,0,0),
(2896,0,-1,0,0,'Alai Flats, Flat 18',50000,8,20,NULL,0,0,'',0,0,0,0,0),
(2897,0,-1,0,0,'Alai Flats, Flat 21',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2898,0,-1,0,0,'Alai Flats, Flat 22',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2899,0,-1,0,0,'Alai Flats, Flat 23',25000,8,17,NULL,0,0,'',0,0,0,0,0),
(2900,0,-1,0,0,'Alai Flats, Flat 28',80000,8,20,NULL,0,0,'',0,0,0,0,0),
(2901,0,-1,0,0,'Alai Flats, Flat 27',80000,8,20,NULL,0,0,'',0,0,0,0,0),
(2902,0,-1,0,0,'Alai Flats, Flat 26',100000,8,30,NULL,0,0,'',0,0,0,0,0),
(2903,0,-1,0,0,'Alai Flats, Flat 25',100000,8,30,NULL,0,0,'',0,0,0,0,0),
(2904,0,-1,0,0,'Alai Flats, Flat 24',80000,8,20,NULL,0,0,'',0,0,0,0,0),
(2905,0,-1,0,0,'Beach Home Apartments, Flat 01',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2906,0,-1,0,0,'Beach Home Apartments, Flat 02',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2907,0,-1,0,0,'Beach Home Apartments, Flat 03',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2908,0,-1,0,0,'Beach Home Apartments, Flat 04',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2909,0,-1,0,0,'Beach Home Apartments, Flat 05',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2910,0,-1,0,0,'Beach Home Apartments, Flat 06',100000,8,19,NULL,0,0,'',0,0,0,0,0),
(2911,0,-1,0,0,'Beach Home Apartments, Flat 11',25000,8,13,NULL,0,0,'',0,0,0,0,0),
(2912,0,-1,0,0,'Beach Home Apartments, Flat 12',50000,8,16,NULL,0,0,'',0,0,0,0,0),
(2913,0,-1,0,0,'Beach Home Apartments, Flat 13',80000,8,16,NULL,0,0,'',0,0,0,0,0),
(2914,0,-1,0,0,'Beach Home Apartments, Flat 14',25000,8,7,NULL,0,0,'',0,0,0,0,0),
(2915,0,-1,0,0,'Beach Home Apartments, Flat 15',25000,8,7,NULL,0,0,'',0,0,0,0,0),
(2916,0,-1,0,0,'Beach Home Apartments, Flat 16',80000,8,19,NULL,0,0,'',0,0,0,0,0),
(2917,0,-1,0,0,'Demon Tower',100000,8,72,NULL,0,0,'',0,0,0,0,0),
(2918,0,-1,0,0,'Farm Lane, 1st floor (Shop)',80000,8,21,NULL,0,0,'',0,0,0,0,0),
(2919,0,-1,0,0,'Farm Lane, 2nd Floor (Shop)',50000,8,21,NULL,0,0,'',0,0,0,0,0),
(2920,0,-1,0,0,'Farm Lane, Basement (Shop)',50000,8,21,NULL,0,0,'',0,0,0,0,0),
(2921,0,-1,0,0,'Fibula Village 1',25000,8,13,NULL,0,0,'',0,0,0,0,0),
(2922,0,-1,0,0,'Fibula Village 2',25000,8,13,NULL,0,0,'',0,0,0,0,0),
(2923,0,-1,0,0,'Fibula Village 4',25000,8,26,NULL,0,0,'',0,0,0,0,0),
(2924,0,-1,0,0,'Fibula Village 5',50000,8,26,NULL,0,0,'',0,0,0,0,0),
(2925,0,-1,0,0,'Fibula Village 3',80000,8,54,NULL,0,0,'',0,0,0,0,0),
(2926,0,-1,0,0,'Fibula Village, Tower Flat',100000,8,78,NULL,0,0,'',0,0,0,0,0),
(2927,0,-1,0,0,'Guildhall of the Red Rose',250000,8,405,NULL,0,0,'',0,0,0,0,0),
(2928,0,-1,0,0,'Fibula Village, Bar (Shop)',100000,8,79,NULL,0,0,'',0,0,0,0,0),
(2929,0,-1,0,0,'Fibula Village, Villa',200000,8,222,NULL,0,0,'',0,0,0,0,0),
(2930,0,-1,0,0,'Greenshore Village 1',80000,8,37,NULL,0,0,'',0,0,0,0,0),
(2931,0,-1,0,0,'Greenshore Clanhall',250000,8,165,NULL,0,0,'',0,0,0,0,0),
(2932,0,-1,0,0,'Castle of Greenshore',250000,8,296,NULL,0,0,'',0,0,0,0,0),
(2933,0,-1,0,0,'Greenshore Village, Shop',80000,8,30,NULL,0,0,'',0,0,0,0,0),
(2934,0,-1,0,0,'Greenshore Village, Villa',300000,8,155,NULL,0,0,'',0,0,0,0,0),
(2935,0,-1,0,0,'Greenshore Village 7',25000,8,21,NULL,0,0,'',0,0,0,0,0),
(2936,0,-1,0,0,'Greenshore Village 3',50000,8,26,NULL,0,0,'',0,0,0,0,0),
(2939,0,-1,0,0,'Greenshore Village 2',50000,8,26,NULL,0,0,'',0,0,0,0,0),
(2940,0,-1,0,0,'Greenshore Village 6',150000,8,71,NULL,0,0,'',0,0,0,0,0),
(2941,0,-1,0,0,'Harbour Place 1 (Shop)',800000,8,22,NULL,0,0,'',0,0,0,0,0),
(2942,0,-1,0,0,'Harbour Place 2 (Shop)',600000,8,26,NULL,0,0,'',0,0,0,0,0),
(2943,0,-1,0,0,'Harbour Place 3',800000,8,87,NULL,0,0,'',0,0,0,0,0),
(2944,0,-1,0,0,'Harbour Place 4',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2945,0,-1,0,0,'Lower Swamp Lane 1',400000,8,74,NULL,0,0,'',0,0,0,0,0),
(2946,0,-1,0,0,'Lower Swamp Lane 3',400000,8,74,NULL,0,0,'',0,0,0,0,0),
(2947,0,-1,0,0,'Main Street 9, 1st floor (Shop)',200000,8,32,NULL,0,0,'',0,0,0,0,0),
(2948,0,-1,0,0,'Main Street 9a, 2nd floor (Shop)',100000,8,17,NULL,0,0,'',0,0,0,0,0),
(2949,0,-1,0,0,'Main Street 9b, 2nd floor (Shop)',150000,8,28,NULL,0,0,'',0,0,0,0,0),
(2950,0,-1,0,0,'Mill Avenue 1 (Shop)',200000,8,26,NULL,0,0,'',0,0,0,0,0),
(2951,0,-1,0,0,'Mill Avenue 2 (Shop)',200000,8,45,NULL,0,0,'',0,0,0,0,0),
(2952,0,-1,0,0,'Mill Avenue 3',100000,8,26,NULL,0,0,'',0,0,0,0,0),
(2953,0,-1,0,0,'Mill Avenue 4',100000,8,26,NULL,0,0,'',0,0,0,0,0),
(2954,0,-1,0,0,'Mill Avenue 5',300000,8,59,NULL,0,0,'',0,0,0,0,0),
(2955,0,-1,0,0,'Open-Air Theatre',150000,8,60,NULL,0,0,'',0,0,0,0,0),
(2956,0,-1,0,0,'Smuggler\'s Den',400000,8,219,NULL,0,0,'',0,0,0,0,0),
(2957,0,-1,0,0,'Sorcerer\'s Avenue 1a',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2958,0,-1,0,0,'Sorcerer\'s Avenue 5 (Shop)',150000,8,49,NULL,0,0,'',0,0,0,0,0),
(2959,0,-1,0,0,'Sorcerer\'s Avenue 1b',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2960,0,-1,0,0,'Sorcerer\'s Avenue 1c',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2961,0,-1,0,0,'Sorcerer\'s Avenue Labs 2a',50000,8,29,NULL,0,0,'',0,0,0,0,0),
(2962,0,-1,0,0,'Sorcerer\'s Avenue Labs 2c',50000,8,29,NULL,0,0,'',0,0,0,0,0),
(2963,0,-1,0,0,'Sorcerer\'s Avenue Labs 2b',50000,8,29,NULL,0,0,'',0,0,0,0,0),
(2964,0,-1,0,0,'Sunset Homes, Flat 01',100000,8,13,NULL,0,0,'',0,0,0,0,0),
(2965,0,-1,0,0,'Sunset Homes, Flat 02',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2966,0,-1,0,0,'Sunset Homes, Flat 03',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2967,0,-1,0,0,'Sunset Homes, Flat 11',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2968,0,-1,0,0,'Sunset Homes, Flat 12',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2969,0,-1,0,0,'Sunset Homes, Flat 13',100000,8,19,NULL,0,0,'',0,0,0,0,0),
(2970,0,-1,0,0,'Sunset Homes, Flat 14',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2971,0,-1,0,0,'Sunset Homes, Flat 21',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2972,0,-1,0,0,'Sunset Homes, Flat 22',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2973,0,-1,0,0,'Sunset Homes, Flat 23',80000,8,19,NULL,0,0,'',0,0,0,0,0),
(2974,0,-1,0,0,'Sunset Homes, Flat 24',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2975,0,-1,0,0,'Thais Hostel',200000,8,117,NULL,0,0,'',0,0,0,0,0),
(2976,0,-1,0,0,'The City Wall 1a',150000,8,26,NULL,0,0,'',0,0,0,0,0),
(2977,0,-1,0,0,'The City Wall 1b',100000,8,26,NULL,0,0,'',0,0,0,0,0),
(2978,0,-1,0,0,'The City Wall 3a',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2979,0,-1,0,0,'The City Wall 3b',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2980,0,-1,0,0,'The City Wall 3c',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2981,0,-1,0,0,'The City Wall 3d',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2982,0,-1,0,0,'The City Wall 3e',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2983,0,-1,0,0,'The City Wall 3f',100000,8,21,NULL,0,0,'',0,0,0,0,0),
(2984,0,-1,0,0,'Upper Swamp Lane 12',300000,8,60,NULL,0,0,'',0,0,0,0,0),
(2985,0,-1,0,0,'Upper Swamp Lane 10',150000,8,31,NULL,0,0,'',0,0,0,0,0),
(2986,0,-1,0,0,'Upper Swamp Lane 8',600000,8,132,NULL,0,0,'',0,0,0,0,0),
(2987,0,-1,0,0,'Upper Swamp Lane 4',600000,8,74,NULL,0,0,'',0,0,0,0,0),
(2988,0,-1,0,0,'Upper Swamp Lane 2',600000,8,74,NULL,0,0,'',0,0,0,0,0),
(2989,0,-1,0,0,'The City Wall 9',80000,8,19,NULL,0,0,'',0,0,0,0,0),
(2990,0,-1,0,0,'The City Wall 7h',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2991,0,-1,0,0,'The City Wall 7b',25000,8,13,NULL,0,0,'',0,0,0,0,0),
(2992,0,-1,0,0,'The City Wall 7d',50000,8,17,NULL,0,0,'',0,0,0,0,0),
(2993,0,-1,0,0,'The City Wall 7f',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2994,0,-1,0,0,'The City Wall 7c',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2995,0,-1,0,0,'The City Wall 7a',80000,8,13,NULL,0,0,'',0,0,0,0,0),
(2996,0,-1,0,0,'The City Wall 7g',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2997,0,-1,0,0,'The City Wall 7e',80000,8,17,NULL,0,0,'',0,0,0,0,0),
(2998,0,-1,0,0,'The City Wall 5b',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(2999,0,-1,0,0,'The City Wall 5d',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(3000,0,-1,0,0,'The City Wall 5f',25000,8,13,NULL,0,0,'',0,0,0,0,0),
(3001,0,-1,0,0,'The City Wall 5a',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(3002,0,-1,0,0,'The City Wall 5c',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(3003,0,-1,0,0,'The City Wall 5e',50000,8,13,NULL,0,0,'',0,0,0,0,0),
(3004,0,-1,0,0,'Warriors\' Guildhall',5000000,8,307,NULL,0,0,'',0,0,0,0,0),
(3005,0,-1,0,0,'The Tibianic',500000,8,540,NULL,0,0,'',0,0,0,0,0),
(3006,0,-1,0,0,'Bloodhall',500000,8,306,NULL,0,0,'',0,0,0,0,0),
(3007,0,-1,0,0,'Fibula Clanhall',250000,8,162,NULL,0,0,'',0,0,0,0,0),
(3008,0,-1,0,0,'Dark Mansion',1000000,8,361,NULL,0,0,'',0,0,0,0,0),
(3009,0,-1,0,0,'Halls of the Adventurers',250000,8,304,NULL,0,0,'',0,0,0,0,0),
(3010,0,-1,0,0,'Mercenary Tower',250000,8,607,NULL,0,0,'',0,0,0,0,0),
(3011,0,-1,0,0,'Snake Tower',500000,8,616,NULL,0,0,'',0,0,0,0,0),
(3012,0,-1,0,0,'Southern Thais Guildhall',1000000,8,349,NULL,0,0,'',0,0,0,0,0),
(3013,0,-1,0,0,'Spiritkeep',500000,8,382,NULL,0,0,'',0,0,0,0,0),
(3014,0,-1,0,0,'Thais Clanhall',500000,8,188,NULL,0,0,'',0,0,0,0,0),
(3015,0,-1,0,0,'The Lair',200000,9,166,NULL,0,0,'',0,0,0,0,0),
(3016,0,-1,0,0,'Silver Street 4',300000,9,71,NULL,0,0,'',0,0,0,0,0),
(3017,0,-1,0,0,'Dream Street 1 (Shop)',600000,9,94,NULL,0,0,'',0,0,0,0,0),
(3018,0,-1,0,0,'Dagger Alley 1',200000,9,57,NULL,0,0,'',0,0,0,0,0),
(3019,0,-1,0,0,'Dream Street 2',400000,9,72,NULL,0,0,'',0,0,0,0,0),
(3020,0,-1,0,0,'Dream Street 3',300000,9,58,NULL,0,0,'',0,0,0,0,0),
(3021,0,-1,0,0,'Elm Street 1',300000,9,58,NULL,0,0,'',0,0,0,0,0),
(3022,0,-1,0,0,'Elm Street 3',300000,9,59,NULL,0,0,'',0,0,0,0,0),
(3023,0,-1,0,0,'Elm Street 2',300000,9,57,NULL,0,0,'',0,0,0,0,0),
(3024,0,-1,0,0,'Elm Street 4',300000,9,56,NULL,0,0,'',0,0,0,0,0),
(3025,0,-1,0,0,'Seagull Walk 1',800000,9,111,NULL,0,0,'',0,0,0,0,0),
(3026,0,-1,0,0,'Seagull Walk 2',300000,9,57,NULL,0,0,'',0,0,0,0,0),
(3027,0,-1,0,0,'Dream Street 4',400000,9,77,NULL,0,0,'',0,0,0,0,0),
(3028,0,-1,0,0,'Old Lighthouse',200000,9,78,NULL,0,0,'',0,0,0,0,0),
(3029,0,-1,0,0,'Market Street 1',600000,9,144,NULL,0,0,'',0,0,0,0,0),
(3030,0,-1,0,0,'Market Street 3',600000,9,75,NULL,0,0,'',0,0,0,0,0),
(3031,0,-1,0,0,'Market Street 4 (Shop)',800000,9,109,NULL,0,0,'',0,0,0,0,0),
(3032,0,-1,0,0,'Market Street 5 (Shop)',800000,9,135,NULL,0,0,'',0,0,0,0,0),
(3033,0,-1,0,0,'Market Street 2',600000,9,105,NULL,0,0,'',0,0,0,0,0),
(3034,0,-1,0,0,'Loot Lane 1 (Shop)',600000,9,97,NULL,0,0,'',0,0,0,0,0),
(3035,0,-1,0,0,'Mystic Lane 1',300000,9,61,NULL,0,0,'',0,0,0,0,0),
(3036,0,-1,0,0,'Mystic Lane 2',200000,9,64,NULL,0,0,'',0,0,0,0,0),
(3037,0,-1,0,0,'Lucky Lane 2 (Tower)',600000,9,118,NULL,0,0,'',0,0,0,0,0),
(3038,0,-1,0,0,'Lucky Lane 3 (Tower)',600000,9,118,NULL,0,0,'',0,0,0,0,0),
(3039,0,-1,0,0,'Iron Alley 1',300000,9,70,NULL,0,0,'',0,0,0,0,0),
(3040,0,-1,0,0,'Iron Alley 2',300000,9,70,NULL,0,0,'',0,0,0,0,0),
(3041,0,-1,0,0,'Swamp Watch',500000,9,222,NULL,0,0,'',0,0,0,0,0),
(3042,0,-1,0,0,'Golden Axe Guildhall',500000,9,213,NULL,0,0,'',0,0,0,0,0),
(3043,0,-1,0,0,'Silver Street 1',200000,9,57,NULL,0,0,'',0,0,0,0,0),
(3044,0,-1,0,0,'Valorous Venore',500000,9,303,NULL,0,0,'',0,0,0,0,0),
(3045,0,-1,0,0,'Salvation Street 2',300000,9,82,NULL,0,0,'',0,0,0,0,0),
(3046,0,-1,0,0,'Salvation Street 3',300000,9,82,NULL,0,0,'',0,0,0,0,0),
(3047,0,-1,0,0,'Silver Street 2',200000,9,44,NULL,0,0,'',0,0,0,0,0),
(3048,0,-1,0,0,'Silver Street 3',200000,9,44,NULL,0,0,'',0,0,0,0,0),
(3049,0,-1,0,0,'Mystic Lane 3 (Tower)',800000,9,118,NULL,0,0,'',0,0,0,0,0),
(3050,0,-1,0,0,'Market Street 7',200000,9,49,NULL,0,0,'',0,0,0,0,0),
(3051,0,-1,0,0,'Market Street 6',600000,9,113,NULL,0,0,'',0,0,0,0,0),
(3052,0,-1,0,0,'Iron Alley Watch, Upper',600000,9,114,NULL,0,0,'',0,0,0,0,0),
(3053,0,-1,0,0,'Iron Alley Watch, Lower',600000,9,115,NULL,0,0,'',0,0,0,0,0),
(3054,0,-1,0,0,'Blessed Shield Guildhall',500000,9,162,NULL,0,0,'',0,0,0,0,0),
(3055,0,-1,0,0,'Steel Home',500000,9,281,NULL,0,0,'',0,0,0,0,0),
(3056,0,-1,0,0,'Salvation Street 1 (Shop)',600000,9,132,NULL,0,0,'',0,0,0,0,0),
(3057,0,-1,0,0,'Lucky Lane 1 (Shop)',800000,9,148,NULL,0,0,'',0,0,0,0,0),
(3058,0,-1,0,0,'Paupers Palace, Flat 34',100000,9,35,NULL,0,0,'',0,0,0,0,0),
(3059,0,-1,0,0,'Paupers Palace, Flat 33',50000,9,17,NULL,0,0,'',0,0,0,0,0),
(3060,0,-1,0,0,'Paupers Palace, Flat 32',100000,9,23,NULL,0,0,'',0,0,0,0,0),
(3061,0,-1,0,0,'Paupers Palace, Flat 31',80000,9,19,NULL,0,0,'',0,0,0,0,0),
(3062,0,-1,0,0,'Paupers Palace, Flat 28',25000,9,7,NULL,0,0,'',0,0,0,0,0),
(3063,0,-1,0,0,'Paupers Palace, Flat 26',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3064,0,-1,0,0,'Paupers Palace, Flat 24',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3065,0,-1,0,0,'Paupers Palace, Flat 22',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3066,0,-1,0,0,'Paupers Palace, Flat 21',25000,9,7,NULL,0,0,'',0,0,0,0,0),
(3067,0,-1,0,0,'Paupers Palace, Flat 27',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3068,0,-1,0,0,'Paupers Palace, Flat 25',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3069,0,-1,0,0,'Paupers Palace, Flat 23',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3070,0,-1,0,0,'Paupers Palace, Flat 11',25000,9,7,NULL,0,0,'',0,0,0,0,0),
(3071,0,-1,0,0,'Paupers Palace, Flat 13',50000,9,10,NULL,0,0,'',0,0,0,0,0),
(3072,0,-1,0,0,'Paupers Palace, Flat 15',50000,9,10,NULL,0,0,'',0,0,0,0,0),
(3073,0,-1,0,0,'Paupers Palace, Flat 17',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3074,0,-1,0,0,'Paupers Palace, Flat 18',25000,9,7,NULL,0,0,'',0,0,0,0,0),
(3075,0,-1,0,0,'Paupers Palace, Flat 12',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3076,0,-1,0,0,'Paupers Palace, Flat 14',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3077,0,-1,0,0,'Paupers Palace, Flat 16',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3078,0,-1,0,0,'Paupers Palace, Flat 06',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3079,0,-1,0,0,'Paupers Palace, Flat 05',25000,9,7,NULL,0,0,'',0,0,0,0,0),
(3080,0,-1,0,0,'Paupers Palace, Flat 04',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3081,0,-1,0,0,'Paupers Palace, Flat 07',50000,9,13,NULL,0,0,'',0,0,0,0,0),
(3082,0,-1,0,0,'Paupers Palace, Flat 03',25000,9,9,NULL,0,0,'',0,0,0,0,0),
(3083,0,-1,0,0,'Paupers Palace, Flat 02',25000,9,10,NULL,0,0,'',0,0,0,0,0),
(3084,0,-1,0,0,'Paupers Palace, Flat 01',25000,9,9,NULL,0,0,'',0,0,0,0,0),
(3085,0,-1,0,0,'Castle, Residence',600000,11,104,NULL,0,0,'',0,0,0,0,0),
(3086,0,-1,0,0,'Castle, 3rd Floor, Flat 07',80000,11,16,NULL,0,0,'',0,0,0,0,0),
(3087,0,-1,0,0,'Castle, 3rd Floor, Flat 04',25000,11,13,NULL,0,0,'',0,0,0,0,0),
(3088,0,-1,0,0,'Castle, 3rd Floor, Flat 03',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3089,0,-1,0,0,'Castle, 3rd Floor, Flat 06',100000,11,21,NULL,0,0,'',0,0,0,0,0),
(3090,0,-1,0,0,'Castle, 3rd Floor, Flat 05',80000,11,17,NULL,0,0,'',0,0,0,0,0),
(3091,0,-1,0,0,'Castle, 3rd Floor, Flat 02',80000,11,17,NULL,0,0,'',0,0,0,0,0),
(3092,0,-1,0,0,'Castle, 3rd Floor, Flat 01',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3093,0,-1,0,0,'Castle, 4th Floor, Flat 09',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3094,0,-1,0,0,'Castle, 4th Floor, Flat 08',80000,11,21,NULL,0,0,'',0,0,0,0,0),
(3095,0,-1,0,0,'Castle, 4th Floor, Flat 07',80000,11,16,NULL,0,0,'',0,0,0,0,0),
(3096,0,-1,0,0,'Castle, 4th Floor, Flat 04',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3097,0,-1,0,0,'Castle, 4th Floor, Flat 03',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3098,0,-1,0,0,'Castle, 4th Floor, Flat 06',100000,11,21,NULL,0,0,'',0,0,0,0,0),
(3099,0,-1,0,0,'Castle, 4th Floor, Flat 05',80000,11,17,NULL,0,0,'',0,0,0,0,0),
(3100,0,-1,0,0,'Castle, 4th Floor, Flat 02',80000,11,17,NULL,0,0,'',0,0,0,0,0),
(3101,0,-1,0,0,'Castle, 4th Floor, Flat 01',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3102,0,-1,0,0,'Castle Street 2',150000,11,31,NULL,0,0,'',0,0,0,0,0),
(3103,0,-1,0,0,'Castle Street 3',150000,11,37,NULL,0,0,'',0,0,0,0,0),
(3104,0,-1,0,0,'Castle Street 4',150000,11,37,NULL,0,0,'',0,0,0,0,0),
(3105,0,-1,0,0,'Castle Street 5',150000,11,37,NULL,0,0,'',0,0,0,0,0),
(3106,0,-1,0,0,'Castle Street 1',300000,11,60,NULL,0,0,'',0,0,0,0,0),
(3107,0,-1,0,0,'Edron Flats, Flat 08',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3108,0,-1,0,0,'Edron Flats, Flat 05',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3109,0,-1,0,0,'Edron Flats, Flat 04',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3110,0,-1,0,0,'Edron Flats, Flat 01',50000,11,10,NULL,0,0,'',0,0,0,0,0),
(3111,0,-1,0,0,'Edron Flats, Flat 07',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3112,0,-1,0,0,'Edron Flats, Flat 06',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3113,0,-1,0,0,'Edron Flats, Flat 03',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3114,0,-1,0,0,'Edron Flats, Flat 02',100000,11,19,NULL,0,0,'',0,0,0,0,0),
(3115,0,-1,0,0,'Edron Flats, Basement Flat 2',100000,11,36,NULL,0,0,'',0,0,0,0,0),
(3116,0,-1,0,0,'Edron Flats, Basement Flat 1',100000,11,36,NULL,0,0,'',0,0,0,0,0),
(3119,0,-1,0,0,'Edron Flats, Flat 13',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3121,0,-1,0,0,'Edron Flats, Flat 14',100000,11,29,NULL,0,0,'',0,0,0,0,0),
(3123,0,-1,0,0,'Edron Flats, Flat 12',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3124,0,-1,0,0,'Edron Flats, Flat 11',100000,11,29,NULL,0,0,'',0,0,0,0,0),
(3125,0,-1,0,0,'Edron Flats, Flat 25',80000,11,29,NULL,0,0,'',0,0,0,0,0),
(3127,0,-1,0,0,'Edron Flats, Flat 24',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3128,0,-1,0,0,'Edron Flats, Flat 21',80000,11,19,NULL,0,0,'',0,0,0,0,0),
(3131,0,-1,0,0,'Edron Flats, Flat 23',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3133,0,-1,0,0,'Castle Shop 1',400000,11,42,NULL,0,0,'',0,0,0,0,0),
(3134,0,-1,0,0,'Castle Shop 2',400000,11,42,NULL,0,0,'',0,0,0,0,0),
(3135,0,-1,0,0,'Castle Shop 3',300000,11,42,NULL,0,0,'',0,0,0,0,0),
(3136,0,-1,0,0,'Central Circle 1',800000,11,73,NULL,0,0,'',0,0,0,0,0),
(3137,0,-1,0,0,'Central Circle 2',800000,11,80,NULL,0,0,'',0,0,0,0,0),
(3138,0,-1,0,0,'Central Circle 3',800000,11,94,NULL,0,0,'',0,0,0,0,0),
(3139,0,-1,0,0,'Central Circle 4',800000,11,94,NULL,0,0,'',0,0,0,0,0),
(3140,0,-1,0,0,'Central Circle 5',800000,11,94,NULL,0,0,'',0,0,0,0,0),
(3141,0,-1,0,0,'Central Circle 8 (Shop)',400000,11,97,NULL,0,0,'',0,0,0,0,0),
(3142,0,-1,0,0,'Central Circle 7 (Shop)',400000,11,97,NULL,0,0,'',0,0,0,0,0),
(3143,0,-1,0,0,'Central Circle 6 (Shop)',400000,11,97,NULL,0,0,'',0,0,0,0,0),
(3144,0,-1,0,0,'Central Circle 9a',150000,11,21,NULL,0,0,'',0,0,0,0,0),
(3145,0,-1,0,0,'Central Circle 9b',150000,11,21,NULL,0,0,'',0,0,0,0,0),
(3146,0,-1,0,0,'Sky Lane, Guild 1',1000000,11,421,NULL,0,0,'',0,0,0,0,0),
(3147,0,-1,0,0,'Sky Lane, Sea Tower',300000,11,95,NULL,0,0,'',0,0,0,0,0),
(3148,0,-1,0,0,'Sky Lane, Guild 3',1000000,11,347,NULL,0,0,'',0,0,0,0,0),
(3149,0,-1,0,0,'Sky Lane, Guild 2',1000000,11,400,NULL,0,0,'',0,0,0,0,0),
(3150,0,-1,0,0,'Wood Avenue 11',600000,11,149,NULL,0,0,'',0,0,0,0,0),
(3151,0,-1,0,0,'Wood Avenue 8',800000,11,128,NULL,0,0,'',0,0,0,0,0),
(3152,0,-1,0,0,'Wood Avenue 7',800000,11,128,NULL,0,0,'',0,0,0,0,0),
(3153,0,-1,0,0,'Wood Avenue 10a',200000,11,32,NULL,0,0,'',0,0,0,0,0),
(3154,0,-1,0,0,'Wood Avenue 9a',200000,11,32,NULL,0,0,'',0,0,0,0,0),
(3155,0,-1,0,0,'Wood Avenue 6a',300000,11,30,NULL,0,0,'',0,0,0,0,0),
(3156,0,-1,0,0,'Wood Avenue 6b',200000,11,30,NULL,0,0,'',0,0,0,0,0),
(3157,0,-1,0,0,'Wood Avenue 9b',200000,11,31,NULL,0,0,'',0,0,0,0,0),
(3158,0,-1,0,0,'Wood Avenue 10b',200000,11,31,NULL,0,0,'',0,0,0,0,0),
(3159,0,-1,0,0,'Stronghold',800000,11,215,NULL,0,0,'',0,0,0,0,0),
(3160,0,-1,0,0,'Wood Avenue 5',300000,11,37,NULL,0,0,'',0,0,0,0,0),
(3161,0,-1,0,0,'Wood Avenue 3',200000,11,37,NULL,0,0,'',0,0,0,0,0),
(3162,0,-1,0,0,'Wood Avenue 4',200000,11,37,NULL,0,0,'',0,0,0,0,0),
(3163,0,-1,0,0,'Wood Avenue 2',200000,11,37,NULL,0,0,'',0,0,0,0,0),
(3164,0,-1,0,0,'Wood Avenue 1',200000,11,37,NULL,0,0,'',0,0,0,0,0),
(3165,0,-1,0,0,'Wood Avenue 4c',200000,11,37,NULL,0,0,'',0,0,0,0,0),
(3166,0,-1,0,0,'Wood Avenue 4a',150000,11,31,NULL,0,0,'',0,0,0,0,0),
(3167,0,-1,0,0,'Wood Avenue 4b',150000,11,31,NULL,0,0,'',0,0,0,0,0),
(3168,0,-1,0,0,'Stonehome Village 1',150000,11,42,NULL,0,0,'',0,0,0,0,0),
(3169,0,-1,0,0,'Stonehome Flats, Flat 04',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3171,0,-1,0,0,'Stonehome Flats, Flat 03',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3173,0,-1,0,0,'Stonehome Flats, Flat 02',25000,11,16,NULL,0,0,'',0,0,0,0,0),
(3174,0,-1,0,0,'Stonehome Flats, Flat 01',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3175,0,-1,0,0,'Stonehome Flats, Flat 13',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3177,0,-1,0,0,'Stonehome Flats, Flat 11',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3178,0,-1,0,0,'Stonehome Flats, Flat 14',80000,11,22,NULL,0,0,'',0,0,0,0,0),
(3180,0,-1,0,0,'Stonehome Flats, Flat 12',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3181,0,-1,0,0,'Stonehome Village 2',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3182,0,-1,0,0,'Stonehome Village 3',50000,11,17,NULL,0,0,'',0,0,0,0,0),
(3183,0,-1,0,0,'Stonehome Village 4',80000,11,21,NULL,0,0,'',0,0,0,0,0),
(3184,0,-1,0,0,'Stonehome Village 6',100000,11,30,NULL,0,0,'',0,0,0,0,0),
(3185,0,-1,0,0,'Stonehome Village 5',80000,11,26,NULL,0,0,'',0,0,0,0,0),
(3186,0,-1,0,0,'Stonehome Village 7',100000,11,26,NULL,0,0,'',0,0,0,0,0),
(3187,0,-1,0,0,'Stonehome Village 8',25000,11,17,NULL,0,0,'',0,0,0,0,0),
(3188,0,-1,0,0,'Stonehome Village 9',50000,11,17,NULL,0,0,'',0,0,0,0,0),
(3189,0,-1,0,0,'Stonehome Clanhall',250000,11,192,NULL,0,0,'',0,0,0,0,0),
(3190,0,-1,0,0,'Mad Scientist\'s Lab',600000,17,169,NULL,0,0,'',0,0,0,0,0),
(3191,0,-1,0,0,'Radiant Plaza 4',800000,17,186,NULL,0,0,'',0,0,0,0,0),
(3192,0,-1,0,0,'Radiant Plaza 3',800000,17,120,NULL,0,0,'',0,0,0,0,0),
(3193,0,-1,0,0,'Radiant Plaza 2',600000,17,93,NULL,0,0,'',0,0,0,0,0),
(3194,0,-1,0,0,'Radiant Plaza 1',800000,17,133,NULL,0,0,'',0,0,0,0,0),
(3195,0,-1,0,0,'Aureate Court 3',400000,17,105,NULL,0,0,'',0,0,0,0,0),
(3196,0,-1,0,0,'Aureate Court 4',400000,17,92,NULL,0,0,'',0,0,0,0,0),
(3197,0,-1,0,0,'Aureate Court 5',600000,17,142,NULL,0,0,'',0,0,0,0,0),
(3198,0,-1,0,0,'Aureate Court 2',400000,17,119,NULL,0,0,'',0,0,0,0,0),
(3199,0,-1,0,0,'Aureate Court 1',600000,17,126,NULL,0,0,'',0,0,0,0,0),
(3205,0,-1,0,0,'Halls of Serenity',5000000,17,504,NULL,0,0,'',0,0,0,0,0),
(3206,0,-1,0,0,'Fortune Wing 3',600000,17,141,NULL,0,0,'',0,0,0,0,0),
(3207,0,-1,0,0,'Fortune Wing 4',600000,17,141,NULL,0,0,'',0,0,0,0,0),
(3208,0,-1,0,0,'Fortune Wing 2',600000,17,137,NULL,0,0,'',0,0,0,0,0),
(3209,0,-1,0,0,'Fortune Wing 1',800000,17,247,NULL,0,0,'',0,0,0,0,0),
(3211,0,-1,0,0,'Cascade Towers',5000000,17,405,NULL,0,0,'',0,0,0,0,0),
(3212,0,-1,0,0,'Luminous Arc 5',800000,17,117,NULL,0,0,'',0,0,0,0,0),
(3213,0,-1,0,0,'Luminous Arc 2',600000,17,154,NULL,0,0,'',0,0,0,0,0),
(3214,0,-1,0,0,'Luminous Arc 1',800000,17,159,NULL,0,0,'',0,0,0,0,0),
(3215,0,-1,0,0,'Luminous Arc 3',600000,17,130,NULL,0,0,'',0,0,0,0,0),
(3216,0,-1,0,0,'Luminous Arc 4',800000,17,190,NULL,0,0,'',0,0,0,0,0),
(3217,0,-1,0,0,'Harbour Promenade 1',800000,17,129,NULL,0,0,'',0,0,0,0,0),
(3218,0,-1,0,0,'Sun Palace',5000000,17,513,NULL,0,0,'',0,0,0,0,0),
(3219,0,-1,0,0,'Haggler\'s Hangout 3',300000,15,145,NULL,0,0,'',0,0,0,0,0),
(3220,0,-1,0,0,'Haggler\'s Hangout 7',400000,15,141,NULL,0,0,'',0,0,0,0,0),
(3221,0,-1,0,0,'Big Game Hunter\'s Lodge',600000,15,164,NULL,0,0,'',0,0,0,0,0),
(3222,0,-1,0,0,'Haggler\'s Hangout 6',400000,15,123,NULL,0,0,'',0,0,0,0,0),
(3223,0,-1,0,0,'Haggler\'s Hangout 5 (Shop)',200000,15,31,NULL,0,0,'',0,0,0,0,0),
(3224,0,-1,0,0,'Haggler\'s Hangout 4b (Shop)',150000,15,31,NULL,0,0,'',0,0,0,0,0),
(3225,0,-1,0,0,'Haggler\'s Hangout 4a (Shop)',200000,15,37,NULL,0,0,'',0,0,0,0,0),
(3226,0,-1,0,0,'Haggler\'s Hangout 2',100000,15,26,NULL,0,0,'',0,0,0,0,0),
(3227,0,-1,0,0,'Haggler\'s Hangout 1',100000,15,26,NULL,0,0,'',0,0,0,0,0),
(3228,0,-1,0,0,'Bamboo Garden 3',150000,15,32,NULL,0,0,'',0,0,0,0,0),
(3229,0,-1,0,0,'Bamboo Fortress',500000,15,446,NULL,0,0,'',0,0,0,0,0),
(3230,0,-1,0,0,'Bamboo Garden 2',80000,15,21,NULL,0,0,'',0,0,0,0,0),
(3231,0,-1,0,0,'Bamboo Garden 1',100000,15,32,NULL,0,0,'',0,0,0,0,0),
(3232,0,-1,0,0,'Banana Bay 4',25000,15,10,NULL,0,0,'',0,0,0,0,0),
(3233,0,-1,0,0,'Banana Bay 2',50000,15,17,NULL,0,0,'',0,0,0,0,0),
(3234,0,-1,0,0,'Banana Bay 3',50000,15,10,NULL,0,0,'',0,0,0,0,0),
(3235,0,-1,0,0,'Banana Bay 1',25000,15,10,NULL,0,0,'',0,0,0,0,0),
(3236,0,-1,0,0,'Crocodile Bridge 1',80000,15,21,NULL,0,0,'',0,0,0,0,0),
(3237,0,-1,0,0,'Crocodile Bridge 2',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3238,0,-1,0,0,'Crocodile Bridge 3',100000,15,26,NULL,0,0,'',0,0,0,0,0),
(3239,0,-1,0,0,'Crocodile Bridge 4',300000,15,99,NULL,0,0,'',0,0,0,0,0),
(3240,0,-1,0,0,'Crocodile Bridge 5',200000,15,86,NULL,0,0,'',0,0,0,0,0),
(3241,0,-1,0,0,'Woodway 1',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3242,0,-1,0,0,'Woodway 2',50000,15,13,NULL,0,0,'',0,0,0,0,0),
(3243,0,-1,0,0,'Woodway 3',150000,15,32,NULL,0,0,'',0,0,0,0,0),
(3244,0,-1,0,0,'Woodway 4',25000,15,9,NULL,0,0,'',0,0,0,0,0),
(3245,0,-1,0,0,'Flamingo Flats 5',150000,15,41,NULL,0,0,'',0,0,0,0,0),
(3246,0,-1,0,0,'Flamingo Flats 4',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3247,0,-1,0,0,'Flamingo Flats 1',50000,15,13,NULL,0,0,'',0,0,0,0,0),
(3248,0,-1,0,0,'Flamingo Flats 2',80000,15,21,NULL,0,0,'',0,0,0,0,0),
(3249,0,-1,0,0,'Flamingo Flats 3',50000,15,13,NULL,0,0,'',0,0,0,0,0),
(3250,0,-1,0,0,'Jungle Edge 1',200000,15,51,NULL,0,0,'',0,0,0,0,0),
(3251,0,-1,0,0,'Jungle Edge 2',200000,15,66,NULL,0,0,'',0,0,0,0,0),
(3252,0,-1,0,0,'Jungle Edge 4',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3253,0,-1,0,0,'Jungle Edge 5',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3254,0,-1,0,0,'Jungle Edge 6',25000,15,10,NULL,0,0,'',0,0,0,0,0),
(3255,0,-1,0,0,'Jungle Edge 3',80000,15,17,NULL,0,0,'',0,0,0,0,0),
(3256,0,-1,0,0,'River Homes 3',200000,15,99,NULL,0,0,'',0,0,0,0,0),
(3257,0,-1,0,0,'River Homes 2b',150000,15,31,NULL,0,0,'',0,0,0,0,0),
(3258,0,-1,0,0,'River Homes 2a',100000,15,26,NULL,0,0,'',0,0,0,0,0),
(3259,0,-1,0,0,'River Homes 1',300000,15,73,NULL,0,0,'',0,0,0,0,0),
(3260,0,-1,0,0,'Coconut Quay 4',150000,15,43,NULL,0,0,'',0,0,0,0,0),
(3261,0,-1,0,0,'Coconut Quay 3',200000,15,41,NULL,0,0,'',0,0,0,0,0),
(3262,0,-1,0,0,'Coconut Quay 2',100000,15,21,NULL,0,0,'',0,0,0,0,0),
(3263,0,-1,0,0,'Coconut Quay 1',150000,15,37,NULL,0,0,'',0,0,0,0,0),
(3264,0,-1,0,0,'Shark Manor',250000,15,164,NULL,0,0,'',0,0,0,0,0),
(3265,0,-1,0,0,'Glacier Side 2',300000,16,91,NULL,0,0,'',0,0,0,0,0),
(3266,0,-1,0,0,'Glacier Side 1',150000,16,30,NULL,0,0,'',0,0,0,0,0),
(3267,0,-1,0,0,'Glacier Side 3',150000,16,37,NULL,0,0,'',0,0,0,0,0),
(3268,0,-1,0,0,'Glacier Side 4',150000,16,41,NULL,0,0,'',0,0,0,0,0),
(3269,0,-1,0,0,'Shelf Site',300000,16,92,NULL,0,0,'',0,0,0,0,0),
(3270,0,-1,0,0,'Spirit Homes 5',150000,16,27,NULL,0,0,'',0,0,0,0,0),
(3271,0,-1,0,0,'Spirit Homes 4',80000,16,22,NULL,0,0,'',0,0,0,0,0),
(3272,0,-1,0,0,'Spirit Homes 1',150000,16,32,NULL,0,0,'',0,0,0,0,0),
(3273,0,-1,0,0,'Spirit Homes 2',150000,16,36,NULL,0,0,'',0,0,0,0,0),
(3274,0,-1,0,0,'Spirit Homes 3',300000,16,81,NULL,0,0,'',0,0,0,0,0),
(3275,0,-1,0,0,'Arena Walk 3',300000,16,67,NULL,0,0,'',0,0,0,0,0),
(3276,0,-1,0,0,'Arena Walk 2',150000,16,26,NULL,0,0,'',0,0,0,0,0),
(3277,0,-1,0,0,'Arena Walk 1',300000,16,61,NULL,0,0,'',0,0,0,0,0),
(3278,0,-1,0,0,'Bears Paw 2',300000,16,49,NULL,0,0,'',0,0,0,0,0),
(3279,0,-1,0,0,'Bears Paw 1',200000,16,38,NULL,0,0,'',0,0,0,0,0),
(3280,0,-1,0,0,'Crystal Glance',1000000,16,315,NULL,0,0,'',0,0,0,0,0),
(3281,0,-1,0,0,'Shady Rocks 2',200000,16,38,NULL,0,0,'',0,0,0,0,0),
(3282,0,-1,0,0,'Shady Rocks 1',300000,16,74,NULL,0,0,'',0,0,0,0,0),
(3283,0,-1,0,0,'Shady Rocks 3',300000,16,87,NULL,0,0,'',0,0,0,0,0),
(3284,0,-1,0,0,'Shady Rocks 4 (Shop)',200000,16,58,NULL,0,0,'',0,0,0,0,0),
(3285,0,-1,0,0,'Shady Rocks 5',300000,16,62,NULL,0,0,'',0,0,0,0,0),
(3286,0,-1,0,0,'Tusk Flats 2',80000,16,21,NULL,0,0,'',0,0,0,0,0),
(3287,0,-1,0,0,'Tusk Flats 1',80000,16,19,NULL,0,0,'',0,0,0,0,0),
(3288,0,-1,0,0,'Tusk Flats 3',80000,16,16,NULL,0,0,'',0,0,0,0,0),
(3289,0,-1,0,0,'Tusk Flats 4',25000,16,9,NULL,0,0,'',0,0,0,0,0),
(3290,0,-1,0,0,'Tusk Flats 6',50000,16,16,NULL,0,0,'',0,0,0,0,0),
(3291,0,-1,0,0,'Tusk Flats 5',25000,16,13,NULL,0,0,'',0,0,0,0,0),
(3292,0,-1,0,0,'Corner Shop (Shop)',200000,16,47,NULL,0,0,'',0,0,0,0,0),
(3293,0,-1,0,0,'Bears Paw 5',200000,16,41,NULL,0,0,'',0,0,0,0,0),
(3294,0,-1,0,0,'Bears Paw 4',400000,16,109,NULL,0,0,'',0,0,0,0,0),
(3295,0,-1,0,0,'Trout Plaza 2',150000,16,32,NULL,0,0,'',0,0,0,0,0),
(3296,0,-1,0,0,'Trout Plaza 1',200000,16,51,NULL,0,0,'',0,0,0,0,0),
(3297,0,-1,0,0,'Trout Plaza 5 (Shop)',300000,16,84,NULL,0,0,'',0,0,0,0,0),
(3298,0,-1,0,0,'Trout Plaza 3',80000,16,20,NULL,0,0,'',0,0,0,0,0),
(3299,0,-1,0,0,'Trout Plaza 4',80000,16,20,NULL,0,0,'',0,0,0,0,0),
(3300,0,-1,0,0,'Skiffs End 2',80000,16,18,NULL,0,0,'',0,0,0,0,0),
(3301,0,-1,0,0,'Skiffs End 1',100000,16,32,NULL,0,0,'',0,0,0,0,0),
(3302,0,-1,0,0,'Furrier Quarter 3',100000,16,26,NULL,0,0,'',0,0,0,0,0),
(3303,0,-1,0,0,'Fimbul Shelf 4',100000,16,27,NULL,0,0,'',0,0,0,0,0),
(3304,0,-1,0,0,'Fimbul Shelf 3',100000,16,33,NULL,0,0,'',0,0,0,0,0),
(3305,0,-1,0,0,'Furrier Quarter 2',80000,16,27,NULL,0,0,'',0,0,0,0,0),
(3306,0,-1,0,0,'Furrier Quarter 1',150000,16,41,NULL,0,0,'',0,0,0,0,0),
(3307,0,-1,0,0,'Fimbul Shelf 2',100000,16,27,NULL,0,0,'',0,0,0,0,0),
(3308,0,-1,0,0,'Fimbul Shelf 1',80000,16,25,NULL,0,0,'',0,0,0,0,0),
(3309,0,-1,0,0,'Bears Paw 3',200000,16,42,NULL,0,0,'',0,0,0,0,0),
(3310,0,-1,0,0,'Raven Corner 2',150000,16,33,NULL,0,0,'',0,0,0,0,0),
(3311,0,-1,0,0,'Raven Corner 1',80000,16,19,NULL,0,0,'',0,0,0,0,0),
(3312,0,-1,0,0,'Raven Corner 3',100000,16,19,NULL,0,0,'',0,0,0,0,0),
(3313,0,-1,0,0,'Mammoth Belly',1000000,16,362,NULL,0,0,'',0,0,0,0,0),
(3314,0,-1,0,0,'Darashia 3, Flat 01',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3315,0,-1,0,0,'Darashia 3, Flat 05',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3316,0,-1,0,0,'Darashia 3, Flat 02',200000,13,38,NULL,0,0,'',0,0,0,0,0),
(3317,0,-1,0,0,'Darashia 3, Flat 04',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3318,0,-1,0,0,'Darashia 3, Flat 03',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3319,0,-1,0,0,'Darashia 3, Flat 12',200000,13,55,NULL,0,0,'',0,0,0,0,0),
(3320,0,-1,0,0,'Darashia 3, Flat 11',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3321,0,-1,0,0,'Darashia 3, Flat 14',200000,13,55,NULL,0,0,'',0,0,0,0,0),
(3322,0,-1,0,0,'Darashia 3, Flat 13',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3323,0,-1,0,0,'Darashia 8, Flat 01',300000,13,53,NULL,0,0,'',0,0,0,0,0),
(3325,0,-1,0,0,'Darashia 8, Flat 05',300000,13,57,NULL,0,0,'',0,0,0,0,0),
(3326,0,-1,0,0,'Darashia 8, Flat 04',200000,13,61,NULL,0,0,'',0,0,0,0,0),
(3327,0,-1,0,0,'Darashia 8, Flat 03',300000,13,100,NULL,0,0,'',0,0,0,0,0),
(3328,0,-1,0,0,'Darashia 8, Flat 12',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3329,0,-1,0,0,'Darashia 8, Flat 11',200000,13,42,NULL,0,0,'',0,0,0,0,0),
(3330,0,-1,0,0,'Darashia 8, Flat 14',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3331,0,-1,0,0,'Darashia 8, Flat 13',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3332,0,-1,0,0,'Darashia, Villa',800000,13,113,NULL,0,0,'',0,0,0,0,0),
(3333,0,-1,0,0,'Darashia, Eastern Guildhall',1000000,13,248,NULL,0,0,'',0,0,0,0,0),
(3334,0,-1,0,0,'Darashia, Western Guildhall',500000,13,203,NULL,0,0,'',0,0,0,0,0),
(3335,0,-1,0,0,'Darashia 2, Flat 03',100000,13,29,NULL,0,0,'',0,0,0,0,0),
(3336,0,-1,0,0,'Darashia 2, Flat 02',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3337,0,-1,0,0,'Darashia 2, Flat 01',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3338,0,-1,0,0,'Darashia 2, Flat 04',80000,13,13,NULL,0,0,'',0,0,0,0,0),
(3339,0,-1,0,0,'Darashia 2, Flat 05',150000,13,29,NULL,0,0,'',0,0,0,0,0),
(3340,0,-1,0,0,'Darashia 2, Flat 06',80000,13,13,NULL,0,0,'',0,0,0,0,0),
(3341,0,-1,0,0,'Darashia 2, Flat 07',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3342,0,-1,0,0,'Darashia 2, Flat 13',100000,13,29,NULL,0,0,'',0,0,0,0,0),
(3343,0,-1,0,0,'Darashia 2, Flat 14',50000,13,13,NULL,0,0,'',0,0,0,0,0),
(3344,0,-1,0,0,'Darashia 2, Flat 15',100000,13,29,NULL,0,0,'',0,0,0,0,0),
(3345,0,-1,0,0,'Darashia 2, Flat 16',80000,13,17,NULL,0,0,'',0,0,0,0,0),
(3346,0,-1,0,0,'Darashia 2, Flat 17',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3347,0,-1,0,0,'Darashia 2, Flat 18',100000,13,17,NULL,0,0,'',0,0,0,0,0),
(3348,0,-1,0,0,'Darashia 2, Flat 11',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3349,0,-1,0,0,'Darashia 2, Flat 12',80000,13,13,NULL,0,0,'',0,0,0,0,0),
(3350,0,-1,0,0,'Darashia 1, Flat 03',300000,13,59,NULL,0,0,'',0,0,0,0,0),
(3351,0,-1,0,0,'Darashia 1, Flat 04',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3352,0,-1,0,0,'Darashia 1, Flat 02',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3353,0,-1,0,0,'Darashia 1, Flat 01',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3354,0,-1,0,0,'Darashia 1, Flat 05',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3355,0,-1,0,0,'Darashia 1, Flat 12',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3356,0,-1,0,0,'Darashia 1, Flat 13',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3357,0,-1,0,0,'Darashia 1, Flat 14',200000,13,59,NULL,0,0,'',0,0,0,0,0),
(3358,0,-1,0,0,'Darashia 1, Flat 11',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3359,0,-1,0,0,'Darashia 5, Flat 02',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3360,0,-1,0,0,'Darashia 5, Flat 01',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3361,0,-1,0,0,'Darashia 5, Flat 05',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3362,0,-1,0,0,'Darashia 5, Flat 04',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3363,0,-1,0,0,'Darashia 5, Flat 03',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3364,0,-1,0,0,'Darashia 5, Flat 11',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3365,0,-1,0,0,'Darashia 5, Flat 12',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3366,0,-1,0,0,'Darashia 5, Flat 13',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3367,0,-1,0,0,'Darashia 5, Flat 14',150000,13,38,NULL,0,0,'',0,0,0,0,0),
(3368,0,-1,0,0,'Darashia 6a',300000,13,67,NULL,0,0,'',0,0,0,0,0),
(3369,0,-1,0,0,'Darashia 6b',300000,13,74,NULL,0,0,'',0,0,0,0,0),
(3370,0,-1,0,0,'Darashia 4, Flat 02',200000,13,42,NULL,0,0,'',0,0,0,0,0),
(3371,0,-1,0,0,'Darashia 4, Flat 03',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3372,0,-1,0,0,'Darashia 4, Flat 04',200000,13,42,NULL,0,0,'',0,0,0,0,0),
(3373,0,-1,0,0,'Darashia 4, Flat 05',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3374,0,-1,0,0,'Darashia 4, Flat 01',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3375,0,-1,0,0,'Darashia 4, Flat 12',200000,13,59,NULL,0,0,'',0,0,0,0,0),
(3376,0,-1,0,0,'Darashia 4, Flat 11',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3377,0,-1,0,0,'Darashia 4, Flat 13',200000,13,42,NULL,0,0,'',0,0,0,0,0),
(3378,0,-1,0,0,'Darashia 4, Flat 14',150000,13,42,NULL,0,0,'',0,0,0,0,0),
(3379,0,-1,0,0,'Darashia 7, Flat 01',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3380,0,-1,0,0,'Darashia 7, Flat 02',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3381,0,-1,0,0,'Darashia 7, Flat 03',200000,13,59,NULL,0,0,'',0,0,0,0,0),
(3382,0,-1,0,0,'Darashia 7, Flat 05',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3383,0,-1,0,0,'Darashia 7, Flat 04',150000,13,25,NULL,0,0,'',0,0,0,0,0),
(3384,0,-1,0,0,'Darashia 7, Flat 12',200000,13,59,NULL,0,0,'',0,0,0,0,0),
(3385,0,-1,0,0,'Darashia 7, Flat 11',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3386,0,-1,0,0,'Darashia 7, Flat 14',200000,13,59,NULL,0,0,'',0,0,0,0,0),
(3387,0,-1,0,0,'Darashia 7, Flat 13',100000,13,25,NULL,0,0,'',0,0,0,0,0),
(3388,0,-1,0,0,'Pirate Shipwreck 1',800000,13,147,NULL,0,0,'',0,0,0,0,0),
(3389,0,-1,0,0,'Pirate Shipwreck 2',800000,13,177,NULL,0,0,'',0,0,0,0,0),
(3390,0,-1,0,0,'The Shelter',250000,14,353,NULL,0,0,'',0,0,0,0,0),
(3391,0,-1,0,0,'Litter Promenade 1',25000,14,10,NULL,0,0,'',0,0,0,0,0),
(3392,0,-1,0,0,'Litter Promenade 2',50000,14,10,NULL,0,0,'',0,0,0,0,0),
(3394,0,-1,0,0,'Litter Promenade 3',25000,14,15,NULL,0,0,'',0,0,0,0,0),
(3395,0,-1,0,0,'Litter Promenade 4',25000,14,13,NULL,0,0,'',0,0,0,0,0),
(3396,0,-1,0,0,'Rum Alley 3',25000,14,11,NULL,0,0,'',0,0,0,0,0),
(3397,0,-1,0,0,'Straycat\'s Corner 5',80000,14,22,NULL,0,0,'',0,0,0,0,0),
(3398,0,-1,0,0,'Straycat\'s Corner 6',25000,14,10,NULL,0,0,'',0,0,0,0,0),
(3399,0,-1,0,0,'Litter Promenade 5',25000,14,16,NULL,0,0,'',0,0,0,0,0),
(3401,0,-1,0,0,'Straycat\'s Corner 4',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3402,0,-1,0,0,'Straycat\'s Corner 2',50000,14,22,NULL,0,0,'',0,0,0,0,0),
(3403,0,-1,0,0,'Straycat\'s Corner 1',25000,14,10,NULL,0,0,'',0,0,0,0,0),
(3404,0,-1,0,0,'Rum Alley 2',25000,14,10,NULL,0,0,'',0,0,0,0,0),
(3405,0,-1,0,0,'Rum Alley 1',25000,14,17,NULL,0,0,'',0,0,0,0,0),
(3406,0,-1,0,0,'Smuggler Backyard 3',50000,14,20,NULL,0,0,'',0,0,0,0,0),
(3407,0,-1,0,0,'Shady Trail 3',25000,14,10,NULL,0,0,'',0,0,0,0,0),
(3408,0,-1,0,0,'Shady Trail 1',100000,14,25,NULL,0,0,'',0,0,0,0,0),
(3409,0,-1,0,0,'Shady Trail 2',25000,14,13,NULL,0,0,'',0,0,0,0,0),
(3410,0,-1,0,0,'Smuggler Backyard 4',25000,14,13,NULL,0,0,'',0,0,0,0,0),
(3411,0,-1,0,0,'Smuggler Backyard 2',25000,14,19,NULL,0,0,'',0,0,0,0,0),
(3412,0,-1,0,0,'Smuggler Backyard 1',25000,14,19,NULL,0,0,'',0,0,0,0,0),
(3413,0,-1,0,0,'Smuggler Backyard 5',25000,14,17,NULL,0,0,'',0,0,0,0,0),
(3414,0,-1,0,0,'Sugar Street 1',200000,14,56,NULL,0,0,'',0,0,0,0,0),
(3415,0,-1,0,0,'Sugar Street 2',150000,14,47,NULL,0,0,'',0,0,0,0,0),
(3416,0,-1,0,0,'Sugar Street 3a',100000,14,29,NULL,0,0,'',0,0,0,0,0),
(3417,0,-1,0,0,'Sugar Street 3b',150000,14,37,NULL,0,0,'',0,0,0,0,0),
(3418,0,-1,0,0,'Sugar Street 4d',50000,14,13,NULL,0,0,'',0,0,0,0,0),
(3419,0,-1,0,0,'Sugar Street 4c',25000,14,13,NULL,0,0,'',0,0,0,0,0),
(3420,0,-1,0,0,'Sugar Street 4b',100000,14,17,NULL,0,0,'',0,0,0,0,0),
(3421,0,-1,0,0,'Sugar Street 4a',80000,14,17,NULL,0,0,'',0,0,0,0,0),
(3422,0,-1,0,0,'Harvester\'s Haven, Flat 01',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3423,0,-1,0,0,'Harvester\'s Haven, Flat 03',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3424,0,-1,0,0,'Harvester\'s Haven, Flat 05',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3425,0,-1,0,0,'Harvester\'s Haven, Flat 06',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3426,0,-1,0,0,'Harvester\'s Haven, Flat 04',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3427,0,-1,0,0,'Harvester\'s Haven, Flat 02',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3428,0,-1,0,0,'Harvester\'s Haven, Flat 07',80000,14,17,NULL,0,0,'',0,0,0,0,0),
(3429,0,-1,0,0,'Harvester\'s Haven, Flat 09',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3430,0,-1,0,0,'Harvester\'s Haven, Flat 11',25000,14,17,NULL,0,0,'',0,0,0,0,0),
(3431,0,-1,0,0,'Harvester\'s Haven, Flat 08',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3432,0,-1,0,0,'Harvester\'s Haven, Flat 10',50000,14,17,NULL,0,0,'',0,0,0,0,0),
(3433,0,-1,0,0,'Harvester\'s Haven, Flat 12',25000,14,17,NULL,0,0,'',0,0,0,0,0),
(3434,0,-1,0,0,'Marble Lane 3',600000,14,141,NULL,0,0,'',0,0,0,0,0),
(3435,0,-1,0,0,'Marble Lane 2',400000,14,113,NULL,0,0,'',0,0,0,0,0),
(3436,0,-1,0,0,'Marble Lane 4',400000,14,110,NULL,0,0,'',0,0,0,0,0),
(3437,0,-1,0,0,'Admiral\'s Avenue 1',400000,14,91,NULL,0,0,'',0,0,0,0,0),
(3438,0,-1,0,0,'Admiral\'s Avenue 2',400000,14,94,NULL,0,0,'',0,0,0,0,0),
(3439,0,-1,0,0,'Admiral\'s Avenue 3',300000,14,73,NULL,0,0,'',0,0,0,0,0),
(3440,0,-1,0,0,'Ivory Circle 1',400000,14,76,NULL,0,0,'',0,0,0,0,0),
(3441,0,-1,0,0,'Sugar Street 5',150000,14,25,NULL,0,0,'',0,0,0,0,0),
(3442,0,-1,0,0,'Freedom Street 1',200000,14,47,NULL,0,0,'',0,0,0,0,0),
(3443,0,-1,0,0,'Trader\'s Point 1',200000,14,42,NULL,0,0,'',0,0,0,0,0),
(3444,0,-1,0,0,'Trader\'s Point 2 (Shop)',600000,14,105,NULL,0,0,'',0,0,0,0,0),
(3445,0,-1,0,0,'Trader\'s Point 3 (Shop)',600000,14,117,NULL,0,0,'',0,0,0,0,0),
(3446,0,-1,0,0,'Ivory Mansion',800000,14,265,NULL,0,0,'',0,0,0,0,0),
(3447,0,-1,0,0,'Ivory Circle 2',400000,14,126,NULL,0,0,'',0,0,0,0,0),
(3448,0,-1,0,0,'Ivy Cottage',500000,14,563,NULL,0,0,'',0,0,0,0,0),
(3449,0,-1,0,0,'Marble Lane 1',600000,14,192,NULL,0,0,'',0,0,0,0,0),
(3450,0,-1,0,0,'Freedom Street 2',400000,14,115,NULL,0,0,'',0,0,0,0,0),
(3452,0,-1,0,0,'Meriana Beach',150000,14,146,NULL,0,0,'',0,0,0,0,0),
(3453,0,-1,0,0,'The Tavern 1a',150000,14,49,NULL,0,0,'',0,0,0,0,0),
(3454,0,-1,0,0,'The Tavern 1b',100000,14,36,NULL,0,0,'',0,0,0,0,0),
(3455,0,-1,0,0,'The Tavern 1c',200000,14,79,NULL,0,0,'',0,0,0,0,0),
(3456,0,-1,0,0,'The Tavern 1d',100000,14,29,NULL,0,0,'',0,0,0,0,0),
(3457,0,-1,0,0,'The Tavern 2a',300000,14,103,NULL,0,0,'',0,0,0,0,0),
(3458,0,-1,0,0,'The Tavern 2b',100000,14,32,NULL,0,0,'',0,0,0,0,0),
(3459,0,-1,0,0,'The Tavern 2d',100000,14,25,NULL,0,0,'',0,0,0,0,0),
(3460,0,-1,0,0,'The Tavern 2c',50000,14,19,NULL,0,0,'',0,0,0,0,0),
(3461,0,-1,0,0,'The Yeah Beach Project',150000,14,115,NULL,0,0,'',0,0,0,0,0),
(3462,0,-1,0,0,'Mountain Hideout',500000,14,279,NULL,0,0,'',0,0,0,0,0),
(3463,0,-1,0,0,'Darashia 8, Flat 02',300000,13,73,NULL,0,0,'',0,0,0,0,0),
(3464,0,-1,0,0,'Castle, Basement, Flat 01',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3465,0,-1,0,0,'Castle, Basement, Flat 02',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3466,0,-1,0,0,'Castle, Basement, Flat 03',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3467,0,-1,0,0,'Castle, Basement, Flat 05',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3468,0,-1,0,0,'Castle, Basement, Flat 04',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3469,0,-1,0,0,'Castle, Basement, Flat 06',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3470,0,-1,0,0,'Castle, Basement, Flat 07',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3471,0,-1,0,0,'Castle, Basement, Flat 09',25000,11,13,NULL,0,0,'',0,0,0,0,0),
(3472,0,-1,0,0,'Castle, Basement, Flat 08',50000,11,13,NULL,0,0,'',0,0,0,0,0),
(3473,0,-1,0,0,'Cormaya 1',150000,11,26,NULL,0,0,'',0,0,0,0,0),
(3474,0,-1,0,0,'Cormaya Flats, Flat 01',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3475,0,-1,0,0,'Cormaya Flats, Flat 02',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3476,0,-1,0,0,'Cormaya Flats, Flat 03',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3477,0,-1,0,0,'Cormaya Flats, Flat 06',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3478,0,-1,0,0,'Cormaya Flats, Flat 05',25000,11,10,NULL,0,0,'',0,0,0,0,0),
(3479,0,-1,0,0,'Cormaya Flats, Flat 04',50000,11,16,NULL,0,0,'',0,0,0,0,0),
(3480,0,-1,0,0,'Cormaya Flats, Flat 11',100000,11,22,NULL,0,0,'',0,0,0,0,0),
(3482,0,-1,0,0,'Cormaya Flats, Flat 13',25000,11,16,NULL,0,0,'',0,0,0,0,0),
(3483,0,-1,0,0,'Cormaya Flats, Flat 12',100000,11,22,NULL,0,0,'',0,0,0,0,0),
(3485,0,-1,0,0,'Cormaya Flats, Flat 14',25000,11,16,NULL,0,0,'',0,0,0,0,0),
(3486,0,-1,0,0,'Cormaya 2',300000,11,78,NULL,0,0,'',0,0,0,0,0),
(3487,0,-1,0,0,'Cormaya 4',150000,11,36,NULL,0,0,'',0,0,0,0,0),
(3488,0,-1,0,0,'Cormaya 3',200000,11,43,NULL,0,0,'',0,0,0,0,0),
(3489,0,-1,0,0,'Cormaya 6',200000,11,51,NULL,0,0,'',0,0,0,0,0),
(3490,0,-1,0,0,'Cormaya 7',200000,11,51,NULL,0,0,'',0,0,0,0,0),
(3491,0,-1,0,0,'Cormaya 8',200000,11,58,NULL,0,0,'',0,0,0,0,0),
(3492,0,-1,0,0,'Cormaya 5',300000,11,115,NULL,0,0,'',0,0,0,0,0),
(3493,0,-1,0,0,'Castle of the White Dragon',1000000,11,518,NULL,0,0,'',0,0,0,0,0),
(3494,0,-1,0,0,'Cormaya 9b',150000,11,56,NULL,0,0,'',0,0,0,0,0),
(3495,0,-1,0,0,'Cormaya 9a',80000,11,25,NULL,0,0,'',0,0,0,0,0),
(3496,0,-1,0,0,'Cormaya 9d',150000,11,56,NULL,0,0,'',0,0,0,0,0),
(3497,0,-1,0,0,'Cormaya 9c',80000,11,25,NULL,0,0,'',0,0,0,0,0),
(3498,0,-1,0,0,'Cormaya 10',300000,11,80,NULL,0,0,'',0,0,0,0,0),
(3499,0,-1,0,0,'Cormaya 11',150000,11,43,NULL,0,0,'',0,0,0,0,0),
(3500,0,-1,0,0,'Edron Flats, Flat 22',50000,11,10,NULL,0,0,'',0,0,0,0,0),
(3501,0,-1,0,0,'Magic Academy, Shop',150000,11,29,NULL,0,0,'',0,0,0,0,0),
(3502,0,-1,0,0,'Magic Academy, Flat 1',100000,11,23,NULL,0,0,'',0,0,0,0,0),
(3503,0,-1,0,0,'Magic Academy, Guild',500000,11,195,NULL,0,0,'',0,0,0,0,0),
(3504,0,-1,0,0,'Magic Academy, Flat 2',80000,11,26,NULL,0,0,'',0,0,0,0,0),
(3505,0,-1,0,0,'Magic Academy, Flat 3',100000,11,26,NULL,0,0,'',0,0,0,0,0),
(3506,0,-1,0,0,'Magic Academy, Flat 4',100000,11,26,NULL,0,0,'',0,0,0,0,0),
(3507,0,-1,0,0,'Magic Academy, Flat 5',80000,11,26,NULL,0,0,'',0,0,0,0,0),
(3508,0,-1,0,0,'Oskahl I f',100000,10,21,NULL,0,0,'',0,0,0,0,0),
(3509,0,-1,0,0,'Oskahl I g',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3510,0,-1,0,0,'Oskahl I h',150000,10,39,NULL,0,0,'',0,0,0,0,0),
(3511,0,-1,0,0,'Oskahl I i',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3512,0,-1,0,0,'Oskahl I j',80000,10,17,NULL,0,0,'',0,0,0,0,0),
(3513,0,-1,0,0,'Oskahl I b',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3514,0,-1,0,0,'Oskahl I d',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3515,0,-1,0,0,'Oskahl I e',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3516,0,-1,0,0,'Oskahl I c',80000,10,17,NULL,0,0,'',0,0,0,0,0),
(3517,0,-1,0,0,'Chameken I',100000,10,17,NULL,0,0,'',0,0,0,0,0),
(3518,0,-1,0,0,'Chameken II',80000,10,17,NULL,0,0,'',0,0,0,0,0),
(3519,0,-1,0,0,'Charsirakh III',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3520,0,-1,0,0,'Charsirakh II',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3521,0,-1,0,0,'Murkhol I a',80000,10,23,NULL,0,0,'',0,0,0,0,0),
(3523,0,-1,0,0,'Murkhol I c',50000,10,11,NULL,0,0,'',0,0,0,0,0),
(3524,0,-1,0,0,'Murkhol I b',50000,10,11,NULL,0,0,'',0,0,0,0,0),
(3525,0,-1,0,0,'Charsirakh I b',150000,10,37,NULL,0,0,'',0,0,0,0,0),
(3526,0,-1,0,0,'Harrah I',250000,10,121,NULL,0,0,'',0,0,0,0,0),
(3527,0,-1,0,0,'Thanah I d',200000,10,52,NULL,0,0,'',0,0,0,0,0),
(3528,0,-1,0,0,'Thanah I c',200000,10,61,NULL,0,0,'',0,0,0,0,0),
(3529,0,-1,0,0,'Thanah I b',150000,10,56,NULL,0,0,'',0,0,0,0,0),
(3530,0,-1,0,0,'Thanah I a',25000,10,17,NULL,0,0,'',0,0,0,0,0),
(3531,0,-1,0,0,'Othehothep I c',150000,10,38,NULL,0,0,'',0,0,0,0,0),
(3532,0,-1,0,0,'Othehothep I d',150000,10,43,NULL,0,0,'',0,0,0,0,0),
(3533,0,-1,0,0,'Othehothep I b',100000,10,32,NULL,0,0,'',0,0,0,0,0),
(3534,0,-1,0,0,'Othehothep II c',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3535,0,-1,0,0,'Othehothep II d',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3536,0,-1,0,0,'Othehothep II e',150000,10,31,NULL,0,0,'',0,0,0,0,0),
(3537,0,-1,0,0,'Othehothep II f',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3538,0,-1,0,0,'Othehothep II b',150000,10,43,NULL,0,0,'',0,0,0,0,0),
(3539,0,-1,0,0,'Othehothep II a',25000,10,10,NULL,0,0,'',0,0,0,0,0),
(3540,0,-1,0,0,'Mothrem I',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3541,0,-1,0,0,'Arakmehn I',100000,10,28,NULL,0,0,'',0,0,0,0,0),
(3542,0,-1,0,0,'Arakmehn II',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3543,0,-1,0,0,'Arakmehn III',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3544,0,-1,0,0,'Arakmehn IV',100000,10,28,NULL,0,0,'',0,0,0,0,0),
(3545,0,-1,0,0,'Unklath II b',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3546,0,-1,0,0,'Unklath II c',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3547,0,-1,0,0,'Unklath II d',100000,10,37,NULL,0,0,'',0,0,0,0,0),
(3548,0,-1,0,0,'Unklath II a',50000,10,26,NULL,0,0,'',0,0,0,0,0),
(3549,0,-1,0,0,'Rathal I b',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3550,0,-1,0,0,'Rathal I c',25000,10,17,NULL,0,0,'',0,0,0,0,0),
(3551,0,-1,0,0,'Rathal I d',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3552,0,-1,0,0,'Rathal I e',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3553,0,-1,0,0,'Rathal I a',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3554,0,-1,0,0,'Rathal II b',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3555,0,-1,0,0,'Rathal II c',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3556,0,-1,0,0,'Rathal II d',100000,10,34,NULL,0,0,'',0,0,0,0,0),
(3557,0,-1,0,0,'Rathal II a',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3558,0,-1,0,0,'Esuph I',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3559,0,-1,0,0,'Esuph II b',100000,10,32,NULL,0,0,'',0,0,0,0,0),
(3560,0,-1,0,0,'Esuph II a',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3561,0,-1,0,0,'Esuph III b',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3562,0,-1,0,0,'Esuph III a',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3564,0,-1,0,0,'Esuph IV c',80000,10,23,NULL,0,0,'',0,0,0,0,0),
(3565,0,-1,0,0,'Esuph IV d',25000,10,20,NULL,0,0,'',0,0,0,0,0),
(3566,0,-1,0,0,'Esuph IV a',25000,10,10,NULL,0,0,'',0,0,0,0,0),
(3567,0,-1,0,0,'Horakhal',250000,10,203,NULL,0,0,'',0,0,0,0,0),
(3568,0,-1,0,0,'Botham II d',100000,10,37,NULL,0,0,'',0,0,0,0,0),
(3569,0,-1,0,0,'Botham II e',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3570,0,-1,0,0,'Botham II f',80000,10,31,NULL,0,0,'',0,0,0,0,0),
(3571,0,-1,0,0,'Botham II g',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3572,0,-1,0,0,'Botham II c',100000,10,23,NULL,0,0,'',0,0,0,0,0),
(3573,0,-1,0,0,'Botham II b',100000,10,30,NULL,0,0,'',0,0,0,0,0),
(3574,0,-1,0,0,'Botham II a',25000,10,17,NULL,0,0,'',0,0,0,0,0),
(3575,0,-1,0,0,'Botham III f',150000,10,43,NULL,0,0,'',0,0,0,0,0),
(3576,0,-1,0,0,'Botham III h',200000,10,71,NULL,0,0,'',0,0,0,0,0),
(3577,0,-1,0,0,'Botham III g',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3578,0,-1,0,0,'Botham III b',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3579,0,-1,0,0,'Botham III c',25000,10,17,NULL,0,0,'',0,0,0,0,0),
(3581,0,-1,0,0,'Botham III e',100000,10,38,NULL,0,0,'',0,0,0,0,0),
(3582,0,-1,0,0,'Botham III a',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3583,0,-1,0,0,'Botham IV f',100000,10,32,NULL,0,0,'',0,0,0,0,0),
(3584,0,-1,0,0,'Botham IV h',100000,10,37,NULL,0,0,'',0,0,0,0,0),
(3585,0,-1,0,0,'Botham IV i',150000,10,32,NULL,0,0,'',0,0,0,0,0),
(3586,0,-1,0,0,'Botham IV g',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3587,0,-1,0,0,'Botham IV e',100000,10,84,NULL,0,0,'',0,0,0,0,0),
(3591,0,-1,0,0,'Botham IV a',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3592,0,-1,0,0,'Ramen Tah',250000,10,124,NULL,0,0,'',0,0,0,0,0),
(3593,0,-1,0,0,'Botham I c',150000,10,32,NULL,0,0,'',0,0,0,0,0),
(3594,0,-1,0,0,'Botham I e',80000,10,31,NULL,0,0,'',0,0,0,0,0),
(3595,0,-1,0,0,'Botham I d',150000,10,57,NULL,0,0,'',0,0,0,0,0),
(3596,0,-1,0,0,'Botham I b',150000,10,56,NULL,0,0,'',0,0,0,0,0),
(3597,0,-1,0,0,'Botham I a',50000,10,19,NULL,0,0,'',0,0,0,0,0),
(3598,0,-1,0,0,'Charsirakh I a',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3599,0,-1,0,0,'Low Waters Observatory',400000,10,480,NULL,0,0,'',0,0,0,0,0),
(3600,0,-1,0,0,'Oskahl I a',150000,10,37,NULL,0,0,'',0,0,0,0,0),
(3601,0,-1,0,0,'Othehothep I a',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3602,0,-1,0,0,'Othehothep III a',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3603,0,-1,0,0,'Othehothep III b',80000,10,31,NULL,0,0,'',0,0,0,0,0),
(3604,0,-1,0,0,'Othehothep III c',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3605,0,-1,0,0,'Othehothep III d',80000,10,26,NULL,0,0,'',0,0,0,0,0),
(3606,0,-1,0,0,'Othehothep III e',50000,10,21,NULL,0,0,'',0,0,0,0,0),
(3607,0,-1,0,0,'Othehothep III f',50000,10,17,NULL,0,0,'',0,0,0,0,0),
(3608,0,-1,0,0,'Unklath I f',100000,10,37,NULL,0,0,'',0,0,0,0,0),
(3609,0,-1,0,0,'Unklath I g',100000,10,37,NULL,0,0,'',0,0,0,0,0),
(3610,0,-1,0,0,'Unklath I d',150000,10,37,NULL,0,0,'',0,0,0,0,0),
(3611,0,-1,0,0,'Unklath I e',150000,10,37,NULL,0,0,'',0,0,0,0,0),
(3612,0,-1,0,0,'Unklath I b',100000,10,34,NULL,0,0,'',0,0,0,0,0),
(3613,0,-1,0,0,'Unklath I c',100000,10,34,NULL,0,0,'',0,0,0,0,0),
(3614,0,-1,0,0,'Unklath I a',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3615,0,-1,0,0,'Thanah II a',25000,10,17,NULL,0,0,'',0,0,0,0,0),
(3616,0,-1,0,0,'Thanah II b',50000,10,9,NULL,0,0,'',0,0,0,0,0),
(3617,0,-1,0,0,'Thanah II d',50000,10,7,NULL,0,0,'',0,0,0,0,0),
(3618,0,-1,0,0,'Thanah II e',25000,10,7,NULL,0,0,'',0,0,0,0,0),
(3619,0,-1,0,0,'Thanah II c',25000,10,9,NULL,0,0,'',0,0,0,0,0),
(3620,0,-1,0,0,'Thanah II f',150000,10,53,NULL,0,0,'',0,0,0,0,0),
(3621,0,-1,0,0,'Thanah II g',100000,10,31,NULL,0,0,'',0,0,0,0,0),
(3622,0,-1,0,0,'Thanah II h',100000,10,26,NULL,0,0,'',0,0,0,0,0),
(3623,0,-1,0,0,'Thrarhor I a (Shop)',50000,10,21,NULL,0,0,'',0,0,0,0,0),
(3624,0,-1,0,0,'Thrarhor I c (Shop)',50000,10,21,NULL,0,0,'',0,0,0,0,0),
(3625,0,-1,0,0,'Thrarhor I d (Shop)',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3626,0,-1,0,0,'Thrarhor I b (Shop)',50000,10,21,NULL,0,0,'',0,0,0,0,0),
(3627,0,-1,0,0,'Uthemath I a',25000,10,10,NULL,0,0,'',0,0,0,0,0),
(3628,0,-1,0,0,'Uthemath I b',50000,10,20,NULL,0,0,'',0,0,0,0,0),
(3629,0,-1,0,0,'Uthemath I c',80000,10,20,NULL,0,0,'',0,0,0,0,0),
(3630,0,-1,0,0,'Uthemath I d',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3631,0,-1,0,0,'Uthemath I e',80000,10,21,NULL,0,0,'',0,0,0,0,0),
(3632,0,-1,0,0,'Uthemath I f',150000,10,56,NULL,0,0,'',0,0,0,0,0),
(3633,0,-1,0,0,'Uthemath II',250000,10,94,NULL,0,0,'',0,0,0,0,0),
(3634,0,-1,0,0,'Marketplace 1',400000,22,74,NULL,0,0,'',0,0,0,0,0),
(3635,0,-1,0,0,'Marketplace 2',400000,22,81,NULL,0,0,'',0,0,0,0,0),
(3636,0,-1,0,0,'Quay 1',200000,22,124,NULL,0,0,'',0,0,0,0,0),
(3637,0,-1,0,0,'Quay 2',200000,22,81,NULL,0,0,'',0,0,0,0,0),
(3638,0,-1,0,0,'Halls of Sun and Sea',1000000,22,369,NULL,0,0,'',0,0,0,0,0),
(3639,0,-1,0,0,'Palace Vicinity',200000,22,114,NULL,0,0,'',0,0,0,0,0),
(3640,0,-1,0,0,'Wave Tower',400000,22,178,NULL,0,0,'',0,0,0,0,0),
(3641,0,-1,0,0,'Old Sanctuary of God King Qjell',300000,18,537,NULL,0,0,'',0,0,0,0,0),
(3642,0,-1,0,0,'Old Heritage Estate',600000,20,255,NULL,0,0,'',0,0,0,0,0),
(3643,0,-1,0,0,'Rathleton Plaza 4',400000,20,109,NULL,0,0,'',0,0,0,0,0),
(3644,0,-1,0,0,'Rathleton Plaza 3',400000,20,123,NULL,0,0,'',0,0,0,0,0),
(3645,0,-1,0,0,'Rathleton Plaza 2',400000,20,56,NULL,0,0,'',0,0,0,0,0),
(3646,0,-1,0,0,'Rathleton Plaza 1',300000,20,62,NULL,0,0,'',0,0,0,0,0),
(3647,0,-1,0,0,'Antimony Lane 2',400000,20,101,NULL,0,0,'',0,0,0,0,0),
(3648,0,-1,0,0,'Antimony Lane 1',400000,20,149,NULL,0,0,'',0,0,0,0,0),
(3649,0,-1,0,0,'Wallside Residence',400000,20,144,NULL,0,0,'',0,0,0,0,0),
(3650,0,-1,0,0,'Wallside Lane 1',800000,20,162,NULL,0,0,'',0,0,0,0,0),
(3651,0,-1,0,0,'Wallside Lane 2',600000,20,181,NULL,0,0,'',0,0,0,0,0),
(3652,0,-1,0,0,'Vanward Flats B',400000,20,158,NULL,0,0,'',0,0,0,0,0),
(3653,0,-1,0,0,'Vanward Flats A',400000,20,158,NULL,0,0,'',0,0,0,0,0),
(3654,0,-1,0,0,'Bronze Brothers Bastion',5000000,20,749,NULL,0,0,'',0,0,0,0,0),
(3655,0,-1,0,0,'Cistern Ave',300000,20,81,NULL,0,0,'',0,0,0,0,0),
(3656,0,-1,0,0,'Antimony Lane 4',400000,20,110,NULL,0,0,'',0,0,0,0,0),
(3657,0,-1,0,0,'Antimony Lane 3',400000,20,77,NULL,0,0,'',0,0,0,0,0),
(3658,0,-1,0,0,'Rathleton Hills Residence',400000,20,155,NULL,0,0,'',0,0,0,0,0),
(3659,0,-1,0,0,'Rathleton Hills Estate',1000000,20,433,NULL,0,0,'',0,0,0,0,0),
(3660,0,-1,0,0,'Lion\'s Head Reef',400000,14,149,NULL,0,0,'',0,0,0,0,0),
(3661,0,-1,0,0,'Shadow Caves 1',50000,5,22,NULL,0,0,'',0,0,0,0,0),
(3662,0,-1,0,0,'Shadow Caves 2',50000,5,22,NULL,0,0,'',0,0,0,0,0),
(3663,0,-1,0,0,'Shadow Caves 3',100000,5,44,NULL,0,0,'',0,0,0,0,0),
(3664,0,-1,0,0,'Shadow Caves 4',100000,5,44,NULL,0,0,'',0,0,0,0,0),
(3665,0,-1,0,0,'Shadow Caves 5',100000,5,44,NULL,0,0,'',0,0,0,0,0),
(3666,0,-1,0,0,'Shadow Caves 6',100000,5,44,NULL,0,0,'',0,0,0,0,0),
(3667,0,-1,0,0,'Northport Clanhall',250000,6,162,NULL,0,0,'',0,0,0,0,0),
(3668,0,-1,0,0,'The Treehouse',250000,15,548,NULL,0,0,'',0,0,0,0,0),
(3669,0,-1,0,0,'Frost Manor',500000,16,434,NULL,0,0,'',0,0,0,0,0),
(3670,0,-1,0,0,'Hare\'s Den',150000,7,180,NULL,0,0,'',0,0,0,0,0),
(3671,0,-1,0,0,'Lost Cavern',200000,7,471,NULL,0,0,'',0,0,0,0,0),
(3673,0,-1,0,0,'Caveman Shelter',150000,12,87,NULL,0,0,'',0,0,0,0,0),
(3674,0,-1,0,0,'Eastern House of Tranquility',200000,12,268,NULL,0,0,'',0,0,0,0,0),
(3675,0,-1,0,0,'Lakeside Mansion',300000,16,149,NULL,0,0,'',0,0,0,0,0),
(3676,0,-1,0,0,'Pilchard Bin 1',80000,16,13,NULL,0,0,'',0,0,0,0,0),
(3677,0,-1,0,0,'Pilchard Bin 2',50000,16,13,NULL,0,0,'',0,0,0,0,0),
(3678,0,-1,0,0,'Pilchard Bin 3',50000,16,13,NULL,0,0,'',0,0,0,0,0),
(3679,0,-1,0,0,'Pilchard Bin 4',50000,16,13,NULL,0,0,'',0,0,0,0,0),
(3680,0,-1,0,0,'Pilchard Bin 5',80000,16,13,NULL,0,0,'',0,0,0,0,0),
(3681,0,-1,0,0,'Pilchard Bin 6',25000,16,10,NULL,0,0,'',0,0,0,0,0),
(3682,0,-1,0,0,'Pilchard Bin 7',25000,16,10,NULL,0,0,'',0,0,0,0,0),
(3683,0,-1,0,0,'Pilchard Bin 8',25000,16,10,NULL,0,0,'',0,0,0,0,0),
(3684,0,-1,0,0,'Pilchard Bin 9',50000,16,10,NULL,0,0,'',0,0,0,0,0),
(3685,0,-1,0,0,'Pilchard Bin 10',50000,16,10,NULL,0,0,'',0,0,0,0,0),
(3686,0,-1,0,0,'Mammoth House',300000,16,176,NULL,0,0,'',0,0,0,0,0),
(3687,0,-1,0,0,'Cherry Cake Tower',800000,29,153,NULL,0,0,'',0,0,0,0,0),
(3688,0,-1,0,0,'Blueberry Bay',600000,29,130,NULL,0,0,'',0,0,0,0,0),
(3689,0,-1,0,0,'Vanilla Beach',600000,29,129,NULL,0,0,'',0,0,0,0,0),
(3690,0,-1,0,0,'Centre 1',600000,30,126,NULL,0,0,'',0,0,0,0,0),
(3691,0,-1,0,0,'Centre 2',600000,30,139,NULL,0,0,'',0,0,0,0,0),
(3693,0,-1,0,0,'Cliffside',600000,31,203,NULL,0,0,'',0,0,0,0,0),
(3694,0,-1,0,0,'House of the Rising Moon',1000000,31,340,NULL,0,0,'',0,0,0,0,0),
(3695,0,-1,0,0,'Marketplace 3',400000,22,130,NULL,0,0,'',0,0,0,0,0),
(3696,0,-1,0,0,'Hanging Gardens 1',400000,22,178,NULL,0,0,'',0,0,0,0,0);
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ip_bans`
--

DROP TABLE IF EXISTS `ip_bans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ip_bans` (
  `ip` int(11) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `banned_at` bigint(20) NOT NULL,
  `expires_at` bigint(20) NOT NULL,
  `banned_by` int(11) NOT NULL,
  PRIMARY KEY (`ip`),
  KEY `banned_by` (`banned_by`),
  CONSTRAINT `ip_bans_players_fk` FOREIGN KEY (`banned_by`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ip_bans`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ip_bans` WRITE;
/*!40000 ALTER TABLE `ip_bans` DISABLE KEYS */;
/*!40000 ALTER TABLE `ip_bans` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `kv_store`
--

DROP TABLE IF EXISTS `kv_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kv_store` (
  `key_name` varchar(191) NOT NULL,
  `timestamp` bigint(20) NOT NULL,
  `value` longblob NOT NULL,
  PRIMARY KEY (`key_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kv_store`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `kv_store` WRITE;
/*!40000 ALTER TABLE `kv_store` DISABLE KEYS */;
INSERT INTO `kv_store` VALUES
('migrations.20231128213158_move_hireling_data_to_kv',1772719165241,'0'),
('migrations.20241708000535_move_achievement_to_kv',1772719165325,'0'),
('migrations.20241708362079_move_vip_system_to_kv',1772719165368,'0'),
('migrations.20241715984294_quests_storages_to_kv',1772719165414,'0'),
('migrations.20251737599334_reset_charms',1772719165461,'0'),
('player.1.exiva-restrictions.allowAll',1772719165419,'0\0'),
('player.1.exiva-restrictions.allowGuildWhitelist',1772719165419,'0'),
('player.1.exiva-restrictions.allowOwnGuild',1772719165419,'0'),
('player.1.exiva-restrictions.allowOwnParty',1772719165419,'0'),
('player.1.exiva-restrictions.allowPlayerWhitelist',1772719165419,'0'),
('player.1.exiva-restrictions.allowVipList',1772719165419,'0'),
('player.1.exiva-restrictions.guildWhitelist',1772719165419,'\"\0'),
('player.1.exiva-restrictions.playerWhitelist',1772719165419,'\"\0'),
('player.2.badges.unlocked.Global Player (Grade 1)',1772992936887,'®Û∂Õ'),
('player.2.badges.unlocked.Global Player (Grade 2)',1772992936888,'®Û∂Õ'),
('player.2.badges.unlocked.Global Player (Grade 3)',1772992936888,'®Û∂Õ'),
('player.2.daily-reward.streak',1772992936924,'\0\0\0\0\0\0\0\0'),
('player.2.exiva-restrictions.allowAll',1772995471762,'0\0'),
('player.2.exiva-restrictions.allowGuildWhitelist',1772995471762,'0\0'),
('player.2.exiva-restrictions.allowOwnGuild',1772995471762,'0\0'),
('player.2.exiva-restrictions.allowOwnParty',1772995471762,'0\0'),
('player.2.exiva-restrictions.allowPlayerWhitelist',1772995471762,'0\0'),
('player.2.exiva-restrictions.allowVipList',1772995471762,'0\0'),
('player.2.exiva-restrictions.guildWhitelist',1772995471762,'\"\0'),
('player.2.exiva-restrictions.playerWhitelist',1772995471762,'\"\0'),
('player.2.summary.hirelings.amount',1772992936892,'\0'),
('player.3.badges.unlocked.Global Player (Grade 1)',1772992853135,'’Ú∂Õ'),
('player.3.badges.unlocked.Global Player (Grade 2)',1772992853135,'’Ú∂Õ'),
('player.3.badges.unlocked.Global Player (Grade 3)',1772992853136,'’Ú∂Õ'),
('player.3.daily-reward.streak',1772985995858,'\0\0\0\0\0\0\0\0'),
('player.3.exiva-restrictions.allowAll',1772992929766,'0\0'),
('player.3.exiva-restrictions.allowGuildWhitelist',1772992929766,'0\0'),
('player.3.exiva-restrictions.allowOwnGuild',1772992929766,'0\0'),
('player.3.exiva-restrictions.allowOwnParty',1772992929766,'0\0'),
('player.3.exiva-restrictions.allowPlayerWhitelist',1772992929766,'0\0'),
('player.3.exiva-restrictions.allowVipList',1772992929766,'0\0'),
('player.3.exiva-restrictions.guildWhitelist',1772992929766,'\"\0'),
('player.3.exiva-restrictions.playerWhitelist',1772992929766,'\"\0'),
('player.3.summary.hirelings.amount',1772985995823,'\0'),
('player.4.exiva-restrictions.allowAll',1772719165438,'0\0'),
('player.4.exiva-restrictions.allowGuildWhitelist',1772719165438,'0'),
('player.4.exiva-restrictions.allowOwnGuild',1772719165438,'0'),
('player.4.exiva-restrictions.allowOwnParty',1772719165438,'0'),
('player.4.exiva-restrictions.allowPlayerWhitelist',1772719165438,'0'),
('player.4.exiva-restrictions.allowVipList',1772719165438,'0'),
('player.4.exiva-restrictions.guildWhitelist',1772719165438,'\"\0'),
('player.4.exiva-restrictions.playerWhitelist',1772719165438,'\"\0'),
('player.5.achievements.Bluebarian-progress',1772844639285,'\0\0\0\0\0\0\0@'),
('player.5.achievements.Ship\'s Kobold-progress',1772832422602,'\0\0\0\0\0\0@'),
('player.5.badges.unlocked.Global Player (Grade 1)',1772988229152,'≈Œ∂Õ'),
('player.5.badges.unlocked.Global Player (Grade 2)',1772988229152,'≈Œ∂Õ'),
('player.5.badges.unlocked.Global Player (Grade 3)',1772988229152,'≈Œ∂Õ'),
('player.5.daily-reward.streak',1772983469581,'\0\0\0\0\0\0\0\0'),
('player.5.exiva-restrictions.allowAll',1772992850799,'0\0'),
('player.5.exiva-restrictions.allowGuildWhitelist',1772992850799,'0\0'),
('player.5.exiva-restrictions.allowOwnGuild',1772992850799,'0\0'),
('player.5.exiva-restrictions.allowOwnParty',1772992850799,'0\0'),
('player.5.exiva-restrictions.allowPlayerWhitelist',1772992850799,'0\0'),
('player.5.exiva-restrictions.allowVipList',1772992850799,'0\0'),
('player.5.exiva-restrictions.guildWhitelist',1772992850799,'\"\0'),
('player.5.exiva-restrictions.playerWhitelist',1772992850799,'\"\0'),
('player.5.npc-exhaustion',1772832422599,'\0\0@™—j⁄A'),
('player.5.quest.soul-war.firstTaintTime',1772833403612,'\0\0¿û“j⁄A'),
('player.5.quest.soul-war.furius-crater.pulsating-energy.access-counter',1772991273416,'\0\0\0\0\0\0@'),
('player.5.quest.soul-war.furius-crater.pulsating-energy.first-floor-access',1772989261015,'0'),
('player.5.quest.soul-war.furius-crater.pulsating-energy.second-floor-access',1772991272658,'0'),
('player.5.quest.soul-war.Goshnar\'s Cruelty',1772833403612,'0'),
('player.5.quest.soul-war.taints-teleport',1772833403612,'0'),
('player.5.summary.hirelings.amount',1772753275903,'\0'),
('player.5.titles.unlocked.Admirer of the Crown',1772988229158,'≈Œ∂Õ'),
('player.5.titles.unlocked.Beaststrider (Grade 1)',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Beaststrider (Grade 2)',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Beaststrider (Grade 3)',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Beaststrider (Grade 4)',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Beaststrider (Grade 5)',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Big Spender',1772988229158,'≈Œ∂Õ'),
('player.5.titles.unlocked.Cyclopscamper',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Demondoom',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Dragondouser',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Drakenbane',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Exalted',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Royal Bounacean Advisor',1772988229158,'≈Œ∂Õ'),
('player.5.titles.unlocked.Silencer',1772988229154,'≈Œ∂Õ'),
('player.5.titles.unlocked.Trolltrasher',1772988229154,'≈Œ∂Õ'),
('player.6.exiva-restrictions.allowAll',1772719165451,'0\0'),
('player.6.exiva-restrictions.allowGuildWhitelist',1772719165451,'0'),
('player.6.exiva-restrictions.allowOwnGuild',1772719165451,'0'),
('player.6.exiva-restrictions.allowOwnParty',1772719165451,'0'),
('player.6.exiva-restrictions.allowPlayerWhitelist',1772719165451,'0'),
('player.6.exiva-restrictions.allowVipList',1772719165451,'0'),
('player.6.exiva-restrictions.guildWhitelist',1772719165451,'\"\0'),
('player.6.exiva-restrictions.playerWhitelist',1772719165451,'\"\0'),
('player.7.achievements.Ship\'s Kobold-progress',1772803915181,'\0\0\0\0\0\0@'),
('player.7.badges.unlocked.Global Player (Grade 1)',1772831176080,'»É≠Õ'),
('player.7.badges.unlocked.Global Player (Grade 2)',1772831176080,'»É≠Õ'),
('player.7.badges.unlocked.Global Player (Grade 3)',1772831176081,'»É≠Õ'),
('player.7.daily-reward.streak',1772798165739,'\0\0\0\0\0\0\0\0'),
('player.7.exiva-restrictions.allowAll',1772831178656,'0\0'),
('player.7.exiva-restrictions.allowGuildWhitelist',1772831178656,'0\0'),
('player.7.exiva-restrictions.allowOwnGuild',1772831178656,'0\0'),
('player.7.exiva-restrictions.allowOwnParty',1772831178656,'0\0'),
('player.7.exiva-restrictions.allowPlayerWhitelist',1772831178656,'0\0'),
('player.7.exiva-restrictions.allowVipList',1772831178656,'0\0'),
('player.7.exiva-restrictions.guildWhitelist',1772831178656,'\"\0'),
('player.7.exiva-restrictions.playerWhitelist',1772831178656,'\"\0'),
('player.7.npc-exhaustion',1772803915176,'\0\0Ä”µj⁄A'),
('player.7.npc-shop-hidden-sell-item',1772757922745,'0'),
('player.7.purchase-cooldown',1772753711263,'\0\0\0ÕÑj⁄A'),
('player.7.summary.hirelings.amount',1772753290453,'\0'),
('player.7.titles.unlocked.Admirer of the Crown',1772831176086,'»É≠Õ'),
('player.7.titles.unlocked.Beaststrider (Grade 1)',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Beaststrider (Grade 2)',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Beaststrider (Grade 3)',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Beaststrider (Grade 4)',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Beaststrider (Grade 5)',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Big Spender',1772831176086,'»É≠Õ'),
('player.7.titles.unlocked.Cyclopscamper',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Demondoom',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Dragondouser',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Drakenbane',1772831176082,'»É≠Õ'),
('player.7.titles.unlocked.Royal Bounacean Advisor',1772831176086,'»É≠Õ'),
('player.7.titles.unlocked.Trolltrasher',1772831176082,'»É≠Õ'),
('player.8.exiva-restrictions.allowAll',1772754013457,'0\0'),
('player.8.exiva-restrictions.allowGuildWhitelist',1772754013457,'0\0'),
('player.8.exiva-restrictions.allowOwnGuild',1772754013457,'0\0'),
('player.8.exiva-restrictions.allowOwnParty',1772754013457,'0\0'),
('player.8.exiva-restrictions.allowPlayerWhitelist',1772754013457,'0\0'),
('player.8.exiva-restrictions.allowVipList',1772754013457,'0\0'),
('player.8.exiva-restrictions.guildWhitelist',1772754013457,'\"\0'),
('player.8.exiva-restrictions.playerWhitelist',1772754013457,'\"\0'),
('player.8.summary.hirelings.amount',1772752565421,'\0'),
('player.8.titles.unlocked.Admirer of the Crown',1772753985619,'¡®®Õ'),
('player.8.titles.unlocked.Beaststrider (Grade 1)',1772753985615,'¡®®Õ'),
('player.8.titles.unlocked.Beaststrider (Grade 2)',1772753985615,'¡®®Õ'),
('player.8.titles.unlocked.Beaststrider (Grade 3)',1772753985615,'¡®®Õ'),
('player.8.titles.unlocked.Beaststrider (Grade 4)',1772753985615,'¡®®Õ'),
('player.8.titles.unlocked.Beaststrider (Grade 5)',1772753985615,'¡®®Õ'),
('player.8.titles.unlocked.Big Spender',1772753985619,'¡®®Õ'),
('player.8.titles.unlocked.Royal Bounacean Advisor',1772753985619,'¡®®Õ'),
('player.9.badges.unlocked.Global Player (Grade 1)',1772850874250,'∫ùÆÕ'),
('player.9.badges.unlocked.Global Player (Grade 2)',1772850874250,'∫ùÆÕ'),
('player.9.badges.unlocked.Global Player (Grade 3)',1772850874250,'∫ùÆÕ'),
('player.9.daily-reward.streak',1772812872894,'\0\0\0\0\0\0\0\0'),
('player.9.exiva-restrictions.allowAll',1772863466894,'0\0'),
('player.9.exiva-restrictions.allowGuildWhitelist',1772863466894,'0\0'),
('player.9.exiva-restrictions.allowOwnGuild',1772863466894,'0\0'),
('player.9.exiva-restrictions.allowOwnParty',1772863466894,'0\0'),
('player.9.exiva-restrictions.allowPlayerWhitelist',1772863466894,'0\0'),
('player.9.exiva-restrictions.allowVipList',1772863466894,'0\0'),
('player.9.exiva-restrictions.guildWhitelist',1772863466894,'\"\0'),
('player.9.exiva-restrictions.playerWhitelist',1772863466894,'\"\0'),
('player.9.purchase-cooldown',1772760828746,'\0\0@¿ãj⁄A'),
('player.9.summary.blessings.10.amount',1772760828749,''),
('player.9.summary.hirelings.amount',1772754456567,'\0'),
('player.9.titles.unlocked.Apex Predator',1772836844808,'ÏØ≠Õ'),
('player.9.titles.unlocked.Cyclopscamper',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Demondoom',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Dragondouser',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Drakenbane',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Exalted',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Legend of Magic',1772850874254,'∫ùÆÕ'),
('player.9.titles.unlocked.Silencer',1772850874252,'∫ùÆÕ'),
('player.9.titles.unlocked.Trolltrasher',1772850874252,'∫ùÆÕ'),
('quest.soul-war.ebb-and-flow-maps.is-active',1773032630545,'0\0'),
('quest.soul-war.ebb-and-flow-maps.is-loaded-empty-map',1773032630545,'0'),
('quest.soul-war.goshnars-cruelty-defense-drain',1772833391783,'\0\0\0\0\0\05@'),
('quest.soul-war.greedy-maw-action',1772833391783,'\0\0¿õ“j⁄A'),
('raids.ankrahmun.the-welter.checks-today',1773028790546,'\0\0\0\0\0¿r@'),
('raids.ankrahmun.the-welter.failed-attempts',1773028790546,'\0\0\0\0\06°@'),
('raids.ankrahmun.the-welter.last-check-date',1773010850534,'\n20260309'),
('raids.darashia.tyrn.checks-today',1773028790546,'\0\0\0\0\0¿r@'),
('raids.darashia.tyrn.failed-attempts',1773028790546,'\0\0\0\0\06°@'),
('raids.darashia.tyrn.last-check-date',1773010850534,'\n20260309'),
('raids.drefia.arachir.checks-today',1772815904085,'\0\0\0\0\0pÅ@'),
('raids.drefia.arachir.failed-attempts',1772815844075,'\0\0\0\0\08Ü@'),
('raids.drefia.arachir.last-check-date',1772751611080,'\n20260306'),
('raids.drefia.arachir.trigger-when-possible',1773028790546,'0'),
('raids.drefia.the-pale-count.checks-today',1773028790545,'\0\0\0\0\0¿r@'),
('raids.drefia.the-pale-count.failed-attempts',1773028790545,'\0\0\0\0\06°@'),
('raids.drefia.the-pale-count.last-check-date',1773010850534,'\n20260309'),
('raids.edron.valorcrest.checks-today',1773018110540,'\0\0\0\0\0Ä^@'),
('raids.edron.valorcrest.failed-attempts',1773018050542,'\0\0\0\0\0†ü@'),
('raids.edron.valorcrest.last-check-date',1773010850538,'\n20260309'),
('raids.edron.valorcrest.trigger-when-possible',1773028790549,'0'),
('raids.edron.weakened-shlorg.checks-today',1773028790547,'\0\0\0\0\0¿r@'),
('raids.edron.weakened-shlorg.failed-attempts',1773028790547,'\0\0\0\0\06°@'),
('raids.edron.weakened-shlorg.last-check-date',1773010850535,'\n20260309'),
('raids.edron.white-pale.checks-today',1773028790548,'\0\0\0\0\0¿r@'),
('raids.edron.white-pale.failed-attempts',1773028790548,'\0\0\0\0\06°@'),
('raids.edron.white-pale.last-check-date',1773010850536,'\n20260309'),
('raids.farmine.draptor.checks-today',1773028790549,'\0\0\0\0\0¿r@'),
('raids.farmine.draptor.failed-attempts',1773028790549,'\0\0\0\0\06°@'),
('raids.farmine.draptor.last-check-date',1773010850537,'\n20260309'),
('raids.folda.yeti.checks-today',1773028790549,'\0\0\0\0\0¿r@'),
('raids.folda.yeti.failed-attempts',1773028790549,'\0\0\0\0\06°@'),
('raids.folda.yeti.last-check-date',1773010850538,'\n20260309'),
('raids.fury-gates.furiosa.checks-today',1773028790548,'\0\0\0\0\0¿r@'),
('raids.fury-gates.furiosa.failed-attempts',1773028790548,'\0\0\0\0\06°@'),
('raids.fury-gates.furiosa.last-check-date',1773010850537,'\n20260309'),
('raids.muggy_plains.battlemaster_zunzu.checks-today',1773028790547,'\0\0\0\0\0¿r@'),
('raids.muggy_plains.battlemaster_zunzu.failed-attempts',1773028790547,'\0\0\0\0\06°@'),
('raids.muggy_plains.battlemaster_zunzu.last-check-date',1773010850535,'\n20260309'),
('raids.nargor.diblis.checks-today',1773028790547,'\0\0\0\0\0¿r@'),
('raids.nargor.diblis.failed-attempts',1773028790547,'\0\0\0\0\06°@'),
('raids.nargor.diblis.last-check-date',1773010850536,'\n20260309'),
('raids.roshamuul.mawhawk.checks-today',1772984630547,'\0\0\0\0\0\0`@'),
('raids.roshamuul.mawhawk.failed-attempts',1772984570536,'\0\0\0\0\0Ëñ@'),
('raids.roshamuul.mawhawk.last-check-date',1772977020881,'\n20260308'),
('raids.roshamuul.mawhawk.trigger-when-possible',1773028790549,'0'),
('raids.svargrond.hirintror.checks-today',1773008469696,'\0\0\0\0\0p|@'),
('raids.svargrond.hirintror.failed-attempts',1773008468685,'\0\0\0\0\0ú@'),
('raids.svargrond.hirintror.last-check-date',1772977020880,'\n20260308'),
('raids.svargrond.hirintror.trigger-when-possible',1773028790549,'0'),
('raids.thais.rats.checks-today',1772981750539,'\0\0\0\0\0\0T@'),
('raids.thais.rats.failed-attempts',1772981750539,'\0\0\0\0\0\0\0\0'),
('raids.thais.rats.last-check-date',1772977020869,'\n20260308'),
('raids.thais.rats.last-occurrence',1772981750540,'\0\0Ä}ck⁄A'),
('raids.thais.rats.trigger-when-possible',1772981750539,'0\0'),
('raids.thais.wild-horses.checks-today',1773010910553,'\0\0\0\0\0\0\0@'),
('raids.thais.wild-horses.failed-attempts',1773010910553,'\0\0\0\0\0\0\0\0'),
('raids.thais.wild-horses.last-check-date',1773010850538,'\n20260309'),
('raids.thais.wild-horses.last-occurrence',1773010910554,'\0\0Ä˜k⁄A'),
('raids.thais.wild-horses.trigger-when-possible',1773010910553,'0\0'),
('raids.tiquanda.midnight-panther.checks-today',1772829754221,'\0\0\0\0\0Äà@'),
('raids.tiquanda.midnight-panther.failed-attempts',1772829694244,'\0\0\0\0\0Hç@'),
('raids.tiquanda.midnight-panther.last-check-date',1772751611081,'\n20260306'),
('raids.tiquanda.midnight-panther.trigger-when-possible',1773028790549,'0'),
('raids.venore.the-old-widow.checks-today',1772989730530,'\0\0\0\0\0†j@'),
('raids.venore.the-old-widow.failed-attempts',1772989670539,'\0\0\0\0\0<ò@'),
('raids.venore.the-old-widow.last-check-date',1772977020870,'\n20260308'),
('raids.venore.the-old-widow.trigger-when-possible',1773028790545,'0');
/*!40000 ALTER TABLE `kv_store` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `market_history`
--

DROP TABLE IF EXISTS `market_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `market_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT 0,
  `itemtype` int(10) unsigned NOT NULL,
  `amount` smallint(5) unsigned NOT NULL,
  `price` bigint(20) unsigned NOT NULL DEFAULT 0,
  `expires_at` bigint(20) unsigned NOT NULL,
  `inserted` bigint(20) unsigned NOT NULL,
  `state` tinyint(1) unsigned NOT NULL,
  `tier` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `player_id` (`player_id`,`sale`),
  CONSTRAINT `market_history_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `market_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `market_history` WRITE;
/*!40000 ALTER TABLE `market_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `market_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `market_offers`
--

DROP TABLE IF EXISTS `market_offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `market_offers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT 0,
  `itemtype` int(10) unsigned NOT NULL,
  `amount` smallint(5) unsigned NOT NULL,
  `created` bigint(20) unsigned NOT NULL,
  `anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `price` bigint(20) unsigned NOT NULL DEFAULT 0,
  `tier` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `sale` (`sale`,`itemtype`),
  KEY `created` (`created`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `market_offers_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `market_offers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `market_offers` WRITE;
/*!40000 ALTER TABLE `market_offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `market_offers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_account_actions`
--

DROP TABLE IF EXISTS `myaac_account_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_account_actions` (
  `account_id` int(11) NOT NULL,
  `ip` varchar(16) NOT NULL DEFAULT '0.0.0.0',
  `ipv6` binary(16) NOT NULL DEFAULT x'30000000000000000000000000000000',
  `date` int(11) NOT NULL DEFAULT 0,
  `action` varchar(255) NOT NULL DEFAULT '',
  KEY `account_id` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_account_actions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_account_actions` WRITE;
/*!40000 ALTER TABLE `myaac_account_actions` DISABLE KEYS */;
INSERT INTO `myaac_account_actions` VALUES
(2,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772752109,'Account created.'),
(3,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772754425,'Account created.'),
(3,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772754426,'Created character <b>Damian</b>.'),
(4,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772802495,'Account created.'),
(4,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772802495,'Created character <b>Tibiatest</b>.'),
(5,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772842176,'Account created.'),
(5,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772842176,'Created character <b>Polska</b>.'),
(6,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772842338,'Account created.'),
(7,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772842376,'Account created.'),
(7,'0','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',1772842376,'Created character <b>Cwelcyk</b>.');
/*!40000 ALTER TABLE `myaac_account_actions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_admin_menu`
--

DROP TABLE IF EXISTS `myaac_admin_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_admin_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '',
  `page` varchar(255) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `enabled` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_admin_menu`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_admin_menu` WRITE;
/*!40000 ALTER TABLE `myaac_admin_menu` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_admin_menu` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_bugtracker`
--

DROP TABLE IF EXISTS `myaac_bugtracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_bugtracker` (
  `account` varchar(255) NOT NULL,
  `type` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `text` text NOT NULL,
  `id` int(11) NOT NULL DEFAULT 0,
  `subject` varchar(255) NOT NULL DEFAULT '',
  `reply` int(11) NOT NULL DEFAULT 0,
  `who` int(11) NOT NULL DEFAULT 0,
  `uid` int(11) NOT NULL AUTO_INCREMENT,
  `tag` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_bugtracker`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_bugtracker` WRITE;
/*!40000 ALTER TABLE `myaac_bugtracker` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_bugtracker` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_changelog`
--

DROP TABLE IF EXISTS `myaac_changelog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_changelog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `body` varchar(500) NOT NULL DEFAULT '',
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - added, 2 - removed, 3 - changed, 4 - fixed',
  `where` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - server, 2 - site',
  `date` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_changelog`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_changelog` WRITE;
/*!40000 ALTER TABLE `myaac_changelog` DISABLE KEYS */;
INSERT INTO `myaac_changelog` VALUES
(1,'MyAAC installed. (:',3,2,1772752082,0,0);
/*!40000 ALTER TABLE `myaac_changelog` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_charbazaar`
--

DROP TABLE IF EXISTS `myaac_charbazaar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_charbazaar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_old` int(11) NOT NULL,
  `account_new` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `date_end` datetime NOT NULL,
  `date_start` datetime NOT NULL,
  `bid_account` int(11) NOT NULL,
  `bid_price` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_charbazaar`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_charbazaar` WRITE;
/*!40000 ALTER TABLE `myaac_charbazaar` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_charbazaar` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_charbazaar_bid`
--

DROP TABLE IF EXISTS `myaac_charbazaar_bid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_charbazaar_bid` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `auction_id` int(11) NOT NULL,
  `bid` int(11) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_charbazaar_bid`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_charbazaar_bid` WRITE;
/*!40000 ALTER TABLE `myaac_charbazaar_bid` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_charbazaar_bid` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_config`
--

DROP TABLE IF EXISTS `myaac_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `value` varchar(1000) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_config`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_config` WRITE;
/*!40000 ALTER TABLE `myaac_config` DISABLE KEYS */;
INSERT INTO `myaac_config` VALUES
(1,'database_version','35'),
(2,'status_online',''),
(3,'status_players','0'),
(4,'status_playersMax','0'),
(5,'status_lastCheck','1773032460'),
(6,'status_uptime','55510'),
(7,'status_monsters','83606'),
(8,'status_uptimeReadable','month, day, 16h 25m'),
(9,'status_motd','Welcome to the OTServBR-Global!'),
(10,'status_mapAuthor','OpenTibiaBR'),
(11,'status_mapName','otservbr'),
(12,'status_mapWidth','35143'),
(13,'status_mapHeight','34812'),
(14,'status_server','Canary'),
(15,'status_serverVersion','3.0'),
(16,'status_clientVersion','15.0'),
(17,'views_counter','990');
/*!40000 ALTER TABLE `myaac_config` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_faq`
--

DROP TABLE IF EXISTS `myaac_faq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_faq` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL DEFAULT '',
  `answer` varchar(1020) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_faq`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_faq` WRITE;
/*!40000 ALTER TABLE `myaac_faq` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_faq` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_forum`
--

DROP TABLE IF EXISTS `myaac_forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_forum` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_post` int(11) NOT NULL DEFAULT 0,
  `last_post` int(11) NOT NULL DEFAULT 0,
  `section` int(3) NOT NULL DEFAULT 0,
  `replies` int(20) NOT NULL DEFAULT 0,
  `views` int(20) NOT NULL DEFAULT 0,
  `author_aid` int(20) NOT NULL DEFAULT 0,
  `author_guid` int(20) NOT NULL DEFAULT 0,
  `post_text` text NOT NULL,
  `post_topic` varchar(255) NOT NULL DEFAULT '',
  `post_smile` tinyint(1) NOT NULL DEFAULT 0,
  `post_html` tinyint(1) NOT NULL DEFAULT 0,
  `post_date` int(20) NOT NULL DEFAULT 0,
  `last_edit_aid` int(20) NOT NULL DEFAULT 0,
  `edit_date` int(20) NOT NULL DEFAULT 0,
  `post_ip` varchar(32) NOT NULL DEFAULT '0.0.0.0',
  `sticked` tinyint(1) NOT NULL DEFAULT 0,
  `closed` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `section` (`section`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_forum`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_forum` WRITE;
/*!40000 ALTER TABLE `myaac_forum` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_forum` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_forum_boards`
--

DROP TABLE IF EXISTS `myaac_forum_boards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_forum_boards` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `guild` int(11) NOT NULL DEFAULT 0,
  `access` int(11) NOT NULL DEFAULT 0,
  `closed` tinyint(1) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_forum_boards`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_forum_boards` WRITE;
/*!40000 ALTER TABLE `myaac_forum_boards` DISABLE KEYS */;
INSERT INTO `myaac_forum_boards` VALUES
(1,'News','News commenting',0,0,0,1,0),
(2,'Trade','Trade offers.',1,0,0,0,0),
(3,'Quests','Quest making.',2,0,0,0,0),
(4,'Pictures','Your pictures.',3,0,0,0,0),
(5,'Bug Report','Report bugs there.',4,0,0,0,0);
/*!40000 ALTER TABLE `myaac_forum_boards` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_gallery`
--

DROP TABLE IF EXISTS `myaac_gallery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_gallery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL,
  `thumb` varchar(255) NOT NULL,
  `author` varchar(50) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_gallery`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_gallery` WRITE;
/*!40000 ALTER TABLE `myaac_gallery` DISABLE KEYS */;
INSERT INTO `myaac_gallery` VALUES
(1,'Demon','images/gallery/demon.jpg','images/gallery/demon_thumb.gif','MyAAC',1,0);
/*!40000 ALTER TABLE `myaac_gallery` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_menu`
--

DROP TABLE IF EXISTS `myaac_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `template` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `blank` tinyint(1) NOT NULL DEFAULT 0,
  `color` varchar(6) NOT NULL DEFAULT '',
  `category` int(11) NOT NULL DEFAULT 1,
  `ordering` int(11) NOT NULL DEFAULT 0,
  `enabled` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_menu`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_menu` WRITE;
/*!40000 ALTER TABLE `myaac_menu` DISABLE KEYS */;
INSERT INTO `myaac_menu` VALUES
(1,'tibiacom','Latest News','news',0,'',1,0,1),
(2,'tibiacom','News Archive','news/archive',0,'',1,1,1),
(3,'tibiacom','Event Schedule','eventcalendar',0,'',1,2,1),
(4,'tibiacom','Account Management','account/manage',0,'',2,0,1),
(5,'tibiacom','Create Account','account/create',0,'',2,1,1),
(6,'tibiacom','Lost Account?','account/lost',0,'',2,2,1),
(7,'tibiacom','Server Rules','rules',0,'',2,3,1),
(8,'tibiacom','Downloads','downloadclient',0,'',2,4,1),
(9,'tibiacom','Report Bug','bugtracker',0,'',2,5,1),
(10,'tibiacom','Characters','characters',0,'',3,0,1),
(11,'tibiacom','Who Is Online?','online',0,'',3,1,1),
(12,'tibiacom','Highscores','highscores',0,'',3,2,1),
(13,'tibiacom','Last Kills','lastkills',0,'',3,3,1),
(14,'tibiacom','Houses','houses',0,'',3,4,1),
(15,'tibiacom','Guilds','guilds',0,'',3,5,1),
(16,'tibiacom','Polls','polls',0,'',3,6,1),
(17,'tibiacom','Bans','bans',0,'',3,7,1),
(18,'tibiacom','Support List','team',0,'',3,8,1),
(19,'tibiacom','Forum','forum',0,'',4,0,1),
(20,'tibiacom','Creatures','creatures',0,'',5,0,1),
(21,'tibiacom','Spells','spells',0,'',5,1,1),
(22,'tibiacom','Commands','commands',0,'',5,2,1),
(23,'tibiacom','Gallery','gallery',0,'',5,3,1),
(24,'tibiacom','Server Info','serverInfo',0,'',5,4,1),
(25,'tibiacom','Experience Table','experienceTable',0,'',5,5,1),
(26,'tibiacom','Current Auctions','currentcharactertrades',0,'',7,0,1),
(27,'tibiacom','Auction History','pastcharactertrades',0,'',7,1,1),
(28,'tibiacom','My Bids','ownbids',0,'',7,2,1),
(29,'tibiacom','My Auctions','owncharactertrades',0,'',7,3,1),
(30,'tibiacom','Create Auction','createcharacterauction',0,'',7,4,1),
(31,'tibiacom','Donate','donate',0,'',6,0,1),
(32,'tibiacom','Boxes','boxes',0,'',6,0,1),
(33,'tibiacom','Shop Offer','gifts',0,'',6,1,1),
(34,'tibiacom','Shop History','gifts/history',0,'',6,2,1);
/*!40000 ALTER TABLE `myaac_menu` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_monsters`
--

DROP TABLE IF EXISTS `myaac_monsters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_monsters` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `mana` int(11) NOT NULL DEFAULT 0,
  `exp` int(11) NOT NULL,
  `health` int(11) NOT NULL,
  `speed_lvl` int(11) NOT NULL DEFAULT 1,
  `use_haste` tinyint(1) NOT NULL,
  `voices` text NOT NULL,
  `immunities` varchar(255) NOT NULL,
  `elements` text NOT NULL,
  `summonable` tinyint(1) NOT NULL,
  `convinceable` tinyint(1) NOT NULL,
  `pushable` tinyint(1) NOT NULL DEFAULT 0,
  `canpushitems` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonenergy` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonpoison` tinyint(1) NOT NULL DEFAULT 0,
  `canwalkonfire` tinyint(1) NOT NULL DEFAULT 0,
  `runonhealth` tinyint(1) NOT NULL DEFAULT 0,
  `hostile` tinyint(1) NOT NULL DEFAULT 0,
  `attackable` tinyint(1) NOT NULL DEFAULT 0,
  `rewardboss` tinyint(1) NOT NULL DEFAULT 0,
  `defense` int(11) NOT NULL DEFAULT 0,
  `armor` int(11) NOT NULL DEFAULT 0,
  `canpushcreatures` tinyint(1) NOT NULL DEFAULT 0,
  `race` varchar(255) NOT NULL,
  `loot` text NOT NULL,
  `summons` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_monsters`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_monsters` WRITE;
/*!40000 ALTER TABLE `myaac_monsters` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_monsters` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_news`
--

DROP TABLE IF EXISTS `myaac_news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_news` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `body` text NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - news, 2 - ticker, 3 - article',
  `date` int(11) NOT NULL DEFAULT 0,
  `category` tinyint(1) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `last_modified_by` int(11) NOT NULL DEFAULT 0,
  `last_modified_date` int(11) NOT NULL DEFAULT 0,
  `comments` varchar(50) NOT NULL DEFAULT '',
  `article_text` varchar(300) NOT NULL DEFAULT '',
  `article_image` varchar(100) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_news`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_news` WRITE;
/*!40000 ALTER TABLE `myaac_news` DISABLE KEYS */;
INSERT INTO `myaac_news` VALUES
(1,'Hello!','MyAAC is just READY to use!',1,1772752109,2,8,0,0,'https://github.com/opentibiabr/myaac','','',0),
(2,'Hello tickets!','https://github.com/opentibiabr/myaac',2,1772752109,4,8,0,0,'','','',0);
/*!40000 ALTER TABLE `myaac_news` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_news_categories`
--

DROP TABLE IF EXISTS `myaac_news_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_news_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '',
  `description` varchar(50) NOT NULL DEFAULT '',
  `icon_id` int(2) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_news_categories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_news_categories` WRITE;
/*!40000 ALTER TABLE `myaac_news_categories` DISABLE KEYS */;
INSERT INTO `myaac_news_categories` VALUES
(1,'','',0,0),
(2,'','',1,0),
(3,'','',2,0),
(4,'','',3,0),
(5,'','',4,0);
/*!40000 ALTER TABLE `myaac_news_categories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_notepad`
--

DROP TABLE IF EXISTS `myaac_notepad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_notepad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `content` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_notepad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_notepad` WRITE;
/*!40000 ALTER TABLE `myaac_notepad` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_notepad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_pages`
--

DROP TABLE IF EXISTS `myaac_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_pages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `title` varchar(30) NOT NULL,
  `body` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `date` int(11) NOT NULL DEFAULT 0,
  `player_id` int(11) NOT NULL DEFAULT 0,
  `php` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0 - plain html, 1 - php',
  `enable_tinymce` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 - enabled, 0 - disabled',
  `access` tinyint(2) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_pages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_pages` WRITE;
/*!40000 ALTER TABLE `myaac_pages` DISABLE KEYS */;
INSERT INTO `myaac_pages` VALUES
(1,'downloads','Downloads','<p>&nbsp;</p>\n<p>&nbsp;</p>\n<div style=\"text-align: center;\">We\'re using official Tibia Client <strong>{{ config.client / 100 }}</strong><br />\n<p>Download Tibia Client <strong>{{ config.client / 100 }}</strong>&nbsp;for Windows <a href=\"https://drive.google.com/drive/folders/0B2-sMQkWYzhGSFhGVlY2WGk5czQ\" target=\"_blank\" rel=\"noopener\">HERE</a>.</p>\n<h2>IP Changer:</h2>\n<a href=\"https://static.otland.net/ipchanger.exe\" target=\"_blank\" rel=\"noopener\">HERE</a></div>',0,1,0,1,1,0),
(2,'commands','Commands','<table style=\"border-collapse: collapse; width: 87.8471%; height: 57px;\" border=\"1\">\n<tbody>\n<tr style=\"height: 18px;\">\n<td style=\"width: 33.3333%; background-color: #505050; height: 18px;\"><span style=\"color: #ffffff;\"><strong>Words</strong></span></td>\n<td style=\"width: 33.3333%; background-color: #505050; height: 18px;\"><span style=\"color: #ffffff;\"><strong>Description</strong></span></td>\n</tr>\n<tr style=\"height: 18px; background-color: #f1e0c6;\">\n<td style=\"width: 33.3333%; height: 18px;\"><em>!example</em></td>\n<td style=\"width: 33.3333%; height: 18px;\">This is just an example</td>\n</tr>\n<tr style=\"height: 18px; background-color: #d4c0a1;\">\n<td style=\"width: 33.3333%; height: 18px;\"><em>!buyhouse</em></td>\n<td style=\"width: 33.3333%; height: 18px;\">Buy house you are looking at</td>\n</tr>\n<tr style=\"height: 18px; background-color: #f1e0c6;\">\n<td style=\"width: 33.3333%; height: 18px;\"><em>!aol</em></td>\n<td style=\"width: 33.3333%; height: 18px;\">Buy AoL</td>\n</tr>\n</tbody>\n</table>',0,1,0,1,1,0),
(3,'rules_on_the_page','Rules','1. Names\na) Names which contain insulting (e.g. \"Bastard\"), racist (e.g. \"Nigger\"), extremely right-wing (e.g. \"Hitler\"), sexist (e.g. \"Bitch\") or offensive (e.g. \"Copkiller\") language.\nb) Names containing parts of sentences (e.g. \"Mike returns\"), nonsensical combinations of letters (e.g. \"Fgfshdsfg\") or invalid formattings (e.g. \"Thegreatknight\").\nc) Names that obviously do not describe a person (e.g. \"Christmastree\", \"Matrix\"), names of real life celebrities (e.g. \"Britney Spears\"), names that refer to real countries (e.g. \"Swedish Druid\"), names which were created to fake other players\' identities (e.g. \"Arieswer\" instead of \"Arieswar\") or official positions (e.g. \"System Admin\").\n\n2. Cheating\na) Exploiting obvious errors of the game (\"bugs\"), for instance to duplicate items. If you find an error you must report it to CipSoft immediately.\nb) Intentional abuse of weaknesses in the gameplay, for example arranging objects or players in a way that other players cannot move them.\nc) Using tools to automatically perform or repeat certain actions without any interaction by the player (\"macros\").\nd) Manipulating the client program or using additional software to play the game.\ne) Trying to steal other players\' account data (\"hacking\").\nf) Playing on more than one account at the same time (\"multi-clienting\").\ng) Offering account data to other players or accepting other players\' account data (\"account-trading/sharing\").\n\n3. Gamemasters\na) Threatening a gamemaster because of his or her actions or position as a gamemaster.\nb) Pretending to be a gamemaster or to have influence on the decisions of a gamemaster.\nc) Intentionally giving wrong or misleading information to a gamemaster concerning his or her investigations or making false reports about rule violations.\n\n4. Player Killing\na) Excessive killing of characters who are not marked with a \"skull\" on worlds which are not PvP-enforced. Please note that killing marked characters is not a reason for a banishment.\n\nA violation of the Tibia Rules may lead to temporary banishment of characters and accounts. In severe cases removal or modification of character skills, attributes and belongings, as well as the permanent removal of accounts without any compensation may be considered. The sanction is based on the seriousness of the rule violation and the previous record of the player. It is determined by the gamemaster imposing the banishment.\n\nThese rules may be changed at any time. All changes will be announced on the official website.',0,1,0,0,1,0);
/*!40000 ALTER TABLE `myaac_pages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_polls`
--

DROP TABLE IF EXISTS `myaac_polls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_polls` (
  `id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `end` int(11) NOT NULL,
  `start` int(11) NOT NULL,
  `answers` int(11) NOT NULL,
  `votes_all` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_polls`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_polls` WRITE;
/*!40000 ALTER TABLE `myaac_polls` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_polls` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_polls_answers`
--

DROP TABLE IF EXISTS `myaac_polls_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_polls_answers` (
  `poll_id` int(11) NOT NULL,
  `answer_id` int(11) NOT NULL,
  `answer` varchar(255) NOT NULL,
  `votes` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_polls_answers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_polls_answers` WRITE;
/*!40000 ALTER TABLE `myaac_polls_answers` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_polls_answers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_spells`
--

DROP TABLE IF EXISTS `myaac_spells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_spells` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `spell` varchar(255) NOT NULL DEFAULT '',
  `name` varchar(255) NOT NULL,
  `words` varchar(255) NOT NULL DEFAULT '',
  `category` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - attack, 2 - healing, 3 - summon, 4 - supply, 5 - support',
  `type` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 - instant, 2 - conjure, 3 - rune',
  `level` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `mana` int(11) NOT NULL DEFAULT 0,
  `soul` tinyint(3) NOT NULL DEFAULT 0,
  `conjure_id` int(11) NOT NULL DEFAULT 0,
  `conjure_count` tinyint(3) NOT NULL DEFAULT 0,
  `reagent` int(11) NOT NULL DEFAULT 0,
  `item_id` int(11) NOT NULL DEFAULT 0,
  `premium` tinyint(1) NOT NULL DEFAULT 0,
  `vocations` varchar(100) NOT NULL DEFAULT '',
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_spells`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_spells` WRITE;
/*!40000 ALTER TABLE `myaac_spells` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_spells` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_videos`
--

DROP TABLE IF EXISTS `myaac_videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_videos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL DEFAULT '',
  `youtube_id` varchar(20) NOT NULL,
  `author` varchar(50) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_videos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_videos` WRITE;
/*!40000 ALTER TABLE `myaac_videos` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_videos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_visitors`
--

DROP TABLE IF EXISTS `myaac_visitors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_visitors` (
  `ip` varchar(45) NOT NULL,
  `lastvisit` int(11) NOT NULL DEFAULT 0,
  `page` varchar(2048) NOT NULL,
  UNIQUE KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_visitors`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_visitors` WRITE;
/*!40000 ALTER TABLE `myaac_visitors` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_visitors` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `myaac_weapons`
--

DROP TABLE IF EXISTS `myaac_weapons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `myaac_weapons` (
  `id` int(11) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `vocations` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myaac_weapons`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `myaac_weapons` WRITE;
/*!40000 ALTER TABLE `myaac_weapons` DISABLE KEYS */;
/*!40000 ALTER TABLE `myaac_weapons` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_bosstiary`
--

DROP TABLE IF EXISTS `player_bosstiary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_bosstiary` (
  `player_id` int(11) NOT NULL,
  `bossIdSlotOne` int(11) NOT NULL DEFAULT 0,
  `bossIdSlotTwo` int(11) NOT NULL DEFAULT 0,
  `removeTimes` int(11) NOT NULL DEFAULT 1,
  `tracker` blob NOT NULL,
  KEY `player_bosstiary_players_fk` (`player_id`),
  CONSTRAINT `player_bosstiary_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_bosstiary`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_bosstiary` WRITE;
/*!40000 ALTER TABLE `player_bosstiary` DISABLE KEYS */;
INSERT INTO `player_bosstiary` VALUES
(8,0,0,1,''),
(7,0,0,1,''),
(9,0,0,1,''),
(5,0,0,1,''),
(3,0,0,1,''),
(2,0,0,1,'');
/*!40000 ALTER TABLE `player_bosstiary` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_charms`
--

DROP TABLE IF EXISTS `player_charms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_charms` (
  `player_id` int(11) NOT NULL,
  `charm_points` smallint(6) NOT NULL DEFAULT 0,
  `minor_charm_echoes` smallint(6) NOT NULL DEFAULT 0,
  `max_charm_points` smallint(6) NOT NULL DEFAULT 0,
  `max_minor_charm_echoes` smallint(6) NOT NULL DEFAULT 0,
  `charm_expansion` tinyint(1) NOT NULL DEFAULT 0,
  `UsedRunesBit` int(11) NOT NULL DEFAULT 0,
  `UnlockedRunesBit` int(11) NOT NULL DEFAULT 0,
  `charms` blob DEFAULT NULL,
  `tracker list` blob DEFAULT NULL,
  KEY `player_charms_players_fk` (`player_id`),
  CONSTRAINT `player_charms_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_charms`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_charms` WRITE;
/*!40000 ALTER TABLE `player_charms` DISABLE KEYS */;
INSERT INTO `player_charms` VALUES
(1,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(2,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(3,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(4,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(5,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(6,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(7,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(8,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',''),
(9,0,0,0,0,0,0,0,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0','');
/*!40000 ALTER TABLE `player_charms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_deaths`
--

DROP TABLE IF EXISTS `player_deaths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_deaths` (
  `player_id` int(11) NOT NULL,
  `time` bigint(20) unsigned NOT NULL DEFAULT 0,
  `level` int(11) NOT NULL DEFAULT 1,
  `killed_by` varchar(255) NOT NULL,
  `is_player` tinyint(1) NOT NULL DEFAULT 1,
  `mostdamage_by` varchar(100) NOT NULL,
  `mostdamage_is_player` tinyint(1) NOT NULL DEFAULT 0,
  `unjustified` tinyint(1) NOT NULL DEFAULT 0,
  `mostdamage_unjustified` tinyint(1) NOT NULL DEFAULT 0,
  `participants` text NOT NULL,
  KEY `player_id` (`player_id`),
  KEY `killed_by` (`killed_by`),
  KEY `mostdamage_by` (`mostdamage_by`),
  CONSTRAINT `player_deaths_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_deaths`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_deaths` WRITE;
/*!40000 ALTER TABLE `player_deaths` DISABLE KEYS */;
INSERT INTO `player_deaths` VALUES
(9,1772821970,408,'a hellhound',0,'a hellhound',0,0,0,'Name: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster'),
(9,1772821982,405,'a hellhound',0,'a hellhound',0,0,0,'Name: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster'),
(9,1772822601,401,'a hellhound',0,'a hellhound',0,0,0,'Name: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster'),
(9,1772822655,2396,'a hellhound',0,'a hellhound',0,0,0,'Name: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster'),
(9,1772822687,2371,'a hellhound',0,'a hellhound',0,0,0,'Name: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster\n\nName: a hellhound\nType: monster'),
(9,1772836876,2346,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772845478,2322,'a branchy crawler',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772845659,2298,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772846006,2274,'a branchy crawler',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772846063,2251,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772846240,2228,'a mould phantom',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772846521,2205,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772847084,2182,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772847459,2159,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772847819,2137,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster'),
(9,1772847992,2115,'a mould phantom',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772848951,2093,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772849064,2071,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772849686,2050,'a cloak of terror',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772849837,2029,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772849847,2008,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772849900,1987,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850082,1966,'a branchy crawler',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772850220,1946,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850349,1926,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850472,1906,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850647,1886,'a branchy crawler',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772850724,1867,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850743,1847,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850773,1828,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772850882,1809,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772852081,1790,'a branchy crawler',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772852127,1772,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster'),
(9,1772854223,1753,'a cloak of terror',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster'),
(9,1772854279,1735,'a cloak of terror',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster\n\nName: a mould phantom\nType: monster\n\nName: a cloak of terror\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a branchy crawler\nType: monster\n\nName: a mould phantom\nType: monster'),
(3,1772992864,8,'a branchy crawler',0,'a branchy crawler',0,0,0,'Name: a branchy crawler\nType: monster'),
(2,1772992948,8,'a cloak of terror',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster'),
(2,1772992972,7,'a cloak of terror',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster'),
(2,1772993907,7,'a cloak of terror',0,'a cloak of terror',0,0,0,'Name: a cloak of terror\nType: monster');
/*!40000 ALTER TABLE `player_deaths` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_depotitems`
--

DROP TABLE IF EXISTS `player_depotitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_depotitems` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL COMMENT 'any given range eg 0-100 will be reserved for depot lockers and all > 100 will be then normal items inside depots',
  `pid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_depotitems_unique` (`player_id`,`sid`),
  CONSTRAINT `player_depotitems_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_depotitems`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_depotitems` WRITE;
/*!40000 ALTER TABLE `player_depotitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_depotitems` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_hirelings`
--

DROP TABLE IF EXISTS `player_hirelings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_hirelings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `active` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `sex` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `posx` int(11) NOT NULL DEFAULT 0,
  `posy` int(11) NOT NULL DEFAULT 0,
  `posz` int(11) NOT NULL DEFAULT 0,
  `lookbody` int(11) NOT NULL DEFAULT 0,
  `lookfeet` int(11) NOT NULL DEFAULT 0,
  `lookhead` int(11) NOT NULL DEFAULT 0,
  `looklegs` int(11) NOT NULL DEFAULT 0,
  `looktype` int(11) NOT NULL DEFAULT 136,
  PRIMARY KEY (`id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_hirelings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_hirelings` WRITE;
/*!40000 ALTER TABLE `player_hirelings` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_hirelings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_inboxitems`
--

DROP TABLE IF EXISTS `player_inboxitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_inboxitems` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_inboxitems_unique` (`player_id`,`sid`),
  CONSTRAINT `player_inboxitems_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_inboxitems`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_inboxitems` WRITE;
/*!40000 ALTER TABLE `player_inboxitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_inboxitems` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_items`
--

DROP TABLE IF EXISTS `player_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_items` (
  `player_id` int(11) NOT NULL DEFAULT 0,
  `pid` int(11) NOT NULL DEFAULT 0,
  `sid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  PRIMARY KEY (`player_id`,`pid`,`sid`),
  KEY `player_id` (`player_id`),
  KEY `sid` (`sid`),
  CONSTRAINT `player_items_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_items`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_items` WRITE;
/*!40000 ALTER TABLE `player_items` DISABLE KEYS */;
INSERT INTO `player_items` VALUES
(1,11,101,23396,1,''),
(2,1,101,7992,1,''),
(2,2,102,3572,1,''),
(2,3,103,2854,1,'&\0\0\0Ä,\0\0\0Ä'),
(2,4,104,7991,1,''),
(2,5,105,3059,1,''),
(2,6,106,3074,1,''),
(2,7,107,3362,1,''),
(2,8,108,3552,1,''),
(2,11,109,23396,1,''),
(2,103,110,268,10,'\n'),
(2,103,111,5710,1,''),
(2,103,112,3003,1,''),
(3,1,101,7992,1,''),
(3,2,102,3572,1,''),
(3,3,103,2854,1,'&\0\0\0Ä,\0\0\0Ä'),
(3,4,104,7991,1,''),
(3,5,105,3059,1,''),
(3,6,106,3066,1,''),
(3,7,107,3362,1,''),
(3,8,108,3552,1,''),
(3,11,109,23396,1,''),
(3,103,110,268,10,'\n'),
(3,103,111,5710,1,''),
(3,103,112,3003,1,''),
(4,11,101,23396,1,''),
(5,1,101,3354,1,''),
(5,2,102,3572,1,''),
(5,3,103,2854,1,'$&\0\0\0Ä,\0\0\0Ä'),
(5,4,104,3359,1,''),
(5,6,105,43870,1,'(\n'),
(5,7,106,3372,1,''),
(5,8,107,3552,1,''),
(5,11,108,23396,1,''),
(5,103,109,3031,50,'2'),
(5,103,110,3731,4,''),
(5,103,111,3035,88,'X'),
(5,103,112,3043,5,''),
(5,103,113,5944,69,'E'),
(5,103,114,3032,85,'U'),
(5,103,115,7642,98,'b'),
(5,103,116,238,100,'d'),
(5,103,117,3039,14,''),
(5,103,118,6558,100,'d'),
(5,103,119,7368,100,'d'),
(5,103,120,9637,82,'R'),
(5,103,121,5925,43,'+'),
(5,103,122,7773,1,''),
(5,103,123,3425,1,''),
(5,103,124,266,10,'\n'),
(5,103,125,5710,1,''),
(5,103,126,3003,1,''),
(5,103,127,3327,1,''),
(5,103,128,7774,1,''),
(6,11,101,23396,1,''),
(7,3,101,2854,1,'$&\0\0\0Ä,\0\0\0Ä'),
(7,6,102,3074,1,'(\n'),
(7,8,103,3079,1,''),
(7,11,104,23396,1,''),
(7,101,105,3031,20,''),
(7,101,106,3043,100,'d'),
(7,101,107,3043,100,'d'),
(7,101,108,3043,100,'d'),
(7,101,109,3043,100,'d'),
(7,101,110,2854,1,'$'),
(7,101,111,3035,94,'^'),
(7,101,112,2854,1,'$'),
(7,101,113,3457,1,''),
(7,101,114,3003,1,''),
(7,110,115,3043,1,''),
(7,110,116,7992,1,''),
(7,110,117,7991,1,''),
(7,110,118,3559,1,''),
(7,110,119,3552,1,''),
(7,110,120,3074,1,''),
(7,110,121,3059,1,''),
(7,110,122,16277,1,''),
(7,110,123,2819,1,'}Brave adventurer,\n\nthe Adventurers\' Guild bids you welcome as a new hero of the land.\n\nTake this adventurer\'s stone and use it in any city temple to instantly travel to our guild hall. If you should ever lose your adventurer\'s stone, you can replace it by talking to a priest in the temple.\nI hope you will be visiting us soon.\n\nKind regards,\nRotem, Head of the Adventurers\' Guild\n'),
(7,112,124,3457,1,''),
(7,112,125,3003,1,''),
(8,1,101,3355,1,''),
(8,3,102,2854,1,'$&\0\0\0Ä,\0\0\0Ä'),
(8,4,103,3562,1,''),
(8,5,104,21400,1,''),
(8,6,105,21350,1,''),
(8,7,106,3559,1,''),
(8,8,107,3552,1,''),
(8,11,108,23396,1,''),
(8,102,109,3577,1,''),
(8,102,110,21351,2,''),
(8,102,111,21352,2,''),
(8,102,112,268,10,'\n'),
(8,102,113,7876,2,''),
(8,102,114,3457,1,''),
(8,102,115,3003,1,''),
(9,3,101,2853,1,'&\0\0\0Ä,\0\0\0Ä'),
(9,11,102,23396,1,'$'),
(10,11,101,23396,1,''),
(11,11,101,23396,1,''),
(12,11,101,23396,1,'');
/*!40000 ALTER TABLE `player_items` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_kills`
--

DROP TABLE IF EXISTS `player_kills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_kills` (
  `player_id` int(11) NOT NULL,
  `time` bigint(20) unsigned NOT NULL DEFAULT 0,
  `target` int(11) NOT NULL,
  `unavenged` tinyint(1) NOT NULL DEFAULT 0,
  KEY `player_kills_players_fk` (`player_id`),
  CONSTRAINT `player_kills_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_kills`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_kills` WRITE;
/*!40000 ALTER TABLE `player_kills` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_kills` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_namelocks`
--

DROP TABLE IF EXISTS `player_namelocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_namelocks` (
  `player_id` int(11) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `namelocked_at` bigint(20) NOT NULL,
  `namelocked_by` int(11) NOT NULL,
  UNIQUE KEY `player_namelocks_unique` (`player_id`),
  KEY `namelocked_by` (`namelocked_by`),
  CONSTRAINT `player_namelocks_players2_fk` FOREIGN KEY (`namelocked_by`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `player_namelocks_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_namelocks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_namelocks` WRITE;
/*!40000 ALTER TABLE `player_namelocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_namelocks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_prey`
--

DROP TABLE IF EXISTS `player_prey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_prey` (
  `player_id` int(11) NOT NULL,
  `slot` tinyint(1) NOT NULL,
  `state` tinyint(1) NOT NULL,
  `raceid` varchar(250) NOT NULL,
  `option` tinyint(1) NOT NULL,
  `bonus_type` tinyint(1) NOT NULL,
  `bonus_rarity` tinyint(1) NOT NULL,
  `bonus_percentage` varchar(250) NOT NULL,
  `bonus_time` varchar(250) NOT NULL,
  `free_reroll` bigint(20) NOT NULL,
  `monster_list` blob DEFAULT NULL,
  PRIMARY KEY (`player_id`,`slot`),
  CONSTRAINT `player_prey_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_prey`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_prey` WRITE;
/*!40000 ALTER TABLE `player_prey` DISABLE KEYS */;
INSERT INTO `player_prey` VALUES
(2,0,3,'0',0,1,5,'25','0',1773064936866,'(*t”zˇ'),
(2,1,3,'0',0,3,2,'16','0',1773064936866,')\0‘\Z\0«Â	¿êg\0y'),
(2,2,0,'0',0,3,9,'37','0',1773064936866,''),
(3,0,3,'0',0,0,9,'37','0',1773057995799,'”oñ|\0&\0û“'),
(3,1,3,'0',0,1,5,'25','0',1773057995799,'¸*\0Û\02\0˜\0nÙ\0i\0È'),
(3,2,0,'0',0,1,5,'25','0',1773057995799,''),
(5,0,3,'0',0,3,6,'28','0',1772825275872,'t\0\"\0\0æ6\0e'),
(5,1,3,'0',0,2,6,'28','0',1772825275872,''),
(5,2,0,'0',0,3,2,'16','0',1772825275872,''),
(7,0,3,'0',0,0,6,'28','0',1772825290426,'H(\0:\0n⁄\0„	o'),
(7,1,3,'0',0,1,3,'19','0',1772825290426,'c\0Å¨\0ç,\0+\0'),
(7,2,3,'0',0,4,1,'5','0',1772825290426,'=\0R\0˚\0’\n\0‹'),
(8,0,3,'0',0,3,9,'37','0',1772824565388,'MãëC\0P\0\0Œõ	‘'),
(8,1,3,'0',0,0,5,'25','0',1772824565388,'=çÙ\0s/\0!	sNµ'),
(8,2,0,'0',0,1,8,'34','0',1772824565388,''),
(9,0,3,'0',0,1,5,'25','0',1772826456517,'Ê)\0sL\0Ì\0<\0I	'),
(9,1,0,'0',0,1,6,'28','0',1772826456517,''),
(9,2,0,'0',0,2,8,'34','0',1772826456517,'');
/*!40000 ALTER TABLE `player_prey` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_rewards`
--

DROP TABLE IF EXISTS `player_rewards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_rewards` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT 0,
  `itemtype` int(11) NOT NULL DEFAULT 0,
  `count` int(11) NOT NULL DEFAULT 0,
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_rewards_unique` (`player_id`,`sid`),
  CONSTRAINT `player_rewards_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_rewards`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_rewards` WRITE;
/*!40000 ALTER TABLE `player_rewards` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_rewards` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_spells`
--

DROP TABLE IF EXISTS `player_spells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_spells` (
  `player_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`player_id`,`name`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_spells_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_spells`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_spells` WRITE;
/*!40000 ALTER TABLE `player_spells` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_spells` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_stash`
--

DROP TABLE IF EXISTS `player_stash`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_stash` (
  `player_id` int(16) NOT NULL,
  `item_id` int(16) NOT NULL,
  `item_count` int(32) NOT NULL,
  PRIMARY KEY (`player_id`,`item_id`),
  CONSTRAINT `player_stash_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_stash`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_stash` WRITE;
/*!40000 ALTER TABLE `player_stash` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_stash` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_storage`
--

DROP TABLE IF EXISTS `player_storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_storage` (
  `player_id` int(11) NOT NULL DEFAULT 0,
  `key` int(10) unsigned NOT NULL DEFAULT 0,
  `value` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`player_id`,`key`),
  CONSTRAINT `player_storage_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_storage`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_storage` WRITE;
/*!40000 ALTER TABLE `player_storage` DISABLE KEYS */;
INSERT INTO `player_storage` VALUES
(2,13413,1772863763),
(2,13414,3),
(2,14903,1),
(3,13413,1772863763),
(3,13414,3),
(3,14903,1),
(3,61305021,3),
(3,61305032,1),
(3,61305056,3),
(5,13413,1772863763),
(5,13414,3),
(5,14903,0),
(5,61305003,2),
(5,61305004,1),
(5,61305016,4),
(5,61305021,8),
(5,61305031,2),
(5,61305032,8),
(5,61305035,28),
(5,61305050,2),
(5,61305056,3),
(5,61305290,1),
(5,61305294,1148),
(5,61305465,9),
(5,61306864,1),
(5,61306880,6),
(5,61306902,1),
(5,61306928,190),
(5,61306929,1),
(5,61306931,126),
(5,61306941,1),
(5,61306945,120),
(5,61310000,53),
(7,10134,1),
(7,10135,1),
(7,10136,2),
(7,10137,1),
(7,12330,1),
(7,12332,13),
(7,12333,3),
(7,12450,6),
(7,13413,1772773500),
(7,13414,3),
(7,14903,0),
(7,30057,1),
(7,40430,2),
(7,40431,2),
(7,40432,2),
(7,40434,1),
(7,40435,2),
(7,40436,2),
(7,40437,2),
(7,40438,3),
(7,40439,1),
(7,40440,1),
(7,40441,1),
(7,40442,3),
(7,40443,3),
(7,40444,3),
(7,40445,1),
(7,40446,1),
(7,40612,1),
(7,40613,18),
(7,40629,61),
(7,40638,2),
(7,40788,1),
(7,40789,1),
(7,40790,1),
(7,40791,1),
(7,40822,1),
(7,40823,2),
(7,40824,2),
(7,40825,12),
(7,40827,3),
(7,40828,3),
(7,40829,2),
(7,40830,1),
(7,40831,3),
(7,40832,5),
(7,40833,1),
(7,40834,1),
(7,40835,2),
(7,40836,1),
(7,40837,4),
(7,41153,1),
(7,41174,8),
(7,41175,3),
(7,41176,3),
(7,41177,3),
(7,41276,40),
(7,41277,3),
(7,41278,5),
(7,41279,3),
(7,41280,2),
(7,41281,6),
(7,41282,8),
(7,41283,3),
(7,41284,4),
(7,41285,2),
(7,41286,2),
(7,41287,2),
(7,41288,6),
(7,41300,1),
(7,41306,1),
(7,41311,3),
(7,41472,1),
(7,41476,1),
(7,41480,2),
(7,41481,5),
(7,41482,3),
(7,41483,3),
(7,41484,3),
(7,41485,2),
(7,41486,1),
(7,41492,2),
(7,41685,2),
(7,41690,5),
(7,41691,25),
(7,41692,7),
(7,41693,3),
(7,41694,6),
(7,41695,3),
(7,41696,3),
(7,41697,3),
(7,41698,1),
(7,41700,1),
(7,41701,1),
(7,41703,1),
(7,41704,1),
(7,41705,1),
(7,41710,1),
(7,41711,2),
(7,41712,3),
(7,41713,3),
(7,41714,8),
(7,41715,2),
(7,41716,4),
(7,41717,2),
(7,41718,1),
(7,41912,1),
(7,41950,1),
(7,41951,51),
(7,41952,6),
(7,41953,8),
(7,41954,6),
(7,41955,6),
(7,41956,8),
(7,41957,5),
(7,41958,5),
(7,41959,4),
(7,41960,2),
(7,41961,1),
(7,41962,1),
(7,41963,1),
(7,41964,1),
(7,41965,1),
(7,41966,1),
(7,41967,1),
(7,41968,1),
(7,41969,1),
(7,41970,1),
(7,41971,1),
(7,41972,1),
(7,41973,1),
(7,41974,1),
(7,41975,1),
(7,41976,1),
(7,41977,1),
(7,41978,1),
(7,41979,1),
(7,41980,1),
(7,41983,1),
(7,41984,1),
(7,41985,1),
(7,41986,1),
(7,41987,1),
(7,41988,1),
(7,41989,1),
(7,41994,5),
(7,41995,1),
(7,41996,1),
(7,41997,1),
(7,41998,1),
(7,41999,1),
(7,42000,1),
(7,42001,1),
(7,42002,1),
(7,42003,1),
(7,42004,1),
(7,42006,1),
(7,42166,0),
(7,42601,21),
(7,42602,2),
(7,42603,3),
(7,42604,5),
(7,42605,3),
(7,42606,6),
(7,42607,3),
(7,42608,1),
(7,42609,1),
(7,42610,1),
(7,42611,1),
(7,42701,29),
(7,42703,3),
(7,42704,4),
(7,42705,1),
(7,42706,1),
(7,42707,1),
(7,42708,3),
(7,42709,2),
(7,42710,2),
(7,42711,1),
(7,42712,1),
(7,42713,1),
(7,42714,1),
(7,42715,1),
(7,42716,1),
(7,42717,5),
(7,42718,2),
(7,42720,2),
(7,42721,3),
(7,42724,2),
(7,42725,1),
(7,42729,12),
(7,42731,1),
(7,43000,29),
(7,43001,3),
(7,43002,3),
(7,43003,3),
(7,43004,3),
(7,43005,3),
(7,43006,4),
(7,43007,6),
(7,43008,2),
(7,43009,2),
(7,43010,1),
(7,43026,1),
(7,43027,1),
(7,43028,1),
(7,43029,2),
(7,43030,1),
(7,43031,1),
(7,43032,1),
(7,43033,1),
(7,43851,23),
(7,43853,5),
(7,43854,2),
(7,43863,1440),
(7,43890,2),
(7,43891,2),
(7,43892,2),
(7,44579,1),
(7,44581,3000),
(7,44751,1),
(7,44752,1),
(7,44753,1),
(7,45150,1),
(7,45151,1),
(7,45180,2),
(7,45183,3),
(7,45213,1),
(7,45214,1),
(7,45215,1),
(7,45216,1),
(7,45217,1),
(7,45224,1),
(7,45472,1),
(7,45473,1),
(7,45474,1),
(7,45475,1),
(7,45476,1),
(7,45477,1),
(7,45488,1),
(7,45489,1),
(7,45490,1),
(7,45491,1),
(7,45492,1),
(7,45493,1),
(7,45494,1),
(7,45495,1),
(7,45497,1),
(7,45500,1),
(7,45651,7),
(7,45652,1),
(7,45653,1),
(7,45654,1),
(7,45655,1),
(7,45656,1),
(7,45657,1),
(7,45658,1),
(7,45659,1),
(7,45660,1),
(7,45661,1),
(7,45662,1),
(7,45666,1),
(7,45667,4),
(7,45668,3),
(7,45669,3),
(7,45671,1),
(7,45672,1),
(7,45674,1),
(7,45675,1),
(7,45676,1),
(7,45677,1),
(7,45679,1),
(7,45680,1),
(7,45681,1),
(7,45682,7),
(7,45683,1),
(7,45684,1),
(7,45685,1),
(7,45686,1),
(7,45687,1),
(7,45688,1),
(7,45690,1),
(7,45691,1),
(7,45692,1),
(7,45693,1),
(7,45694,1),
(7,45695,1),
(7,45698,1),
(7,45751,1),
(7,45752,16),
(7,45764,1),
(7,45851,1),
(7,45852,10),
(7,45853,2),
(7,45854,2),
(7,45860,10),
(7,45861,2),
(7,45862,2),
(7,45875,10),
(7,45876,3),
(7,45877,2),
(7,45878,2),
(7,45899,10),
(7,45901,10),
(7,45903,30),
(7,46061,8),
(7,46062,1),
(7,46074,1),
(7,46075,1),
(7,46076,1),
(7,46077,1),
(7,46078,1),
(7,46851,14),
(7,46890,1),
(7,46897,1),
(7,46906,1),
(7,46907,1),
(7,46908,1),
(7,46909,1),
(7,46926,1),
(7,47402,1),
(7,47403,1),
(7,47512,1),
(7,47514,1),
(7,47601,1),
(7,47902,1),
(7,47903,1),
(7,47904,1),
(7,47905,1),
(7,50011,5),
(7,50403,1),
(7,50404,1),
(7,50405,1),
(7,50406,1),
(7,50960,1),
(7,51680,1),
(7,52148,1),
(7,100157,1),
(7,10001001,16449536),
(7,10001002,16515072),
(7,10002011,0),
(7,61305032,2),
(7,61305094,2),
(7,61305294,21),
(7,61310000,3),
(8,13413,1),
(8,13414,3),
(8,14903,0),
(8,44752,1),
(8,44753,1),
(8,52256,1),
(8,52257,1),
(8,52258,1),
(8,52259,1),
(8,52260,1),
(8,52276,0),
(8,52277,1),
(9,13413,1772773500),
(9,13414,3),
(9,14903,0),
(9,44751,1),
(9,44752,1),
(9,44753,1),
(9,52273,1),
(9,52276,0),
(9,52279,1),
(9,10003001,65142784),
(9,61305294,1);
/*!40000 ALTER TABLE `player_storage` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_taskhunt`
--

DROP TABLE IF EXISTS `player_taskhunt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_taskhunt` (
  `player_id` int(11) NOT NULL,
  `slot` tinyint(1) NOT NULL,
  `state` tinyint(1) NOT NULL,
  `raceid` varchar(250) NOT NULL,
  `upgrade` tinyint(1) NOT NULL,
  `rarity` tinyint(1) NOT NULL,
  `kills` varchar(250) NOT NULL,
  `disabled_time` bigint(20) NOT NULL,
  `free_reroll` bigint(20) NOT NULL,
  `monster_list` blob DEFAULT NULL,
  PRIMARY KEY (`player_id`,`slot`),
  CONSTRAINT `player_taskhunt_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_taskhunt`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_taskhunt` WRITE;
/*!40000 ALTER TABLE `player_taskhunt` DISABLE KEYS */;
INSERT INTO `player_taskhunt` VALUES
(2,0,2,'0',0,1,'0',0,1773064936866,'Ï\0Å£U¢!\0	Ã'),
(2,1,2,'0',0,1,'0',0,1773064936866,';\0ﬂ,\0\"2\0\0+\0…'),
(2,2,0,'0',0,1,'0',0,1773064936866,''),
(3,0,2,'0',0,1,'0',0,1773057995799,'ˆv\0¯IÇX\0'),
(3,1,2,'0',0,1,'0',0,1773057995799,' åx\0˚⁄\0G\0z\0\0'),
(3,2,0,'0',0,1,'0',0,1773057995799,''),
(5,0,2,'0',0,1,'0',0,1772825275872,'á2-\0,\0ey^\0/\0'),
(5,1,2,'0',0,1,'0',0,1772825275872,''),
(5,2,0,'0',0,1,'0',0,1772825275872,''),
(7,0,2,'0',0,1,'0',0,1772825290426,'Ül\0˝n}\0\0ÆÊ'),
(7,1,2,'0',0,1,'0',0,1772825290426,'¨\0fÙ\0Ö	\0¸\0'),
(7,2,0,'0',0,1,'0',0,1772825290426,''),
(8,0,2,'0',0,1,'0',0,1772824565388,'\0…E\0\Z\0“˜\0⁄\0'),
(8,1,2,'0',0,1,'0',0,1772824565388,'Ê\'	pZ	ﬂ\0F\0'),
(8,2,0,'0',0,1,'0',0,1772824565388,''),
(9,0,2,'0',0,1,'0',0,1772826456517,'sÇ:\0vˇ\0‰\0µ\0'),
(9,1,0,'0',0,1,'0',0,1772826456517,''),
(9,2,0,'0',0,1,'0',0,1772826456517,'');
/*!40000 ALTER TABLE `player_taskhunt` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `player_wheeldata`
--

DROP TABLE IF EXISTS `player_wheeldata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_wheeldata` (
  `player_id` int(11) NOT NULL,
  `slot` blob NOT NULL,
  PRIMARY KEY (`player_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_wheeldata_players_fk` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_wheeldata`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `player_wheeldata` WRITE;
/*!40000 ALTER TABLE `player_wheeldata` DISABLE KEYS */;
INSERT INTO `player_wheeldata` VALUES
(2,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0'),
(3,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0'),
(5,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0'),
(7,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0'),
(8,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0'),
(9,'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0	\0\0\n\0\0\0\0\0\0\r\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\Z\0\0\0\0\0\0\0\0\0\0\0\0 \0\0!\0\0\"\0\0#\0\0$\0\0');
/*!40000 ALTER TABLE `player_wheeldata` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `group_id` int(11) NOT NULL DEFAULT 1,
  `account_id` int(11) unsigned NOT NULL DEFAULT 0,
  `level` int(11) NOT NULL DEFAULT 1,
  `vocation` int(11) NOT NULL DEFAULT 0,
  `health` int(11) NOT NULL DEFAULT 150,
  `healthmax` int(11) NOT NULL DEFAULT 150,
  `experience` bigint(20) NOT NULL DEFAULT 0,
  `lookbody` int(11) NOT NULL DEFAULT 0,
  `lookfeet` int(11) NOT NULL DEFAULT 0,
  `lookhead` int(11) NOT NULL DEFAULT 0,
  `looklegs` int(11) NOT NULL DEFAULT 0,
  `looktype` int(11) NOT NULL DEFAULT 136,
  `lookaddons` int(11) NOT NULL DEFAULT 0,
  `maglevel` int(11) NOT NULL DEFAULT 0,
  `mana` int(11) NOT NULL DEFAULT 0,
  `manamax` int(11) NOT NULL DEFAULT 0,
  `manaspent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `soul` int(10) unsigned NOT NULL DEFAULT 0,
  `town_id` int(11) NOT NULL DEFAULT 1,
  `posx` int(11) NOT NULL DEFAULT 0,
  `posy` int(11) NOT NULL DEFAULT 0,
  `posz` int(11) NOT NULL DEFAULT 0,
  `conditions` mediumblob NOT NULL,
  `cap` int(11) NOT NULL DEFAULT 0,
  `sex` int(11) NOT NULL DEFAULT 0,
  `pronoun` int(11) NOT NULL DEFAULT 0,
  `lastlogin` bigint(20) unsigned NOT NULL DEFAULT 0,
  `lastip` int(10) unsigned NOT NULL DEFAULT 0,
  `save` tinyint(1) NOT NULL DEFAULT 1,
  `skull` tinyint(1) NOT NULL DEFAULT 0,
  `skulltime` bigint(20) NOT NULL DEFAULT 0,
  `lastlogout` bigint(20) unsigned NOT NULL DEFAULT 0,
  `blessings` tinyint(2) NOT NULL DEFAULT 0,
  `blessings1` tinyint(4) NOT NULL DEFAULT 0,
  `blessings2` tinyint(4) NOT NULL DEFAULT 0,
  `blessings3` tinyint(4) NOT NULL DEFAULT 0,
  `blessings4` tinyint(4) NOT NULL DEFAULT 0,
  `blessings5` tinyint(4) NOT NULL DEFAULT 0,
  `blessings6` tinyint(4) NOT NULL DEFAULT 0,
  `blessings7` tinyint(4) NOT NULL DEFAULT 0,
  `blessings8` tinyint(4) NOT NULL DEFAULT 0,
  `onlinetime` int(11) NOT NULL DEFAULT 0,
  `deletion` bigint(15) NOT NULL DEFAULT 0,
  `balance` bigint(20) unsigned NOT NULL DEFAULT 0,
  `offlinetraining_time` smallint(5) unsigned NOT NULL DEFAULT 43200,
  `offlinetraining_skill` tinyint(2) NOT NULL DEFAULT -1,
  `stamina` smallint(5) unsigned NOT NULL DEFAULT 2520,
  `skill_fist` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_fist_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_club` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_club_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_sword` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_sword_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_axe` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_axe_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_dist` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_dist_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_shielding` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_shielding_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_fishing` int(10) unsigned NOT NULL DEFAULT 10,
  `skill_fishing_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_critical_hit_chance` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_critical_hit_chance_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_critical_hit_damage` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_critical_hit_damage_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_life_leech_chance` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_life_leech_chance_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_life_leech_amount` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_life_leech_amount_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_mana_leech_chance` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_mana_leech_chance_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_mana_leech_amount` int(10) unsigned NOT NULL DEFAULT 0,
  `skill_mana_leech_amount_tries` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_criticalhit_chance` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_criticalhit_damage` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_lifeleech_chance` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_lifeleech_amount` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_manaleech_chance` bigint(20) unsigned NOT NULL DEFAULT 0,
  `skill_manaleech_amount` bigint(20) unsigned NOT NULL DEFAULT 0,
  `manashield` int(10) unsigned NOT NULL DEFAULT 0,
  `max_manashield` int(10) unsigned NOT NULL DEFAULT 0,
  `xpboost_stamina` smallint(5) unsigned DEFAULT NULL,
  `xpboost_value` tinyint(4) unsigned DEFAULT NULL,
  `marriage_status` bigint(20) unsigned NOT NULL DEFAULT 0,
  `marriage_spouse` int(11) NOT NULL DEFAULT -1,
  `bonus_rerolls` bigint(21) NOT NULL DEFAULT 0,
  `prey_wildcard` bigint(21) NOT NULL DEFAULT 0,
  `task_points` bigint(21) NOT NULL DEFAULT 0,
  `quickloot_fallback` tinyint(1) DEFAULT 0,
  `lookmountbody` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `lookmountfeet` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `lookmounthead` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `lookmountlegs` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `lookfamiliarstype` int(11) unsigned NOT NULL DEFAULT 0,
  `isreward` tinyint(1) NOT NULL DEFAULT 1,
  `istutorial` tinyint(1) NOT NULL DEFAULT 0,
  `ismain` tinyint(1) NOT NULL DEFAULT 0,
  `forge_dusts` bigint(21) NOT NULL DEFAULT 0,
  `forge_dust_level` bigint(21) NOT NULL DEFAULT 100,
  `randomize_mount` tinyint(1) NOT NULL DEFAULT 0,
  `boss_points` int(11) NOT NULL DEFAULT 0,
  `animus_mastery` mediumblob DEFAULT NULL,
  `created` int(11) NOT NULL DEFAULT 0,
  `hidden` tinyint(1) NOT NULL DEFAULT 0,
  `comment` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `players_unique` (`name`),
  KEY `account_id` (`account_id`),
  KEY `vocation` (`vocation`),
  CONSTRAINT `players_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES
(1,'Rook Sample',1,1,2,0,155,155,133333500100,113,115,95,39,129,0,2,60,60,5936,0,1,32069,31901,6,'',410,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,12,155,12,155,12,155,12,93,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(2,'Sorcerer Sample',1,1,7,1,180,180,3990,113,115,95,39,129,0,0,60,60,0,0,8,32369,32231,7,'',460,1,0,1772992936,16777343,1,0,0,1772995471,0,1,1,1,1,1,1,1,1,5628,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(3,'Druid Sample',1,1,7,2,180,180,4084,113,115,95,39,134,0,0,60,60,37,2,8,32369,32241,7,'',460,1,0,1772992853,16777343,1,0,0,1772992929,0,1,1,1,1,1,1,1,1,4134,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,17,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(4,'Paladin Sample',1,1,8,3,185,185,134537104200,113,115,95,39,129,0,0,90,90,0,0,8,32369,32241,7,'',470,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(5,'GOD Damian',6,1,2008,4,30185,30185,134537104200,79,0,91,86,129,0,0,10090,10090,0,0,8,32368,32231,7,'#ˇˇˇˇ0%áF\0\0\0\0\0\0\0\0#\0˛',50470,1,0,1772988229,16777343,1,0,0,1772992850,0,1,1,1,1,1,1,1,1,205565,0,0,43200,-1,2520,10,0,10,0,202,0,202,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,991,1,0,0,0,100,0,0,'',0,0,''),
(6,'Monk Sample',1,1,8,9,185,185,134537104200,113,115,95,39,129,0,0,90,90,0,0,8,32369,32241,7,'',470,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(7,'GOD',6,1,402,0,2155,2155,1066700100,113,115,95,39,136,0,0,2060,2060,0,20,23,32368,32209,7,'',4410,1,0,1772831176,16777343,1,0,0,1772831178,0,1,1,1,1,1,1,1,1,62170,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',0,0,''),
(8,'GOD Krystian',6,2,1,2,100,100,133133600000,123,118,95,9,138,0,0,100,100,0,0,2,32065,31871,6,'',0,0,0,1772753985,16777343,1,0,0,1772754013,0,1,1,1,1,1,1,1,1,568,0,0,43200,-1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,100,0,0,'',1772752109,0,''),
(9,'Damian',1,3,1717,1,8730,8730,84161481587,113,115,95,39,129,0,189,51360,51360,15487482926,31,8,32369,32241,7,'',17560,1,0,1772850874,16777343,1,0,0,1772863466,0,1,0,0,0,0,0,0,0,345687,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,0,0,0,0,994,1,0,1,0,100,0,0,'',1772754425,0,''),
(10,'Tibiatest',1,4,8,3,185,185,134537104200,113,115,95,39,136,0,0,90,90,0,0,1,0,0,0,'',470,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,NULL,0,-1,0,0,0,0,0,0,0,0,0,1,0,1,0,100,0,0,NULL,1772802495,0,''),
(11,'Polska',1,5,8,3,185,185,134537104200,113,115,95,39,129,0,0,90,90,0,0,1,0,0,0,'',470,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,NULL,0,-1,0,0,0,0,0,0,0,0,0,1,0,1,0,100,0,0,NULL,1772842176,0,''),
(12,'Cwelcyk',1,7,8,3,185,185,134537104200,113,115,95,39,129,0,0,90,90,0,0,1,0,0,0,'',470,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,43200,-1,2520,10,0,10,0,10,0,10,0,10,0,10,0,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,NULL,0,-1,0,0,0,0,0,0,0,0,0,1,0,1,0,100,0,0,NULL,1772842376,0,'');
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `ondelete_players` BEFORE DELETE ON `players` FOR EACH ROW BEGIN
    UPDATE `houses` SET `owner` = 0 WHERE `owner` = OLD.`id`;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `players_online`
--

DROP TABLE IF EXISTS `players_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `players_online` (
  `player_id` int(11) NOT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players_online`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `players_online` WRITE;
/*!40000 ALTER TABLE `players_online` DISABLE KEYS */;
/*!40000 ALTER TABLE `players_online` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `server_config`
--

DROP TABLE IF EXISTS `server_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `server_config` (
  `config` varchar(50) NOT NULL,
  `value` varchar(256) NOT NULL DEFAULT '',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`config`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_config`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `server_config` WRITE;
/*!40000 ALTER TABLE `server_config` DISABLE KEYS */;
INSERT INTO `server_config` VALUES
('db_version','55','2026-03-05 23:08:02'),
('motd_hash','93c2979f72c3faf9bb33393d607472e5c00bab42','2026-03-06 00:47:31'),
('motd_num','3','2026-03-06 00:47:31'),
('players_record','2','2026-03-05 23:47:36');
/*!40000 ALTER TABLE `server_config` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `store_history`
--

DROP TABLE IF EXISTS `store_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `store_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) unsigned NOT NULL,
  `mode` smallint(2) NOT NULL DEFAULT 0,
  `description` varchar(3500) NOT NULL,
  `coin_type` tinyint(1) NOT NULL DEFAULT 0,
  `coin_amount` int(12) NOT NULL,
  `time` bigint(20) unsigned NOT NULL,
  `timestamp` int(11) NOT NULL DEFAULT 0,
  `coins` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `account_id` (`account_id`),
  CONSTRAINT `store_history_account_fk` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_history`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `store_history` WRITE;
/*!40000 ALTER TABLE `store_history` DISABLE KEYS */;
INSERT INTO `store_history` VALUES
(1,1,0,'Permanent Prey Slot',1,-900,1772753367,0,0),
(2,1,0,'30 Days of Premium Time',1,-250,1772753711,0,0),
(3,3,0,'Death Redemption',1,-260,1772760828,0,0);
/*!40000 ALTER TABLE `store_history` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tile_store`
--

DROP TABLE IF EXISTS `tile_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tile_store` (
  `house_id` int(11) NOT NULL,
  `data` longblob NOT NULL,
  KEY `house_id` (`house_id`),
  CONSTRAINT `tile_store_account_fk` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tile_store`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tile_store` WRITE;
/*!40000 ALTER TABLE `tile_store` DISABLE KEYS */;
INSERT INTO `tile_store` VALUES
(2649,'ç°{\0\0\01\0'),
(2651,'å≥{\0\0\07\0'),
(2654,'∂»{\0\0\07\0'),
(2697,'`~(|\0\0\0]\0'),
(2697,'`~+|\0\0\0+\0'),
(2700,'t~6|\0\0\0+\0'),
(2700,'r~4|\0\0\0[\0'),
(2700,'r~3|\0\0\0,\0'),
(2700,'v~2|\0\0\0n\0'),
(2701,'x~6|\0\0\0+\0'),
(2701,'w~3|\0\0\0]\0'),
(2701,'x~3|\0\0\0p\0'),
(2702,'y~4|\0\0\0[\0'),
(2702,'y~2|\0\0\0n\0'),
(2706,'{~@|\0\0\0É$\0'),
(2706,'|~@|\0\0\0è$\0'),
(2706,'y~>|\0\0\0[\0'),
(2706,'z~;|\0\0\0&\n\0'),
(2707,'~@|\0\0\0è$\0'),
(2732,'d~2|\0\0\0\\\0'),
(2732,'d~3|\0\0\0ç$\0'),
(2732,'c~5|\0\0\0É$\0'),
(2733,'k~9|\0\0\0É$\0'),
(2733,'m~8|\0\0\0[\0'),
(2733,'m~7|\0\0\0ç$\0'),
(2733,'k~6|\0\0\0$	\0'),
(2733,'m~4|\0\0\0Ñ$\0'),
(2733,'j~3|\0\0\0&\n\0'),
(2733,'k~3|\0\0\0&\n\0'),
(2733,'l~3|\0\0\0è$\0'),
(2733,'i~3|\0\0\0]\0'),
(2733,'k~1|\0\0\0]\0'),
(2733,'h~5|\0\0\0Ñ$\0'),
(2733,'h~6|\0\0\0[\0'),
(2733,'h~7|\0\0\0Ñ$\0'),
(2734,'t~6|\0\0\0-\0'),
(2734,'r~4|\0\0\0\\\0'),
(2734,'r~2|\0\0\0.\0'),
(2734,'v~2|\0\0\0n\0'),
(2735,'x~6|\0\0\0+\0'),
(2735,'w~3|\0\0\0]\0'),
(2735,'x~3|\0\0\0p\0'),
(2736,'{~6|\0\0\0+\0'),
(2736,'y~4|\0\0\0\\\0'),
(2736,'y~2|\0\0\0n\0'),
(2747,'h~)|\0\0\0n\0'),
(2747,'i~+|\0\0\0Ö$\0'),
(2747,'d~)|\0\0\0[\0'),
(2764,'d~0|\0\0\0ç$\0'),
(2764,'d~1|\0\0\0[\0'),
(2764,'d~3|\0\0\0Ñ$\0'),
(2764,'b~5|\0\0\0É$\0'),
(2881,'w~~\0\0\0\\\0'),
(2881,'y~~\0\0\0h\0'),
(2881,'z~~\0\0\0]\0'),
(2882,'~~~\0\0\0h\0'),
(2882,'~~\0\0\0]\0'),
(2882,'Å~~\0\0\0[\0'),
(2882,'|~~\0\0\0[\0'),
(2882,'~~~\0\0\0#\0'),
(2884,'Ü~~\0\0\0#\0'),
(2884,'á~~\0\0\0]\0'),
(2884,'à~~\0\0\0$\0'),
(2884,'É~~\0\0\0[\0'),
(2884,'É~~\0\0\0f\0'),
(2907,'=~Â}\0\0\0#\0'),
(2907,'?~Ë}\0\0\0$\0'),
(2907,'=~Í}\0\0\0h\0'),
(2908,'9~Â}\0\0\0#\0'),
(2908,';~È}\0\0\0[\0'),
(2908,'9~Í}\0\0\0h\0'),
(2912,';~Ï}\0\0\0[\0'),
(2912,'?~Ï}\0\0\0$\0'),
(2913,';~Â}\0\0\0#\0'),
(2913,'<~Â}\0\0\0]\0'),
(2913,'=~Â}\0\0\0#\0'),
(2913,'?~Á}\0\0\0$\0'),
(2913,':~È}\0\0\0h\0'),
(2918,'x~Á}\0\0\0[\0'),
(2918,'x~Ë}\0\0\0-\n\0'),
(2918,'x~È}\0\0\0-\n\0'),
(2918,'x~Í}\0\0\0[\0'),
(2918,'z~Î}\0\0\0#\0'),
(2918,'{~Ë}\0\0\0\"	\0'),
(2918,'}~Ë}\0\0\0f\0'),
(2919,'x~Á}\0\0\0[\0'),
(2919,'x~Ë}\0\0\0-\n\0'),
(2919,'x~È}\0\0\0-\n\0'),
(2919,'x~Í}\0\0\0[\0'),
(2919,'{~Ë}\0\0\0\"	\0'),
(2919,'}~È}\0\0\0f\0'),
(2919,'}~Ë}\0\0\0\\\0'),
(2941,'O~ﬁ}\0\0\0ı\0'),
(2941,'K~ﬁ}\0\0\0-\n\0'),
(2941,'K~ﬂ}\0\0\0-\n\0'),
(2941,'M~ﬂ}\0\0\0\"	\0'),
(2941,'K~‡}\0\0\0ı\0'),
(2941,'M~·}\0\0\0\'\0'),
(2941,'N~·}\0\0\0\'\0'),
(2942,'U~–}\0\0\0&\n\0'),
(2942,'T~–}\0\0\0&\n\0'),
(2942,'S~–}\0\0\0]\0'),
(2942,'S~“}\0\0\0\"	\0'),
(2942,'R~–}\0\0\0h\0'),
(2942,'Q~“}\0\0\0f\0'),
(2942,'Q~”}\0\0\0[\0'),
(2942,'T~Ã}\0\0\0]\0'),
(2943,'G~‘}\0\0\0i\0'),
(2943,'D~—}\0\0\0$\0'),
(2943,'G~œ}\0\0\0h\0'),
(2943,'J~–}\0\0\0f\0'),
(2943,'M~–}\0\0\0f\0'),
(2944,'K~~\0\0\0f\0'),
(2945,']~\r~\0\0\0[\0'),
(2945,']~\r~\0\0\0[\0'),
(2945,'_~~\0\0\0h\0'),
(2945,'_~~\0\0\0#\0'),
(2945,'`~\r~\0\0\0f\0'),
(2945,'`~~\0\0\0#\0'),
(2945,'b~~\0\0\0f\0'),
(2947,'w~„}\0\0\0[\0'),
(2947,'z~‰}\0\0\0f\0'),
(2947,'z~„}\0\0\0-\n\0'),
(2947,'z~‚}\0\0\0-\n\0'),
(2947,'z~·}\0\0\0[\0'),
(2947,'z~‡}\0\0\0f\0'),
(2947,'{~Â}\0\0\0]\0'),
(2947,'}~ﬁ}\0\0\0]\0'),
(2947,'}~·}\0\0\0$	\0'),
(2947,'~‚}\0\0\0$\0'),
(2948,'z~›}\0\0\0[\0'),
(2948,'z~ﬁ}\0\0\0f\0'),
(2948,'|~⁄}\0\0\0&\n\0'),
(2948,'}~⁄}\0\0\0&\n\0'),
(2948,'}~›}\0\0\0$	\0'),
(2948,'~~⁄}\0\0\0]\0'),
(2948,'~‹}\0\0\0$\0'),
(2949,'w~„}\0\0\0[\0'),
(2949,'z~‡}\0\0\0f\0'),
(2949,'z~·}\0\0\0[\0'),
(2949,'z~‚}\0\0\0-\n\0'),
(2949,'z~„}\0\0\0-\n\0'),
(2949,'z~‰}\0\0\0f\0'),
(2949,'{~Â}\0\0\0]\0'),
(2949,'}~ﬂ}\0\0\0^\0'),
(2949,'}~·}\0\0\0$	\0'),
(2950,'à~±}\0\0\0[\0'),
(2950,'à~≤}\0\0\0$\0'),
(2950,'ä~¥}\0\0\0#\0'),
(2950,'ã~±}\0\0\0f\0'),
(2950,'ã~≤}\0\0\0[\0'),
(2950,'é~≤}\0\0\0$	\0'),
(2950,'é~¥}\0\0\0h\0'),
(2950,'ê~±}\0\0\0$\0'),
(2951,'í~∞}\0\0\0(\0'),
(2951,'í~±}\0\0\0[\0'),
(2951,'î~≤}\0\0\0$	\0'),
(2951,'î~¥}\0\0\0Ï\0'),
(2951,'ï~¥}\0\0\0\'\0'),
(2951,'ï~¥}\0\0\0\'\0'),
(2952,'ñ~º}\0\0\0[\0'),
(2952,'ò~ø}\0\0\0#\0'),
(2952,'ò~π}\0\0\0#\0'),
(2952,'ú~æ}\0\0\0$\0'),
(2952,'ú~ª}\0\0\0$\0'),
(2952,'õ~ø}\0\0\0#\0'),
(2952,'ö~π}\0\0\0h\0'),
(2952,'ñ~ª}\0\0\0$\0'),
(2952,'õ~π}\0\0\0]\0'),
(2953,'ñ~ª}\0\0\0$\0'),
(2953,'ñ~º}\0\0\0[\0'),
(2953,'ò~π}\0\0\0#\0'),
(2953,'ö~π}\0\0\0]\0'),
(2953,'õ~π}\0\0\0#\0'),
(2953,'ú~º}\0\0\0$\0'),
(2953,'ú~Ω}\0\0\0f\0'),
(2953,'ú~æ}\0\0\0$\0'),
(2954,'£~∞}\0\0\0$\0'),
(2954,'•~±}\0\0\0%\0'),
(2954,'•~±}\0\0\0#\0'),
(2954,'¶~±}\0\0\0h\0'),
(2954,'ß~±}\0\0\0%\0'),
(2954,'ß~±}\0\0\0#\0'),
(2954,'®~∞}\0\0\0$\0'),
(2954,'®~∞}\0\0\0&\0'),
(2954,'¶~≠}\0\0\0h\0'),
(2954,'¶~™}\0\0\0#\0'),
(2954,'¶~≠}\0\0\0h\0'),
(2954,'£~Ø}\0\0\0f\0'),
(2964,'J~Â}\0\0\0%\0'),
(2964,'K~Â}\0\0\0]\0'),
(2964,'L~Ë}\0\0\0f\0'),
(2964,'H~Á}\0\0\0&\0'),
(2965,'J~Í}\0\0\0^\0'),
(2965,'L~Í}\0\0\0[\0'),
(2965,'L~Ì}\0\0\0f\0'),
(2965,'J~Ô}\0\0\0]\0'),
(2965,'H~Ì}\0\0\0$\0'),
(2966,'K~Ò}\0\0\0]\0'),
(2966,'M~Ù}\0\0\0f\0'),
(2966,'M~Ú}\0\0\0[\0'),
(2966,'I~Ù}\0\0\0$\0'),
(2967,'J~Â}\0\0\0#\0'),
(2967,'L~Ë}\0\0\0f\0'),
(2967,'H~Á}\0\0\0$\0'),
(2967,'H~Ë}\0\0\0[\0'),
(2968,'L~Í}\0\0\0[\0'),
(2968,'L~Ì}\0\0\0f\0'),
(2968,'H~Ï}\0\0\0$\0'),
(2969,'M~Ú}\0\0\0[\0'),
(2969,'M~Ù}\0\0\0f\0'),
(2969,'I~Ò}\0\0\0&\0'),
(2969,'I~Ú}\0\0\0\\\0'),
(2969,'I~Û}\0\0\0&\0'),
(2970,'M~˜}\0\0\0[\0'),
(2970,'M~˘}\0\0\0f\0'),
(2970,'K~˚}\0\0\0#\0'),
(2970,'L~˚}\0\0\0#\0'),
(2971,'L~Ë}\0\0\0f\0'),
(2971,'J~Â}\0\0\0#\0'),
(2971,'H~Á}\0\0\0$\0'),
(2971,'H~Ë}\0\0\0[\0'),
(2972,'L~Í}\0\0\0[\0'),
(2972,'L~Ì}\0\0\0f\0'),
(2972,'H~Ï}\0\0\0$\0'),
(2972,'H~Ì}\0\0\0[\0'),
(2973,'M~Ú}\0\0\0[\0'),
(2973,'M~Ù}\0\0\0f\0'),
(2974,'M~˜}\0\0\0[\0'),
(2974,'M~˘}\0\0\0f\0'),
(2974,'L~˚}\0\0\0#\0'),
(2974,'K~˚}\0\0\0#\0'),
(2975,'K~˝}\0\0\0]\0'),
(2975,'L~ˇ}\0\0\0f\0'),
(2975,'K~\0~\0\0\0h\0'),
(2975,'M~\0~\0\0\0]\0'),
(2975,'O~~\0\0\0$\0'),
(2975,'O~~\0\0\0$\0'),
(2975,'O~	~\0\0\0$\0'),
(2975,'O~~\0\0\0$\0'),
(2975,'M~~\0\0\0#\0'),
(2975,'I~~\0\0\0#\0'),
(2975,'F~~\0\0\0$\0'),
(2975,'I~\0~\0\0\0]\0'),
(2975,'J~˝}\0\0\0#\0'),
(2975,'I~˝}\0\0\0#\0'),
(2976,'§~π}\0\0\0]\0'),
(2976,'ü~º}\0\0\0$\0'),
(2976,'•~Ω}\0\0\0f\0'),
(2976,'¢~ø}\0\0\0#\0'),
(2976,'•~æ}\0\0\0$\0'),
(2976,'£~ø}\0\0\0#\0'),
(2976,'¢~π}\0\0\0#\0'),
(2976,'•~ª}\0\0\0$\0'),
(2977,'¢~π}\0\0\0#\0'),
(2977,'£~π}\0\0\0]\0'),
(2977,'•~º}\0\0\0$\0'),
(2977,'•~Ω}\0\0\0f\0'),
(2977,'•~æ}\0\0\0$\0'),
(2977,'§~ø}\0\0\0#\0'),
(2978,'¶~–}\0\0\0f\0'),
(2978,'¶~—}\0\0\0$\0'),
(2978,'¶~œ}\0\0\0$\0'),
(2979,'¶~Ã}\0\0\0$\0'),
(2979,'§~Õ}\0\0\0^\0'),
(2979,'¶~ }\0\0\0$\0'),
(2979,'¶~À}\0\0\0f\0'),
(2980,'§~√}\0\0\0]\0'),
(2980,'¶~∆}\0\0\0f\0'),
(2980,'¶~«}\0\0\0$\0'),
(2980,'§~»}\0\0\0]\0'),
(2980,'¶~≈}\0\0\0$\0'),
(2981,'¶~—}\0\0\0$\0'),
(2981,'¶~œ}\0\0\0$\0'),
(2981,'¶~–}\0\0\0f\0'),
(2982,'¶~ }\0\0\0$\0'),
(2982,'¶~À}\0\0\0f\0'),
(2982,'¶~Ã}\0\0\0$\0'),
(2982,'§~Õ}\0\0\0]\0'),
(2983,'§~√}\0\0\0]\0'),
(2983,'¶~≈}\0\0\0$\0'),
(2983,'¶~∆}\0\0\0f\0'),
(2983,'¶~«}\0\0\0$\0'),
(2983,'§~»}\0\0\0]\0'),
(2984,'£~~\0\0\0h\0'),
(2984,'ü~~\0\0\0$\0'),
(2984,'§~~\0\0\0^\0'),
(2984,'•~~\0\0\0$\0'),
(2984,'°~~\0\0\0^\0'),
(2984,'¢~~\0\0\0#\0'),
(2984,'•~~\0\0\0$\0'),
(2985,'ó~~\0\0\0$\0'),
(2985,'ú~~\0\0\0h\0'),
(2985,'ú~~\0\0\0#\0'),
(2985,'ö~~\0\0\0]\0'),
(2985,'ù~~\0\0\0$\0'),
(2985,'ô~~\0\0\0#\0'),
(2986,'î~~\0\0\0#\0'),
(2986,'é~~\0\0\0h\0'),
(2986,'è~~\0\0\0#\0'),
(2986,'ç~~\0\0\0[\0'),
(2986,'ï~~\0\0\0$\0'),
(2986,'ê~~\0\0\0f\0'),
(2986,'é~~\0\0\0#\0'),
(2986,'è~~\0\0\0#\0'),
(2986,'ï~~\0\0\0$\0'),
(2986,'å~~\0\0\0f\0'),
(2986,'ì~~\0\0\0#\0'),
(2987,'f~~\0\0\0f\0'),
(2987,'f~ˇ}\0\0\0f\0'),
(2987,'d~˝}\0\0\0#\0'),
(2987,'d~~\0\0\0#\0'),
(2987,'a~ˇ}\0\0\0[\0'),
(2987,'i~ˇ}\0\0\0f\0'),
(2987,'g~˝}\0\0\0]\0'),
(2987,'a~~\0\0\0[\0'),
(2987,'h~\0~\0\0\0#\0'),
(2987,'h~˝}\0\0\0h\0'),
(2988,'[~˝}\0\0\0]\0'),
(2988,'U~~\0\0\0[\0'),
(2988,'\\~\0~\0\0\0#\0'),
(2988,'\\~˝}\0\0\0h\0'),
(2988,'Z~~\0\0\0f\0'),
(2988,'Z~ˇ}\0\0\0f\0'),
(2988,'X~˝}\0\0\0#\0'),
(2988,'X~~\0\0\0#\0'),
(2988,'U~ˇ}\0\0\0[\0'),
(2988,']~ˇ}\0\0\0f\0'),
(2988,'X~˝}\0\0\0]\0'),
(2988,'Y~˝}\0\0\0#\0'),
(2988,'\\~˝}\0\0\0]\0'),
(2988,'Z~ˇ}\0\0\0f\0'),
(2988,'\\~\0~\0\0\0#\0'),
(2988,'W~~\0\0\0h\0'),
(2988,'U~~\0\0\0[\0'),
(2988,'X~~\0\0\0f\0'),
(2988,'W~~\0\0\0#\0'),
(2989,'•~˙}\0\0\0$\0'),
(2989,'£~¯}\0\0\0h\0'),
(2989,'£~¸}\0\0\0#\0'),
(2989,'°~˚}\0\0\0[\0'),
(2991,'£~Á}\0\0\0#\0'),
(2991,'§~Á}\0\0\0]\0'),
(2994,'õ~Î}\0\0\0$\0'),
(2994,'ù~Á}\0\0\0]\0'),
(2994,'†~È}\0\0\0$\0'),
(2994,'û~Á}\0\0\0#\0'),
(2994,'õ~È}\0\0\0$\0'),
(2994,'ù~Ï}\0\0\0h\0'),
(2994,'†~Î}\0\0\0$\0'),
(2995,'£~Á}\0\0\0]\0'),
(2995,'§~Á}\0\0\0#\0'),
(2995,'°~Î}\0\0\0$\0'),
(2995,'°~È}\0\0\0$\0'),
(2995,'•~Î}\0\0\0$\0'),
(2995,'£~Ï}\0\0\0h\0'),
(2995,'•~È}\0\0\0$\0'),
(2996,'•~Û}\0\0\0$\0'),
(2996,'£~Ù}\0\0\0#\0'),
(2996,'°~Ú}\0\0\0[\0'),
(2996,'•~Ò}\0\0\0$\0'),
(2996,'°~Û}\0\0\0$\0'),
(2996,'£~Ô}\0\0\0h\0'),
(2996,'°~Ò}\0\0\0$\0'),
(2997,'õ~Ò}\0\0\0$\0'),
(2997,'ù~Ù}\0\0\0#\0'),
(2997,'†~Û}\0\0\0$\0'),
(2997,'õ~Ú}\0\0\0[\0'),
(2997,'õ~Û}\0\0\0$\0'),
(2997,'ù~Ô}\0\0\0h\0'),
(2997,'†~Ò}\0\0\0$\0'),
(2998,'ö~€}\0\0\0[\0'),
(2998,'ö~‹}\0\0\0$\0'),
(2998,'ú~Ÿ}\0\0\0#\0'),
(2998,'û~Ÿ}\0\0\0#\0'),
(2998,'ü~€}\0\0\0$\0'),
(2998,'ü~‹}\0\0\0f\0'),
(2999,'ü~ﬂ}\0\0\0f\0'),
(2999,'ö~ﬂ}\0\0\0[\0'),
(3001,'ö~€}\0\0\0[\0'),
(3001,'ö~‹}\0\0\0$\0'),
(3001,'ú~Ÿ}\0\0\0#\0'),
(3001,'û~Ÿ}\0\0\0#\0'),
(3001,'ü~€}\0\0\0$\0'),
(3001,'ü~‹}\0\0\0f\0'),
(3002,'ü~ﬂ}\0\0\0f\0'),
(3002,'ü~‡}\0\0\0$\0'),
(3002,'ö~ﬂ}\0\0\0[\0'),
(3002,'ö~‡}\0\0\0$\0'),
(3003,'ú~Â}\0\0\0#\0'),
(3003,'ü~‰}\0\0\0$\0'),
(3003,'ö~„}\0\0\0[\0'),
(3003,'û~Â}\0\0\0#\0'),
(3003,'ö~‰}\0\0\0$\0'),
(3003,'ü~‚}\0\0\0f\0'),
(3004,'_~«}\0\0\0$\0'),
(3004,'_~…}\0\0\0$\0'),
(3004,']~‘}\0\0\0i\0'),
(3004,'^~“}\0\0\0h\0'),
(3004,'\\~‘}\0\0\0i\0'),
(3004,'\\~“}\0\0\0^\0'),
(3004,']~–}\0\0\0f\0'),
(3004,'[~“}\0\0\0#\0'),
(3004,'X~Œ}\0\0\0[\0'),
(3004,'Z~Œ}\0\0\0\"	\0'),
(3004,']~œ}\0\0\0\\\0'),
(3004,'_~œ}\0\0\0$\0'),
(3004,'W~Œ}\0\0\0#\0'),
(3004,'_~ƒ}\0\0\0$\0'),
(3004,'_~ƒ}\0\0\0$\0'),
(3004,']~≈}\0\0\0]\0'),
(3004,'\\~≈}\0\0\0&\n\0'),
(3004,']~¡}\0\0\0#\0'),
(3004,'[~≈}\0\0\0h\0'),
(3004,'\\~¡}\0\0\0]\0'),
(3004,'Z~¡}\0\0\0]\0'),
(3004,'[~≈}\0\0\0h\0'),
(3004,'Z~¡}\0\0\0#\0'),
(3004,'W~√}\0\0\0$\0'),
(3004,'W~√}\0\0\0$\0'),
(3004,'W~»}\0\0\0$\0'),
(3004,'Y~À}\0\0\0h\0'),
(3004,'\\~À}\0\0\0h\0'),
(3004,']~À}\0\0\0^\0'),
(3008,'à~ù}\0\0\0\'\0'),
(3008,'â~ù}\0\0\0\'\0'),
(3008,'í~ù}\0\0\0\'\0'),
(3008,'í~ù}\0\0\0\'\0'),
(3008,'î~õ}\0\0\0(\0'),
(3012,'í~¯}\0\0\0&\n\0'),
(3012,'â~¸}\0\0\0[\0'),
(3012,'ö~˚}\0\0\0$\0'),
(3012,'ì~˚}\0\0\0f\0'),
(3012,'ç~Ù}\0\0\0]\0'),
(3012,'ñ~˙}\0\0\0[\0'),
(3012,'â~ˆ}\0\0\0[\0'),
(3012,'è~˙}\0\0\0[\0'),
(3012,'ñ~Ù}\0\0\0]\0'),
(3012,'ì~¸}\0\0\0[\0'),
(3012,'â~˙}\0\0\0$\0'),
(3012,'ë~˝}\0\0\0h\0'),
(3012,'ï~¯}\0\0\0h\0'),
(3012,'ñ~˚}\0\0\0f\0'),
(3012,'ö~ˆ}\0\0\0$\0'),
(3012,'ô~˝}\0\0\0#\0'),
(3012,'è~˚}\0\0\0f\0'),
(3012,'ë~Ù}\0\0\0]\0'),
(3012,'å~˝}\0\0\0#\0'),
(3012,'â~¯}\0\0\0$\0'),
(3012,'ç~˝}\0\0\0#\0'),
(3012,'ë~¯}\0\0\0h\0'),
(3012,'ï~˝}\0\0\0#\0'),
(3014,'E~~\0\0\0$\0'),
(3014,'E~~\0\0\0f\0'),
(3220,'`”\0\0\09\0'),
(3220,'c”\0\0\09\0'),
(3391,'~cÄ\0\0\0G\0'),
(3392,'~bÄ\0\0\0E\0'),
(3446,']~OÄ\0\0\0∂\0'),
(3508,'3ÅaÄ\0\0\0x\0'),
(3508,'3ÅbÄ\0\0\0[\0'),
(3509,'3Å]Ä\0\0\0[\0'),
(3509,'3Å\\Ä\0\0\0x\0'),
(3510,'5ÅYÄ\0\0\0z\0'),
(3510,'3ÅWÄ\0\0\0x\0'),
(3510,'7ÅWÄ\0\0\0x\0'),
(3510,'5ÅUÄ\0\0\0]\0'),
(3510,'9ÅUÄ\0\0\0^\0'),
(3511,'7Å\\Ä\0\0\0x\0'),
(3511,'9ÅYÄ\0\0\0^\0'),
(3512,'7ÅaÄ\0\0\0x\0'),
(3512,':Å_Ä\0\0\0^\0'),
(3513,'2ÅWÄ\0\0\0^\0'),
(3514,'2Å\\Ä\0\0\0^\0'),
(3515,'5Å_Ä\0\0\0\\\0'),
(3515,':Å_Ä\0\0\0x\0'),
(3516,'8Å\\Ä\0\0\0^\0'),
(3516,':ÅZÄ\0\0\0x\0'),
(3516,'8ÅWÄ\0\0\0^\0'),
(3517,'HÅVÄ\0\0\0^\0'),
(3517,'JÅYÄ\0\0\0x\0'),
(3523,'<ÅJÄ\0\0\0z\0'),
(3523,'>ÅJÄ\0\0\0^\0'),
(3526,'CÅ5Ä\0\0\0^\0'),
(3526,'CÅ/Ä\0\0\0^\0'),
(3527,'SÅ7Ä\0\0\0x\0'),
(3527,'SÅ5Ä\0\0\0[\0'),
(3528,'PÅ3Ä\0\0\0]\0'),
(3528,'PÅ0Ä\0\0\0]\0'),
(3528,'QÅ0Ä\0\0\0z\0'),
(3528,'TÅ0Ä\0\0\0]\0'),
(3528,'QÅ,Ä\0\0\0^\0'),
(3528,'UÅ,Ä\0\0\0z\0'),
(3528,'VÅ.Ä\0\0\0x\0'),
(3528,'YÅ,Ä\0\0\0]\0'),
(3529,'PÅ5Ä\0\0\0[\0'),
(3529,'RÅ2Ä\0\0\0z\0'),
(3529,'UÅ2Ä\0\0\0^\0'),
(3529,'PÅ0Ä\0\0\0\\\0'),
(3529,'TÅ0Ä\0\0\0\\\0'),
(3530,'UÅ5Ä\0\0\0z\0'),
(3530,'TÅ0Ä\0\0\0]\0'),
(3534,'NÅ\ZÄ\0\0\0x\0'),
(3534,'QÅÄ\0\0\0^\0'),
(3535,'ZÅ\ZÄ\0\0\0x\0'),
(3535,'WÅÄ\0\0\0^\0'),
(3536,'QÅ#Ä\0\0\0z\0'),
(3536,'NÅ Ä\0\0\0\\\0'),
(3536,'QÅÄ\0\0\0^\0'),
(3537,'WÅ#Ä\0\0\0z\0'),
(3537,'TÅ Ä\0\0\0[\0'),
(3537,'WÅÄ\0\0\0]\0'),
(3538,'TÅ!Ä\0\0\0z\0'),
(3538,'RÅÄ\0\0\0z\0'),
(3538,'TÅÄ\0\0\0^\0'),
(3538,'UÅÄ\0\0\0z\0'),
(3538,'RÅÄ\0\0\0^\0'),
(3538,'VÅÄ\0\0\0^\0'),
(3539,'VÅÄ\0\0\0x\0'),
(3539,'TÅÄ\0\0\0]\0'),
(3540,'UÅ\rÄ\0\0\0\\\0'),
(3540,'[Å\rÄ\0\0\0x\0'),
(3540,'YÅ\nÄ\0\0\0]\0'),
(3541,'iÅ	Ä\0\0\0\\\0'),
(3541,'mÅÄ\0\0\0^\0'),
(3541,'pÅ	Ä\0\0\0x\0'),
(3542,'wÅÄ\0\0\0\\\0'),
(3542,'zÅÄ\0\0\0^\0'),
(3542,'zÅ	Ä\0\0\0z\0'),
(3543,'ÑÅÄ\0\0\0\\\0'),
(3543,'áÅÄ\0\0\0^\0'),
(3600,'5Å`Ä\0\0\0z\0'),
(3600,'4ÅYÄ\0\0\0^\0'),
(3603,'dÅ\ZÄ\0\0\0x\0'),
(3603,'fÅÄ\0\0\0^\0'),
(3603,'fÅÄ\0\0\0z\0'),
(3604,'bÅÄ\0\0\0x\0'),
(3604,'bÅÄ\0\0\0[\0'),
(3604,'dÅÄ\0\0\0^\0'),
(3606,'bÅÄ\0\0\0\\\0'),
(3606,'eÅÄ\0\0\0^\0'),
(3615,'RÅHÄ\0\0\0x\0'),
(3615,'PÅEÄ\0\0\0^\0'),
(3616,'KÅFÄ\0\0\0\\\0'),
(3616,'NÅEÄ\0\0\0x\0'),
(3617,'NÅKÄ\0\0\0x\0'),
(3617,'KÅJÄ\0\0\0\\\0'),
(3618,'QÅKÄ\0\0\0x\0'),
(3618,'QÅJÄ\0\0\0\\\0'),
(3619,'QÅFÄ\0\0\0\\\0'),
(3619,'QÅEÄ\0\0\0x\0'),
(3620,'QÅGÄ\0\0\0z\0'),
(3620,'IÅEÄ\0\0\0[\0'),
(3620,'OÅEÄ\0\0\0\\\0'),
(3620,'OÅDÄ\0\0\0x\0'),
(3620,'RÅDÄ\0\0\0x\0'),
(3620,'LÅAÄ\0\0\0^\0'),
(3620,'SÅAÄ\0\0\0^\0'),
(3621,'OÅIÄ\0\0\0x\0'),
(3621,'MÅGÄ\0\0\0^\0'),
(3622,'OÅKÄ\0\0\0\\\0'),
(3622,'RÅKÄ\0\0\0x\0'),
(3622,'RÅJÄ\0\0\0\\\0'),
(3622,'RÅIÄ\0\0\0x\0');
/*!40000 ALTER TABLE `tile_store` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `towns`
--

DROP TABLE IF EXISTS `towns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `towns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `posx` int(11) NOT NULL DEFAULT 0,
  `posy` int(11) NOT NULL DEFAULT 0,
  `posz` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `towns`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `towns` WRITE;
/*!40000 ALTER TABLE `towns` DISABLE KEYS */;
INSERT INTO `towns` VALUES
(1,'Dawnport Tutorial',32069,31901,6),
(2,'Dawnport',32064,31894,6),
(3,'Rookgaard',32097,32219,7),
(4,'Island of Destiny',32091,32027,7),
(5,'Ab\'Dendriel',32732,31634,7),
(6,'Carlin',32360,31782,7),
(7,'Kazordoon',32649,31925,11),
(8,'Thais',32369,32241,7),
(9,'Venore',32957,32076,7),
(10,'Ankrahmun',33194,32853,8),
(11,'Edron',33217,31814,8),
(12,'Farmine',33023,31521,11),
(13,'Darashia',33213,32454,1),
(14,'Liberty Bay',32317,32826,7),
(15,'Port Hope',32594,32745,7),
(16,'Svargrond',32212,31132,7),
(17,'Yalahar',32787,31276,7),
(18,'Gray Beach',33447,31323,9),
(19,'Krailos',33657,31665,8),
(20,'Rathleton',33594,31899,6),
(21,'Roshamuul',33513,32363,6),
(22,'Issavi',33921,31477,5),
(23,'Event Room',1054,1040,7),
(24,'Cobra Bastion',33397,32651,7),
(25,'Bounac',32424,32445,7),
(26,'Feyrist',33490,32221,7),
(27,'Gnomprona',33517,32856,14),
(28,'Marapur',33842,32853,7),
(29,'Candia',33338,32125,7),
(30,'Silvertides',33776,32842,7),
(31,'Moonfall',33797,32755,5);
/*!40000 ALTER TABLE `towns` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `z_polls`
--

DROP TABLE IF EXISTS `z_polls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `z_polls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `end` int(11) NOT NULL DEFAULT 0,
  `start` int(11) NOT NULL DEFAULT 0,
  `answers` int(11) NOT NULL DEFAULT 0,
  `votes_all` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_polls`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `z_polls` WRITE;
/*!40000 ALTER TABLE `z_polls` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_polls` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `z_polls_answers`
--

DROP TABLE IF EXISTS `z_polls_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `z_polls_answers` (
  `poll_id` int(11) NOT NULL,
  `answer_id` int(11) NOT NULL,
  `answer` varchar(255) NOT NULL,
  `votes` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_polls_answers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `z_polls_answers` WRITE;
/*!40000 ALTER TABLE `z_polls_answers` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_polls_answers` ENABLE KEYS */;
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

-- Dump completed on 2026-03-12  3:50:47
