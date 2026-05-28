/*
SQLyog Community v13.0.1 (64 bit)
MySQL - 8.0.33 : Database - dreamhome
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`dreamhome` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `dreamhome`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group` */

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add architectexterior_table',7,'add_architectexterior_table'),
(26,'Can change architectexterior_table',7,'change_architectexterior_table'),
(27,'Can delete architectexterior_table',7,'delete_architectexterior_table'),
(28,'Can view architectexterior_table',7,'view_architectexterior_table'),
(29,'Can add construction_table',8,'add_construction_table'),
(30,'Can change construction_table',8,'change_construction_table'),
(31,'Can delete construction_table',8,'delete_construction_table'),
(32,'Can view construction_table',8,'view_construction_table'),
(33,'Can add login_table',9,'add_login_table'),
(34,'Can change login_table',9,'change_login_table'),
(35,'Can delete login_table',9,'delete_login_table'),
(36,'Can view login_table',9,'view_login_table'),
(37,'Can add property_table',10,'add_property_table'),
(38,'Can change property_table',10,'change_property_table'),
(39,'Can delete property_table',10,'delete_property_table'),
(40,'Can view property_table',10,'view_property_table'),
(41,'Can add user_table',11,'add_user_table'),
(42,'Can change user_table',11,'change_user_table'),
(43,'Can delete user_table',11,'delete_user_table'),
(44,'Can view user_table',11,'view_user_table'),
(45,'Can add shops_table',12,'add_shops_table'),
(46,'Can change shops_table',12,'change_shops_table'),
(47,'Can delete shops_table',12,'delete_shops_table'),
(48,'Can view shops_table',12,'view_shops_table'),
(49,'Can add rating_table',13,'add_rating_table'),
(50,'Can change rating_table',13,'change_rating_table'),
(51,'Can delete rating_table',13,'delete_rating_table'),
(52,'Can view rating_table',13,'view_rating_table'),
(53,'Can add plan_table',14,'add_plan_table'),
(54,'Can change plan_table',14,'change_plan_table'),
(55,'Can delete plan_table',14,'delete_plan_table'),
(56,'Can view plan_table',14,'view_plan_table'),
(57,'Can add exteriordesign_table',15,'add_exteriordesign_table'),
(58,'Can change exteriordesign_table',15,'change_exteriordesign_table'),
(59,'Can delete exteriordesign_table',15,'delete_exteriordesign_table'),
(60,'Can view exteriordesign_table',15,'view_exteriordesign_table'),
(61,'Can add design_bookitem',16,'add_design_bookitem'),
(62,'Can change design_bookitem',16,'change_design_bookitem'),
(63,'Can delete design_bookitem',16,'delete_design_bookitem'),
(64,'Can view design_bookitem',16,'view_design_bookitem'),
(65,'Can add design_book',17,'add_design_book'),
(66,'Can change design_book',17,'change_design_book'),
(67,'Can delete design_book',17,'delete_design_book'),
(68,'Can view design_book',17,'view_design_book'),
(69,'Can add customizedplan_table',18,'add_customizedplan_table'),
(70,'Can change customizedplan_table',18,'change_customizedplan_table'),
(71,'Can delete customizedplan_table',18,'delete_customizedplan_table'),
(72,'Can view customizedplan_table',18,'view_customizedplan_table'),
(73,'Can add complaint_table',19,'add_complaint_table'),
(74,'Can change complaint_table',19,'change_complaint_table'),
(75,'Can delete complaint_table',19,'delete_complaint_table'),
(76,'Can view complaint_table',19,'view_complaint_table'),
(77,'Can add chat_table',20,'add_chat_table'),
(78,'Can change chat_table',20,'change_chat_table'),
(79,'Can delete chat_table',20,'delete_chat_table'),
(80,'Can view chat_table',20,'view_chat_table');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user` */

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_groups` */

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_admin_log` */

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(7,'homeapp','architectexterior_table'),
(20,'homeapp','chat_table'),
(19,'homeapp','complaint_table'),
(8,'homeapp','construction_table'),
(18,'homeapp','customizedplan_table'),
(17,'homeapp','design_book'),
(16,'homeapp','design_bookitem'),
(15,'homeapp','exteriordesign_table'),
(9,'homeapp','login_table'),
(14,'homeapp','plan_table'),
(10,'homeapp','property_table'),
(13,'homeapp','rating_table'),
(12,'homeapp','shops_table'),
(11,'homeapp','user_table'),
(6,'sessions','session');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'contenttypes','0001_initial','2023-09-02 07:30:02.142862'),
(2,'auth','0001_initial','2023-09-02 07:30:02.710491'),
(3,'admin','0001_initial','2023-09-02 07:30:02.860417'),
(4,'admin','0002_logentry_remove_auto_add','2023-09-02 07:30:02.873812'),
(5,'admin','0003_logentry_add_action_flag_choices','2023-09-02 07:30:02.895774'),
(6,'contenttypes','0002_remove_content_type_name','2023-09-02 07:30:02.987595'),
(7,'auth','0002_alter_permission_name_max_length','2023-09-02 07:30:03.038749'),
(8,'auth','0003_alter_user_email_max_length','2023-09-02 07:30:03.072055'),
(9,'auth','0004_alter_user_username_opts','2023-09-02 07:30:03.078718'),
(10,'auth','0005_alter_user_last_login_null','2023-09-02 07:30:03.137190'),
(11,'auth','0006_require_contenttypes_0002','2023-09-02 07:30:03.141401'),
(12,'auth','0007_alter_validators_add_error_messages','2023-09-02 07:30:03.152962'),
(13,'auth','0008_alter_user_username_max_length','2023-09-02 07:30:03.209963'),
(14,'auth','0009_alter_user_last_name_max_length','2023-09-02 07:30:03.258180'),
(15,'auth','0010_alter_group_name_max_length','2023-09-02 07:30:03.291327'),
(16,'auth','0011_update_proxy_permissions','2023-09-02 07:30:03.299625'),
(17,'auth','0012_alter_user_first_name_max_length','2023-09-02 07:30:03.356892'),
(18,'homeapp','0001_initial','2023-09-02 07:30:04.235212'),
(19,'sessions','0001_initial','2023-09-02 07:30:04.275720');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_session` */

/*Table structure for table `homeapp_architectexterior_table` */

DROP TABLE IF EXISTS `homeapp_architectexterior_table`;

CREATE TABLE `homeapp_architectexterior_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `house_name` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `pincode` bigint NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_architectext_LOGIN_id_2ab221aa_fk_homeapp_l` (`LOGIN_id`),
  CONSTRAINT `homeapp_architectext_LOGIN_id_2ab221aa_fk_homeapp_l` FOREIGN KEY (`LOGIN_id`) REFERENCES `homeapp_login_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_architectexterior_table` */

/*Table structure for table `homeapp_chat_table` */

DROP TABLE IF EXISTS `homeapp_chat_table`;

CREATE TABLE `homeapp_chat_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `message` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_chat_table_LOGIN_id_9a2b275d_fk_homeapp_login_table_id` (`LOGIN_id`),
  CONSTRAINT `homeapp_chat_table_LOGIN_id_9a2b275d_fk_homeapp_login_table_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `homeapp_login_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_chat_table` */

/*Table structure for table `homeapp_complaint_table` */

DROP TABLE IF EXISTS `homeapp_complaint_table`;

CREATE TABLE `homeapp_complaint_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `complaint` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_complaint_ta_USER_id_a67cad04_fk_homeapp_u` (`USER_id`),
  CONSTRAINT `homeapp_complaint_ta_USER_id_a67cad04_fk_homeapp_u` FOREIGN KEY (`USER_id`) REFERENCES `homeapp_user_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_complaint_table` */

/*Table structure for table `homeapp_construction_table` */

DROP TABLE IF EXISTS `homeapp_construction_table`;

CREATE TABLE `homeapp_construction_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `price` bigint NOT NULL,
  `stock` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_construction_table` */

/*Table structure for table `homeapp_customizedplan_table` */

DROP TABLE IF EXISTS `homeapp_customizedplan_table`;

CREATE TABLE `homeapp_customizedplan_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL,
  `plan` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `budget` bigint NOT NULL,
  `ARCHITECHEXTERIOR_id` bigint NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_customizedpl_ARCHITECHEXTERIOR_id_a211531e_fk_homeapp_a` (`ARCHITECHEXTERIOR_id`),
  KEY `homeapp_customizedpl_USER_id_1ede3c02_fk_homeapp_u` (`USER_id`),
  CONSTRAINT `homeapp_customizedpl_ARCHITECHEXTERIOR_id_a211531e_fk_homeapp_a` FOREIGN KEY (`ARCHITECHEXTERIOR_id`) REFERENCES `homeapp_architectexterior_table` (`id`),
  CONSTRAINT `homeapp_customizedpl_USER_id_1ede3c02_fk_homeapp_u` FOREIGN KEY (`USER_id`) REFERENCES `homeapp_user_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_customizedplan_table` */

/*Table structure for table `homeapp_design_book` */

DROP TABLE IF EXISTS `homeapp_design_book`;

CREATE TABLE `homeapp_design_book` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `totalamount` bigint NOT NULL,
  `date` varchar(100) NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_design_book_USER_id_648bd9d4_fk_homeapp_user_table_id` (`USER_id`),
  CONSTRAINT `homeapp_design_book_USER_id_648bd9d4_fk_homeapp_user_table_id` FOREIGN KEY (`USER_id`) REFERENCES `homeapp_user_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_design_book` */

/*Table structure for table `homeapp_design_bookitem` */

DROP TABLE IF EXISTS `homeapp_design_bookitem`;

CREATE TABLE `homeapp_design_bookitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `CONSTRUCTION_id` bigint NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_design_booki_CONSTRUCTION_id_4bc84382_fk_homeapp_c` (`CONSTRUCTION_id`),
  KEY `homeapp_design_booki_USER_id_e11029dc_fk_homeapp_u` (`USER_id`),
  CONSTRAINT `homeapp_design_booki_CONSTRUCTION_id_4bc84382_fk_homeapp_c` FOREIGN KEY (`CONSTRUCTION_id`) REFERENCES `homeapp_construction_table` (`id`),
  CONSTRAINT `homeapp_design_booki_USER_id_e11029dc_fk_homeapp_u` FOREIGN KEY (`USER_id`) REFERENCES `homeapp_user_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_design_bookitem` */

/*Table structure for table `homeapp_exteriordesign_table` */

DROP TABLE IF EXISTS `homeapp_exteriordesign_table`;

CREATE TABLE `homeapp_exteriordesign_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image` varchar(100) NOT NULL,
  `description` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `ARCHITECTEXTERIOR_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_exteriordesi_ARCHITECTEXTERIOR_id_eb56236a_fk_homeapp_a` (`ARCHITECTEXTERIOR_id`),
  CONSTRAINT `homeapp_exteriordesi_ARCHITECTEXTERIOR_id_eb56236a_fk_homeapp_a` FOREIGN KEY (`ARCHITECTEXTERIOR_id`) REFERENCES `homeapp_architectexterior_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_exteriordesign_table` */

/*Table structure for table `homeapp_login_table` */

DROP TABLE IF EXISTS `homeapp_login_table`;

CREATE TABLE `homeapp_login_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_login_table` */

insert  into `homeapp_login_table`(`id`,`username`,`password`,`type`) values 
(1,'admin','admin','admin'),
(2,'architect','architect','architect'),
(3,'exterior','exterior','exterior');

/*Table structure for table `homeapp_plan_table` */

DROP TABLE IF EXISTS `homeapp_plan_table`;

CREATE TABLE `homeapp_plan_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `description` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `ARCHITECTEXTERIOR_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_plan_table_ARCHITECTEXTERIOR_id_3206d1fd_fk_homeapp_a` (`ARCHITECTEXTERIOR_id`),
  CONSTRAINT `homeapp_plan_table_ARCHITECTEXTERIOR_id_3206d1fd_fk_homeapp_a` FOREIGN KEY (`ARCHITECTEXTERIOR_id`) REFERENCES `homeapp_architectexterior_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_plan_table` */

/*Table structure for table `homeapp_property_table` */

DROP TABLE IF EXISTS `homeapp_property_table`;

CREATE TABLE `homeapp_property_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `location` varchar(100) NOT NULL,
  `property_name` varchar(100) NOT NULL,
  `contact` bigint NOT NULL,
  `description` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_property_table` */

/*Table structure for table `homeapp_rating_table` */

DROP TABLE IF EXISTS `homeapp_rating_table`;

CREATE TABLE `homeapp_rating_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `ARCHITECHEXTERIOR_id` bigint NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_rating_table_ARCHITECHEXTERIOR_id_715ee046_fk_homeapp_a` (`ARCHITECHEXTERIOR_id`),
  KEY `homeapp_rating_table_USER_id_272110b5_fk_homeapp_user_table_id` (`USER_id`),
  CONSTRAINT `homeapp_rating_table_ARCHITECHEXTERIOR_id_715ee046_fk_homeapp_a` FOREIGN KEY (`ARCHITECHEXTERIOR_id`) REFERENCES `homeapp_architectexterior_table` (`id`),
  CONSTRAINT `homeapp_rating_table_USER_id_272110b5_fk_homeapp_user_table_id` FOREIGN KEY (`USER_id`) REFERENCES `homeapp_user_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_rating_table` */

/*Table structure for table `homeapp_shops_table` */

DROP TABLE IF EXISTS `homeapp_shops_table`;

CREATE TABLE `homeapp_shops_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `pin` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` bigint NOT NULL,
  `district` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_shops_table_LOGIN_id_e218f406_fk_homeapp_login_table_id` (`LOGIN_id`),
  CONSTRAINT `homeapp_shops_table_LOGIN_id_e218f406_fk_homeapp_login_table_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `homeapp_login_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_shops_table` */

/*Table structure for table `homeapp_user_table` */

DROP TABLE IF EXISTS `homeapp_user_table`;

CREATE TABLE `homeapp_user_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `age` bigint NOT NULL,
  `housename` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pincode` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` bigint NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homeapp_user_table_LOGIN_id_9afde32f_fk_homeapp_login_table_id` (`LOGIN_id`),
  CONSTRAINT `homeapp_user_table_LOGIN_id_9afde32f_fk_homeapp_login_table_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `homeapp_login_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `homeapp_user_table` */

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
