-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Czas generowania: 10 Cze 2019, 18:05
-- Wersja serwera: 10.1.37-MariaDB
-- Wersja PHP: 7.3.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `castlewars`
--
CREATE DATABASE IF NOT EXISTS `castlewars` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `castlewars`;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `army`
--

DROP TABLE IF EXISTS `army`;
CREATE TABLE IF NOT EXISTS `army` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `village_id` int(11) NOT NULL,
  `spear_fighter` int(11) NOT NULL,
  `swordsman` int(11) NOT NULL,
  `archer` int(11) NOT NULL,
  `cavalary` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `army`
--

TRUNCATE TABLE `army`;
--
-- Zrzut danych tabeli `army`
--

INSERT INTO `army` (`id`, `village_id`, `spear_fighter`, `swordsman`, `archer`, `cavalary`) VALUES
(1, 21, 100, 25, 0, 0);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `authority`
--

DROP TABLE IF EXISTS `authority`;
CREATE TABLE IF NOT EXISTS `authority` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `authority`
--

TRUNCATE TABLE `authority`;
--
-- Zrzut danych tabeli `authority`
--

INSERT INTO `authority` (`id`, `name`, `code`) VALUES
(1, 'Test Authority', 'test'),
(2, 'EditAccount', 'editaccount'),
(3, 'Play', 'play'),
(4, 'User', 'user');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `buildings`
--

DROP TABLE IF EXISTS `buildings`;
CREATE TABLE IF NOT EXISTS `buildings` (
  `building_id` int(11) NOT NULL AUTO_INCREMENT,
  `building_name` varchar(20) NOT NULL,
  PRIMARY KEY (`building_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `buildings`
--

TRUNCATE TABLE `buildings`;
--
-- Zrzut danych tabeli `buildings`
--

INSERT INTO `buildings` (`building_id`, `building_name`) VALUES
(1, 'headquadrates'),
(2, 'barracks'),
(3, 'timbercamp'),
(4, 'claypit'),
(5, 'ironmine'),
(6, 'centralsquare'),
(7, 'warehouse'),
(8, 'wall'),
(9, 'farm');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `buildings_queue`
--

DROP TABLE IF EXISTS `buildings_queue`;
CREATE TABLE IF NOT EXISTS `buildings_queue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `village_id` int(11) NOT NULL,
  `building_id` varchar(20) NOT NULL,
  `start_timestamp` bigint(30) NOT NULL,
  `end_timestamp` bigint(30) NOT NULL,
  `received` tinyint(1) NOT NULL,
  `next_lvl` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `buildings_queue`
--

TRUNCATE TABLE `buildings_queue`;
--
-- Zrzut danych tabeli `buildings_queue`
--

INSERT INTO `buildings_queue` (`id`, `village_id`, `building_id`, `start_timestamp`, `end_timestamp`, `received`, `next_lvl`) VALUES
(107, 21, 'HEADQUARTERS', 1560108742743, 1560109582743, 1, 2),
(108, 21, 'HEADQUARTERS', 1560109582743, 1560110782743, 1, 3),
(109, 21, 'CENTRAL_SQUARE', 1560108841792, 1560109141792, 1, 1),
(110, 21, 'BARRACKS', 1560113312206, 1560113600206, 1, 5);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `oauth_client_details`
--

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

--
-- Tabela Truncate przed wstawieniem `oauth_client_details`
--

TRUNCATE TABLE `oauth_client_details`;
--
-- Zrzut danych tabeli `oauth_client_details`
--

INSERT INTO `oauth_client_details` (`client_id`, `resource_ids`, `client_secret`, `scope`, `authorized_grant_types`, `web_server_redirect_uri`, `authorities`, `access_token_validity`, `refresh_token_validity`, `additional_information`, `autoapprove`) VALUES
('WEBSITE_CLIENT', 'OAUTH_RESOURCE', '$2a$10$NtwTrpZ63z3D183lAsYwTud.d/CtrqhGGdgU586NPKwH0qbpHTJdW', 'OAUTH_WEBSITE', 'password,refresh_token', '', NULL, 1800, 86400, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `recruitment_queue`
--

DROP TABLE IF EXISTS `recruitment_queue`;
CREATE TABLE IF NOT EXISTS `recruitment_queue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `village_id` int(11) NOT NULL,
  `start_timestamp` bigint(30) NOT NULL,
  `end_all` tinyint(1) NOT NULL DEFAULT '0',
  `recruit_value` int(11) NOT NULL,
  `recruit_now` int(11) NOT NULL,
  `unit_id` varchar(25) NOT NULL,
  `last_update` bigint(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `recruitment_queue`
--

TRUNCATE TABLE `recruitment_queue`;
--
-- Zrzut danych tabeli `recruitment_queue`
--

INSERT INTO `recruitment_queue` (`id`, `village_id`, `start_timestamp`, `end_all`, `recruit_value`, `recruit_now`, `unit_id`, `last_update`) VALUES
(1, 21, 1560113871735, 0, 10, 0, 'SPEAR_FIGHTER', 1560113871735),
(2, 21, 1560114261623, 0, 50, 0, 'SPEAR_FIGHTER', 1560114261623),
(3, 21, 1560114570713, 0, 150, 0, 'SPEAR_FIGHTER', 1560114570713);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE IF NOT EXISTS `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `role`
--

TRUNCATE TABLE `role`;
--
-- Zrzut danych tabeli `role`
--

INSERT INTO `role` (`id`, `name`, `description`) VALUES
(1, 'Admin', 'Admin'),
(2, 'User', 'User');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `role_authority`
--

DROP TABLE IF EXISTS `role_authority`;
CREATE TABLE IF NOT EXISTS `role_authority` (
  `role_id` int(11) NOT NULL,
  `authority_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`,`authority_id`),
  KEY `fk_role_has_authority_authority1_idx` (`authority_id`),
  KEY `fk_role_has_authority_role_idx` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `role_authority`
--

TRUNCATE TABLE `role_authority`;
--
-- Zrzut danych tabeli `role_authority`
--

INSERT INTO `role_authority` (`role_id`, `authority_id`) VALUES
(1, 1),
(2, 2),
(2, 3),
(2, 4);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user`
--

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
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `user`
--

TRUNCATE TABLE `user`;
--
-- Zrzut danych tabeli `user`
--

INSERT INTO `user` (`id`, `name`, `username`, `password`, `status`, `failed_login_attempt_count`, `last_failed_login_date`) VALUES
(1, 'Admin', 'admin', '$2a$10$5IZ9f4x6xS3UnRix.57Y8.dNieo4oP4w0ZZr5S94ZUp.Tb70QwKtS', 'A', 0, NULL),
(31, 'user15', 'user15@user.com', '$2a$10$sj.nswnQxXPC3hWX0R78lee5UCbSVg1Rgjn9ecuf07BssZ1opY9Z6', 'A', 0, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_role`
--

DROP TABLE IF EXISTS `user_role`;
CREATE TABLE IF NOT EXISTS `user_role` (
  `role_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `fk_role_has_user_user1_idx` (`user_id`),
  KEY `fk_role_has_user_role1_idx` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `user_role`
--

TRUNCATE TABLE `user_role`;
--
-- Zrzut danych tabeli `user_role`
--

INSERT INTO `user_role` (`role_id`, `user_id`) VALUES
(2, 31);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `village`
--

DROP TABLE IF EXISTS `village`;
CREATE TABLE IF NOT EXISTS `village` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `headquarters` int(2) NOT NULL DEFAULT '1',
  `central_square` int(2) NOT NULL DEFAULT '1',
  `barracks` int(2) NOT NULL DEFAULT '0',
  `timber_camp` int(2) NOT NULL DEFAULT '1',
  `clay_pit` int(2) NOT NULL DEFAULT '1',
  `iron_mine` int(2) NOT NULL DEFAULT '1',
  `warehouse` int(2) NOT NULL DEFAULT '1',
  `wall` int(2) NOT NULL DEFAULT '0',
  `farm` int(2) NOT NULL DEFAULT '1',
  `points` int(11) NOT NULL,
  `location_x` int(11) NOT NULL,
  `location_y` int(11) NOT NULL,
  `last_timestamp` bigint(30) NOT NULL,
  `wood` int(11) NOT NULL DEFAULT '1000',
  `clay` int(11) NOT NULL DEFAULT '1000',
  `iron` int(11) NOT NULL DEFAULT '1000',
  `loyalty` int(2) NOT NULL,
  `population` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `village_ibfk_1` (`owner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `village`
--

TRUNCATE TABLE `village`;
--
-- Zrzut danych tabeli `village`
--

INSERT INTO `village` (`id`, `owner_id`, `name`, `headquarters`, `central_square`, `barracks`, `timber_camp`, `clay_pit`, `iron_mine`, `warehouse`, `wall`, `farm`, `points`, `location_x`, `location_y`, `last_timestamp`, `wood`, `clay`, `iron`, `loyalty`, `population`) VALUES
(21, 31, 'Wioska user15', 3, 1, 5, 1, 1, 1, 20, 0, 1, 118, 0, 0, 1560114643237, 44016, 48416, 52816, 100, 180);

--
-- Ograniczenia dla zrzutów tabel
--

--
-- Ograniczenia dla tabeli `role_authority`
--
ALTER TABLE `role_authority`
  ADD CONSTRAINT `fk_role_has_authority_authority1` FOREIGN KEY (`authority_id`) REFERENCES `authority` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_role_has_authority_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `user_role`
--
ALTER TABLE `user_role`
  ADD CONSTRAINT `fk_role_has_user_role1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_role_has_user_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Ograniczenia dla tabeli `village`
--
ALTER TABLE `village`
  ADD CONSTRAINT `village_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `user` (`id`) ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
