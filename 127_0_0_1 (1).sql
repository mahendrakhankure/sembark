-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2025 at 09:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `localdb`
--
CREATE DATABASE IF NOT EXISTS `localdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `localdb`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(150) NOT NULL,
  `role` varchar(50) NOT NULL,
  `status` enum('A','I') NOT NULL,
  `login` enum('Y','N') NOT NULL,
  `last_login_ip` varchar(50) NOT NULL,
  `created` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `email`, `mobile`, `username`, `password`, `role`, `status`, `login`, `last_login_ip`, `created`) VALUES
(1, 'Admin Matka', 'admin@matka.king.com', 9876543210, 'king_matka@local.com', '3d56f809c7ca6c1ac88b14432bc4fb0a', 'Admin', 'A', 'Y', '', '2022-05-03'),
(2, 'rahul', 'teamSupport@Result.com', 8468814536, 'teamSupport@Result.com', 'a4fab076ae310d1739f503e7af5701d9', 'Result Announcer', 'A', 'Y', '', '2022-08-18'),
(3, 'rock', 'teamSupport@CheckerRock.com', 7848596215, 'teamSupport@Checker.com', 'a63807f8796b2b1f63979b1e3ecfb4f4', 'Checker', 'A', 'Y', '', '2022-11-01'),
(4, 'HT', 'subAdmin@htSupport.com', 9896954415, 'subAdmin@htSupport.com', '82a1a4dbc65d022571a19b8f76612887', 'Sub Admin', 'A', 'Y', '', '2022-11-01'),
(5, 'BA', 'subAdmin@baSupport.com', 9875861348, 'subAdmin@baSupport.com', '8a7a57586fb35728906a4d4b4a7c82ed', 'Sub Admin', 'A', 'Y', '', '2022-11-01'),
(6, 'SH', 'teamSupport@shResult.com', 7545132695, 'teamSupport@shResult.com', '9c5454c83df6b8e94c00ce3a2b574e30', 'Result Announcer', 'A', 'Y', '', '2022-11-01'),
(7, 'SA', 'teamSupport@saResult.com', 7643152680, 'teamSupport@saResult.com', '46aef51e6a8aa34dbd0482d9d01fcef7', 'Result Announcer', 'A', 'Y', '', '2022-11-01'),
(10, 'MU', 'teamSupport@muResult.com', 7625439852, 'teamSupport@muResult.com', '8066b75d584ba588259b3a573bd0f6bc', 'Result Announcer', 'A', 'Y', '', '2022-11-01'),
(11, 'AB', 'teamSupport@abResult.com', 9856153477, 'teamSupport@abResult.com', 'a1e7bcc18fe32ce2ecf7709569ebca1a', 'Result Announcer', 'A', 'Y', '', '2022-11-01'),
(12, 'Taurus', 'teamSupport@CheckerTaurus.com', 9846351475, 'teamSupport@CheckerTaurus.com', '4385738b1450a64b743b258c7c551701', 'Checker', 'A', 'Y', '', '2022-11-03');

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `id` int(11) NOT NULL,
  `client_token` varchar(100) NOT NULL,
  `client_name` varchar(250) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(250) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `alternate_mobile` bigint(20) NOT NULL,
  `domain` varchar(250) NOT NULL,
  `ip_address` varchar(250) NOT NULL,
  `state` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `percentage` int(11) NOT NULL,
  `currency` varchar(10) NOT NULL,
  `status` enum('A','I') NOT NULL,
  `end_point_url` varchar(250) NOT NULL,
  `created` date NOT NULL,
  `updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`id`, `client_token`, `client_name`, `username`, `password`, `mobile`, `alternate_mobile`, `domain`, `ip_address`, `state`, `country`, `percentage`, `currency`, `status`, `end_point_url`, `created`, `updated`) VALUES
(1, 'c68bc19af5ee42c6102833e68970e0cf', 'hOMEcLIENT', 'client@home.gamil.com', 'e328c73b7d5727f672f256eff18361d1', 1646465564, 5665451584, '21561516', '2147483647', '16515615', '151515', 80, '51561', 'I', 'https://ganesha999.com/index.php/api/satta-iframe', '2022-05-11', '2025-04-06 13:43:36'),
(2, '25da54332a349da64992c22f905000e7', 'LAXMI', 'clientLaxmi@home.gamil.com', '2f3c0e109af50004fd91f265cbe0df73', 7475767172, 7879747576, '0', '203', 'Braziliya', 'Brazil', 75, 'Braziliyan', 'A', 'https://laxmi999.com/index.php/psapi/satta-iframe', '2022-07-12', '2025-04-06 13:43:36'),
(3, '520b26c613d168d4d2fec8b7c992b48d', 'SUPERBOOKS247_staging', 'fairbets.live@gmail.com', '520b26c613d168d4d2fec8b7c992b48d', 9876543211, 9087654321, 'fairbets.live', '18.188.50.14', 'Del', 'In', 10, 'Inr', 'A', 'https://cms.fairbets.live/admin/satta/integration', '2022-07-28', '2025-04-06 13:43:36'),
(4, '3085c3026a7e48712d95746381761c2d', 'FAIRBETS', 'fairbets.live@gmail.com', '3085c3026a7e48712d95746381761c2d', 9876543212, 9876543213, 'http://www.fairbets.co', '', 'Goa', 'India', 10, 'Inr', 'A', 'https://fairbets.co/api/v1/satta-matka', '2022-08-06', '2025-04-06 13:43:36'),
(5, '70f05f86e289b3d4a4fdb3e574a96e91', 'SUPERBOOKS247_PRODUCTION', 'SUPERBOOKS247_PRODUCTION', '70f05f86e289b3d4a4fdb3e574a96e91', 7672938727, 7672938723, 'superbook247.com', '18.191.161.153, 3.138.62.241', 'Goa', 'India', 100, 'In', 'A', 'https://cms.superbook247.com/admin/satta/integration', '2022-09-28', '2025-04-06 13:43:36');

-- --------------------------------------------------------

--
-- Table structure for table `king_bazar`
--

CREATE TABLE `king_bazar` (
  `id` int(11) NOT NULL,
  `bazar_name` varchar(50) NOT NULL,
  `time` time NOT NULL,
  `sequence` int(11) DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `icon1` varchar(100) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `text1` text DEFAULT NULL,
  `icon_status` int(11) DEFAULT NULL,
  `icon_status1` int(11) DEFAULT NULL,
  `status` enum('A','I') NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `king_bazar`
--

INSERT INTO `king_bazar` (`id`, `bazar_name`, `time`, `sequence`, `icon`, `icon1`, `text`, `text1`, `icon_status`, `icon_status1`, `status`, `updated_by`) VALUES
(2, 'Balaji', '05:00:00', 2, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', 1),
(3, 'DISAWAR ', '03:00:00', 1, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 0, 0, 'A', NULL),
(4, 'JANTA', '10:45:00', 3, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(5, 'METRO', '12:15:00', 4, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(6, 'GALI GOLD ', '14:15:00', 5, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(7, 'KALYAN GOLD', '15:45:00', 6, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(8, 'FARIDABAD ', '18:00:00', 7, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 0, 0, 'A', NULL),
(9, 'DISAWAR GOLD', '18:45:00', 8, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(10, 'GHAZIABAD', '20:00:00', 9, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 0, 0, 'A', NULL),
(11, 'RAJDHANI GOLD', '20:15:00', 10, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(12, 'KUBER', '22:20:00', 11, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(13, 'GALI', '23:00:00', 12, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 0, 0, 'A', NULL),
(14, 'DHANLAXMI ', '23:30:00', 13, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL),
(15, 'MUMBAI', '23:55:00', 14, 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 'A', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `king_bazar_rate`
--

CREATE TABLE `king_bazar_rate` (
  `id` int(11) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `game_type` int(11) NOT NULL,
  `rate` float NOT NULL,
  `status` enum('A','I') NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `king_bazar_rate`
--

INSERT INTO `king_bazar_rate` (`id`, `bazar_name`, `game_type`, `rate`, `status`, `updated_by`) VALUES
(1, 2, 1, 9.5, 'A', 1),
(2, 3, 2, 9, 'A', NULL),
(3, 4, 3, 90, 'A', NULL),
(4, 15, 2, 9.5, 'A', NULL),
(5, 14, 2, 9.5, 'A', NULL),
(6, 13, 2, 9, 'A', NULL),
(8, 11, 2, 9.5, 'A', NULL),
(10, 9, 3, 90, 'A', NULL),
(11, 8, 2, 9, 'A', NULL),
(12, 7, 2, 9.5, 'A', NULL),
(14, 3, 3, 90, 'A', NULL),
(15, 2, 2, 9.5, 'A', NULL),
(16, 2, 3, 90, 'A', NULL),
(17, 15, 1, 9.5, 'A', NULL),
(18, 15, 3, 90, 'A', NULL),
(19, 14, 1, 9.5, 'A', NULL),
(20, 14, 3, 90, 'A', NULL),
(21, 13, 1, 9, 'A', NULL),
(22, 13, 3, 90, 'A', NULL),
(23, 12, 1, 9.5, 'A', NULL),
(24, 12, 3, 90, 'A', NULL),
(25, 11, 1, 9.5, 'A', NULL),
(26, 11, 3, 90, 'A', NULL),
(27, 10, 1, 9, 'A', NULL),
(28, 9, 2, 9.5, 'A', NULL),
(29, 10, 3, 90, 'A', NULL),
(30, 9, 1, 9.5, 'A', NULL),
(31, 5, 3, 90, 'A', NULL),
(32, 8, 3, 90, 'A', NULL),
(33, 10, 2, 9, 'A', NULL),
(34, 5, 2, 9.5, 'A', NULL),
(35, 6, 3, 90, 'A', NULL),
(36, 6, 2, 9.5, 'A', NULL),
(37, 7, 3, 90, 'A', NULL),
(38, 4, 2, 9.5, 'A', NULL),
(39, 3, 1, 9, 'A', NULL),
(40, 4, 1, 9.5, 'A', NULL),
(41, 5, 1, 9.5, 'A', NULL),
(42, 6, 1, 9.5, 'A', NULL),
(43, 7, 1, 9.5, 'A', NULL),
(44, 8, 1, 9, 'A', NULL),
(45, 12, 2, 9.5, 'A', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `king_bazar_result`
--

CREATE TABLE `king_bazar_result` (
  `id` int(11) NOT NULL,
  `token` varchar(50) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `result_date` date NOT NULL,
  `result` varchar(2) NOT NULL,
  `status` enum('A','I','W') NOT NULL,
  `announcer` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `market_holidays`
--

CREATE TABLE `market_holidays` (
  `id` int(11) NOT NULL,
  `massage` text NOT NULL,
  `market_type` enum('Regular','Starline','Kingbazar') NOT NULL,
  `bazar_name` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regular_bazar`
--

CREATE TABLE `regular_bazar` (
  `id` int(11) NOT NULL,
  `bazar_name` varchar(50) NOT NULL,
  `open_time` time NOT NULL,
  `close_time` time NOT NULL,
  `days` varchar(250) NOT NULL,
  `sequence` int(11) NOT NULL,
  `icon` varchar(250) DEFAULT NULL,
  `icon1` varchar(50) DEFAULT NULL,
  `text` varchar(250) DEFAULT NULL,
  `text1` varchar(250) DEFAULT NULL,
  `icon_status` int(11) DEFAULT 0,
  `icon_status1` int(11) DEFAULT 0,
  `status` enum('A','I') NOT NULL,
  `time_status` int(11) NOT NULL DEFAULT 0,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regular_bazar_rate`
--

CREATE TABLE `regular_bazar_rate` (
  `id` int(11) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `game_name` int(11) NOT NULL,
  `rate` float NOT NULL,
  `commission` float NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `update_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regular_bazar_result`
--

CREATE TABLE `regular_bazar_result` (
  `id` int(11) NOT NULL,
  `token_open` varchar(250) NOT NULL,
  `token_close` varchar(250) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `result_date` date NOT NULL,
  `open` varchar(3) NOT NULL,
  `jodi` varchar(2) NOT NULL,
  `close` varchar(3) DEFAULT NULL,
  `status` enum('A','I','W') NOT NULL,
  `announcer` int(11) NOT NULL,
  `created` datetime DEFAULT NULL,
  `updated` timestamp NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regular_game_type`
--

CREATE TABLE `regular_game_type` (
  `id` int(11) NOT NULL,
  `game_name` varchar(50) NOT NULL,
  `sequence` int(11) NOT NULL,
  `icon` varchar(250) DEFAULT NULL,
  `status` enum('A','I') NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `starline_bazar`
--

CREATE TABLE `starline_bazar` (
  `id` int(11) NOT NULL,
  `bazar_name` varchar(50) NOT NULL,
  `icon` varchar(250) DEFAULT NULL,
  `status` enum('A','I') NOT NULL,
  `icon1` varchar(100) DEFAULT NULL,
  `icon2` varchar(100) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `text1` text DEFAULT NULL,
  `icon_status` int(11) DEFAULT NULL,
  `icon_status1` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `starline_bazar`
--

INSERT INTO `starline_bazar` (`id`, `bazar_name`, `icon`, `status`, `icon1`, `icon2`, `text`, `text1`, `icon_status`, `icon_status1`, `updated_by`) VALUES
(1, 'Kalyan Star Line', 'ic6.png', 'A', 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, 1),
(2, 'Milan Starline', 'ic7.png', 'A', 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, NULL),
(3, 'Dubai Starline', 'ic8.png', 'A', 'assets/images/tv2.png', 'assets/images/holiday2.png', 'Live TV\r\nResult', 'Holiday', 1, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `starline_bazar_result`
--

CREATE TABLE `starline_bazar_result` (
  `id` int(11) NOT NULL,
  `token` varchar(250) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `result_date` date NOT NULL,
  `result_patti` varchar(3) NOT NULL,
  `result_akda` int(11) DEFAULT NULL,
  `time` int(11) NOT NULL,
  `status` enum('A','I','R') NOT NULL DEFAULT 'A',
  `announcer` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `starline_bazar_time`
--

CREATE TABLE `starline_bazar_time` (
  `id` int(11) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `time` time NOT NULL,
  `sequence` int(11) DEFAULT NULL,
  `status` enum('A','I') NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `starline_bazar_time`
--

INSERT INTO `starline_bazar_time` (`id`, `bazar_name`, `time`, `sequence`, `status`, `updated_by`) VALUES
(1, 1, '11:00:00', 1, 'A', 1),
(4, 1, '13:00:00', 3, 'A', NULL),
(5, 1, '15:00:00', 5, 'A', NULL),
(6, 1, '12:00:00', 2, 'A', NULL),
(7, 1, '16:00:00', 6, 'A', NULL),
(8, 1, '17:00:00', 7, 'A', NULL),
(9, 1, '18:00:00', 8, 'A', NULL),
(10, 1, '19:00:00', 9, 'A', NULL),
(11, 1, '20:00:00', 10, 'A', NULL),
(12, 1, '21:00:00', 11, 'A', NULL),
(13, 1, '22:00:00', 12, 'A', NULL),
(14, 2, '09:30:00', 1, 'A', NULL),
(15, 2, '10:30:00', 2, 'A', NULL),
(16, 2, '11:30:00', 3, 'A', NULL),
(17, 2, '12:30:00', 4, 'A', NULL),
(18, 2, '13:30:00', 5, 'A', NULL),
(19, 2, '14:30:00', 6, 'A', NULL),
(20, 2, '15:30:00', 7, 'A', NULL),
(21, 2, '16:30:00', 8, 'A', NULL),
(22, 2, '17:30:00', 9, 'A', NULL),
(23, 2, '18:30:00', 10, 'A', NULL),
(24, 2, '19:30:00', 11, 'A', NULL),
(25, 2, '20:30:00', 12, 'A', NULL),
(37, 1, '14:00:00', 4, 'A', NULL),
(50, 3, '01:15:00', 7, 'A', NULL),
(51, 3, '01:45:00', 8, 'A', NULL),
(52, 3, '02:15:00', 9, 'A', NULL),
(53, 3, '02:45:00', 10, 'A', NULL),
(54, 3, '03:15:00', 11, 'A', NULL),
(55, 3, '03:45:00', 12, 'A', NULL),
(56, 3, '22:15:00', 1, 'A', NULL),
(57, 3, '22:45:00', 2, 'A', NULL),
(58, 3, '23:15:00', 3, 'A', NULL),
(59, 3, '23:45:00', 4, 'A', NULL),
(60, 3, '00:45:00', 6, 'A', NULL),
(61, 3, '00:15:00', 5, 'A', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `starline_bhav`
--

CREATE TABLE `starline_bhav` (
  `id` int(11) NOT NULL,
  `bazar_name` int(11) NOT NULL,
  `game_name` int(11) NOT NULL,
  `rate` float NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `starline_bhav`
--

INSERT INTO `starline_bhav` (`id`, `bazar_name`, `game_name`, `rate`, `updated_by`, `updated_date`) VALUES
(1, 1, 1, 140, 1, '0000-00-00 00:00:00'),
(2, 1, 2, 9.9, NULL, '0000-00-00 00:00:00'),
(3, 1, 3, 280, NULL, '0000-00-00 00:00:00'),
(4, 2, 1, 140, NULL, '0000-00-00 00:00:00'),
(5, 2, 2, 9.9, NULL, '0000-00-00 00:00:00'),
(6, 2, 3, 280, NULL, '0000-00-00 00:00:00'),
(7, 3, 1, 140, NULL, '0000-00-00 00:00:00'),
(8, 3, 2, 9.9, NULL, '0000-00-00 00:00:00'),
(9, 3, 3, 280, NULL, '0000-00-00 00:00:00'),
(10, 1, 4, 800, NULL, '0000-00-00 00:00:00'),
(11, 1, 5, 140, NULL, '0000-00-00 00:00:00'),
(12, 1, 6, 140, NULL, '0000-00-00 00:00:00'),
(13, 1, 7, 280, NULL, '0000-00-00 00:00:00'),
(14, 2, 4, 800, NULL, '0000-00-00 00:00:00'),
(15, 2, 5, 140, NULL, '0000-00-00 00:00:00'),
(16, 2, 6, 140, NULL, '0000-00-00 00:00:00'),
(17, 2, 7, 280, NULL, '0000-00-00 00:00:00'),
(18, 2, 12, 140, NULL, '0000-00-00 00:00:00'),
(19, 3, 4, 800, NULL, '0000-00-00 00:00:00'),
(20, 3, 5, 140, NULL, '0000-00-00 00:00:00'),
(21, 3, 6, 140, NULL, '0000-00-00 00:00:00'),
(22, 1, 8, 280, NULL, '0000-00-00 00:00:00'),
(23, 1, 12, 140, NULL, '0000-00-00 00:00:00'),
(24, 1, 11, 800, NULL, '0000-00-00 00:00:00'),
(25, 3, 7, 280, NULL, '0000-00-00 00:00:00'),
(26, 2, 11, 800, NULL, '0000-00-00 00:00:00'),
(27, 2, 8, 280, NULL, '0000-00-00 00:00:00'),
(28, 2, 9, 280, NULL, '0000-00-00 00:00:00'),
(29, 1, 9, 280, NULL, '0000-00-00 00:00:00'),
(30, 1, 10, 800, NULL, '0000-00-00 00:00:00'),
(31, 2, 10, 800, NULL, '0000-00-00 00:00:00'),
(32, 3, 8, 280, NULL, '0000-00-00 00:00:00'),
(33, 3, 9, 280, NULL, '0000-00-00 00:00:00'),
(34, 3, 10, 800, NULL, '0000-00-00 00:00:00'),
(35, 3, 11, 800, NULL, '0000-00-00 00:00:00'),
(36, 3, 12, 140, NULL, '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `starline_game_type`
--

CREATE TABLE `starline_game_type` (
  `id` int(11) NOT NULL,
  `game_name` varchar(50) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `priority` int(11) NOT NULL,
  `status` enum('A','I') NOT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `starline_game_type`
--

INSERT INTO `starline_game_type` (`id`, `game_name`, `icon`, `priority`, `status`, `updated_by`) VALUES
(1, 'Single Patti', 'tab16.png', 2, 'A', 1),
(2, 'Single Digit', 'tab18.png', 1, 'A', NULL),
(3, 'Double Patti', 'tab5.png', 3, 'A', NULL),
(4, 'Triple pana', 'tab8.png', 4, 'A', NULL),
(5, 'choice  pana SP', 'tab4.png', 7, 'A', NULL),
(6, 'SP Motor', 'tab9.png', 5, 'A', NULL),
(7, 'DP Motor', 'tab7.png', 6, 'A', NULL),
(8, 'Two Digit Panel DP', 'tab15.png', 8, 'I', NULL),
(9, 'choice  pana DP', NULL, 7, 'I', NULL),
(10, 'choice  pana TP', NULL, 8, 'I', NULL),
(11, 'Two Digit Panel TP', NULL, 9, 'I', NULL),
(12, 'Two Digit Panel SP', 'tab15.png', 8, 'A', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile` (`mobile`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `king_bazar`
--
ALTER TABLE `king_bazar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bazar_name` (`bazar_name`),
  ADD KEY `bazar_name_2` (`bazar_name`);

--
-- Indexes for table `king_bazar_rate`
--
ALTER TABLE `king_bazar_rate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `king_bazar_result`
--
ALTER TABLE `king_bazar_result`
  ADD PRIMARY KEY (`id`),
  ADD KEY `result_date` (`result_date`);

--
-- Indexes for table `market_holidays`
--
ALTER TABLE `market_holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `regular_bazar`
--
ALTER TABLE `regular_bazar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bazar_name` (`bazar_name`);

--
-- Indexes for table `regular_bazar_rate`
--
ALTER TABLE `regular_bazar_rate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `regular_bazar_result`
--
ALTER TABLE `regular_bazar_result`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_open` (`token_open`),
  ADD UNIQUE KEY `token_close` (`token_close`),
  ADD KEY `bazar_name` (`bazar_name`),
  ADD KEY `result_date` (`result_date`),
  ADD KEY `status` (`status`),
  ADD KEY `status_2` (`status`);

--
-- Indexes for table `regular_game_type`
--
ALTER TABLE `regular_game_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `game_name` (`game_name`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `starline_bazar`
--
ALTER TABLE `starline_bazar`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bazar_name` (`bazar_name`);

--
-- Indexes for table `starline_bazar_result`
--
ALTER TABLE `starline_bazar_result`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `result_akda` (`result_akda`),
  ADD KEY `result_date` (`result_date`);

--
-- Indexes for table `starline_bazar_time`
--
ALTER TABLE `starline_bazar_time`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `starline_bhav`
--
ALTER TABLE `starline_bhav`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `starline_game_type`
--
ALTER TABLE `starline_game_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `game_name` (`game_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `king_bazar`
--
ALTER TABLE `king_bazar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `king_bazar_rate`
--
ALTER TABLE `king_bazar_rate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `king_bazar_result`
--
ALTER TABLE `king_bazar_result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1514;

--
-- AUTO_INCREMENT for table `market_holidays`
--
ALTER TABLE `market_holidays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `regular_bazar`
--
ALTER TABLE `regular_bazar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `regular_bazar_rate`
--
ALTER TABLE `regular_bazar_rate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1276;

--
-- AUTO_INCREMENT for table `regular_bazar_result`
--
ALTER TABLE `regular_bazar_result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4854;

--
-- AUTO_INCREMENT for table `regular_game_type`
--
ALTER TABLE `regular_game_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `starline_bazar`
--
ALTER TABLE `starline_bazar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `starline_bazar_result`
--
ALTER TABLE `starline_bazar_result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3913;

--
-- AUTO_INCREMENT for table `starline_bazar_time`
--
ALTER TABLE `starline_bazar_time`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `starline_bhav`
--
ALTER TABLE `starline_bhav`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `starline_game_type`
--
ALTER TABLE `starline_game_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"sembark\",\"table\":\"urls\"},{\"db\":\"sembark\",\"table\":\"invitations\"},{\"db\":\"sembark\",\"table\":\"users\"},{\"db\":\"sembark\",\"table\":\"admins\"},{\"db\":\"rgame\",\"table\":\"markets\"},{\"db\":\"rgame\",\"table\":\"admins\"},{\"db\":\"rgame\",\"table\":\"users\"},{\"db\":\"rgame\",\"table\":\"transactions\"},{\"db\":\"rgame\",\"table\":\"personal_access_tokens\"},{\"db\":\"rgame\",\"table\":\"results\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-12-18 07:22:39', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `rgame`
--
CREATE DATABASE IF NOT EXISTS `rgame` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `rgame`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `uniqueId` varchar(255) NOT NULL,
  `superStokistId` varchar(255) NOT NULL,
  `role` varchar(255) DEFAULT NULL,
  `otp` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `uniqueId`, `superStokistId`, `role`, `otp`, `created_at`, `updated_at`) VALUES
(1, 'Test Admin', 'ADM001', 'test123', 'admin', NULL, '2025-10-21 12:08:04', '2025-10-22 03:32:27');

-- --------------------------------------------------------

--
-- Table structure for table `bets`
--

CREATE TABLE `bets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transactionId` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `marketId` bigint(20) UNSIGNED NOT NULL,
  `marketName` varchar(255) NOT NULL,
  `gameName` varchar(255) NOT NULL,
  `gameId` bigint(20) UNSIGNED NOT NULL,
  `gameType` enum('Open','Close','Jodi') NOT NULL,
  `resultDate` date NOT NULL,
  `status` enum('Pending','Win','Loss','Void') NOT NULL DEFAULT 'Pending',
  `betAmount` decimal(12,2) NOT NULL,
  `winAmount` double(8,2) NOT NULL DEFAULT 0.00,
  `commission` double(8,2) NOT NULL DEFAULT 0.00,
  `commissionSuperStokist` double(8,2) NOT NULL DEFAULT 0.00,
  `commissionStokist` double(8,2) NOT NULL DEFAULT 0.00,
  `commissionAgent` double(8,2) NOT NULL DEFAULT 0.00,
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `commissions`
--

CREATE TABLE `commissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `commission` double(8,2) NOT NULL DEFAULT 0.00,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `userId` bigint(20) UNSIGNED NOT NULL,
  `complaintId` varchar(255) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `games`
--

CREATE TABLE `games` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `gameName` varchar(255) NOT NULL,
  `gameId` varchar(255) NOT NULL,
  `rate` decimal(8,2) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `markets`
--

CREATE TABLE `markets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `matketName` varchar(255) NOT NULL,
  `matketId` varchar(255) NOT NULL,
  `openTime` varchar(255) NOT NULL,
  `closeTime` varchar(255) NOT NULL,
  `days` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `profitPercent` decimal(5,2) NOT NULL DEFAULT 5.00,
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `markets`
--

INSERT INTO `markets` (`id`, `matketName`, `matketId`, `openTime`, `closeTime`, `days`, `status`, `profitPercent`, `updated`, `created_at`, `updated_at`) VALUES
(1, 'kalyan', 'a64dba37-3f0e-443d-9178-a3c11981e5c2', '17:14', '23:19', 'Mon,Tue,Wed,Thu,Fri,Sat,Sun', 'Active', 5.00, '2025-10-22 10:47:50', '2025-10-22 05:17:50', '2025-10-22 05:17:50');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_10_20_105437_create_admins_table', 1),
(6, '2025_10_20_105442_create_wallets_table', 1),
(7, '2025_10_20_105448_create_markets_table', 1),
(8, '2025_10_20_105454_create_games_table', 1),
(9, '2025_10_20_105500_create_bets_table', 1),
(10, '2025_10_20_105506_create_results_table', 1),
(11, '2025_10_20_105512_create_commissions_table', 1),
(12, '2025_10_20_105518_create_complaints_table', 1),
(13, '2025_10_20_105523_create_notifications_table', 1),
(14, '2025_10_20_105529_create_transactions_table', 1),
(15, '2025_10_20_105535_alter_users_add_fields', 2);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tital` varchar(255) NOT NULL,
  `massage` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `marketId` bigint(20) UNSIGNED NOT NULL,
  `marketName` varchar(255) NOT NULL,
  `resultDate` date NOT NULL,
  `open` varchar(255) NOT NULL,
  `jodi` varchar(255) NOT NULL,
  `close` varchar(255) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `transactionID` varchar(255) NOT NULL,
  `type` enum('Deposit','Withdraw') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `date` date NOT NULL,
  `status` enum('Pending','Success','Failed') NOT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `firebaseToken` varchar(255) DEFAULT NULL,
  `mobile` bigint(20) UNSIGNED NOT NULL,
  `refrralCode` varchar(255) NOT NULL,
  `otp` int(10) UNSIGNED DEFAULT NULL,
  `lastBalance` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `firebaseToken`, `mobile`, `refrralCode`, `otp`, `lastBalance`) VALUES
(1, 'test1', 'test1@gmail.com', '2025-10-22 08:15:09', 'e10adc3949ba59abbe56e057f20f883e', NULL, '2025-10-22 08:15:09', '2025-10-22 03:57:32', 'firebasetokenfornotification', 9876543210, '', 1234, 1000.00),
(2, 'test2', 'test2@gmail.com', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, '2025-10-22 04:10:48', '2025-10-22 04:10:48', NULL, 9876543212, 'ADM001', NULL, 1000.00);

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `transanctionId` varchar(255) NOT NULL,
  `summary` varchar(255) NOT NULL,
  `credit` decimal(12,2) NOT NULL DEFAULT 0.00,
  `withdraw` decimal(12,2) NOT NULL DEFAULT 0.00,
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_uniqueid_unique` (`uniqueId`),
  ADD UNIQUE KEY `admins_superstokistid_unique` (`superStokistId`);

--
-- Indexes for table `bets`
--
ALTER TABLE `bets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bets_transactionid_unique` (`transactionId`),
  ADD KEY `bets_user_id_index` (`user_id`);

--
-- Indexes for table `commissions`
--
ALTER TABLE `commissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `complaints_complaintid_unique` (`complaintId`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `games_gamename_unique` (`gameName`),
  ADD UNIQUE KEY `games_gameid_unique` (`gameId`);

--
-- Indexes for table `markets`
--
ALTER TABLE `markets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `markets_matketname_unique` (`matketName`),
  ADD UNIQUE KEY `markets_matketid_unique` (`matketId`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transactionid_unique` (`transactionID`),
  ADD KEY `transactions_user_id_index` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallets_user_id_index` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bets`
--
ALTER TABLE `bets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `commissions`
--
ALTER TABLE `commissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `games`
--
ALTER TABLE `games`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `markets`
--
ALTER TABLE `markets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `sembark`
--
CREATE DATABASE IF NOT EXISTS `sembark` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `sembark`;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invitations`
--

CREATE TABLE `invitations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `inviteBy` int(11) NOT NULL,
  `inviteTo` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invitations`
--

INSERT INTO `invitations` (`id`, `name`, `email`, `inviteBy`, `inviteTo`, `created_at`, `updated_at`) VALUES
(1, 'Mahendra Khankure', '92mkhankure@gmail.com', 2, 1, '2025-12-19 02:22:08', '2025-12-19 02:22:08');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_17_174624_create_personal_access_tokens_table', 1),
(5, '2025_12_18_082549_create_urls_table', 1),
(6, '2025_12_18_095814_add_role_to_users_table', 1),
(7, '2025_12_18_170725_add_created_by_update_to_urls_table', 1),
(8, '2025_12_18_175052_create_invitations_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('UiMov3jcMDeRfoe7kekE6jJtlWplOMx59d2BRN5b', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZ2tmTTA1cU9VemU2ZWJtVFc4RXJoam9OUG1jVGFMelpRaFkybDNqNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO047fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7fQ==', 1766133620);

-- --------------------------------------------------------

--
-- Table structure for table `urls`
--

CREATE TABLE `urls` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shortUrl` varchar(255) NOT NULL,
  `longUrl` varchar(255) NOT NULL,
  `hits` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `createdBy` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `urls`
--

INSERT INTO `urls` (`id`, `shortUrl`, `longUrl`, `hits`, `created_at`, `updated_at`, `createdBy`) VALUES
(1, 'https://www.google.com/', 'https://www.google.com/', 0, '2025-12-18 12:35:42', '2025-12-18 12:35:42', 1),
(2, 'https://www.facebook.com/', 'https://www.facebook.com/', 0, '2025-12-18 12:37:11', '2025-12-18 12:37:11', 3),
(3, 'chrome://settings/enhancedAutofill', 'chrome://settings/enhancedAutofill', 3, '2025-12-19 02:37:26', '2025-12-19 03:09:45', 3),
(4, 'https://meet.google.com/landing', 'https://meet.google.com/landing', 1, '2025-12-19 03:10:17', '2025-12-19 03:10:20', 3);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `genratedUrl` int(11) NOT NULL DEFAULT 0,
  `urlHits` int(11) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `genratedUrl`, `urlHits`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$LIBb5zjr/JaAPT8efHXrfu/b7GeLYVLaeFzfnWE8bVUj94c.a5W06', 0, 0, NULL, '2025-12-18 18:00:01', '2025-12-18 18:00:01', 'Admin'),
(2, 'Super Admin', 'superAdmin@gmail.com', NULL, '$2y$12$LIBb5zjr/JaAPT8efHXrfu/b7GeLYVLaeFzfnWE8bVUj94c.a5W06', 0, 0, NULL, '2025-12-18 18:00:01', '2025-12-18 18:00:01', 'Super Admin'),
(3, 'Member', 'member@gmail.com', NULL, '$2y$12$LIBb5zjr/JaAPT8efHXrfu/b7GeLYVLaeFzfnWE8bVUj94c.a5W06', 0, 0, NULL, '2025-12-18 18:00:01', '2025-12-18 18:00:01', 'Member');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `invitations`
--
ALTER TABLE `invitations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `urls`
--
ALTER TABLE `urls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invitations`
--
ALTER TABLE `invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `urls`
--
ALTER TABLE `urls`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
