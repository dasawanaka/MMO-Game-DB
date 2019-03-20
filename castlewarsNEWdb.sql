SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS `castlewars` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `castlewars`;

DROP TABLE IF EXISTS `authority`;
CREATE TABLE IF NOT EXISTS `authority` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

INSERT INTO `authority` (`id`, `name`, `code`) VALUES
(1, 'Test Authority', 'test'),
(2, 'EditAccount', 'editaccount'),
(3, 'Play', 'play');

DROP TABLE IF EXISTS `oauth_client_details`;
CREATE TABLE IF NOT EXISTS `oauth_client_details` (
  `client_id` varchar(256) NOT NULL,
  `resource_ids` varchar(256) DEFAULT NULL,
  `client_secret` varchar(256) DEFAULT NULL,
  `scope` varchar(256) DEFAULT NULL,
  `authorized_grant_types` varchar(256) DEFAULT NULL,
  `web_server_redirect_uri` varchar(256) DEFAULT NULL,
  `authorities` varchar(256) DEFAULT NULL,
  `access_token_validity` int(11) DEFAULT NULL,
  `refresh_token_validity` int(11) DEFAULT NULL,
  `additional_information` varchar(4096) DEFAULT NULL,
  `autoapprove` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `oauth_client_details` (`client_id`, `resource_ids`, `client_secret`, `scope`, `authorized_grant_types`, `web_server_redirect_uri`, `authorities`, `access_token_validity`, `refresh_token_validity`, `additional_information`, `autoapprove`) VALUES
('OAUTH_DEMO_CLIENT_ID', 'OAUTH_RESOURCE', '$2a$10$5IZ9f4x6xS3UnRix.57Y8.dNieo4oP4w0ZZr5S94ZUp.Tb70QwKtS', 'OAUTH_DEMO', 'password,refresh_token', '', NULL, 1800, 86400, NULL, NULL),
('WEBSITE_CLIENT', 'OAUTH_RESOURCE', '$2a$10$NtwTrpZ63z3D183lAsYwTud.d/CtrqhGGdgU586NPKwH0qbpHTJdW', 'OAUTH_WEBSITE', 'password,refresh_token', '', NULL, 1800, 86400, NULL, NULL);

DROP TABLE IF EXISTS `role`;
CREATE TABLE IF NOT EXISTS `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

INSERT INTO `role` (`id`, `name`, `description`) VALUES
(1, 'Admin', 'Admin'),
(2, 'User', 'User');

DROP TABLE IF EXISTS `role_authority`;
CREATE TABLE IF NOT EXISTS `role_authority` (
  `role_id` int(11) NOT NULL,
  `authority_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`,`authority_id`),
  KEY `fk_role_has_authority_authority1_idx` (`authority_id`),
  KEY `fk_role_has_authority_role_idx` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `role_authority` (`role_id`, `authority_id`) VALUES
(1, 1),
(2, 2),
(2, 3);

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `status` varchar(10) NOT NULL,
  `failed_login_attempt_count` int(2) NOT NULL,
  `last_failed_login_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

INSERT INTO `user` (`id`, `name`, `username`, `password`, `status`, `failed_login_attempt_count`, `last_failed_login_date`) VALUES
(1, 'Admin', 'admin', '$2a$10$5IZ9f4x6xS3UnRix.57Y8.dNieo4oP4w0ZZr5S94ZUp.Tb70QwKtS', 'A', 0, NULL),
(2, 'tester', 'tester@test.com', '$2a$10$UyE2IQCUIoUOkjwwVcu6W.X1cIsKJrTVxnB4yrXsMBqB9oIw/OmS.', 'A', 0, NULL),
(3, 'tester12', 'tester12@test.com', '$2a$10$d7HrL5sGBwkd6zYJKS5XquupXqPIVv.AJAqV88bfnyBcDEfNnLPrK', 'A', 0, NULL),
(4, 'tester1', 'tester1@test.com', '$2a$10$.YQ1mb1Pk3I5wv9o11gTZOHi1WkmOYtmJ/3ZMV1iUCd/lUVYEWxGC', 'A', 0, NULL);

DROP TABLE IF EXISTS `user_role`;
CREATE TABLE IF NOT EXISTS `user_role` (
  `role_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `fk_role_has_user_user1_idx` (`user_id`),
  KEY `fk_role_has_user_role1_idx` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `user_role` (`role_id`, `user_id`) VALUES
(1, 1);


ALTER TABLE `role_authority`
  ADD CONSTRAINT `fk_role_has_authority_authority1` FOREIGN KEY (`authority_id`) REFERENCES `authority` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_role_has_authority_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `user_role`
  ADD CONSTRAINT `fk_role_has_user_role1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_role_has_user_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
USE `phpmyadmin`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
