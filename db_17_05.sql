-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Czas generowania: 17 Maj 2019, 07:51
-- Wersja serwera: 10.1.38-MariaDB
-- Wersja PHP: 7.3.4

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
-- Struktura tabeli dla tabeli `authority`
--

DROP TABLE IF EXISTS `authority`;
CREATE TABLE `authority` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `code` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
CREATE TABLE `buildings` (
  `building_id` int(11) NOT NULL,
  `building_name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
CREATE TABLE `buildings_queue` (
  `id` int(11) NOT NULL,
  `village_id` int(11) NOT NULL,
  `building_id` int(11) NOT NULL,
  `start_timestamp` bigint(30) NOT NULL,
  `end_timestamp` bigint(30) NOT NULL,
  `received` tinyint(1) NOT NULL,
  `next_lvl` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `buildings_queue`
--

TRUNCATE TABLE `buildings_queue`;
--
-- Zrzut danych tabeli `buildings_queue`
--

INSERT INTO `buildings_queue` (`id`, `village_id`, `building_id`, `start_timestamp`, `end_timestamp`, `received`, `next_lvl`) VALUES
(1, 12, 4, 1557956402957, 1557956402963, 0, 2);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `oauth_client_details`
--

DROP TABLE IF EXISTS `oauth_client_details`;
CREATE TABLE `oauth_client_details` (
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
  `autoapprove` varchar(256) DEFAULT NULL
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
-- Struktura tabeli dla tabeli `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
CREATE TABLE `role_authority` (
  `role_id` int(11) NOT NULL,
  `authority_id` int(11) NOT NULL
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
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `status` varchar(10) NOT NULL,
  `failed_login_attempt_count` int(2) NOT NULL,
  `last_failed_login_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `user`
--

TRUNCATE TABLE `user`;
--
-- Zrzut danych tabeli `user`
--

INSERT INTO `user` (`id`, `name`, `username`, `password`, `status`, `failed_login_attempt_count`, `last_failed_login_date`) VALUES
(1, 'Admin', 'admin', '$2a$10$5IZ9f4x6xS3UnRix.57Y8.dNieo4oP4w0ZZr5S94ZUp.Tb70QwKtS', 'A', 0, NULL),
(7, 'TestTworzenieWioski', 'deb3d@test.com', '$2a$10$f529kH.EHhsRMx4u7weUw.pDBwZapTH9F7MTrBdXY1q2G4fhM7JMW', 'A', 0, NULL),
(8, 'WitoldTrzebiatowski', 'witek@test.com', '$2a$10$udh.sVALHwpPPP38jyBQiOvA24N9dDoGHUByrkVohIxEbmi1mukzO', 'A', 0, NULL),
(9, 'ussssss', 'maciek@wp.pl', '$2a$10$eOpL.vZj2v6bu8etxCvw9exmKEeR2Yms6xvAzOikfgcfBcm2k8Obu', 'A', 0, NULL),
(10, 'sfssdfsdf', 'sdf!@ss.ds', '$2a$10$/ddmgriuhI./7NxAtJIgyOGsX26uvhLS2xYWchnLgbkjpQpTs5/aq', 'A', 0, NULL),
(11, 'michal', 'md@wp.pl', '$2a$10$8aACGENjkUj2OPCk7RRpIuA5VoTRvE/DFB3CSkk0rntz2KcFUgkyu', 'A', 0, NULL),
(12, 'test123', 'test@testowy.com', '$2a$10$2qkiTDeDjFgx7ici14BlquL9IC9hjR7qExTojsKePKO7AuEdz/RG2', 'A', 0, NULL),
(13, 'MichalTester', 'michal@test.com', '$2a$10$4RZeKjSwa0MKFqD.2yfVAe/V8mSR2pbn0GrtvvY0zUTFeqdhKVPBO', 'A', 0, NULL),
(14, 'asdasd', 'micdan16@wp.pl', '$2a$10$cXDpf6/W99b26.IUMLb6YOScBVlNm4/7zJ1I5xFT6Fu6BNQ3c8LhG', 'A', 0, NULL),
(15, 'asdasda', 'micdan16@wp2.pl', '$2a$10$jMrw6nqtcp5KnefwuJ9qnuIqKMci/Yl9JsBxXOHxEfcUQZkR6OwUq', 'A', 0, NULL),
(16, 'nowyUser', 'nw@user.com', '$2a$10$UsBHRrXhUqEs0gtlud9W9up44SfDdexTuXXhjcUlB8KLvTM/Njdmi', 'A', 0, NULL),
(17, 'newUserre', 'nww@user.pl', '$2a$10$n/kYkIRDXRop.Xn8qQVsC.7DfXxrd8NFAabwkSOrg12w2gpC/T9Vy', 'A', 0, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `user_role`
--

DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role` (
  `role_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `user_role`
--

TRUNCATE TABLE `user_role`;
--
-- Zrzut danych tabeli `user_role`
--

INSERT INTO `user_role` (`role_id`, `user_id`) VALUES
(1, 1),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `village`
--

DROP TABLE IF EXISTS `village`;
CREATE TABLE `village` (
  `id` int(11) NOT NULL,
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
  `population` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Tabela Truncate przed wstawieniem `village`
--

TRUNCATE TABLE `village`;
--
-- Zrzut danych tabeli `village`
--

INSERT INTO `village` (`id`, `owner_id`, `name`, `headquarters`, `central_square`, `barracks`, `timber_camp`, `clay_pit`, `iron_mine`, `warehouse`, `wall`, `farm`, `points`, `location_x`, `location_y`, `last_timestamp`, `wood`, `clay`, `iron`, `loyalty`, `population`) VALUES
(2, 7, 'Village TestTworzenieWioski', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1553796408092, 1000, 1000, 1000, 100, 0),
(3, 8, 'Village WitoldTrzebiatowski', 1, 0, 0, 1, 1, 1, 1, 0, 1, 40, 0, 0, 1553658419624, 1500, 1500, 1500, 100, 0),
(4, 9, 'Village ussssss', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1553804684882, 1000, 1000, 1000, 100, 0),
(5, 10, 'Village sfssdfsdf', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1553807760426, 1000, 1000, 1000, 100, 0),
(6, 11, 'Village michal', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1554053010106, 1000, 1000, 1000, 100, 0),
(7, 12, 'Village test123', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1554057868994, 1000, 1000, 1000, 100, 0),
(8, 13, 'Wioska MichalTester', 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1554924935441, 1000, 1000, 1000, 100, 0),
(9, 14, 'Wioska asdasd', 1, 0, 0, 1, 1, 1, 1, 0, 1, 40, 0, 0, 1557440047962, 1000, 1000, 1000, 100, 0),
(10, 15, 'Wioska asdasda', 1, 0, 0, 1, 1, 1, 1, 0, 1, 40, 0, 0, 1557440534627, 1000, 1000, 1000, 100, 0),
(11, 16, 'Wioska nowyUser', 1, 0, 0, 1, 1, 1, 1, 0, 1, 75, 0, 0, 1557953609751, 1003, 1003, 1003, 100, 0),
(12, 17, 'Wioska newUserre', 1, 0, 0, 1, 1, 1, 1, 0, 1, 40, 0, 0, 1557956569359, 828, 978, 962, 100, 161);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `authority`
--
ALTER TABLE `authority`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`);

--
-- Indeksy dla tabeli `buildings`
--
ALTER TABLE `buildings`
  ADD PRIMARY KEY (`building_id`);

--
-- Indeksy dla tabeli `buildings_queue`
--
ALTER TABLE `buildings_queue`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `oauth_client_details`
--
ALTER TABLE `oauth_client_details`
  ADD PRIMARY KEY (`client_id`);

--
-- Indeksy dla tabeli `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`);

--
-- Indeksy dla tabeli `role_authority`
--
ALTER TABLE `role_authority`
  ADD PRIMARY KEY (`role_id`,`authority_id`),
  ADD KEY `fk_role_has_authority_authority1_idx` (`authority_id`),
  ADD KEY `fk_role_has_authority_role_idx` (`role_id`);

--
-- Indeksy dla tabeli `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_UNIQUE` (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeksy dla tabeli `user_role`
--
ALTER TABLE `user_role`
  ADD PRIMARY KEY (`role_id`,`user_id`),
  ADD KEY `fk_role_has_user_user1_idx` (`user_id`),
  ADD KEY `fk_role_has_user_role1_idx` (`role_id`);

--
-- Indeksy dla tabeli `village`
--
ALTER TABLE `village`
  ADD PRIMARY KEY (`id`),
  ADD KEY `village_ibfk_1` (`owner_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT dla tabeli `authority`
--
ALTER TABLE `authority`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT dla tabeli `buildings`
--
ALTER TABLE `buildings`
  MODIFY `building_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT dla tabeli `buildings_queue`
--
ALTER TABLE `buildings_queue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT dla tabeli `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT dla tabeli `village`
--
ALTER TABLE `village`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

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
