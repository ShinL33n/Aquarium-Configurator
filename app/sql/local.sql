-- MySQL dump 10.13  Distrib 8.0.16, for Win64 (x86_64)
--
-- Host: ::1    Database: local
-- ------------------------------------------------------
-- Server version	8.0.16

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
 SET NAMES utf8mb4 ;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT '0',
  `comment_author` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT '0',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES (1,1,'A WordPress Commenter','wapuu@wordpress.example','https://wordpress.org/','','2024-08-29 17:34:55','2024-08-29 17:34:55','Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://en.gravatar.com/\">Gravatar</a>.',0,'1','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT '1',
  `link_rating` int(11) NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=1500 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES (1,'cron','a:11:{i:1732793697;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1732815297;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1732815489;a:3:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1732815493;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1732818886;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1732820687;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1732822487;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1732892647;a:1:{s:27:\"acf_update_site_health_data\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1732901697;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1732905382;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on');
INSERT INTO `wp_options` VALUES (2,'siteurl','http://qcube.local','on');
INSERT INTO `wp_options` VALUES (3,'home','http://qcube.local','on');
INSERT INTO `wp_options` VALUES (4,'blogname','WP Learning Site','on');
INSERT INTO `wp_options` VALUES (5,'blogdescription','','on');
INSERT INTO `wp_options` VALUES (6,'users_can_register','0','on');
INSERT INTO `wp_options` VALUES (7,'admin_email','dev-email@wpengine.local','on');
INSERT INTO `wp_options` VALUES (8,'start_of_week','1','on');
INSERT INTO `wp_options` VALUES (9,'use_balanceTags','0','on');
INSERT INTO `wp_options` VALUES (10,'use_smilies','1','on');
INSERT INTO `wp_options` VALUES (11,'require_name_email','1','on');
INSERT INTO `wp_options` VALUES (12,'comments_notify','1','on');
INSERT INTO `wp_options` VALUES (13,'posts_per_rss','10','on');
INSERT INTO `wp_options` VALUES (14,'rss_use_excerpt','0','on');
INSERT INTO `wp_options` VALUES (15,'mailserver_url','mail.example.com','on');
INSERT INTO `wp_options` VALUES (16,'mailserver_login','login@example.com','on');
INSERT INTO `wp_options` VALUES (17,'mailserver_pass','password','on');
INSERT INTO `wp_options` VALUES (18,'mailserver_port','110','on');
INSERT INTO `wp_options` VALUES (19,'default_category','1','on');
INSERT INTO `wp_options` VALUES (20,'default_comment_status','open','on');
INSERT INTO `wp_options` VALUES (21,'default_ping_status','open','on');
INSERT INTO `wp_options` VALUES (22,'default_pingback_flag','1','on');
INSERT INTO `wp_options` VALUES (23,'posts_per_page','10','on');
INSERT INTO `wp_options` VALUES (24,'date_format','F j, Y','on');
INSERT INTO `wp_options` VALUES (25,'time_format','g:i a','on');
INSERT INTO `wp_options` VALUES (26,'links_updated_date_format','F j, Y g:i a','on');
INSERT INTO `wp_options` VALUES (27,'comment_moderation','0','on');
INSERT INTO `wp_options` VALUES (28,'moderation_notify','1','on');
INSERT INTO `wp_options` VALUES (29,'permalink_structure','/%postname%/','on');
INSERT INTO `wp_options` VALUES (30,'rewrite_rules','a:117:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:9:\"oferty/?$\";s:25:\"index.php?post_type=offer\";s:39:\"oferty/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?post_type=offer&feed=$matches[1]\";s:34:\"oferty/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?post_type=offer&feed=$matches[1]\";s:26:\"oferty/page/([0-9]{1,})/?$\";s:43:\"index.php?post_type=offer&paged=$matches[1]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:34:\"oferty/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:44:\"oferty/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:64:\"oferty/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:59:\"oferty/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:59:\"oferty/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:40:\"oferty/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:23:\"oferty/([^/]+)/embed/?$\";s:38:\"index.php?offer=$matches[1]&embed=true\";s:27:\"oferty/([^/]+)/trackback/?$\";s:32:\"index.php?offer=$matches[1]&tb=1\";s:47:\"oferty/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?offer=$matches[1]&feed=$matches[2]\";s:42:\"oferty/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?offer=$matches[1]&feed=$matches[2]\";s:35:\"oferty/([^/]+)/page/?([0-9]{1,})/?$\";s:45:\"index.php?offer=$matches[1]&paged=$matches[2]\";s:42:\"oferty/([^/]+)/comment-page-([0-9]{1,})/?$\";s:45:\"index.php?offer=$matches[1]&cpage=$matches[2]\";s:31:\"oferty/([^/]+)(?:/([0-9]+))?/?$\";s:44:\"index.php?offer=$matches[1]&page=$matches[2]\";s:23:\"oferty/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:33:\"oferty/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:53:\"oferty/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:48:\"oferty/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:48:\"oferty/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:29:\"oferty/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=49&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on');
INSERT INTO `wp_options` VALUES (31,'hack_file','0','on');
INSERT INTO `wp_options` VALUES (32,'blog_charset','UTF-8','on');
INSERT INTO `wp_options` VALUES (33,'moderation_keys','','off');
INSERT INTO `wp_options` VALUES (34,'active_plugins','a:1:{i:0;s:30:\"advanced-custom-fields/acf.php\";}','on');
INSERT INTO `wp_options` VALUES (35,'category_base','','on');
INSERT INTO `wp_options` VALUES (36,'ping_sites','http://rpc.pingomatic.com/','on');
INSERT INTO `wp_options` VALUES (37,'comment_max_links','2','on');
INSERT INTO `wp_options` VALUES (38,'gmt_offset','0','on');
INSERT INTO `wp_options` VALUES (39,'default_email_category','1','on');
INSERT INTO `wp_options` VALUES (40,'recently_edited','','off');
INSERT INTO `wp_options` VALUES (41,'template','wp-learning-site-theme','on');
INSERT INTO `wp_options` VALUES (42,'stylesheet','wp-learning-site-theme','on');
INSERT INTO `wp_options` VALUES (43,'comment_registration','0','on');
INSERT INTO `wp_options` VALUES (44,'html_type','text/html','on');
INSERT INTO `wp_options` VALUES (45,'use_trackback','0','on');
INSERT INTO `wp_options` VALUES (46,'default_role','subscriber','on');
INSERT INTO `wp_options` VALUES (47,'db_version','58975','on');
INSERT INTO `wp_options` VALUES (48,'uploads_use_yearmonth_folders','1','on');
INSERT INTO `wp_options` VALUES (49,'upload_path','','on');
INSERT INTO `wp_options` VALUES (50,'blog_public','1','on');
INSERT INTO `wp_options` VALUES (51,'default_link_category','2','on');
INSERT INTO `wp_options` VALUES (52,'show_on_front','page','on');
INSERT INTO `wp_options` VALUES (53,'tag_base','','on');
INSERT INTO `wp_options` VALUES (54,'show_avatars','1','on');
INSERT INTO `wp_options` VALUES (55,'avatar_rating','G','on');
INSERT INTO `wp_options` VALUES (56,'upload_url_path','','on');
INSERT INTO `wp_options` VALUES (57,'thumbnail_size_w','150','on');
INSERT INTO `wp_options` VALUES (58,'thumbnail_size_h','150','on');
INSERT INTO `wp_options` VALUES (59,'thumbnail_crop','1','on');
INSERT INTO `wp_options` VALUES (60,'medium_size_w','300','on');
INSERT INTO `wp_options` VALUES (61,'medium_size_h','300','on');
INSERT INTO `wp_options` VALUES (62,'avatar_default','mystery','on');
INSERT INTO `wp_options` VALUES (63,'large_size_w','1024','on');
INSERT INTO `wp_options` VALUES (64,'large_size_h','1024','on');
INSERT INTO `wp_options` VALUES (65,'image_default_link_type','none','on');
INSERT INTO `wp_options` VALUES (66,'image_default_size','','on');
INSERT INTO `wp_options` VALUES (67,'image_default_align','','on');
INSERT INTO `wp_options` VALUES (68,'close_comments_for_old_posts','0','on');
INSERT INTO `wp_options` VALUES (69,'close_comments_days_old','14','on');
INSERT INTO `wp_options` VALUES (70,'thread_comments','1','on');
INSERT INTO `wp_options` VALUES (71,'thread_comments_depth','5','on');
INSERT INTO `wp_options` VALUES (72,'page_comments','0','on');
INSERT INTO `wp_options` VALUES (73,'comments_per_page','50','on');
INSERT INTO `wp_options` VALUES (74,'default_comments_page','newest','on');
INSERT INTO `wp_options` VALUES (75,'comment_order','asc','on');
INSERT INTO `wp_options` VALUES (76,'sticky_posts','a:0:{}','on');
INSERT INTO `wp_options` VALUES (77,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (78,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (79,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (80,'uninstall_plugins','a:0:{}','off');
INSERT INTO `wp_options` VALUES (81,'timezone_string','','on');
INSERT INTO `wp_options` VALUES (82,'page_for_posts','47','on');
INSERT INTO `wp_options` VALUES (83,'page_on_front','49','on');
INSERT INTO `wp_options` VALUES (84,'default_post_format','0','on');
INSERT INTO `wp_options` VALUES (85,'link_manager_enabled','0','on');
INSERT INTO `wp_options` VALUES (86,'finished_splitting_shared_terms','1','on');
INSERT INTO `wp_options` VALUES (87,'site_icon','0','on');
INSERT INTO `wp_options` VALUES (88,'medium_large_size_w','768','on');
INSERT INTO `wp_options` VALUES (89,'medium_large_size_h','0','on');
INSERT INTO `wp_options` VALUES (90,'wp_page_for_privacy_policy','3','on');
INSERT INTO `wp_options` VALUES (91,'show_comments_cookies_opt_in','1','on');
INSERT INTO `wp_options` VALUES (92,'admin_email_lifespan','1740504887','on');
INSERT INTO `wp_options` VALUES (93,'disallowed_keys','','off');
INSERT INTO `wp_options` VALUES (94,'comment_previously_approved','1','on');
INSERT INTO `wp_options` VALUES (95,'auto_plugin_theme_update_emails','a:0:{}','off');
INSERT INTO `wp_options` VALUES (96,'auto_update_core_dev','enabled','on');
INSERT INTO `wp_options` VALUES (97,'auto_update_core_minor','enabled','on');
INSERT INTO `wp_options` VALUES (98,'auto_update_core_major','enabled','on');
INSERT INTO `wp_options` VALUES (99,'wp_force_deactivated_plugins','a:0:{}','off');
INSERT INTO `wp_options` VALUES (100,'wp_attachment_pages_enabled','0','on');
INSERT INTO `wp_options` VALUES (101,'initial_db_version','57155','on');
INSERT INTO `wp_options` VALUES (102,'wp_user_roles','a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}','auto');
INSERT INTO `wp_options` VALUES (103,'fresh_site','0','off');
INSERT INTO `wp_options` VALUES (104,'user_count','1','off');
INSERT INTO `wp_options` VALUES (105,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (106,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto');
INSERT INTO `wp_options` VALUES (107,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (108,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (109,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (110,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (111,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (112,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (113,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (114,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (115,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (116,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (117,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (118,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (119,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (120,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (121,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"6.6.1\";s:5:\"files\";a:496:{i:0;s:23:\"archives/editor-rtl.css\";i:1;s:27:\"archives/editor-rtl.min.css\";i:2;s:19:\"archives/editor.css\";i:3;s:23:\"archives/editor.min.css\";i:4;s:22:\"archives/style-rtl.css\";i:5;s:26:\"archives/style-rtl.min.css\";i:6;s:18:\"archives/style.css\";i:7;s:22:\"archives/style.min.css\";i:8;s:20:\"audio/editor-rtl.css\";i:9;s:24:\"audio/editor-rtl.min.css\";i:10;s:16:\"audio/editor.css\";i:11;s:20:\"audio/editor.min.css\";i:12;s:19:\"audio/style-rtl.css\";i:13;s:23:\"audio/style-rtl.min.css\";i:14;s:15:\"audio/style.css\";i:15;s:19:\"audio/style.min.css\";i:16;s:19:\"audio/theme-rtl.css\";i:17;s:23:\"audio/theme-rtl.min.css\";i:18;s:15:\"audio/theme.css\";i:19;s:19:\"audio/theme.min.css\";i:20;s:21:\"avatar/editor-rtl.css\";i:21;s:25:\"avatar/editor-rtl.min.css\";i:22;s:17:\"avatar/editor.css\";i:23;s:21:\"avatar/editor.min.css\";i:24;s:20:\"avatar/style-rtl.css\";i:25;s:24:\"avatar/style-rtl.min.css\";i:26;s:16:\"avatar/style.css\";i:27;s:20:\"avatar/style.min.css\";i:28;s:21:\"button/editor-rtl.css\";i:29;s:25:\"button/editor-rtl.min.css\";i:30;s:17:\"button/editor.css\";i:31;s:21:\"button/editor.min.css\";i:32;s:20:\"button/style-rtl.css\";i:33;s:24:\"button/style-rtl.min.css\";i:34;s:16:\"button/style.css\";i:35;s:20:\"button/style.min.css\";i:36;s:22:\"buttons/editor-rtl.css\";i:37;s:26:\"buttons/editor-rtl.min.css\";i:38;s:18:\"buttons/editor.css\";i:39;s:22:\"buttons/editor.min.css\";i:40;s:21:\"buttons/style-rtl.css\";i:41;s:25:\"buttons/style-rtl.min.css\";i:42;s:17:\"buttons/style.css\";i:43;s:21:\"buttons/style.min.css\";i:44;s:22:\"calendar/style-rtl.css\";i:45;s:26:\"calendar/style-rtl.min.css\";i:46;s:18:\"calendar/style.css\";i:47;s:22:\"calendar/style.min.css\";i:48;s:25:\"categories/editor-rtl.css\";i:49;s:29:\"categories/editor-rtl.min.css\";i:50;s:21:\"categories/editor.css\";i:51;s:25:\"categories/editor.min.css\";i:52;s:24:\"categories/style-rtl.css\";i:53;s:28:\"categories/style-rtl.min.css\";i:54;s:20:\"categories/style.css\";i:55;s:24:\"categories/style.min.css\";i:56;s:19:\"code/editor-rtl.css\";i:57;s:23:\"code/editor-rtl.min.css\";i:58;s:15:\"code/editor.css\";i:59;s:19:\"code/editor.min.css\";i:60;s:18:\"code/style-rtl.css\";i:61;s:22:\"code/style-rtl.min.css\";i:62;s:14:\"code/style.css\";i:63;s:18:\"code/style.min.css\";i:64;s:18:\"code/theme-rtl.css\";i:65;s:22:\"code/theme-rtl.min.css\";i:66;s:14:\"code/theme.css\";i:67;s:18:\"code/theme.min.css\";i:68;s:22:\"columns/editor-rtl.css\";i:69;s:26:\"columns/editor-rtl.min.css\";i:70;s:18:\"columns/editor.css\";i:71;s:22:\"columns/editor.min.css\";i:72;s:21:\"columns/style-rtl.css\";i:73;s:25:\"columns/style-rtl.min.css\";i:74;s:17:\"columns/style.css\";i:75;s:21:\"columns/style.min.css\";i:76;s:29:\"comment-content/style-rtl.css\";i:77;s:33:\"comment-content/style-rtl.min.css\";i:78;s:25:\"comment-content/style.css\";i:79;s:29:\"comment-content/style.min.css\";i:80;s:30:\"comment-template/style-rtl.css\";i:81;s:34:\"comment-template/style-rtl.min.css\";i:82;s:26:\"comment-template/style.css\";i:83;s:30:\"comment-template/style.min.css\";i:84;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:85;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:86;s:38:\"comments-pagination-numbers/editor.css\";i:87;s:42:\"comments-pagination-numbers/editor.min.css\";i:88;s:34:\"comments-pagination/editor-rtl.css\";i:89;s:38:\"comments-pagination/editor-rtl.min.css\";i:90;s:30:\"comments-pagination/editor.css\";i:91;s:34:\"comments-pagination/editor.min.css\";i:92;s:33:\"comments-pagination/style-rtl.css\";i:93;s:37:\"comments-pagination/style-rtl.min.css\";i:94;s:29:\"comments-pagination/style.css\";i:95;s:33:\"comments-pagination/style.min.css\";i:96;s:29:\"comments-title/editor-rtl.css\";i:97;s:33:\"comments-title/editor-rtl.min.css\";i:98;s:25:\"comments-title/editor.css\";i:99;s:29:\"comments-title/editor.min.css\";i:100;s:23:\"comments/editor-rtl.css\";i:101;s:27:\"comments/editor-rtl.min.css\";i:102;s:19:\"comments/editor.css\";i:103;s:23:\"comments/editor.min.css\";i:104;s:22:\"comments/style-rtl.css\";i:105;s:26:\"comments/style-rtl.min.css\";i:106;s:18:\"comments/style.css\";i:107;s:22:\"comments/style.min.css\";i:108;s:20:\"cover/editor-rtl.css\";i:109;s:24:\"cover/editor-rtl.min.css\";i:110;s:16:\"cover/editor.css\";i:111;s:20:\"cover/editor.min.css\";i:112;s:19:\"cover/style-rtl.css\";i:113;s:23:\"cover/style-rtl.min.css\";i:114;s:15:\"cover/style.css\";i:115;s:19:\"cover/style.min.css\";i:116;s:22:\"details/editor-rtl.css\";i:117;s:26:\"details/editor-rtl.min.css\";i:118;s:18:\"details/editor.css\";i:119;s:22:\"details/editor.min.css\";i:120;s:21:\"details/style-rtl.css\";i:121;s:25:\"details/style-rtl.min.css\";i:122;s:17:\"details/style.css\";i:123;s:21:\"details/style.min.css\";i:124;s:20:\"embed/editor-rtl.css\";i:125;s:24:\"embed/editor-rtl.min.css\";i:126;s:16:\"embed/editor.css\";i:127;s:20:\"embed/editor.min.css\";i:128;s:19:\"embed/style-rtl.css\";i:129;s:23:\"embed/style-rtl.min.css\";i:130;s:15:\"embed/style.css\";i:131;s:19:\"embed/style.min.css\";i:132;s:19:\"embed/theme-rtl.css\";i:133;s:23:\"embed/theme-rtl.min.css\";i:134;s:15:\"embed/theme.css\";i:135;s:19:\"embed/theme.min.css\";i:136;s:19:\"file/editor-rtl.css\";i:137;s:23:\"file/editor-rtl.min.css\";i:138;s:15:\"file/editor.css\";i:139;s:19:\"file/editor.min.css\";i:140;s:18:\"file/style-rtl.css\";i:141;s:22:\"file/style-rtl.min.css\";i:142;s:14:\"file/style.css\";i:143;s:18:\"file/style.min.css\";i:144;s:23:\"footnotes/style-rtl.css\";i:145;s:27:\"footnotes/style-rtl.min.css\";i:146;s:19:\"footnotes/style.css\";i:147;s:23:\"footnotes/style.min.css\";i:148;s:23:\"freeform/editor-rtl.css\";i:149;s:27:\"freeform/editor-rtl.min.css\";i:150;s:19:\"freeform/editor.css\";i:151;s:23:\"freeform/editor.min.css\";i:152;s:22:\"gallery/editor-rtl.css\";i:153;s:26:\"gallery/editor-rtl.min.css\";i:154;s:18:\"gallery/editor.css\";i:155;s:22:\"gallery/editor.min.css\";i:156;s:21:\"gallery/style-rtl.css\";i:157;s:25:\"gallery/style-rtl.min.css\";i:158;s:17:\"gallery/style.css\";i:159;s:21:\"gallery/style.min.css\";i:160;s:21:\"gallery/theme-rtl.css\";i:161;s:25:\"gallery/theme-rtl.min.css\";i:162;s:17:\"gallery/theme.css\";i:163;s:21:\"gallery/theme.min.css\";i:164;s:20:\"group/editor-rtl.css\";i:165;s:24:\"group/editor-rtl.min.css\";i:166;s:16:\"group/editor.css\";i:167;s:20:\"group/editor.min.css\";i:168;s:19:\"group/style-rtl.css\";i:169;s:23:\"group/style-rtl.min.css\";i:170;s:15:\"group/style.css\";i:171;s:19:\"group/style.min.css\";i:172;s:19:\"group/theme-rtl.css\";i:173;s:23:\"group/theme-rtl.min.css\";i:174;s:15:\"group/theme.css\";i:175;s:19:\"group/theme.min.css\";i:176;s:21:\"heading/style-rtl.css\";i:177;s:25:\"heading/style-rtl.min.css\";i:178;s:17:\"heading/style.css\";i:179;s:21:\"heading/style.min.css\";i:180;s:19:\"html/editor-rtl.css\";i:181;s:23:\"html/editor-rtl.min.css\";i:182;s:15:\"html/editor.css\";i:183;s:19:\"html/editor.min.css\";i:184;s:20:\"image/editor-rtl.css\";i:185;s:24:\"image/editor-rtl.min.css\";i:186;s:16:\"image/editor.css\";i:187;s:20:\"image/editor.min.css\";i:188;s:19:\"image/style-rtl.css\";i:189;s:23:\"image/style-rtl.min.css\";i:190;s:15:\"image/style.css\";i:191;s:19:\"image/style.min.css\";i:192;s:19:\"image/theme-rtl.css\";i:193;s:23:\"image/theme-rtl.min.css\";i:194;s:15:\"image/theme.css\";i:195;s:19:\"image/theme.min.css\";i:196;s:29:\"latest-comments/style-rtl.css\";i:197;s:33:\"latest-comments/style-rtl.min.css\";i:198;s:25:\"latest-comments/style.css\";i:199;s:29:\"latest-comments/style.min.css\";i:200;s:27:\"latest-posts/editor-rtl.css\";i:201;s:31:\"latest-posts/editor-rtl.min.css\";i:202;s:23:\"latest-posts/editor.css\";i:203;s:27:\"latest-posts/editor.min.css\";i:204;s:26:\"latest-posts/style-rtl.css\";i:205;s:30:\"latest-posts/style-rtl.min.css\";i:206;s:22:\"latest-posts/style.css\";i:207;s:26:\"latest-posts/style.min.css\";i:208;s:18:\"list/style-rtl.css\";i:209;s:22:\"list/style-rtl.min.css\";i:210;s:14:\"list/style.css\";i:211;s:18:\"list/style.min.css\";i:212;s:25:\"media-text/editor-rtl.css\";i:213;s:29:\"media-text/editor-rtl.min.css\";i:214;s:21:\"media-text/editor.css\";i:215;s:25:\"media-text/editor.min.css\";i:216;s:24:\"media-text/style-rtl.css\";i:217;s:28:\"media-text/style-rtl.min.css\";i:218;s:20:\"media-text/style.css\";i:219;s:24:\"media-text/style.min.css\";i:220;s:19:\"more/editor-rtl.css\";i:221;s:23:\"more/editor-rtl.min.css\";i:222;s:15:\"more/editor.css\";i:223;s:19:\"more/editor.min.css\";i:224;s:30:\"navigation-link/editor-rtl.css\";i:225;s:34:\"navigation-link/editor-rtl.min.css\";i:226;s:26:\"navigation-link/editor.css\";i:227;s:30:\"navigation-link/editor.min.css\";i:228;s:29:\"navigation-link/style-rtl.css\";i:229;s:33:\"navigation-link/style-rtl.min.css\";i:230;s:25:\"navigation-link/style.css\";i:231;s:29:\"navigation-link/style.min.css\";i:232;s:33:\"navigation-submenu/editor-rtl.css\";i:233;s:37:\"navigation-submenu/editor-rtl.min.css\";i:234;s:29:\"navigation-submenu/editor.css\";i:235;s:33:\"navigation-submenu/editor.min.css\";i:236;s:25:\"navigation/editor-rtl.css\";i:237;s:29:\"navigation/editor-rtl.min.css\";i:238;s:21:\"navigation/editor.css\";i:239;s:25:\"navigation/editor.min.css\";i:240;s:24:\"navigation/style-rtl.css\";i:241;s:28:\"navigation/style-rtl.min.css\";i:242;s:20:\"navigation/style.css\";i:243;s:24:\"navigation/style.min.css\";i:244;s:23:\"nextpage/editor-rtl.css\";i:245;s:27:\"nextpage/editor-rtl.min.css\";i:246;s:19:\"nextpage/editor.css\";i:247;s:23:\"nextpage/editor.min.css\";i:248;s:24:\"page-list/editor-rtl.css\";i:249;s:28:\"page-list/editor-rtl.min.css\";i:250;s:20:\"page-list/editor.css\";i:251;s:24:\"page-list/editor.min.css\";i:252;s:23:\"page-list/style-rtl.css\";i:253;s:27:\"page-list/style-rtl.min.css\";i:254;s:19:\"page-list/style.css\";i:255;s:23:\"page-list/style.min.css\";i:256;s:24:\"paragraph/editor-rtl.css\";i:257;s:28:\"paragraph/editor-rtl.min.css\";i:258;s:20:\"paragraph/editor.css\";i:259;s:24:\"paragraph/editor.min.css\";i:260;s:23:\"paragraph/style-rtl.css\";i:261;s:27:\"paragraph/style-rtl.min.css\";i:262;s:19:\"paragraph/style.css\";i:263;s:23:\"paragraph/style.min.css\";i:264;s:25:\"post-author/style-rtl.css\";i:265;s:29:\"post-author/style-rtl.min.css\";i:266;s:21:\"post-author/style.css\";i:267;s:25:\"post-author/style.min.css\";i:268;s:33:\"post-comments-form/editor-rtl.css\";i:269;s:37:\"post-comments-form/editor-rtl.min.css\";i:270;s:29:\"post-comments-form/editor.css\";i:271;s:33:\"post-comments-form/editor.min.css\";i:272;s:32:\"post-comments-form/style-rtl.css\";i:273;s:36:\"post-comments-form/style-rtl.min.css\";i:274;s:28:\"post-comments-form/style.css\";i:275;s:32:\"post-comments-form/style.min.css\";i:276;s:27:\"post-content/editor-rtl.css\";i:277;s:31:\"post-content/editor-rtl.min.css\";i:278;s:23:\"post-content/editor.css\";i:279;s:27:\"post-content/editor.min.css\";i:280;s:23:\"post-date/style-rtl.css\";i:281;s:27:\"post-date/style-rtl.min.css\";i:282;s:19:\"post-date/style.css\";i:283;s:23:\"post-date/style.min.css\";i:284;s:27:\"post-excerpt/editor-rtl.css\";i:285;s:31:\"post-excerpt/editor-rtl.min.css\";i:286;s:23:\"post-excerpt/editor.css\";i:287;s:27:\"post-excerpt/editor.min.css\";i:288;s:26:\"post-excerpt/style-rtl.css\";i:289;s:30:\"post-excerpt/style-rtl.min.css\";i:290;s:22:\"post-excerpt/style.css\";i:291;s:26:\"post-excerpt/style.min.css\";i:292;s:34:\"post-featured-image/editor-rtl.css\";i:293;s:38:\"post-featured-image/editor-rtl.min.css\";i:294;s:30:\"post-featured-image/editor.css\";i:295;s:34:\"post-featured-image/editor.min.css\";i:296;s:33:\"post-featured-image/style-rtl.css\";i:297;s:37:\"post-featured-image/style-rtl.min.css\";i:298;s:29:\"post-featured-image/style.css\";i:299;s:33:\"post-featured-image/style.min.css\";i:300;s:34:\"post-navigation-link/style-rtl.css\";i:301;s:38:\"post-navigation-link/style-rtl.min.css\";i:302;s:30:\"post-navigation-link/style.css\";i:303;s:34:\"post-navigation-link/style.min.css\";i:304;s:28:\"post-template/editor-rtl.css\";i:305;s:32:\"post-template/editor-rtl.min.css\";i:306;s:24:\"post-template/editor.css\";i:307;s:28:\"post-template/editor.min.css\";i:308;s:27:\"post-template/style-rtl.css\";i:309;s:31:\"post-template/style-rtl.min.css\";i:310;s:23:\"post-template/style.css\";i:311;s:27:\"post-template/style.min.css\";i:312;s:24:\"post-terms/style-rtl.css\";i:313;s:28:\"post-terms/style-rtl.min.css\";i:314;s:20:\"post-terms/style.css\";i:315;s:24:\"post-terms/style.min.css\";i:316;s:24:\"post-title/style-rtl.css\";i:317;s:28:\"post-title/style-rtl.min.css\";i:318;s:20:\"post-title/style.css\";i:319;s:24:\"post-title/style.min.css\";i:320;s:26:\"preformatted/style-rtl.css\";i:321;s:30:\"preformatted/style-rtl.min.css\";i:322;s:22:\"preformatted/style.css\";i:323;s:26:\"preformatted/style.min.css\";i:324;s:24:\"pullquote/editor-rtl.css\";i:325;s:28:\"pullquote/editor-rtl.min.css\";i:326;s:20:\"pullquote/editor.css\";i:327;s:24:\"pullquote/editor.min.css\";i:328;s:23:\"pullquote/style-rtl.css\";i:329;s:27:\"pullquote/style-rtl.min.css\";i:330;s:19:\"pullquote/style.css\";i:331;s:23:\"pullquote/style.min.css\";i:332;s:23:\"pullquote/theme-rtl.css\";i:333;s:27:\"pullquote/theme-rtl.min.css\";i:334;s:19:\"pullquote/theme.css\";i:335;s:23:\"pullquote/theme.min.css\";i:336;s:39:\"query-pagination-numbers/editor-rtl.css\";i:337;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:338;s:35:\"query-pagination-numbers/editor.css\";i:339;s:39:\"query-pagination-numbers/editor.min.css\";i:340;s:31:\"query-pagination/editor-rtl.css\";i:341;s:35:\"query-pagination/editor-rtl.min.css\";i:342;s:27:\"query-pagination/editor.css\";i:343;s:31:\"query-pagination/editor.min.css\";i:344;s:30:\"query-pagination/style-rtl.css\";i:345;s:34:\"query-pagination/style-rtl.min.css\";i:346;s:26:\"query-pagination/style.css\";i:347;s:30:\"query-pagination/style.min.css\";i:348;s:25:\"query-title/style-rtl.css\";i:349;s:29:\"query-title/style-rtl.min.css\";i:350;s:21:\"query-title/style.css\";i:351;s:25:\"query-title/style.min.css\";i:352;s:20:\"query/editor-rtl.css\";i:353;s:24:\"query/editor-rtl.min.css\";i:354;s:16:\"query/editor.css\";i:355;s:20:\"query/editor.min.css\";i:356;s:19:\"quote/style-rtl.css\";i:357;s:23:\"quote/style-rtl.min.css\";i:358;s:15:\"quote/style.css\";i:359;s:19:\"quote/style.min.css\";i:360;s:19:\"quote/theme-rtl.css\";i:361;s:23:\"quote/theme-rtl.min.css\";i:362;s:15:\"quote/theme.css\";i:363;s:19:\"quote/theme.min.css\";i:364;s:23:\"read-more/style-rtl.css\";i:365;s:27:\"read-more/style-rtl.min.css\";i:366;s:19:\"read-more/style.css\";i:367;s:23:\"read-more/style.min.css\";i:368;s:18:\"rss/editor-rtl.css\";i:369;s:22:\"rss/editor-rtl.min.css\";i:370;s:14:\"rss/editor.css\";i:371;s:18:\"rss/editor.min.css\";i:372;s:17:\"rss/style-rtl.css\";i:373;s:21:\"rss/style-rtl.min.css\";i:374;s:13:\"rss/style.css\";i:375;s:17:\"rss/style.min.css\";i:376;s:21:\"search/editor-rtl.css\";i:377;s:25:\"search/editor-rtl.min.css\";i:378;s:17:\"search/editor.css\";i:379;s:21:\"search/editor.min.css\";i:380;s:20:\"search/style-rtl.css\";i:381;s:24:\"search/style-rtl.min.css\";i:382;s:16:\"search/style.css\";i:383;s:20:\"search/style.min.css\";i:384;s:20:\"search/theme-rtl.css\";i:385;s:24:\"search/theme-rtl.min.css\";i:386;s:16:\"search/theme.css\";i:387;s:20:\"search/theme.min.css\";i:388;s:24:\"separator/editor-rtl.css\";i:389;s:28:\"separator/editor-rtl.min.css\";i:390;s:20:\"separator/editor.css\";i:391;s:24:\"separator/editor.min.css\";i:392;s:23:\"separator/style-rtl.css\";i:393;s:27:\"separator/style-rtl.min.css\";i:394;s:19:\"separator/style.css\";i:395;s:23:\"separator/style.min.css\";i:396;s:23:\"separator/theme-rtl.css\";i:397;s:27:\"separator/theme-rtl.min.css\";i:398;s:19:\"separator/theme.css\";i:399;s:23:\"separator/theme.min.css\";i:400;s:24:\"shortcode/editor-rtl.css\";i:401;s:28:\"shortcode/editor-rtl.min.css\";i:402;s:20:\"shortcode/editor.css\";i:403;s:24:\"shortcode/editor.min.css\";i:404;s:24:\"site-logo/editor-rtl.css\";i:405;s:28:\"site-logo/editor-rtl.min.css\";i:406;s:20:\"site-logo/editor.css\";i:407;s:24:\"site-logo/editor.min.css\";i:408;s:23:\"site-logo/style-rtl.css\";i:409;s:27:\"site-logo/style-rtl.min.css\";i:410;s:19:\"site-logo/style.css\";i:411;s:23:\"site-logo/style.min.css\";i:412;s:27:\"site-tagline/editor-rtl.css\";i:413;s:31:\"site-tagline/editor-rtl.min.css\";i:414;s:23:\"site-tagline/editor.css\";i:415;s:27:\"site-tagline/editor.min.css\";i:416;s:25:\"site-title/editor-rtl.css\";i:417;s:29:\"site-title/editor-rtl.min.css\";i:418;s:21:\"site-title/editor.css\";i:419;s:25:\"site-title/editor.min.css\";i:420;s:24:\"site-title/style-rtl.css\";i:421;s:28:\"site-title/style-rtl.min.css\";i:422;s:20:\"site-title/style.css\";i:423;s:24:\"site-title/style.min.css\";i:424;s:26:\"social-link/editor-rtl.css\";i:425;s:30:\"social-link/editor-rtl.min.css\";i:426;s:22:\"social-link/editor.css\";i:427;s:26:\"social-link/editor.min.css\";i:428;s:27:\"social-links/editor-rtl.css\";i:429;s:31:\"social-links/editor-rtl.min.css\";i:430;s:23:\"social-links/editor.css\";i:431;s:27:\"social-links/editor.min.css\";i:432;s:26:\"social-links/style-rtl.css\";i:433;s:30:\"social-links/style-rtl.min.css\";i:434;s:22:\"social-links/style.css\";i:435;s:26:\"social-links/style.min.css\";i:436;s:21:\"spacer/editor-rtl.css\";i:437;s:25:\"spacer/editor-rtl.min.css\";i:438;s:17:\"spacer/editor.css\";i:439;s:21:\"spacer/editor.min.css\";i:440;s:20:\"spacer/style-rtl.css\";i:441;s:24:\"spacer/style-rtl.min.css\";i:442;s:16:\"spacer/style.css\";i:443;s:20:\"spacer/style.min.css\";i:444;s:20:\"table/editor-rtl.css\";i:445;s:24:\"table/editor-rtl.min.css\";i:446;s:16:\"table/editor.css\";i:447;s:20:\"table/editor.min.css\";i:448;s:19:\"table/style-rtl.css\";i:449;s:23:\"table/style-rtl.min.css\";i:450;s:15:\"table/style.css\";i:451;s:19:\"table/style.min.css\";i:452;s:19:\"table/theme-rtl.css\";i:453;s:23:\"table/theme-rtl.min.css\";i:454;s:15:\"table/theme.css\";i:455;s:19:\"table/theme.min.css\";i:456;s:23:\"tag-cloud/style-rtl.css\";i:457;s:27:\"tag-cloud/style-rtl.min.css\";i:458;s:19:\"tag-cloud/style.css\";i:459;s:23:\"tag-cloud/style.min.css\";i:460;s:28:\"template-part/editor-rtl.css\";i:461;s:32:\"template-part/editor-rtl.min.css\";i:462;s:24:\"template-part/editor.css\";i:463;s:28:\"template-part/editor.min.css\";i:464;s:27:\"template-part/theme-rtl.css\";i:465;s:31:\"template-part/theme-rtl.min.css\";i:466;s:23:\"template-part/theme.css\";i:467;s:27:\"template-part/theme.min.css\";i:468;s:30:\"term-description/style-rtl.css\";i:469;s:34:\"term-description/style-rtl.min.css\";i:470;s:26:\"term-description/style.css\";i:471;s:30:\"term-description/style.min.css\";i:472;s:27:\"text-columns/editor-rtl.css\";i:473;s:31:\"text-columns/editor-rtl.min.css\";i:474;s:23:\"text-columns/editor.css\";i:475;s:27:\"text-columns/editor.min.css\";i:476;s:26:\"text-columns/style-rtl.css\";i:477;s:30:\"text-columns/style-rtl.min.css\";i:478;s:22:\"text-columns/style.css\";i:479;s:26:\"text-columns/style.min.css\";i:480;s:19:\"verse/style-rtl.css\";i:481;s:23:\"verse/style-rtl.min.css\";i:482;s:15:\"verse/style.css\";i:483;s:19:\"verse/style.min.css\";i:484;s:20:\"video/editor-rtl.css\";i:485;s:24:\"video/editor-rtl.min.css\";i:486;s:16:\"video/editor.css\";i:487;s:20:\"video/editor.min.css\";i:488;s:19:\"video/style-rtl.css\";i:489;s:23:\"video/style-rtl.min.css\";i:490;s:15:\"video/style.css\";i:491;s:19:\"video/style.min.css\";i:492;s:19:\"video/theme-rtl.css\";i:493;s:23:\"video/theme-rtl.min.css\";i:494;s:15:\"video/theme.css\";i:495;s:19:\"video/theme.min.css\";}}','on');
INSERT INTO `wp_options` VALUES (125,'recovery_keys','a:0:{}','off');
INSERT INTO `wp_options` VALUES (127,'theme_mods_twentytwentyfour','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1724955219;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (153,'finished_updating_comment_type','1','auto');
INSERT INTO `wp_options` VALUES (158,'current_theme','WP Learning Site','auto');
INSERT INTO `wp_options` VALUES (159,'theme_mods_wp-learning-site-theme','a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:9:{s:18:\"headerMenuLocation\";i:3;s:22:\"leftFooterMenuLocation\";i:4;s:26:\"RightFooterMenuLocationOne\";i:5;s:26:\"rightFooterMenuLocationOne\";i:5;s:23:\"rightFooterMenuLocation\";i:5;s:24:\"linkstFooterMenuLocation\";i:5;s:23:\"pagesFooterMenuLocation\";i:4;s:24:\"policyFooterMenuLocation\";i:10;s:23:\"linksFooterMenuLocation\";i:5;}s:18:\"custom_css_post_id\";i:-1;}','on');
INSERT INTO `wp_options` VALUES (160,'theme_switched','','auto');
INSERT INTO `wp_options` VALUES (176,'wp_calendar_block_has_published_posts','1','auto');
INSERT INTO `wp_options` VALUES (190,'_transient_health-check-site-status-result','{\"good\":17,\"recommended\":1,\"critical\":2}','on');
INSERT INTO `wp_options` VALUES (219,'nav_menu_options','a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (391,'auto_core_update_notified','a:4:{s:4:\"type\";s:7:\"success\";s:5:\"email\";s:24:\"dev-email@wpengine.local\";s:7:\"version\";s:5:\"6.7.1\";s:9:\"timestamp\";i:1732790138;}','off');
INSERT INTO `wp_options` VALUES (438,'WPLANG','pl_PL','auto');
INSERT INTO `wp_options` VALUES (439,'new_admin_email','dev-email@wpengine.local','auto');
INSERT INTO `wp_options` VALUES (461,'category_children','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (618,'_site_transient_wp_plugin_dependencies_plugin_data','a:0:{}','off');
INSERT INTO `wp_options` VALUES (619,'recently_activated','a:0:{}','off');
INSERT INTO `wp_options` VALUES (626,'acf_first_activated_version','6.3.6','on');
INSERT INTO `wp_options` VALUES (627,'acf_site_health','{\"version\":\"6.3.9\",\"plugin_type\":\"Free\",\"wp_version\":\"6.7\",\"mysql_version\":\"8.0.16\",\"is_multisite\":false,\"active_theme\":{\"name\":\"wp-learning-site-theme\",\"version\":false,\"theme_uri\":false,\"stylesheet\":false},\"active_plugins\":{\"advanced-custom-fields\\/acf.php\":{\"name\":\"Secure Custom Fields\",\"version\":\"6.3.9\",\"plugin_uri\":\"http:\\/\\/wordpress.org\\/plugins\\/advanced-custom-fields\\/\"}},\"ui_field_groups\":\"1\",\"php_field_groups\":\"0\",\"json_field_groups\":\"0\",\"rest_field_groups\":\"0\",\"number_of_fields_by_type\":{\"text\":2,\"number\":5,\"true_false\":2,\"select\":1,\"image\":1},\"number_of_third_party_fields_by_type\":[],\"post_types_enabled\":true,\"ui_post_types\":\"4\",\"json_post_types\":\"0\",\"ui_taxonomies\":\"3\",\"json_taxonomies\":\"0\",\"rest_api_format\":\"light\",\"admin_ui_enabled\":true,\"field_type-modal_enabled\":true,\"field_settings_tabs_enabled\":false,\"shortcode_enabled\":false,\"registered_acf_forms\":\"0\",\"json_save_paths\":1,\"json_load_paths\":1,\"event_first_activated\":1726844647,\"event_first_created_field_group\":1726845464,\"last_updated\":1732790139}','off');
INSERT INTO `wp_options` VALUES (629,'acf_version','6.3.9','auto');
INSERT INTO `wp_options` VALUES (679,'recovery_mode_email_last_sent','1726913817','auto');
INSERT INTO `wp_options` VALUES (1434,'db_upgraded','1','auto');
INSERT INTO `wp_options` VALUES (1435,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"b4048046d7659f836e9ec38bfbc75704\";s:6:\"blocks\";a:5:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on');
INSERT INTO `wp_options` VALUES (1487,'_site_transient_timeout_wp_theme_files_patterns-5d4871850184488178f08a4731f10fa5','1732791800','off');
INSERT INTO `wp_options` VALUES (1488,'_site_transient_wp_theme_files_patterns-5d4871850184488178f08a4731f10fa5','a:2:{s:7:\"version\";b:0;s:8:\"patterns\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (1490,'_site_transient_timeout_theme_roots','1732791924','off');
INSERT INTO `wp_options` VALUES (1491,'_site_transient_theme_roots','a:2:{s:16:\"twentytwentyfive\";s:7:\"/themes\";s:26:\"wp-learning-site-theme/css\";s:7:\"/themes\";}','off');
INSERT INTO `wp_options` VALUES (1495,'_site_transient_update_core','O:8:\"stdClass\":4:{s:7:\"updates\";a:3:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:7:\"upgrade\";s:8:\"download\";s:65:\"https://downloads.wordpress.org/release/pl_PL/wordpress-6.7.1.zip\";s:6:\"locale\";s:5:\"pl_PL\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:65:\"https://downloads.wordpress.org/release/pl_PL/wordpress-6.7.1.zip\";s:10:\"no_content\";s:0:\"\";s:11:\"new_bundled\";s:0:\"\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.7.1\";s:7:\"version\";s:5:\"6.7.1\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}i:1;O:8:\"stdClass\":10:{s:8:\"response\";s:7:\"upgrade\";s:8:\"download\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.7.1.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.7.1.zip\";s:10:\"no_content\";s:70:\"https://downloads.wordpress.org/release/wordpress-6.7.1-no-content.zip\";s:11:\"new_bundled\";s:71:\"https://downloads.wordpress.org/release/wordpress-6.7.1-new-bundled.zip\";s:7:\"partial\";s:69:\"https://downloads.wordpress.org/release/wordpress-6.7.1-partial-0.zip\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.7.1\";s:7:\"version\";s:5:\"6.7.1\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:3:\"6.7\";}i:2;O:8:\"stdClass\":11:{s:8:\"response\";s:10:\"autoupdate\";s:8:\"download\";s:51:\"https://downloads.w.org/release/wordpress-6.7.1.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:51:\"https://downloads.w.org/release/wordpress-6.7.1.zip\";s:10:\"no_content\";s:62:\"https://downloads.w.org/release/wordpress-6.7.1-no-content.zip\";s:11:\"new_bundled\";s:63:\"https://downloads.w.org/release/wordpress-6.7.1-new-bundled.zip\";s:7:\"partial\";s:61:\"https://downloads.w.org/release/wordpress-6.7.1-partial-0.zip\";s:8:\"rollback\";s:62:\"https://downloads.w.org/release/wordpress-6.7.1-rollback-0.zip\";}s:7:\"current\";s:5:\"6.7.1\";s:7:\"version\";s:5:\"6.7.1\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:3:\"6.7\";s:9:\"new_files\";s:0:\"\";}}s:12:\"last_checked\";i:1732790137;s:15:\"version_checked\";s:3:\"6.7\";s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (1496,'_site_transient_update_themes','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1732790137;s:7:\"checked\";a:1:{s:16:\"twentytwentyfive\";s:3:\"1.0\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:1:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.0\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.0.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}}s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (1497,'_site_transient_update_plugins','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1732790138;s:8:\"response\";a:1:{s:30:\"advanced-custom-fields/acf.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:36:\"w.org/plugins/advanced-custom-fields\";s:4:\"slug\";s:22:\"advanced-custom-fields\";s:6:\"plugin\";s:30:\"advanced-custom-fields/acf.php\";s:11:\"new_version\";s:8:\"6.3.10.2\";s:3:\"url\";s:53:\"https://wordpress.org/plugins/advanced-custom-fields/\";s:7:\"package\";s:74:\"https://downloads.wordpress.org/plugin/advanced-custom-fields.6.3.10.2.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3167679\";s:3:\"svg\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3167679\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:78:\"https://ps.w.org/advanced-custom-fields/assets/banner-1544x500.jpg?rev=3167679\";s:2:\"1x\";s:77:\"https://ps.w.org/advanced-custom-fields/assets/banner-772x250.jpg?rev=3167679\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.0\";s:6:\"tested\";s:5:\"6.6.2\";s:12:\"requires_php\";s:3:\"7.4\";s:16:\"requires_plugins\";a:0:{}}}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:0:{}s:7:\"checked\";a:1:{s:30:\"advanced-custom-fields/acf.php\";s:5:\"6.3.9\";}}','off');
INSERT INTO `wp_options` VALUES (1498,'_site_transient_timeout_php_check_1a31e573deff9bf63840fe4b3ef8afb9','1733394939','off');
INSERT INTO `wp_options` VALUES (1499,'_site_transient_php_check_1a31e573deff9bf63840fe4b3ef8afb9','a:5:{s:19:\"recommended_version\";s:3:\"7.4\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:1;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=801 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES (2,3,'_wp_page_template','default');
INSERT INTO `wp_postmeta` VALUES (3,1,'_edit_lock','1724954639:1');
INSERT INTO `wp_postmeta` VALUES (4,3,'_edit_lock','1726825516:1');
INSERT INTO `wp_postmeta` VALUES (5,7,'_edit_lock','1724957730:1');
INSERT INTO `wp_postmeta` VALUES (15,13,'_edit_lock','1726830358:1');
INSERT INTO `wp_postmeta` VALUES (16,15,'_edit_lock','1725632509:1');
INSERT INTO `wp_postmeta` VALUES (17,17,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (18,17,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (19,17,'_menu_item_object_id','17');
INSERT INTO `wp_postmeta` VALUES (20,17,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (21,17,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (22,17,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (23,17,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (24,17,'_menu_item_url','http://qcube.local/');
INSERT INTO `wp_postmeta` VALUES (25,17,'_menu_item_orphaned','1725633646');
INSERT INTO `wp_postmeta` VALUES (26,18,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (27,18,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (28,18,'_menu_item_object_id','15');
INSERT INTO `wp_postmeta` VALUES (29,18,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (30,18,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (31,18,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (32,18,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (33,18,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (34,18,'_menu_item_orphaned','1725633647');
INSERT INTO `wp_postmeta` VALUES (35,19,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (36,19,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (37,19,'_menu_item_object_id','13');
INSERT INTO `wp_postmeta` VALUES (38,19,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (39,19,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (40,19,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (41,19,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (42,19,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (43,19,'_menu_item_orphaned','1725633648');
INSERT INTO `wp_postmeta` VALUES (47,23,'_edit_lock','1726246020:1');
INSERT INTO `wp_postmeta` VALUES (48,25,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (49,25,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (50,25,'_menu_item_object_id','25');
INSERT INTO `wp_postmeta` VALUES (51,25,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (52,25,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (53,25,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (54,25,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (55,25,'_menu_item_url','http://qcube.local/');
INSERT INTO `wp_postmeta` VALUES (56,25,'_menu_item_orphaned','1725634189');
INSERT INTO `wp_postmeta` VALUES (57,26,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (58,26,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (59,26,'_menu_item_object_id','15');
INSERT INTO `wp_postmeta` VALUES (60,26,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (61,26,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (62,26,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (63,26,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (64,26,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (66,27,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (67,27,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (68,27,'_menu_item_object_id','13');
INSERT INTO `wp_postmeta` VALUES (69,27,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (70,27,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (71,27,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (72,27,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (73,27,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (93,30,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (94,30,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (95,30,'_menu_item_object_id','23');
INSERT INTO `wp_postmeta` VALUES (96,30,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (97,30,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (98,30,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (99,30,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (100,30,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (102,31,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (103,31,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (104,31,'_menu_item_object_id','31');
INSERT INTO `wp_postmeta` VALUES (105,31,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (106,31,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (107,31,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (108,31,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (109,31,'_menu_item_url','http://qcube.local/');
INSERT INTO `wp_postmeta` VALUES (111,32,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (112,32,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (113,32,'_menu_item_object_id','15');
INSERT INTO `wp_postmeta` VALUES (114,32,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (115,32,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (116,32,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (117,32,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (118,32,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (120,33,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (121,33,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (122,33,'_menu_item_object_id','13');
INSERT INTO `wp_postmeta` VALUES (123,33,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (124,33,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (125,33,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (126,33,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (127,33,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (129,34,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (130,34,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (131,34,'_menu_item_object_id','34');
INSERT INTO `wp_postmeta` VALUES (132,34,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (133,34,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (134,34,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (135,34,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (136,34,'_menu_item_url','https://facebook.com');
INSERT INTO `wp_postmeta` VALUES (138,35,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (139,35,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (140,35,'_menu_item_object_id','35');
INSERT INTO `wp_postmeta` VALUES (141,35,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (142,35,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (143,35,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (144,35,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (145,35,'_menu_item_url','https://youtube.com');
INSERT INTO `wp_postmeta` VALUES (147,36,'_menu_item_type','custom');
INSERT INTO `wp_postmeta` VALUES (148,36,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (149,36,'_menu_item_object_id','36');
INSERT INTO `wp_postmeta` VALUES (150,36,'_menu_item_object','custom');
INSERT INTO `wp_postmeta` VALUES (151,36,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (152,36,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (153,36,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (154,36,'_menu_item_url','https://instagram.com');
INSERT INTO `wp_postmeta` VALUES (168,44,'_edit_lock','1726237915:1');
INSERT INTO `wp_postmeta` VALUES (170,44,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (171,30,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (172,26,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (173,27,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (174,31,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (175,33,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (176,32,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (177,36,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (178,35,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (179,34,'_wp_old_date','2024-09-06');
INSERT INTO `wp_postmeta` VALUES (180,47,'_edit_lock','1730061312:1');
INSERT INTO `wp_postmeta` VALUES (181,47,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (182,49,'_edit_lock','1726478755:1');
INSERT INTO `wp_postmeta` VALUES (187,53,'_edit_lock','1726830366:1');
INSERT INTO `wp_postmeta` VALUES (188,53,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (189,55,'_edit_lock','1726237909:1');
INSERT INTO `wp_postmeta` VALUES (190,55,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (191,57,'_edit_lock','1726238095:1');
INSERT INTO `wp_postmeta` VALUES (192,57,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (197,61,'_edit_lock','1726304927:1');
INSERT INTO `wp_postmeta` VALUES (198,61,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (207,66,'_edit_lock','1726478741:1');
INSERT INTO `wp_postmeta` VALUES (210,49,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (220,27,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (221,26,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (222,30,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (241,72,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (242,72,'_menu_item_menu_item_parent','27');
INSERT INTO `wp_postmeta` VALUES (243,72,'_menu_item_object_id','53');
INSERT INTO `wp_postmeta` VALUES (244,72,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (245,72,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (246,72,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (247,72,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (248,72,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (259,74,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (260,74,'_menu_item_menu_item_parent','27');
INSERT INTO `wp_postmeta` VALUES (261,74,'_menu_item_object_id','47');
INSERT INTO `wp_postmeta` VALUES (262,74,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (263,74,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (264,74,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (265,74,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (266,74,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (268,75,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (269,75,'_menu_item_menu_item_parent','26');
INSERT INTO `wp_postmeta` VALUES (270,75,'_menu_item_object_id','55');
INSERT INTO `wp_postmeta` VALUES (271,75,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (272,75,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (273,75,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (274,75,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (275,75,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (277,76,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (278,76,'_menu_item_menu_item_parent','26');
INSERT INTO `wp_postmeta` VALUES (279,76,'_menu_item_object_id','44');
INSERT INTO `wp_postmeta` VALUES (280,76,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (281,76,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (282,76,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (283,76,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (284,76,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (286,31,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (287,33,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (288,32,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (289,36,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (290,35,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (291,34,'_wp_old_date','2024-09-07');
INSERT INTO `wp_postmeta` VALUES (292,27,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (293,74,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (294,72,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (295,26,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (296,75,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (297,76,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (298,30,'_wp_old_date','2024-09-16');
INSERT INTO `wp_postmeta` VALUES (299,3,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (300,83,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (301,83,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (302,83,'_menu_item_object_id','3');
INSERT INTO `wp_postmeta` VALUES (303,83,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (304,83,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (305,83,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (306,83,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (307,83,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (309,84,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (310,84,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (311,84,'_menu_item_object_id','23');
INSERT INTO `wp_postmeta` VALUES (312,84,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (313,84,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (314,84,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (315,84,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (316,84,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (325,94,'_menu_item_type','post_type_archive');
INSERT INTO `wp_postmeta` VALUES (326,94,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (327,94,'_menu_item_object_id','-30');
INSERT INTO `wp_postmeta` VALUES (328,94,'_menu_item_object','offer');
INSERT INTO `wp_postmeta` VALUES (329,94,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (330,94,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (331,94,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (332,94,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (335,96,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (336,96,'_edit_lock','1727106687:1');
INSERT INTO `wp_postmeta` VALUES (338,103,'_wp_attached_file','2024/09/sample_tank_img.png');
INSERT INTO `wp_postmeta` VALUES (339,103,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:881;s:6:\"height\";i:883;s:4:\"file\";s:27:\"2024/09/sample_tank_img.png\";s:8:\"filesize\";i:27173;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"sample_tank_img-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:16919;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"sample_tank_img-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6790;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"sample_tank_img-768x770.png\";s:5:\"width\";i:768;s:6:\"height\";i:770;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:55192;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (395,104,'_menu_item_type','post_type_archive');
INSERT INTO `wp_postmeta` VALUES (396,104,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (397,104,'_menu_item_object_id','-31');
INSERT INTO `wp_postmeta` VALUES (398,104,'_menu_item_object','offer');
INSERT INTO `wp_postmeta` VALUES (399,104,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (400,104,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (401,104,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (402,104,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (684,120,'_edit_lock','1726958527:1');
INSERT INTO `wp_postmeta` VALUES (685,120,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (686,120,'offer_title','Akwarium proste');
INSERT INTO `wp_postmeta` VALUES (687,120,'_offer_title','field_66ee9c0c6ec33');
INSERT INTO `wp_postmeta` VALUES (688,120,'offer_content','Akwarium proste ze szkła optiwhite. Silikon bezbarwny.');
INSERT INTO `wp_postmeta` VALUES (689,120,'_offer_content','field_66eea4cae8da6');
INSERT INTO `wp_postmeta` VALUES (690,120,'length','100');
INSERT INTO `wp_postmeta` VALUES (691,120,'_length','field_66ed8fe4887d2');
INSERT INTO `wp_postmeta` VALUES (692,120,'width','50');
INSERT INTO `wp_postmeta` VALUES (693,120,'_width','field_66ed9134887d3');
INSERT INTO `wp_postmeta` VALUES (694,120,'height','39');
INSERT INTO `wp_postmeta` VALUES (695,120,'_height','field_66ed914a887d4');
INSERT INTO `wp_postmeta` VALUES (696,120,'glass_thickness','10');
INSERT INTO `wp_postmeta` VALUES (697,120,'_glass_thickness','field_66ee90f2b5fdf');
INSERT INTO `wp_postmeta` VALUES (698,120,'availability','1');
INSERT INTO `wp_postmeta` VALUES (699,120,'_availability','field_66ed8f91887d1');
INSERT INTO `wp_postmeta` VALUES (700,120,'non-standard_shape','0');
INSERT INTO `wp_postmeta` VALUES (701,120,'_non-standard_shape','field_66ee8c78fc8ea');
INSERT INTO `wp_postmeta` VALUES (702,120,'tank_image','');
INSERT INTO `wp_postmeta` VALUES (703,120,'_tank_image','field_66ed8f08887d0');
INSERT INTO `wp_postmeta` VALUES (704,120,'capacity','195');
INSERT INTO `wp_postmeta` VALUES (705,120,'_capacity','field_66ee99da52cf4');
INSERT INTO `wp_postmeta` VALUES (706,121,'_edit_lock','1726958092:1');
INSERT INTO `wp_postmeta` VALUES (707,121,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (708,121,'offer_title','Akwarium panoramiczne');
INSERT INTO `wp_postmeta` VALUES (709,121,'_offer_title','field_66ee9c0c6ec33');
INSERT INTO `wp_postmeta` VALUES (710,121,'offer_content','Akwarium ze szkła float z przednią panoramiczną szybą. Szerokość na środku wynosi 40cm. ');
INSERT INTO `wp_postmeta` VALUES (711,121,'_offer_content','field_66eea4cae8da6');
INSERT INTO `wp_postmeta` VALUES (712,121,'length','50');
INSERT INTO `wp_postmeta` VALUES (713,121,'_length','field_66ed8fe4887d2');
INSERT INTO `wp_postmeta` VALUES (714,121,'width','30');
INSERT INTO `wp_postmeta` VALUES (715,121,'_width','field_66ed9134887d3');
INSERT INTO `wp_postmeta` VALUES (716,121,'height','25');
INSERT INTO `wp_postmeta` VALUES (717,121,'_height','field_66ed914a887d4');
INSERT INTO `wp_postmeta` VALUES (718,121,'glass_thickness','5');
INSERT INTO `wp_postmeta` VALUES (719,121,'_glass_thickness','field_66ee90f2b5fdf');
INSERT INTO `wp_postmeta` VALUES (720,121,'availability','1');
INSERT INTO `wp_postmeta` VALUES (721,121,'_availability','field_66ed8f91887d1');
INSERT INTO `wp_postmeta` VALUES (722,121,'non-standard_shape','1');
INSERT INTO `wp_postmeta` VALUES (723,121,'_non-standard_shape','field_66ee8c78fc8ea');
INSERT INTO `wp_postmeta` VALUES (724,121,'tank_type','panoramiczny.');
INSERT INTO `wp_postmeta` VALUES (725,121,'_tank_type','field_66eea5679c1ee');
INSERT INTO `wp_postmeta` VALUES (726,121,'tank_image','');
INSERT INTO `wp_postmeta` VALUES (727,121,'_tank_image','field_66ed8f08887d0');
INSERT INTO `wp_postmeta` VALUES (728,121,'capacity','40');
INSERT INTO `wp_postmeta` VALUES (729,121,'_capacity','field_66ee99da52cf4');
INSERT INTO `wp_postmeta` VALUES (730,122,'_edit_lock','1726959094:1');
INSERT INTO `wp_postmeta` VALUES (731,122,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (732,122,'offer_title','Akwarium narożne');
INSERT INTO `wp_postmeta` VALUES (733,122,'_offer_title','field_66ee9c0c6ec33');
INSERT INTO `wp_postmeta` VALUES (734,122,'offer_content','Narożne akwarium o promieniu 1.2m. W zestawie szafka na wymiar.');
INSERT INTO `wp_postmeta` VALUES (735,122,'_offer_content','field_66eea4cae8da6');
INSERT INTO `wp_postmeta` VALUES (736,122,'length','100');
INSERT INTO `wp_postmeta` VALUES (737,122,'_length','field_66ed8fe4887d2');
INSERT INTO `wp_postmeta` VALUES (738,122,'width','100');
INSERT INTO `wp_postmeta` VALUES (739,122,'_width','field_66ed9134887d3');
INSERT INTO `wp_postmeta` VALUES (740,122,'height','50');
INSERT INTO `wp_postmeta` VALUES (741,122,'_height','field_66ed914a887d4');
INSERT INTO `wp_postmeta` VALUES (742,122,'glass_thickness','7');
INSERT INTO `wp_postmeta` VALUES (743,122,'_glass_thickness','field_66ee90f2b5fdf');
INSERT INTO `wp_postmeta` VALUES (744,122,'availability','1');
INSERT INTO `wp_postmeta` VALUES (745,122,'_availability','field_66ed8f91887d1');
INSERT INTO `wp_postmeta` VALUES (746,122,'non-standard_shape','1');
INSERT INTO `wp_postmeta` VALUES (747,122,'_non-standard_shape','field_66ee8c78fc8ea');
INSERT INTO `wp_postmeta` VALUES (748,122,'tank_type','narożny.');
INSERT INTO `wp_postmeta` VALUES (749,122,'_tank_type','field_66eea5679c1ee');
INSERT INTO `wp_postmeta` VALUES (750,122,'tank_image','');
INSERT INTO `wp_postmeta` VALUES (751,122,'_tank_image','field_66ed8f08887d0');
INSERT INTO `wp_postmeta` VALUES (752,122,'capacity','405');
INSERT INTO `wp_postmeta` VALUES (753,122,'_capacity','field_66ee99da52cf4');
INSERT INTO `wp_postmeta` VALUES (754,123,'_edit_lock','1727102052:1');
INSERT INTO `wp_postmeta` VALUES (755,123,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (756,123,'offer_title','Proste');
INSERT INTO `wp_postmeta` VALUES (757,123,'_offer_title','field_66ee9c0c6ec33');
INSERT INTO `wp_postmeta` VALUES (758,123,'offer_content','');
INSERT INTO `wp_postmeta` VALUES (759,123,'_offer_content','field_66eea4cae8da6');
INSERT INTO `wp_postmeta` VALUES (760,123,'length','120');
INSERT INTO `wp_postmeta` VALUES (761,123,'_length','field_66ed8fe4887d2');
INSERT INTO `wp_postmeta` VALUES (762,123,'width','40');
INSERT INTO `wp_postmeta` VALUES (763,123,'_width','field_66ed9134887d3');
INSERT INTO `wp_postmeta` VALUES (764,123,'height','50');
INSERT INTO `wp_postmeta` VALUES (765,123,'_height','field_66ed914a887d4');
INSERT INTO `wp_postmeta` VALUES (766,123,'glass_thickness','10');
INSERT INTO `wp_postmeta` VALUES (767,123,'_glass_thickness','field_66ee90f2b5fdf');
INSERT INTO `wp_postmeta` VALUES (768,123,'availability','0');
INSERT INTO `wp_postmeta` VALUES (769,123,'_availability','field_66ed8f91887d1');
INSERT INTO `wp_postmeta` VALUES (770,123,'non-standard_shape','0');
INSERT INTO `wp_postmeta` VALUES (771,123,'_non-standard_shape','field_66ee8c78fc8ea');
INSERT INTO `wp_postmeta` VALUES (772,123,'tank_image','103');
INSERT INTO `wp_postmeta` VALUES (773,123,'_tank_image','field_66ed8f08887d0');
INSERT INTO `wp_postmeta` VALUES (774,123,'capacity','240');
INSERT INTO `wp_postmeta` VALUES (775,123,'_capacity','field_66ee99da52cf4');
INSERT INTO `wp_postmeta` VALUES (777,126,'_edit_lock','1728128779:1');
INSERT INTO `wp_postmeta` VALUES (778,126,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (779,126,'offer_title','Akwarium typu jamnik');
INSERT INTO `wp_postmeta` VALUES (780,126,'_offer_title','field_66ee9c0c6ec33');
INSERT INTO `wp_postmeta` VALUES (781,126,'offer_content','akwarium długie, niskie');
INSERT INTO `wp_postmeta` VALUES (782,126,'_offer_content','field_66eea4cae8da6');
INSERT INTO `wp_postmeta` VALUES (783,126,'length','60');
INSERT INTO `wp_postmeta` VALUES (784,126,'_length','field_66ed8fe4887d2');
INSERT INTO `wp_postmeta` VALUES (785,126,'width','20');
INSERT INTO `wp_postmeta` VALUES (786,126,'_width','field_66ed9134887d3');
INSERT INTO `wp_postmeta` VALUES (787,126,'height','18');
INSERT INTO `wp_postmeta` VALUES (788,126,'_height','field_66ed914a887d4');
INSERT INTO `wp_postmeta` VALUES (789,126,'glass_thickness','6');
INSERT INTO `wp_postmeta` VALUES (790,126,'_glass_thickness','field_66ee90f2b5fdf');
INSERT INTO `wp_postmeta` VALUES (791,126,'availability','1');
INSERT INTO `wp_postmeta` VALUES (792,126,'_availability','field_66ed8f91887d1');
INSERT INTO `wp_postmeta` VALUES (793,126,'non-standard_shape','0');
INSERT INTO `wp_postmeta` VALUES (794,126,'_non-standard_shape','field_66ee8c78fc8ea');
INSERT INTO `wp_postmeta` VALUES (795,126,'tank_image','');
INSERT INTO `wp_postmeta` VALUES (796,126,'_tank_image','field_66ed8f08887d0');
INSERT INTO `wp_postmeta` VALUES (797,126,'capacity','21.6');
INSERT INTO `wp_postmeta` VALUES (798,126,'_capacity','field_66ee99da52cf4');
INSERT INTO `wp_postmeta` VALUES (799,128,'_acf_changed','');
INSERT INTO `wp_postmeta` VALUES (800,128,'footnotes','');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT '0',
  `guid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT '0',
  `post_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES (1,1,'2024-08-29 17:34:55','2024-08-29 17:34:55','<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->','Hello world!','','publish','open','open','','hello-world','','','2024-08-29 17:34:55','2024-08-29 17:34:55','',0,'http://qcube.local/?p=1',0,'post','',1);
INSERT INTO `wp_posts` VALUES (3,1,'2024-08-29 17:34:55','2024-08-29 17:34:55','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://qcube.local.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n','Polityka Prywatności','','publish','closed','closed','','privacy-policy','','','2024-09-20 09:44:18','2024-09-20 09:44:18','',0,'http://qcube.local/?page_id=3',0,'page','',0);
INSERT INTO `wp_posts` VALUES (4,0,'2024-08-29 17:36:27','2024-08-29 17:36:27','<!-- wp:page-list /-->','Navigation','','publish','closed','closed','','navigation','','','2024-08-29 17:36:27','2024-08-29 17:36:27','',0,'http://qcube.local/navigation/',0,'wp_navigation','',0);
INSERT INTO `wp_posts` VALUES (6,1,'2024-08-29 18:05:52','2024-08-29 18:05:52','{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }','Custom Styles','','publish','closed','closed','','wp-global-styles-twentytwentyfour','','','2024-08-29 18:05:52','2024-08-29 18:05:52','',0,'http://qcube.local/wp-global-styles-twentytwentyfour/',0,'wp_global_styles','',0);
INSERT INTO `wp_posts` VALUES (7,1,'2024-08-29 18:57:39','2024-08-29 18:57:39','<!-- wp:paragraph -->\n<p>Lorem ipsum</p>\n<!-- /wp:paragraph -->','Test Post','','publish','open','open','','test-post','','','2024-08-29 18:57:39','2024-08-29 18:57:39','',0,'http://qcube.local/?p=7',0,'post','',0);
INSERT INTO `wp_posts` VALUES (8,1,'2024-08-29 18:57:39','2024-08-29 18:57:39','<!-- wp:paragraph -->\n<p>Lorem ipsum</p>\n<!-- /wp:paragraph -->','Test Post','','inherit','closed','closed','','7-revision-v1','','','2024-08-29 18:57:39','2024-08-29 18:57:39','',7,'http://qcube.local/?p=8',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (13,1,'2024-09-06 14:23:17','2024-09-06 14:23:17','<!-- wp:paragraph -->\n<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nam vitae egestas est, a ornare risus. Nulla fringilla justo sit amet condimentum pellentesque. Aliquam dictum sollicitudin urna vitae rhoncus. Vestibulum condimentum elementum dolor nec tempor. Aliquam a libero suscipit, varius nibh eu, laoreet nulla. Aenean dignissim lectus eget egestas commodo. Pellentesque vehicula, sapien in cursus euismod, sem odio mattis mi, et egestas magna massa nec nulla. Maecenas id dui felis. Maecenas ac massa varius, mattis mauris vitae, tristique purus. Sed vel pellentesque nulla. Suspendisse a est augue. Mauris gravida eleifend diam, quis luctus eros ultricies in. Mauris id interdum dui, sed ultricies odio. Phasellus eu neque at neque consequat tincidunt at sit amet enim. Integer feugiat porta mi, at blandit eros iaculis tristique. Quisque egestas purus eu convallis auctor. Duis lectus eros, eleifend non varius in, bibendum a neque. Maecenas id massa tellus. Duis eu justo venenatis tortor iaculis viverra. Vivamus euismod rutrum tortor, vitae ullamcorper mauris posuere sed. Donec efficitur diam urna, vel auctor lectus vehicula ut. Cras varius dapibus nunc. Integer sed tellus interdum, consequat turpis quis, gravida ex. Nullam placerat, neque eu sagittis fermentum, turpis est pellentesque ex, vel consectetur lorem diam id urna.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Suspendisse sodales dignissim elit, quis porttitor lacus vehicula in. Duis luctus laoreet arcu. Nullam lacinia arcu turpis, sit amet dictum diam dignissim sed. Vestibulum semper tellus urna, id vulputate nisl cursus nec. Quisque nec turpis luctus, lobortis leo sit amet, gravida turpis. Nullam malesuada porta sollicitudin. Duis dolor eros, tempus in aliquet et, rutrum vel nulla. Etiam nec nibh sed purus convallis tincidunt a at felis. Mauris posuere, est quis lacinia facilisis, enim nunc ullamcorper neque, non faucibus dui tellus sed massa. Maecenas eleifend vitae dolor et consequat. Quisque tincidunt erat nec odio auctor sollicitudin. Fusce egestas massa risus, eu venenatis elit vulputate et.</p>\n<!-- /wp:paragraph -->','O Nas','','publish','closed','closed','','o-nas','','','2024-09-16 16:49:23','2024-09-16 16:49:23','',0,'http://qcube.local/?page_id=13',0,'page','',0);
INSERT INTO `wp_posts` VALUES (14,1,'2024-09-06 14:23:17','2024-09-06 14:23:17','<!-- wp:paragraph -->\n<p>Informacje o firmie itp</p>\n<!-- /wp:paragraph -->','O Nas','','inherit','closed','closed','','13-revision-v1','','','2024-09-06 14:23:17','2024-09-06 14:23:17','',13,'http://qcube.local/?p=14',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (15,1,'2024-09-06 14:24:09','2024-09-06 14:24:09','<!-- wp:paragraph -->\n<p>Dane do kontaktu, formularz kontaktowy itp</p>\n<!-- /wp:paragraph -->','Kontakt','','publish','closed','closed','','kontakt','','','2024-09-06 14:24:09','2024-09-06 14:24:09','',0,'http://qcube.local/?page_id=15',0,'page','',0);
INSERT INTO `wp_posts` VALUES (16,1,'2024-09-06 14:24:09','2024-09-06 14:24:09','<!-- wp:paragraph -->\n<p>Dane do kontaktu, formularz kontaktowy itp</p>\n<!-- /wp:paragraph -->','Kontakt','','inherit','closed','closed','','15-revision-v1','','','2024-09-06 14:24:09','2024-09-06 14:24:09','',15,'http://qcube.local/?p=16',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (17,1,'2024-09-06 14:40:45','0000-00-00 00:00:00','','Home','','draft','closed','closed','','','','','2024-09-06 14:40:45','0000-00-00 00:00:00','',0,'http://qcube.local/?p=17',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (18,1,'2024-09-06 14:40:46','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2024-09-06 14:40:46','0000-00-00 00:00:00','',0,'http://qcube.local/?p=18',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (19,1,'2024-09-06 14:40:47','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2024-09-06 14:40:47','0000-00-00 00:00:00','',0,'http://qcube.local/?p=19',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (23,1,'2024-09-06 14:49:43','2024-09-06 14:49:43','<!-- wp:paragraph -->\n<p>kreator akwarium, odnośnik do formularza</p>\n<!-- /wp:paragraph -->','Zaprojektuj Akwarium','','publish','closed','closed','','zaprojektuj-akwarium','','','2024-09-06 14:49:43','2024-09-06 14:49:43','',0,'http://qcube.local/?page_id=23',0,'page','',0);
INSERT INTO `wp_posts` VALUES (24,1,'2024-09-06 14:49:43','2024-09-06 14:49:43','<!-- wp:paragraph -->\n<p>kreator akwarium, odnośnik do formularza</p>\n<!-- /wp:paragraph -->','Zaprojektuj Akwarium','','inherit','closed','closed','','23-revision-v1','','','2024-09-06 14:49:43','2024-09-06 14:49:43','',23,'http://qcube.local/?p=24',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (25,1,'2024-09-06 14:49:49','0000-00-00 00:00:00','','Home','','draft','closed','closed','','','','','2024-09-06 14:49:49','0000-00-00 00:00:00','',0,'http://qcube.local/?p=25',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (26,1,'2024-09-20 13:51:00','2024-09-06 14:50:21',' ','','','publish','closed','closed','','26','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',0,'http://qcube.local/?p=26',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (27,1,'2024-09-20 13:51:00','2024-09-06 14:50:21',' ','','','publish','closed','closed','','27','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',0,'http://qcube.local/?p=27',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (30,1,'2024-09-20 13:51:00','2024-09-06 15:01:49','','ZAPROJEKTUJ AKWARIUM','','publish','closed','closed','','30','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',0,'http://qcube.local/?p=30',8,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (31,1,'2024-09-20 16:51:38','2024-09-06 15:04:38','','Strona Główna','','publish','closed','closed','','strona-glowna','','','2024-09-20 16:51:38','2024-09-20 16:51:38','',0,'http://qcube.local/?p=31',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (32,1,'2024-09-20 16:51:38','2024-09-06 15:04:38',' ','','','publish','closed','closed','','32','','','2024-09-20 16:51:38','2024-09-20 16:51:38','',0,'http://qcube.local/?p=32',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (33,1,'2024-09-20 16:51:38','2024-09-06 15:04:38',' ','','','publish','closed','closed','','33','','','2024-09-20 16:51:38','2024-09-20 16:51:38','',0,'http://qcube.local/?p=33',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (34,1,'2024-09-20 10:20:28','2024-09-06 15:06:58','','Facebook','','publish','closed','closed','','facebook','','','2024-09-20 10:20:28','2024-09-20 10:20:28','',0,'http://qcube.local/?p=34',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (35,1,'2024-09-20 10:20:28','2024-09-06 15:06:58','','YouTube','','publish','closed','closed','','youtube','','','2024-09-20 10:20:28','2024-09-20 10:20:28','',0,'http://qcube.local/?p=35',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (36,1,'2024-09-20 10:20:28','2024-09-06 15:06:58','','Instagram','','publish','closed','closed','','instagram','','','2024-09-20 10:20:28','2024-09-20 10:20:28','',0,'http://qcube.local/?p=36',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (44,1,'2024-09-06 16:07:36','2024-09-06 16:07:36','<!-- wp:paragraph -->\n<p>Subheading: Jak Nas Znaleźć? </p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>mapa z pinezką z zaznaczoną lokalizacją firmy</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Lokalizacja','','publish','closed','closed','','lokalizacja','','','2024-09-13 14:31:55','2024-09-13 14:31:55','',15,'http://qcube.local/?page_id=44',2,'page','',0);
INSERT INTO `wp_posts` VALUES (46,1,'2024-09-06 16:07:31','2024-09-06 16:07:31','<!-- wp:paragraph -->\n<p>Subheading: Jak Nas Znaleźć? </p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>mapa z pinezką z zaznaczoną lokalizacją firmy</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Lokalizacja','','inherit','closed','closed','','44-revision-v1','','','2024-09-06 16:07:31','2024-09-06 16:07:31','',44,'http://qcube.local/?p=46',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (47,1,'2024-09-13 10:46:29','2024-09-13 10:46:29','<!-- wp:paragraph -->\n<p>Zobacz wszystkie zbiorniki jakich wykonania podjęliśmy się jako &lt;nazwa firmy>! Lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum .</p>\n<!-- /wp:paragraph -->','Realizacje','','publish','closed','closed','','realizacje','','','2024-10-27 19:56:24','2024-10-27 19:56:24','',13,'http://qcube.local/?page_id=47',1,'page','',0);
INSERT INTO `wp_posts` VALUES (48,1,'2024-09-13 10:46:29','2024-09-13 10:46:29','','Realizacje','','inherit','closed','closed','','47-revision-v1','','','2024-09-13 10:46:29','2024-09-13 10:46:29','',47,'http://qcube.local/?p=48',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (49,1,'2024-09-13 10:59:21','2024-09-13 10:59:21','','Strona Główna','','publish','closed','closed','','home','','','2024-09-16 09:25:55','2024-09-16 09:25:55','',0,'http://qcube.local/?page_id=49',0,'page','',0);
INSERT INTO `wp_posts` VALUES (50,1,'2024-09-13 10:59:21','2024-09-13 10:59:21','','Home','','inherit','closed','closed','','49-revision-v1','','','2024-09-13 10:59:21','2024-09-13 10:59:21','',49,'http://qcube.local/?p=50',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (53,1,'2024-09-13 14:00:06','2024-09-13 14:00:06','<!-- wp:paragraph -->\n<p>Jesteśmy pasjonatami podwodnych światów, a nasze doświadczenie w tworzeniu akwariów pozwala nam na realizację najbardziej wymagających projektów. Specjalizujemy się w projektowaniu i instalacji akwariów dopasowanych do indywidualnych potrzeb – od eleganckich akwariów słodkowodnych, po zaawansowane systemy morskie. Nasza misja to tworzenie unikalnych, estetycznych i funkcjonalnych przestrzeni wodnych, które staną się nie tylko ozdobą, ale także naturalnym siedliskiem dla ryb i roślin. Działamy kompleksowo, oferując pełne wsparcie od projektu, przez instalację, po serwis i opiekę nad akwarium.</p>\n<!-- /wp:paragraph -->','Oferta','','publish','closed','closed','','oferta','','','2024-09-20 11:08:28','2024-09-20 11:08:28','',13,'http://qcube.local/?page_id=53',2,'page','',0);
INSERT INTO `wp_posts` VALUES (54,1,'2024-09-13 14:00:06','2024-09-13 14:00:06','','Oferta','','inherit','closed','closed','','53-revision-v1','','','2024-09-13 14:00:06','2024-09-13 14:00:06','',53,'http://qcube.local/?p=54',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (55,1,'2024-09-13 14:31:37','2024-09-13 14:31:37','<!-- wp:paragraph -->\n<p>formularz w formie wyślij e-mail</p>\n<!-- /wp:paragraph -->','Formularz Kontaktowy','','publish','closed','closed','','formularz-kontaktowy','','','2024-09-13 14:31:49','2024-09-13 14:31:49','',15,'http://qcube.local/?page_id=55',1,'page','',0);
INSERT INTO `wp_posts` VALUES (56,1,'2024-09-13 14:31:37','2024-09-13 14:31:37','<!-- wp:paragraph -->\n<p>formularz w formie wyślij e-mail</p>\n<!-- /wp:paragraph -->','Formularz Kontaktowy','','inherit','closed','closed','','55-revision-v1','','','2024-09-13 14:31:37','2024-09-13 14:31:37','',55,'http://qcube.local/?p=56',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (57,1,'2024-09-13 14:34:41','2024-09-13 14:34:41','<!-- wp:paragraph -->\n<p>opisane rodzaje zbiorników np. słodkowodne, morskie, płytkie, wąskie, paludaria itp</p>\n<!-- /wp:paragraph -->','Rodzaje Zbiorników','','publish','closed','closed','','rodzaje-zbiornikow','','','2024-09-13 14:34:55','2024-09-13 14:34:55','',53,'http://qcube.local/?page_id=57',0,'page','',0);
INSERT INTO `wp_posts` VALUES (58,1,'2024-09-13 14:34:41','2024-09-13 14:34:41','<!-- wp:paragraph -->\n<p>opisane rodzaje zbiorników np. słodkowodne, morskie, płytkie, wąskie, paludaria itp</p>\n<!-- /wp:paragraph -->','Rodzaje Zbiorników','','inherit','closed','closed','','57-revision-v1','','','2024-09-13 14:34:41','2024-09-13 14:34:41','',57,'http://qcube.local/?p=58',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (61,1,'2024-09-14 09:08:33','2024-09-14 09:08:33','','Rodzaje Szkła','','publish','closed','closed','','rodzaje-szkla','','','2024-09-14 09:08:46','2024-09-14 09:08:46','',53,'http://qcube.local/?page_id=61',3,'page','',0);
INSERT INTO `wp_posts` VALUES (62,1,'2024-09-14 09:08:33','2024-09-14 09:08:33','','Rodzaje Szkła','','inherit','closed','closed','','61-revision-v1','','','2024-09-14 09:08:33','2024-09-14 09:08:33','',61,'http://qcube.local/?p=62',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (66,1,'2024-09-16 09:25:07','2024-09-16 09:25:07','<!-- wp:paragraph -->\n<p>Nowy 300 litrowy zbiornik dla naszego stałego klienta z trójmiasta. Dalszy tekst lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi vel magna arcu. Nulla facilisi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Zbiornik 300l','','publish','open','open','','zbiornik-300l','','','2024-09-16 09:25:07','2024-09-16 09:25:07','',0,'http://qcube.local/?p=66',0,'post','',0);
INSERT INTO `wp_posts` VALUES (67,1,'2024-09-16 09:25:07','2024-09-16 09:25:07','<!-- wp:paragraph -->\n<p>Nowy 300 litrowy zbiornik dla naszego stałego klienta z trójmiasta. Dalszy tekst lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi vel magna arcu. Nulla facilisi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Zbiornik 300l','','inherit','closed','closed','','66-revision-v1','','','2024-09-16 09:25:07','2024-09-16 09:25:07','',66,'http://qcube.local/?p=67',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (68,1,'2024-09-16 09:25:55','2024-09-16 09:25:55','','Strona Główna','','inherit','closed','closed','','49-revision-v1','','','2024-09-16 09:25:55','2024-09-16 09:25:55','',49,'http://qcube.local/?p=68',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (72,1,'2024-09-20 13:51:00','2024-09-16 10:08:47',' ','','','publish','closed','closed','','72','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',13,'http://qcube.local/?p=72',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (74,1,'2024-09-20 13:51:00','2024-09-16 10:09:28',' ','','','publish','closed','closed','','74','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',13,'http://qcube.local/?p=74',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (75,1,'2024-09-20 13:51:00','2024-09-16 10:09:28',' ','','','publish','closed','closed','','75','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',15,'http://qcube.local/?p=75',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (76,1,'2024-09-20 13:51:00','2024-09-16 10:09:28',' ','','','publish','closed','closed','','76','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',15,'http://qcube.local/?p=76',6,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (77,1,'2024-09-16 16:24:20','2024-09-16 16:24:20','<!-- wp:paragraph -->\n<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi vel magna arcu. Nulla facilisi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nam vitae egestas est, a ornare risus. Nulla fringilla justo sit amet condimentum pellentesque. Aliquam dictum sollicitudin urna vitae rhoncus. Vestibulum condimentum elementum dolor nec tempor. Aliquam a libero suscipit, varius nibh eu, laoreet nulla. Aenean dignissim lectus eget egestas commodo. Pellentesque vehicula, sapien in cursus euismod, sem odio mattis mi, et egestas magna massa nec nulla. Maecenas id dui felis. Maecenas ac massa varius, mattis mauris vitae, tristique purus. Sed vel pellentesque nulla. Suspendisse a est augue. Mauris gravida eleifend diam, quis luctus eros ultricies in. Mauris id interdum dui, sed ultricies odio. Phasellus eu neque at neque consequat tincidunt at sit amet enim. Integer feugiat porta mi, at blandit eros iaculis tristique. Quisque egestas purus eu convallis auctor.</p>\n<!-- /wp:paragraph -->','O Nas','','inherit','closed','closed','','13-revision-v1','','','2024-09-16 16:24:20','2024-09-16 16:24:20','',13,'http://qcube.local/?p=77',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (78,1,'2024-09-16 16:39:16','2024-09-16 16:39:16','<!-- wp:paragraph -->\n<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi vel magna arcu. Nulla facilisi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nam vitae egestas est, a ornare risus. Nulla fringilla justo sit amet condimentum pellentesque. Aliquam dictum sollicitudin urna vitae rhoncus. Vestibulum condimentum elementum dolor nec tempor. Aliquam a libero suscipit, varius nibh eu, laoreet nulla. Aenean dignissim lectus eget egestas commodo. Pellentesque vehicula, sapien in cursus euismod, sem odio mattis mi, et egestas magna massa nec nulla. Maecenas id dui felis. Maecenas ac massa varius, mattis mauris vitae, tristique purus. Sed vel pellentesque nulla. Suspendisse a est augue. Mauris gravida eleifend diam, quis luctus eros ultricies in. Mauris id interdum dui, sed ultricies odio. Phasellus eu neque at neque consequat tincidunt at sit amet enim. Integer feugiat porta mi, at blandit eros iaculis tristique. Quisque egestas purus eu convallis auctor.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Duis lectus eros, eleifend non varius in, bibendum a neque. Maecenas id massa tellus. Duis eu justo venenatis tortor iaculis viverra. Vivamus euismod rutrum tortor, vitae ullamcorper mauris posuere sed. Donec efficitur diam urna, vel auctor lectus vehicula ut. Cras varius dapibus nunc. Integer sed tellus interdum, consequat turpis quis, gravida ex. Nullam placerat, neque eu sagittis fermentum, turpis est pellentesque ex, vel consectetur lorem diam id urna.</p>\n<!-- /wp:paragraph -->','O Nas','','inherit','closed','closed','','13-revision-v1','','','2024-09-16 16:39:16','2024-09-16 16:39:16','',13,'http://qcube.local/?p=78',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (79,1,'2024-09-16 16:48:22','2024-09-16 16:48:22','<!-- wp:paragraph -->\n<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi vel magna arcu. Nulla facilisi.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nam vitae egestas est, a ornare risus. Nulla fringilla justo sit amet condimentum pellentesque. Aliquam dictum sollicitudin urna vitae rhoncus. Vestibulum condimentum elementum dolor nec tempor. Aliquam a libero suscipit, varius nibh eu, laoreet nulla. Aenean dignissim lectus eget egestas commodo. Pellentesque vehicula, sapien in cursus euismod, sem odio mattis mi, et egestas magna massa nec nulla. Maecenas id dui felis. Maecenas ac massa varius, mattis mauris vitae, tristique purus. Sed vel pellentesque nulla. Suspendisse a est augue. Mauris gravida eleifend diam, quis luctus eros ultricies in. Mauris id interdum dui, sed ultricies odio. Phasellus eu neque at neque consequat tincidunt at sit amet enim. Integer feugiat porta mi, at blandit eros iaculis tristique. Quisque egestas purus eu convallis auctor. Duis lectus eros, eleifend non varius in, bibendum a neque. Maecenas id massa tellus. Duis eu justo venenatis tortor iaculis viverra. Vivamus euismod rutrum tortor, vitae ullamcorper mauris posuere sed. Donec efficitur diam urna, vel auctor lectus vehicula ut. Cras varius dapibus nunc. Integer sed tellus interdum, consequat turpis quis, gravida ex. Nullam placerat, neque eu sagittis fermentum, turpis est pellentesque ex, vel consectetur lorem diam id urna.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Suspendisse sodales dignissim elit, quis porttitor lacus vehicula in. Duis luctus laoreet arcu. Nullam lacinia arcu turpis, sit amet dictum diam dignissim sed. Vestibulum semper tellus urna, id vulputate nisl cursus nec. Quisque nec turpis luctus, lobortis leo sit amet, gravida turpis. Nullam malesuada porta sollicitudin. Duis dolor eros, tempus in aliquet et, rutrum vel nulla. Etiam nec nibh sed purus convallis tincidunt a at felis. Mauris posuere, est quis lacinia facilisis, enim nunc ullamcorper neque, non faucibus dui tellus sed massa. Maecenas eleifend vitae dolor et consequat. Quisque tincidunt erat nec odio auctor sollicitudin. Fusce egestas massa risus, eu venenatis elit vulputate et.</p>\n<!-- /wp:paragraph -->','O Nas','','inherit','closed','closed','','13-revision-v1','','','2024-09-16 16:48:22','2024-09-16 16:48:22','',13,'http://qcube.local/?p=79',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (80,1,'2024-09-16 16:49:23','2024-09-16 16:49:23','<!-- wp:paragraph -->\n<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent egestas, tortor in suscipit iaculis, eros magna tincidunt ipsum, id sagittis augue ex non erat. Aliquam eget consequat neque. Suspendisse potenti. Morbi arcu velit, scelerisque ut porttitor vitae, consectetur a ex. Aenean quis bibendum velit. Suspendisse sagittis convallis nibh nec tempor. Quisque eget magna ultrices, commodo metus sed, porta enim. Interdum et malesuada fames ac ante ipsum primis in faucibus.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Nam vitae egestas est, a ornare risus. Nulla fringilla justo sit amet condimentum pellentesque. Aliquam dictum sollicitudin urna vitae rhoncus. Vestibulum condimentum elementum dolor nec tempor. Aliquam a libero suscipit, varius nibh eu, laoreet nulla. Aenean dignissim lectus eget egestas commodo. Pellentesque vehicula, sapien in cursus euismod, sem odio mattis mi, et egestas magna massa nec nulla. Maecenas id dui felis. Maecenas ac massa varius, mattis mauris vitae, tristique purus. Sed vel pellentesque nulla. Suspendisse a est augue. Mauris gravida eleifend diam, quis luctus eros ultricies in. Mauris id interdum dui, sed ultricies odio. Phasellus eu neque at neque consequat tincidunt at sit amet enim. Integer feugiat porta mi, at blandit eros iaculis tristique. Quisque egestas purus eu convallis auctor. Duis lectus eros, eleifend non varius in, bibendum a neque. Maecenas id massa tellus. Duis eu justo venenatis tortor iaculis viverra. Vivamus euismod rutrum tortor, vitae ullamcorper mauris posuere sed. Donec efficitur diam urna, vel auctor lectus vehicula ut. Cras varius dapibus nunc. Integer sed tellus interdum, consequat turpis quis, gravida ex. Nullam placerat, neque eu sagittis fermentum, turpis est pellentesque ex, vel consectetur lorem diam id urna.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Suspendisse sodales dignissim elit, quis porttitor lacus vehicula in. Duis luctus laoreet arcu. Nullam lacinia arcu turpis, sit amet dictum diam dignissim sed. Vestibulum semper tellus urna, id vulputate nisl cursus nec. Quisque nec turpis luctus, lobortis leo sit amet, gravida turpis. Nullam malesuada porta sollicitudin. Duis dolor eros, tempus in aliquet et, rutrum vel nulla. Etiam nec nibh sed purus convallis tincidunt a at felis. Mauris posuere, est quis lacinia facilisis, enim nunc ullamcorper neque, non faucibus dui tellus sed massa. Maecenas eleifend vitae dolor et consequat. Quisque tincidunt erat nec odio auctor sollicitudin. Fusce egestas massa risus, eu venenatis elit vulputate et.</p>\n<!-- /wp:paragraph -->','O Nas','','inherit','closed','closed','','13-revision-v1','','','2024-09-16 16:49:23','2024-09-16 16:49:23','',13,'http://qcube.local/?p=80',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (82,1,'2024-09-20 09:44:06','2024-09-20 09:44:06','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://qcube.local.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n','Polityka Prywatności','','inherit','closed','closed','','3-revision-v1','','','2024-09-20 09:44:06','2024-09-20 09:44:06','',3,'http://qcube.local/?p=82',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (83,1,'2024-09-20 09:45:49','2024-09-20 09:44:39',' ','','','publish','closed','closed','','83','','','2024-09-20 09:45:49','2024-09-20 09:45:49','',0,'http://qcube.local/?p=83',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (84,1,'2024-09-20 16:51:38','2024-09-20 10:20:39',' ','','','publish','closed','closed','','84','','','2024-09-20 16:51:38','2024-09-20 16:51:38','',0,'http://qcube.local/?p=84',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (88,1,'2024-09-20 11:08:28','2024-09-20 11:08:28','<!-- wp:paragraph -->\n<p>Jesteśmy pasjonatami podwodnych światów, a nasze doświadczenie w tworzeniu akwariów pozwala nam na realizację najbardziej wymagających projektów. Specjalizujemy się w projektowaniu i instalacji akwariów dopasowanych do indywidualnych potrzeb – od eleganckich akwariów słodkowodnych, po zaawansowane systemy morskie. Nasza misja to tworzenie unikalnych, estetycznych i funkcjonalnych przestrzeni wodnych, które staną się nie tylko ozdobą, ale także naturalnym siedliskiem dla ryb i roślin. Działamy kompleksowo, oferując pełne wsparcie od projektu, przez instalację, po serwis i opiekę nad akwarium.</p>\n<!-- /wp:paragraph -->','Oferta','','inherit','closed','closed','','53-revision-v1','','','2024-09-20 11:08:28','2024-09-20 11:08:28','',53,'http://qcube.local/?p=88',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (94,1,'2024-09-20 13:51:00','2024-09-20 13:50:44','','Oferty','','publish','closed','closed','','94','','','2024-09-20 13:51:00','2024-09-20 13:51:00','',0,'http://qcube.local/?p=94',7,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (96,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:5:\"offer\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}','Oferta','oferta','publish','closed','closed','','group_66ed8f07cb884','','','2024-09-21 22:26:54','2024-09-21 22:26:54','',0,'http://qcube.local/?post_type=acf-field-group&#038;p=96',0,'acf-field-group','',0);
INSERT INTO `wp_posts` VALUES (97,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:17:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:115:\"Zdjęcie danego zbiornika. Niewgranie zdjęcia spowoduje wyświetlenie domyślnego obrazka akwarium dla tej oferty.\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:12:\"preview_size\";s:6:\"medium\";}','Zdjęcie','tank_image','publish','closed','closed','','field_66ed8f08887d0','','','2024-09-21 10:57:40','2024-09-21 10:57:40','',96,'http://qcube.local/?post_type=acf-field&#038;p=97',9,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (98,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:10:\"true_false\";s:12:\"instructions\";s:48:\"Odznaczenie tego pola ukryje ofertę na stronie.\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"message\";s:25:\"Czy oferta jest aktualna?\";s:13:\"default_value\";i:1;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:10:\"ui_on_text\";s:0:\"\";s:11:\"ui_off_text\";s:0:\"\";}','Dostępność','availability','publish','closed','closed','','field_66ed8f91887d1','','','2024-09-21 10:54:44','2024-09-21 10:54:44','',96,'http://qcube.local/?post_type=acf-field&#038;p=98',6,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (99,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:40:\"Długość zbiornika podana w <i>cm</i>.\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";i:0;s:3:\"min\";i:1;s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Długość','length','publish','closed','closed','','field_66ed8fe4887d2','','','2024-09-21 10:54:43','2024-09-21 10:54:43','',96,'http://qcube.local/?post_type=acf-field&#038;p=99',2,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (100,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:41:\"Szerokość zbiornika podana w <i>cm</i>.\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";i:0;s:3:\"min\";i:1;s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Szerokość','width','publish','closed','closed','','field_66ed9134887d3','','','2024-09-21 10:54:43','2024-09-21 10:54:43','',96,'http://qcube.local/?post_type=acf-field&#038;p=100',3,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (101,1,'2024-09-20 15:17:44','2024-09-20 15:17:44','a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:40:\"Wysokość zbiornika podana w <i>cm</i>.\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";i:0;s:3:\"min\";i:1;s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Wysokość','height','publish','closed','closed','','field_66ed914a887d4','','','2024-09-21 10:54:43','2024-09-21 10:54:43','',96,'http://qcube.local/?post_type=acf-field&#038;p=101',4,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (103,1,'2024-09-20 15:27:34','2024-09-20 15:27:34','','sample_tank_img','','inherit','open','closed','','sample_tank_img','','','2024-09-20 15:27:34','2024-09-20 15:27:34','',0,'http://qcube.local/wp-content/uploads/2024/09/sample_tank_img.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (104,1,'2024-09-20 16:51:38','2024-09-20 16:51:38',' ','','','publish','closed','closed','','104','','','2024-09-20 16:51:38','2024-09-20 16:51:38','',0,'http://qcube.local/?p=104',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (105,1,'2024-09-21 09:14:07','2024-09-21 09:14:07','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:10:\"true_false\";s:12:\"instructions\";s:79:\"Czy zbiornik posiada niestandardowy kształt (np. panoramiczna szyba przednia)?\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"message\";s:40:\"Czy akwarium ma niestandardowy kształt?\";s:13:\"default_value\";i:0;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:10:\"ui_on_text\";s:0:\"\";s:11:\"ui_off_text\";s:0:\"\";}','Niestandardowy kształt','non-standard_shape','publish','closed','closed','','field_66ee8c78fc8ea','','','2024-09-21 10:54:44','2024-09-21 10:54:44','',96,'http://qcube.local/?post_type=acf-field&#038;p=105',7,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (106,1,'2024-09-21 09:26:10','2024-09-21 09:26:10','a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:46:\"Grubość szkła zbiornika podana w <i>mm</i>.\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";i:0;s:3:\"min\";i:1;s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Grubość szkła','glass_thickness','publish','closed','closed','','field_66ee90f2b5fdf','','','2024-09-21 10:54:43','2024-09-21 10:54:43','',96,'http://qcube.local/?post_type=acf-field&#038;p=106',5,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (108,1,'2024-09-21 10:04:34','2024-09-21 10:04:34','a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:195:\"UWAGA! Nie wypełniać tego pola*! Wartość zostanie wyliczona automatycznie. <br>\r\n*Pole <u>można</u> wypełnić tylko w przypadku zaznaczenia opcji <i>niestandardowego kształtu</i> akwarium.\";s:8:\"required\";i:0;s:17:\"conditional_logic\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"field\";s:19:\"field_66ee8c78fc8ea\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:1:\"1\";}}}s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:3:\"0.1\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Pojemność','capacity','publish','closed','closed','','field_66ee99da52cf4','','','2024-09-21 19:49:48','2024-09-21 19:49:48','',96,'http://qcube.local/?post_type=acf-field&#038;p=108',10,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (109,1,'2024-09-21 10:12:57','2024-09-21 10:12:57','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:145:\"Tytuł oferty jaki zostanie wyświetlony na stronie. <br>\r\n(Tytuł znajdujący się na samym górze widoczny jest tylko dla właściciela strony)\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";i:50;s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Tytuł oferty','offer_title','publish','closed','closed','','field_66ee9c0c6ec33','','','2024-09-21 10:46:31','2024-09-21 10:46:31','',96,'http://qcube.local/?post_type=acf-field&#038;p=109',0,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (115,1,'2024-09-21 10:52:14','2024-09-21 10:52:14','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:41:\"Dodatkowy <u>niewymagany</u> opis oferty.\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','Opis oferty','offer_content','publish','closed','closed','','field_66eea4cae8da6','','','2024-09-21 10:54:43','2024-09-21 10:54:43','',96,'http://qcube.local/?post_type=acf-field&#038;p=115',1,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (116,1,'2024-09-21 10:54:44','2024-09-21 10:54:44','a:15:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"select\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"field\";s:19:\"field_66ee8c78fc8ea\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:1:\"1\";}}}s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"choices\";a:5:{s:13:\"panoramiczny.\";s:13:\"panoramiczny.\";s:9:\"narożny.\";s:9:\"narożny.\";s:15:\"niesymetryczny.\";s:15:\"niesymetryczny.\";s:18:\"ścięty od góry.\";s:18:\"ścięty od góry.\";s:5:\"inny.\";s:5:\"inny.\";}s:13:\"default_value\";b:0;s:13:\"return_format\";s:5:\"value\";s:8:\"multiple\";i:0;s:10:\"allow_null\";i:1;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:4:\"ajax\";i:0;s:11:\"placeholder\";s:0:\"\";}','Typ zbiornika','tank_type','publish','closed','closed','','field_66eea5679c1ee','','','2024-09-21 22:26:54','2024-09-21 22:26:54','',96,'http://qcube.local/?post_type=acf-field&#038;p=116',8,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (120,1,'2024-09-21 22:29:14','2024-09-21 22:29:14','','Akwarium proste - 100x50x40 (opti)','','publish','closed','closed','','akwarium-proste-100x50x40-opti','','','2024-09-21 22:35:18','2024-09-21 22:35:18','',0,'http://qcube.local/?post_type=offer&#038;p=120',0,'offer','',0);
INSERT INTO `wp_posts` VALUES (121,1,'2024-09-21 22:31:29','2024-09-21 22:31:29','','Akwarium panoramiczne - 50x30/40x25 (float)','','publish','closed','closed','','akwarium-panoramiczne-50x30-40x25-float','','','2024-09-21 22:34:52','2024-09-21 22:34:52','',0,'http://qcube.local/?post_type=offer&#038;p=121',0,'offer','',0);
INSERT INTO `wp_posts` VALUES (122,1,'2024-09-21 22:44:34','2024-09-21 22:44:34','','Akwarium narożne - 100x100','','publish','closed','closed','','akwarium-narozne-100x100','','','2024-09-21 22:44:35','2024-09-21 22:44:35','',0,'http://qcube.local/?post_type=offer&#038;p=122',0,'offer','',0);
INSERT INTO `wp_posts` VALUES (123,1,'2024-09-21 22:53:04','2024-09-21 22:53:04','','Akwarium proste 120x40x50','','publish','closed','closed','','akwarium-proste-120x40x50','','','2024-09-23 14:34:12','2024-09-23 14:34:12','',0,'http://qcube.local/?post_type=offer&#038;p=123',0,'offer','',0);
INSERT INTO `wp_posts` VALUES (126,1,'2024-10-05 11:46:11','2024-10-05 11:46:11','','Akwarium jamnik','','publish','closed','closed','','akwarium-jamnik','','','2024-10-05 11:46:11','2024-10-05 11:46:11','',0,'http://qcube.local/?post_type=offer&#038;p=126',0,'offer','',0);
INSERT INTO `wp_posts` VALUES (128,1,'2024-10-27 19:56:15','2024-10-27 19:56:15','<!-- wp:paragraph -->\n<p>Zobacz wszystkie zbiorniki jakich wykonania podjęliśmy się jako &lt;nazwa firmy>! Lorem ipsum lorem ipsum</p>\n<!-- /wp:paragraph -->','Realizacje','','inherit','closed','closed','','47-autosave-v1','','','2024-10-27 19:56:15','2024-10-27 19:56:15','',47,'http://qcube.local/?p=128',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (129,1,'2024-10-27 19:56:24','2024-10-27 19:56:24','<!-- wp:paragraph -->\n<p>Zobacz wszystkie zbiorniki jakich wykonania podjęliśmy się jako &lt;nazwa firmy>! Lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum lorem ipsum .</p>\n<!-- /wp:paragraph -->','Realizacje','','inherit','closed','closed','','47-revision-v1','','','2024-10-27 19:56:24','2024-10-27 19:56:24','',47,'http://qcube.local/?p=129',0,'revision','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `term_order` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES (1,1,0);
INSERT INTO `wp_term_relationships` VALUES (6,2,0);
INSERT INTO `wp_term_relationships` VALUES (7,1,0);
INSERT INTO `wp_term_relationships` VALUES (26,3,0);
INSERT INTO `wp_term_relationships` VALUES (27,3,0);
INSERT INTO `wp_term_relationships` VALUES (30,3,0);
INSERT INTO `wp_term_relationships` VALUES (31,4,0);
INSERT INTO `wp_term_relationships` VALUES (32,4,0);
INSERT INTO `wp_term_relationships` VALUES (33,4,0);
INSERT INTO `wp_term_relationships` VALUES (34,5,0);
INSERT INTO `wp_term_relationships` VALUES (35,5,0);
INSERT INTO `wp_term_relationships` VALUES (36,5,0);
INSERT INTO `wp_term_relationships` VALUES (66,6,0);
INSERT INTO `wp_term_relationships` VALUES (72,3,0);
INSERT INTO `wp_term_relationships` VALUES (74,3,0);
INSERT INTO `wp_term_relationships` VALUES (75,3,0);
INSERT INTO `wp_term_relationships` VALUES (76,3,0);
INSERT INTO `wp_term_relationships` VALUES (83,10,0);
INSERT INTO `wp_term_relationships` VALUES (84,4,0);
INSERT INTO `wp_term_relationships` VALUES (94,3,0);
INSERT INTO `wp_term_relationships` VALUES (104,4,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT '0',
  `count` bigint(20) NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES (1,1,'category','',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (2,2,'wp_theme','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (3,3,'nav_menu','',0,8);
INSERT INTO `wp_term_taxonomy` VALUES (4,4,'nav_menu','',0,5);
INSERT INTO `wp_term_taxonomy` VALUES (5,5,'nav_menu','',0,3);
INSERT INTO `wp_term_taxonomy` VALUES (6,6,'category','Zrealizowane przez nas zbiorniki.',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (10,10,'nav_menu','',0,1);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES (1,'Inne','inne',0);
INSERT INTO `wp_terms` VALUES (2,'twentytwentyfour','twentytwentyfour',0);
INSERT INTO `wp_terms` VALUES (3,'Menu Nawigacyjne','menu-nawigacyjne',0);
INSERT INTO `wp_terms` VALUES (4,'Menu w Stopce 1','menu-w-stopce-1',0);
INSERT INTO `wp_terms` VALUES (5,'Menu w Stopce 2','menu-w-stopce-2',0);
INSERT INTO `wp_terms` VALUES (6,'Realizacje','realizacje',0);
INSERT INTO `wp_terms` VALUES (10,'Menu w Stopce 3','menu-w-stopce-3',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES (1,1,'nickname','admin');
INSERT INTO `wp_usermeta` VALUES (2,1,'first_name','');
INSERT INTO `wp_usermeta` VALUES (3,1,'last_name','');
INSERT INTO `wp_usermeta` VALUES (4,1,'description','');
INSERT INTO `wp_usermeta` VALUES (5,1,'rich_editing','true');
INSERT INTO `wp_usermeta` VALUES (6,1,'syntax_highlighting','true');
INSERT INTO `wp_usermeta` VALUES (7,1,'comment_shortcuts','false');
INSERT INTO `wp_usermeta` VALUES (8,1,'admin_color','fresh');
INSERT INTO `wp_usermeta` VALUES (9,1,'use_ssl','0');
INSERT INTO `wp_usermeta` VALUES (10,1,'show_admin_bar_front','true');
INSERT INTO `wp_usermeta` VALUES (11,1,'locale','');
INSERT INTO `wp_usermeta` VALUES (12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (13,1,'wp_user_level','10');
INSERT INTO `wp_usermeta` VALUES (14,1,'dismissed_wp_pointers','');
INSERT INTO `wp_usermeta` VALUES (15,1,'show_welcome_panel','1');
INSERT INTO `wp_usermeta` VALUES (17,1,'wp_dashboard_quick_press_last_post_id','127');
INSERT INTO `wp_usermeta` VALUES (18,1,'wp_persisted_preferences','a:3:{s:4:\"core\";a:7:{s:26:\"isComplementaryAreaVisible\";b:0;s:23:\"isPublishSidebarEnabled\";b:1;s:12:\"fixedToolbar\";b:0;s:15:\"distractionFree\";b:0;s:9:\"focusMode\";b:0;s:10:\"editorMode\";s:6:\"visual\";s:10:\"openPanels\";a:1:{i:0;s:11:\"post-status\";}}s:14:\"core/edit-post\";a:2:{s:12:\"welcomeGuide\";b:0;s:14:\"fullscreenMode\";b:1;}s:9:\"_modified\";s:24:\"2024-09-20T14:56:55.228Z\";}');
INSERT INTO `wp_usermeta` VALUES (19,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}');
INSERT INTO `wp_usermeta` VALUES (20,1,'metaboxhidden_nav-menus','a:1:{i:0;s:12:\"add-post_tag\";}');
INSERT INTO `wp_usermeta` VALUES (21,1,'nav_menu_recently_edited','4');
INSERT INTO `wp_usermeta` VALUES (22,1,'session_tokens','a:1:{s:64:\"d3d6a3ebcd513a76cfc37f585962a5a9ab74ce70148765db34c0ea64d02c934d\";a:4:{s:10:\"expiration\";i:1730230989;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:80:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:128.0) Gecko/20100101 Firefox/128.0\";s:5:\"login\";i:1730058189;}}');
INSERT INTO `wp_usermeta` VALUES (23,1,'closedpostboxes_acf-field-group','a:0:{}');
INSERT INTO `wp_usermeta` VALUES (24,1,'metaboxhidden_acf-field-group','a:1:{i:0;s:7:\"slugdiv\";}');
INSERT INTO `wp_usermeta` VALUES (25,1,'wp_user-settings','libraryContent=browse');
INSERT INTO `wp_usermeta` VALUES (26,1,'wp_user-settings-time','1726846102');
INSERT INTO `wp_usermeta` VALUES (27,1,'community-events-location','a:1:{s:2:\"ip\";s:9:\"127.0.0.0\";}');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
 SET character_set_client = utf8mb4 ;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT '0',
  `display_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES (1,'admin','$P$Bsvqh.xfikESZ8GrMOO3caQxwHiOp60','admin','dev-email@wpengine.local','http://qcube.local','2024-08-29 17:34:55','',0,'admin');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-28 12:40:15
