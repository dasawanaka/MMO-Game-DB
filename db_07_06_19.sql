-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Czas generowania: 07 Cze 2019, 16:43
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
  `building_id` varchar(20) NOT NULL,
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
(55, 12, 'HEADQUARTERS', 1558629507977, 1558611758305, 1, 31),
(56, 12, 'HEADQUARTERS', 1558629621594, 1558613484722, 1, 32),
(57, 12, 'HEADQUARTERS', 1558638416355, 1558666892355, 1, 33),
(58, 12, 'HEADQUARTERS', 1558666892355, 1558697081955, 1, 34),
(59, 12, 'CLAY_PIT', 1559675618093, 1559678310893, 1, 11),
(60, 12, 'CLAY_PIT', 1559678310893, 1559681493293, 1, 12),
(61, 12, 'CLAY_PIT', 1559681771944, 1559685484744, 1, 13),
(62, 12, 'CLAY_PIT', 1559685484744, 1559689768744, 1, 14),
(63, 12, 'IRON_MINE', 1559754707737, 1559760256537, 1, 16),
(64, 12, 'IRON_MINE', 1559760256537, 1559766498937, 0, 17),
(65, 12, 'IRON_MINE', 1559766498937, 1559773475737, 0, 18),
(66, 12, 'BARRACKS', 1559761132094, 1559761315694, 1, 2),
(67, 12, 'BARRACKS', 1559761315694, 1559761621694, 1, 3),
(68, 12, 'BARRACKS', 1559761621694, 1559762090894, 1, 4),
(69, 12, 'BARRACKS', 1559762090894, 1559762764094, 1, 5),
(70, 12, 'BARRACKS', 1559762764094, 1559763682094, 1, 6),
(71, 12, 'BARRACKS', 1559763682094, 1559764885694, 0, 7),
(72, 12, 'BARRACKS', 1559764885694, 1559766415694, 0, 8),
(73, 12, 'BARRACKS', 1559766415694, 1559768312894, 0, 9),
(74, 12, 'BARRACKS', 1559768312894, 1559770618094, 0, 10),
(75, 12, 'BARRACKS', 1559770618094, 1559773372094, 0, 11),
(76, 12, 'BARRACKS', 1559773372094, 1559776615694, 0, 12),
(77, 12, 'BARRACKS', 1559776615694, 1559780389694, 0, 13),
(78, 12, 'BARRACKS', 1559780389694, 1559784734894, 0, 14),
(79, 12, 'BARRACKS', 1559784734894, 1559789692094, 0, 15),
(80, 12, 'BARRACKS', 1559789692094, 1559795302094, 0, 16),
(81, 12, 'BARRACKS', 1559795302094, 1559801605694, 0, 17),
(82, 12, 'BARRACKS', 1559801605694, 1559808643694, 0, 18),
(83, 12, 'BARRACKS', 1559808643694, 1559816456894, 0, 19),
(84, 12, 'BARRACKS', 1559816456894, 1559825086094, 0, 20),
(85, 12, 'BARRACKS', 1559825086094, 1559834572094, 0, 21),
(86, 12, 'BARRACKS', 1559834572094, 1559844955694, 0, 22),
(87, 12, 'BARRACKS', 1559844955694, 1559856277694, 0, 23),
(88, 12, 'BARRACKS', 1559856277694, 1559868578894, 0, 24),
(89, 12, 'BARRACKS', 1559868578894, 1559881900094, 0, 25),
(90, 17, 'BARRACKS', 1559761393910, 1559761693910, 1, 1),
(91, 17, 'BARRACKS', 1559761693910, 1559762233910, 1, 2),
(92, 12, 'WALL', 1559764318987, 1559764992187, 0, 2),
(93, 12, 'WALL', 1559764992187, 1559765910187, 0, 3),
(94, 12, 'WALL', 1559765910187, 1559767154587, 0, 4),
(95, 17, 'CENTRAL_SQUARE', 1559768362717, 1559768662717, 1, 1),
(96, 17, 'HEADQUARTERS', 1559769193253, 1559770033253, 0, 2),
(97, 17, 'HEADQUARTERS', 1559770033253, 1559771233253, 0, 3),
(98, 18, 'HEADQUARTERS', 1559918243269, 1559919083269, 0, 2),
(99, 18, 'CENTRAL_SQUARE', 1559918247471, 1559918547471, 0, 1);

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
(1, 'Admin', 'admin', '$2a$10$5IZ9f4x6xS3UnRix.57Y8.dNieo4oP4w0ZZr5S94ZUp.Tb70QwKtS', 'A', 0, NULL);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT dla tabeli `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT dla tabeli `village`
--
ALTER TABLE `village`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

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
