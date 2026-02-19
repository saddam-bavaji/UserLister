-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 05:32 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `user_lister`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(11) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `state_code` varchar(10) NOT NULL,
  `postal_code` varchar(10) NOT NULL,
  `lat` decimal(10,6) NOT NULL,
  `lng` decimal(10,6) NOT NULL,
  `country` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `address`, `city`, `state`, `state_code`, `postal_code`, `lat`, `lng`, `country`) VALUES
(1, '626 Main Street', 'Phoenix', 'Mississippi', 'MS', '29112', -77.162130, -92.084824, 'United States'),
(2, '263 Tenth Street', 'San Francisco', 'Wisconsin', 'WI', '37657', 71.814525, -161.150263, 'United States'),
(3, '385 Fifth Street', 'Houston', 'Alabama', 'AL', '38807', 22.815468, 115.608581, 'United States'),
(4, '395 Main Street', 'Los Angeles', 'New Hampshire', 'NH', '73442', 79.098326, -119.624845, 'United States'),
(5, '1642 Ninth Street', 'Washington', 'Alabama', 'AL', '32822', 45.289366, 46.832664, 'United States'),
(6, '1896 Washington Street', 'Dallas', 'Nevada', 'NV', '88511', 20.086743, -34.577107, 'United States'),
(7, '238 Jefferson Street', 'Seattle', 'Pennsylvania', 'PA', '68354', 16.782513, -139.347230, 'United States'),
(8, '1622 Lincoln Street', 'Fort Worth', 'Pennsylvania', 'PA', '27768', 54.911930, -79.498328, 'United States'),
(9, '607 Fourth Street', 'Jacksonville', 'Colorado', 'CO', '26593', 0.505589, -157.432810, 'United States'),
(10, '1460 Sixth Street', 'San Antonio', 'Idaho', 'ID', '21965', 44.346545, -26.944701, 'United States'),
(11, '547 First Street', 'Fort Worth', 'Tennessee', 'TN', '83843', 75.326270, -26.152850, 'United States'),
(12, '425 Sixth Street', 'Indianapolis', 'Oklahoma', 'OK', '74263', 74.986644, -132.916888, 'United States'),
(13, '664 Maple Street', 'Indianapolis', 'Delaware', 'DE', '86684', 35.289664, 7.063255, 'United States'),
(14, '996 Eighth Street', 'Washington', 'Kansas', 'KS', '27858', -75.462366, -128.025697, 'United States'),
(15, '1197 First Street', 'Fort Worth', 'Rhode Island', 'RI', '24771', -81.194833, -87.948158, 'United States'),
(16, '930 Lincoln Street', 'Austin', 'Colorado', 'CO', '47592', 87.970083, -42.769351, 'United States'),
(17, '466 Pine Street', 'San Antonio', 'Louisiana', 'LA', '72360', 74.074918, -25.312703, 'United States'),
(18, '1597 Oak Street', 'Chicago', 'Florida', 'FL', '28100', -67.452080, -23.209886, 'United States'),
(19, '1964 Oak Street', 'New York', 'Utah', 'UT', '89352', 41.331324, 151.782727, 'United States'),
(20, '1029 Adams Street', 'San Diego', 'Maryland', 'MD', '63847', -25.843393, -62.692681, 'United States'),
(21, '576 Fifth Street', 'Denver', 'South Dakota', 'SD', '57252', -66.218177, -145.340165, 'United States'),
(22, '27 Cedar Street', 'Philadelphia', 'Connecticut', 'CT', '79574', -81.841588, 31.794230, 'United States'),
(23, '1627 Sixth Street', 'Jacksonville', 'West Virginia', 'WV', '41810', 24.857497, -34.865429, 'United States'),
(24, '1039 Washington Street', 'Philadelphia', 'New Jersey', 'NJ', '57518', 85.455933, 164.246103, 'United States'),
(25, '1413 Maple Street', 'New York', 'North Dakota', 'ND', '73696', -25.037700, -151.704690, 'United States'),
(26, '62 Third Street', 'Seattle', 'Oregon', 'OR', '83474', 19.490447, -13.173207, 'United States'),
(27, '208 Second Street', 'Columbus', 'Ohio', 'OH', '42044', -44.443762, -151.420561, 'United States'),
(28, '569 Jefferson Street', 'Los Angeles', 'Montana', 'MT', '17779', -18.371256, 22.566258, 'United States'),
(29, '31 Maple Street', 'San Jose', 'Utah', 'UT', '78243', 8.152876, 113.297990, 'United States'),
(30, '1538 Eighth Street', 'San Jose', 'Missouri', 'MO', '29673', 24.169361, -29.395167, 'United States'),
(31, '1125 First Street', 'Columbus', 'Iowa', 'IA', '30973', 12.789127, 85.792598, 'United States'),
(32, '183 Maple Street', 'New York', 'Rhode Island', 'RI', '45238', -53.318189, 105.835271, 'United States'),
(33, '1170 Lincoln Street', 'San Diego', 'Wyoming', 'WY', '43423', -83.314840, 11.768071, 'United States'),
(34, '1802 Ninth Street', 'San Diego', 'Minnesota', 'MN', '89416', 29.034592, -78.004598, 'United States'),
(35, '907 Seventh Street', 'Columbus', 'Arkansas', 'AR', '78805', -64.846516, 174.775744, 'United States'),
(36, '947 Main Street', 'Denver', 'Minnesota', 'MN', '71896', -24.654063, -147.255268, 'United States'),
(37, '996 Oak Street', 'Chicago', 'New Mexico', 'NM', '11407', 44.321308, -3.723903, 'United States'),
(38, '1402 Adams Street', 'Austin', 'Wisconsin', 'WI', '51456', 25.672938, -76.549670, 'United States'),
(39, '1873 Main Street', 'New York', 'Arkansas', 'AR', '26600', 34.722451, 63.448927, 'United States'),
(40, '1706 First Street', 'Chicago', 'Hawaii', 'HI', '34725', -80.416937, -83.224516, 'United States'),
(41, '1892 Lincoln Street', 'Philadelphia', 'New Jersey', 'NJ', '62091', 52.993694, 160.486892, 'United States'),
(42, '1438 Main Street', 'San Diego', 'Delaware', 'DE', '63144', 1.629613, 23.232982, 'United States'),
(43, '1701 Eighth Street', 'Columbus', 'Illinois', 'IL', '31585', -54.833799, -174.504027, 'United States'),
(44, '155 Ninth Street', 'Washington', 'South Dakota', 'SD', '19039', 61.279254, -12.607767, 'United States'),
(45, '401 Fourth Street', 'Dallas', 'New Jersey', 'NJ', '54972', -30.190759, -58.705979, 'United States'),
(46, '269 Third Street', 'Houston', 'North Carolina', 'NC', '10385', 40.098115, -1.762972, 'United States'),
(47, '1578 Fourth Street', 'Columbus', 'Missouri', 'MO', '20673', -32.828675, -82.557354, 'United States'),
(48, '1967 Jefferson Street', 'Dallas', 'Louisiana', 'LA', '78527', 75.982676, 164.459743, 'United States'),
(49, '1591 Adams Street', 'Philadelphia', 'New York', 'NY', '69521', -26.832913, -75.445017, 'United States'),
(50, '16 Maple Street', 'Austin', 'North Carolina', 'NC', '68274', -15.423746, 149.298887, 'United States'),
(51, '1065 Lincoln Street', 'Dallas', 'Maine', 'ME', '84898', 67.768359, 71.268643, 'United States'),
(52, '584 Ninth Street', 'Jacksonville', 'Wisconsin', 'WI', '45633', 26.014021, 40.572436, 'United States'),
(53, '1163 Pine Street', 'Los Angeles', 'Nevada', 'NV', '58781', -3.456681, -134.937482, 'United States'),
(54, '938 Fifth Street', 'San Francisco', 'South Dakota', 'SD', '45305', 21.323588, -83.531427, 'United States'),
(55, '1946 Oak Street', 'Phoenix', 'Massachusetts', 'MA', '41540', -9.870590, -72.336845, 'United States'),
(56, '1735 Cedar Street', 'Phoenix', 'Wyoming', 'WY', '85797', 72.231441, -158.147245, 'United States'),
(57, '1837 Maple Street', 'Indianapolis', 'Delaware', 'DE', '81783', 35.498256, 154.088476, 'United States'),
(58, '1651 Lincoln Street', 'San Francisco', 'West Virginia', 'WV', '61805', -59.936335, -12.405368, 'United States'),
(59, '568 Tenth Street', 'San Francisco', 'Montana', 'MT', '54698', 20.946052, 100.228822, 'United States'),
(60, '1173 Eighth Street', 'San Diego', 'Michigan', 'MI', '85777', 65.324413, 87.142893, 'United States');

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `id` int(11) NOT NULL,
  `card_expire` varchar(10) NOT NULL,
  `card_number` varchar(25) NOT NULL,
  `card_type` varchar(100) NOT NULL,
  `currency` varchar(5) NOT NULL,
  `iban` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`id`, `card_expire`, `card_number`, `card_type`, `currency`, `iban`) VALUES
(1, '05/28', '3693233511855044', 'Diners Club International', 'GBP', 'GB74MH2UZLR9TRPHYNU8F8'),
(2, '01/30', '3530633803003665', 'JCB', 'USD', 'DE26362283149158045865'),
(3, '10/27', '6011212053392887', 'Discover', 'EUR', 'DE12191213468288004835'),
(4, '07/30', '5303440212268149', 'Mastercard', 'CAD', 'DE01300746880579852937'),
(5, '07/30', '5237188057591130', 'Mastercard', 'NZD', 'DE19182355652037133559'),
(6, '06/30', '376320072452632', 'American Express', 'NZD', 'DE21153814367894194071'),
(7, '12/29', '5189302549548693', 'Mastercard', 'PKR', 'DE67517655968963441488'),
(8, '08/30', '5349974103330333', 'Mastercard', 'EUR', 'FR94ZM2MMGL1EVYQE1ZLCVCFH83'),
(9, '10/27', '3598603288061479', 'JCB', 'GBP', 'GB26PND7D83JTW4HL6LZ71'),
(10, '03/30', '3602093733952858', 'Diners Club International', 'USD', 'DE12934874962442340025'),
(11, '12/29', '3614993744940956', 'Diners Club International', 'USD', 'DE65581882748067758114'),
(12, '02/29', '343932350909214', 'American Express', 'CAD', 'DE77118774979880310165'),
(13, '03/30', '6262462852322850', 'UnionPay', 'PKR', 'DE13437032020581217601'),
(14, '12/27', '3634388457177035', 'Diners Club International', 'PKR', 'DE54092147842698685963'),
(15, '05/30', '6228256225004929', 'UnionPay', 'PKR', 'DE63711022986572448914'),
(16, '08/29', '378024038311910', 'American Express', 'USD', 'DE42403186906981858976'),
(17, '01/29', '3514443781649095', 'JCB', 'GBP', 'GB74239MLVNQ0UB9ANTFRM'),
(18, '04/30', '6258651210557142', 'UnionPay', 'EUR', 'ES1171429445321693077621'),
(19, '01/27', '6011399019022417', 'Discover', 'EUR', 'IT11QP2B5J81QM1FBX029VI5DD68O'),
(20, '07/30', '376760688512826', 'American Express', 'GBP', 'GB27CM0H0MNPXSPDGA0A1O'),
(21, '09/27', '5551259848327064', 'Mastercard', 'EUR', 'ES3893300143587765232049'),
(22, '05/28', '3648138556543460', 'Diners Club International', 'EUR', 'DE82018985741195770313'),
(23, '09/30', '347036238254235', 'American Express', 'CNY', 'DE77762461851744284392'),
(24, '12/29', '4021840414995098', 'Visa', 'CAD', 'DE43275561962007561223'),
(25, '06/27', '4488823564436432', 'Visa', 'EUR', 'ES5874149276753342261515'),
(26, '08/28', '6011735364912274', 'Discover', 'CAD', 'DE27147353096476220032'),
(27, '05/29', '5485409595328150', 'Mastercard', 'NZD', 'DE71341603969952506034'),
(28, '12/28', '5551782139834613', 'Mastercard', 'CAD', 'DE49484285539189712621'),
(29, '11/29', '3625097026040498', 'Diners Club International', 'EUR', 'DE08820336197191865470'),
(30, '06/28', '5274971895809762', 'Mastercard', 'PKR', 'DE91480955939051635497');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `department` varchar(150) NOT NULL,
  `title` varchar(150) NOT NULL,
  `address_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `department`, `title`, `address_id`) VALUES
(1, 'Dooley, Kozey and Cronin', 'Engineering', 'Sales Manager', 2),
(2, 'Spinka - Dickinson', 'Support', 'Support Specialist', 4),
(3, 'Schiller - Zieme', 'Research and Development', 'Accountant', 6),
(4, 'Pagac and Sons', 'Support', 'Research Analyst', 8),
(5, 'Graham - Gulgowski', 'Human Resources', 'Quality Assurance Engineer', 10),
(6, 'Pfannerstill Inc', 'Product Management', 'Research Analyst', 12),
(7, 'Dickens - Beahan', 'Engineering', 'Web Developer', 14),
(8, 'Nikolaus Inc', 'Marketing', 'Chief Executive Officer', 16),
(9, 'Gorczany - Gottlieb', 'Support', 'Legal Counsel', 18),
(10, 'Pollich - Hilpert', 'Marketing', 'Chief Financial Officer', 20),
(11, 'Considine - Torp', 'Services', 'Web Developer', 22),
(12, 'Miller, Schowalter and Wisozk', 'Accounting', 'Business Analyst', 24),
(13, 'Botsford, Marquardt and Roberts', 'Engineering', 'Database Administrator', 26),
(14, 'Zulauf and Sons', 'Accounting', 'Chief Executive Officer', 28),
(15, 'Spinka - Dickinson', 'Marketing', 'Software Architect', 30),
(16, 'Herzog Inc', 'Accounting', 'Database Administrator', 32),
(17, 'Predovic - Johns', 'Support', 'Chief Financial Officer', 34),
(18, 'Jast - Nader', 'Training', 'Data Analyst', 36),
(19, 'Prohaska - Thiel', 'Human Resources', 'Business Analyst', 38),
(20, 'Kuhlman LLC', 'Legal', 'Web Developer', 40),
(21, 'Mayer - Smitham', 'Engineering', 'Chief Technology Officer', 42),
(22, 'Langworth Group', 'Legal', 'Business Analyst', 44),
(23, 'Grady LLC', 'Sales', 'Database Administrator', 46),
(24, 'Spinka LLC', 'Accounting', 'Business Analyst', 48),
(25, 'Leffler, Rolfson and Becker', 'Legal', 'Business Development Manager', 50),
(26, 'Tromp, Gaylord and Weber', 'Accounting', 'Project Manager', 52),
(27, 'Morissette, Baumbach and Auer', 'Support', 'Legal Counsel', 54),
(28, 'Cremin Inc', 'Product Management', 'Quality Assurance Engineer', 56),
(29, 'Gerlach, Funk and Schoen', 'Services', 'Sales Manager', 58),
(30, 'Kreiger Inc', 'Services', 'Human Resources Manager', 60);

-- --------------------------------------------------------

--
-- Table structure for table `crypto`
--

CREATE TABLE `crypto` (
  `id` int(11) NOT NULL,
  `coin` int(100) NOT NULL,
  `wallet` varchar(255) NOT NULL,
  `network` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `crypto`
--

INSERT INTO `crypto` (`id`, `coin`, `wallet`, `network`) VALUES
(1, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(2, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(3, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(4, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(5, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(6, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(7, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(8, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(9, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(10, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(11, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(12, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(13, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(14, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(15, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(16, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(17, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(18, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(19, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(20, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(21, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(22, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(23, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(24, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(25, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(26, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(27, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(28, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(29, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)'),
(30, 0, '0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a', 'Ethereum (ERC20)');

-- --------------------------------------------------------

--
-- Table structure for table `hair`
--

CREATE TABLE `hair` (
  `id` int(11) NOT NULL,
  `color` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hair`
--

INSERT INTO `hair` (`id`, `color`, `type`) VALUES
(1, 'Brown', 'Curly'),
(2, 'Green', 'Straight'),
(3, 'White', 'Wavy'),
(4, 'Blonde', 'Straight'),
(5, 'White', 'Straight'),
(6, 'Gray', 'Curly'),
(7, 'White', 'Straight'),
(8, 'Red', 'Kinky'),
(9, 'Purple', 'Curly'),
(10, 'Blonde', 'Curly'),
(11, 'Red', 'Wavy'),
(12, 'Purple', 'Wavy'),
(13, 'Red', 'Curly'),
(14, 'Gray', 'Kinky'),
(15, 'Gray', 'Curly'),
(16, 'Green', 'Curly'),
(17, 'Blue', 'Curly'),
(18, 'Green', 'Curly'),
(19, 'Blue', 'Kinky'),
(20, 'Red', 'Straight'),
(21, 'Gray', 'Curly'),
(22, 'Purple', 'Straight'),
(23, 'Red', 'Kinky'),
(24, 'Purple', 'Wavy'),
(25, 'Red', 'Curly'),
(26, 'Black', 'Wavy'),
(27, 'Blonde', 'Curly'),
(28, 'Purple', 'Straight'),
(29, 'Black', 'Straight'),
(30, 'Blonde', 'Straight');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `maiden_name` varchar(100) NOT NULL,
  `age` int(3) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `birth_date` date NOT NULL,
  `image` text NOT NULL,
  `blood_group` varchar(5) NOT NULL,
  `height` decimal(5,2) NOT NULL,
  `weight` decimal(5,2) NOT NULL,
  `eye_color` int(50) NOT NULL,
  `ip` varchar(50) NOT NULL,
  `mac_address` varchar(50) NOT NULL,
  `university` varchar(255) NOT NULL,
  `ein` varchar(50) NOT NULL,
  `ssn` varchar(50) NOT NULL,
  `user_agent` text NOT NULL,
  `role` varchar(50) NOT NULL,
  `hair_id` int(11) NOT NULL,
  `address_id` int(11) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `crypto_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `created_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `maiden_name`, `age`, `gender`, `email`, `phone`, `username`, `password`, `birth_date`, `image`, `blood_group`, `height`, `weight`, `eye_color`, `ip`, `mac_address`, `university`, `ein`, `ssn`, `user_agent`, `role`, `hair_id`, `address_id`, `bank_id`, `crypto_id`, `company_id`, `created_date`) VALUES
(1, 'Emily', 'Johnson', 'Smith', 29, 'female', 'emily.johnson@x.dummyjson.com', '+81 965-431-3024', 'emilys', '$2y$10$EWEtz0UE7xIRu7qqFfxkXOygbX2vYTOgO60flqTBT4VEmDAyykZZi', '1996-05-30', 'https://dummyjson.com/icon/emilys/128', 'O-', 193.24, 63.16, 0, '42.48.100.32', '47:fa:41:18:ec:eb', 'University of Wisconsin--Madison', '977-175', '900-590-289', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'admin', 1, 1, 1, 1, 1, '0000-00-00 00:00:00'),
(2, 'Michael', 'Williams', '', 36, 'male', 'michael.williams@x.dummyjson.com', '+49 258-627-6644', 'michaelw', '$2y$10$xk1dst4mpFpudxYFWsRcrO8hNQTEGRWSTKT4uQbg02VQz6QTehLt2', '1989-08-10', 'https://dummyjson.com/icon/michaelw/128', 'B+', 186.22, 76.32, 0, '12.13.116.142', '79:15:78:99:60:aa', 'Ohio State University', '912-602', '108-953-962', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Edge/97.0.1072.76 Safari/537.36', 'admin', 2, 3, 2, 2, 2, '0000-00-00 00:00:00'),
(3, 'Sophia', 'Brown', '', 43, 'female', 'sophia.brown@x.dummyjson.com', '+81 210-652-2785', 'sophiab', '$2y$10$mI7dOObAwy9jrkhNznQ6Z.rsEVLCwqO85K8Xb715nFZl1kj/ptmbG', '1982-11-06', 'https://dummyjson.com/icon/sophiab/128', 'O-', 177.72, 52.60, 0, '214.225.51.195', '12:a3:d3:6f:5c:5b', 'Pepperdine University', '963-113', '638-461-822', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'admin', 3, 5, 3, 3, 3, '0000-00-00 00:00:00'),
(4, 'James', 'Davis', '', 46, 'male', 'james.davis@x.dummyjson.com', '+49 614-958-9364', 'jamesd', '$2y$10$FkMpeB8KZOpLW1FaaZIfuuCCS4lQ.EbYjC.pR//phZnmOE.VOsWVu', '1979-05-04', 'https://dummyjson.com/icon/jamesd/128', 'AB+', 193.31, 62.10, 0, '101.118.131.66', '10:7d:df:1f:97:58', 'University of Southern California', '904-810', '116-951-314', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/97.0.4692.99 Safari/537.36', 'admin', 4, 7, 4, 4, 4, '0000-00-00 00:00:00'),
(5, 'Emma', 'Miller', 'Johnson', 31, 'female', 'emma.miller@x.dummyjson.com', '+91 759-776-1614', 'emmaj', '$2y$10$hiMXekXwhuuMZ5a4ZnW2I.KPDJ/UyHMZxwsyFQYR8Q/sbCOWcex5q', '1994-06-13', 'https://dummyjson.com/icon/emmaj/128', 'AB-', 192.80, 63.62, 0, '224.126.22.183', '32:b9:7e:8d:f5:e8', 'Northeastern University', '403-505', '526-210-885', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:97.0) Gecko/20100101 Firefox/97.0', 'admin', 5, 9, 5, 5, 5, '0000-00-00 00:00:00'),
(6, 'Olivia', 'Wilson', '', 23, 'female', 'olivia.wilson@x.dummyjson.com', '+91 607-295-6448', 'oliviaw', '$2y$10$KbL5y.XYPtwA/IUk9arrF.dQQB0.HTLl1zlincNK93TWuly6xoX3m', '2002-04-20', 'https://dummyjson.com/icon/oliviaw/128', 'B+', 182.61, 58.00, 0, '249.178.112.207', '9c:7f:ea:34:18:19', 'University of North Carolina--Chapel Hill', '921-709', '836-772-168', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.3 Safari/605.1.15', 'moderator', 6, 11, 6, 6, 6, '0000-00-00 00:00:00'),
(7, 'Alexander', 'Jones', '', 39, 'male', 'alexander.jones@x.dummyjson.com', '+61 260-824-4986', 'alexanderj', '$2y$10$lVyC7kRN38yVm1YituTN7.xrnY4GBUJfP4P3xWF6/WCWljsOZ2ggC', '1986-10-20', 'https://dummyjson.com/icon/alexanderj/128', 'AB-', 153.89, 77.42, 0, '166.204.84.32', 'd2:64:58:2d:1c:46', 'University of Illinois--Urbana-Champaign', '638-127', '722-993-925', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.69 Safari/537.36', 'moderator', 7, 13, 7, 7, 7, '0000-00-00 00:00:00'),
(8, 'Ava', 'Taylor', '', 28, 'female', 'ava.taylor@x.dummyjson.com', '+1 458-853-7877', 'avat', '$2y$10$KV/TO8E7ALrK0kxxS2t0Peg9CkDppF2/r5ajQZ6p9UEHHv4rQluh2', '1997-08-25', 'https://dummyjson.com/icon/avat/128', 'AB-', 168.47, 57.08, 0, '150.73.197.233', '8d:2e:c2:d6:e7:a8', 'University of Wisconsin--Madison', '297-762', '257-419-109', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'moderator', 8, 15, 8, 8, 8, '0000-00-00 00:00:00'),
(9, 'Ethan', 'Martinez', '', 34, 'male', 'ethan.martinez@x.dummyjson.com', '+92 933-608-5081', 'ethanm', '$2y$10$iB4auoQYKF5hFUL/YZrHRuBduYEUhaU0Y/nqZAphK2BaISWHyk9LW', '1991-02-12', 'https://dummyjson.com/icon/ethanm/128', 'AB+', 159.19, 68.81, 0, '63.191.127.71', '59:e:9e:e3:29:da', 'Syracuse University', '790-434', '569-650-348', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.69 Safari/537.36', 'moderator', 9, 17, 9, 9, 9, '0000-00-00 00:00:00'),
(10, 'Isabella', 'Anderson', 'Davis', 32, 'female', 'isabella.anderson@x.dummyjson.com', '+49 770-658-4885', 'isabellad', '$2y$10$tKUNMFXXHka632ywhk.kturSuRa1PNeIit2B39pm8hd2Fui/i3dou', '1993-06-10', 'https://dummyjson.com/icon/isabellad/128', 'A-', 150.56, 50.10, 0, '114.9.114.205', 'b1:b0:d0:a2:82:80', 'California Institute of Technology (Caltech)', '127-297', '902-438-728', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'moderator', 10, 19, 10, 10, 10, '0000-00-00 00:00:00'),
(11, 'Liam', 'Garcia', '', 30, 'male', 'liam.garcia@x.dummyjson.com', '+92 870-217-6201', 'liamg', '$2y$10$sXkXtb/OsFLbZdTuXSQ4geRkZTtATZgHr5oQl3dZq.jittBT7MKTm', '1995-06-06', 'https://dummyjson.com/icon/liamg/128', 'AB-', 162.32, 93.16, 0, '56.201.85.9', '31:9a:28:8b:99:6c', 'Ohio State University', '326-604', '933-784-949', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/97.0.4692.99 Safari/537.36', 'moderator', 11, 21, 11, 11, 11, '0000-00-00 00:00:00'),
(12, 'Mia', 'Rodriguez', '', 25, 'female', 'mia.rodriguez@x.dummyjson.com', '+49 989-461-8403', 'miar', '$2y$10$YZT1r8dD4v033hLhm0qe/u6urM6uochFdIeJOdLPhjH2UmxEV8mWa', '2000-08-04', 'https://dummyjson.com/icon/miar/128', 'O-', 188.08, 56.03, 0, '11.72.253.90', '53:d7:a4:6:1e:58', 'William & Mary', '754-660', '749-524-124', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.54 Safari/537.36', 'moderator', 12, 23, 12, 12, 12, '0000-00-00 00:00:00'),
(13, 'Noah', 'Hernandez', '', 41, 'male', 'noah.hernandez@x.dummyjson.com', '+49 393-605-6968', 'noahh', '$2y$10$dgSr0xOZzh9Dec.5eFjIxuGbA30ZrvzU3/fz657bkCje2OcggVsEO', '1984-06-05', 'https://dummyjson.com/icon/noahh/128', 'AB+', 188.62, 69.49, 0, '169.154.126.57', 'd4:fe:ae:8f:eb:a3', 'New York University (NYU)', '877-628', '660-847-389', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.54 Safari/537.36', 'moderator', 13, 25, 13, 13, 13, '0000-00-00 00:00:00'),
(14, 'Charlotte', 'Lopez', 'Martinez', 37, 'female', 'charlotte.lopez@x.dummyjson.com', '+44 373-953-5028', 'charlottem', '$2y$10$gw9JPXWVQKq4Us9c1zcSQ.TRBzfbNejbAJJ0YKZkJcobI.Wmgn5Fi', '1988-06-08', 'https://dummyjson.com/icon/charlottem/128', 'AB-', 178.92, 82.46, 0, '119.103.95.60', 'f6:ff:37:aa:6c:f1', 'Northeastern University', '364-782', '255-491-479', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'moderator', 14, 27, 14, 14, 14, '0000-00-00 00:00:00'),
(15, 'William', 'Gonzalez', '', 33, 'male', 'william.gonzalez@x.dummyjson.com', '+81 905-252-7319', 'williamg', '$2y$10$kx47uJO9xD.MPiYM/0G8H.fhn8IBwP93ebk4vlYmWon232ai63Joy', '1992-03-27', 'https://dummyjson.com/icon/williamg/128', 'B-', 173.21, 82.41, 0, '250.2.241.204', 'f5:68:28:f9:ec:89', 'Tufts University', '830-515', '690-544-755', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'moderator', 15, 29, 15, 15, 15, '0000-00-00 00:00:00'),
(16, 'Avery', 'Perez', '', 26, 'female', 'avery.perez@x.dummyjson.com', '+61 731-431-3457', 'averyp', '$2y$10$C3MABltPvwDQO0aoCup7X.fpghzoOwtOsEPmT4KM4keM3DI/6xk82', '1999-03-10', 'https://dummyjson.com/icon/averyp/128', 'O-', 172.68, 93.90, 0, '131.217.4.214', 'b3:ff:f3:c5:37:46', 'Harvard University', '348-493', '679-523-686', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.69 Safari/537.36', 'user', 16, 31, 16, 16, 16, '0000-00-00 00:00:00'),
(17, 'Evelyn', 'Sanchez', '', 38, 'female', 'evelyn.sanchez@x.dummyjson.com', '+1 623-880-6871', 'evelyns', '$2y$10$vXUH2WzbIVf4p9NFo2LbTuMEpkZoeDX2Xv2Otsl05W1E1X9NfwR.6', '1987-10-13', 'https://dummyjson.com/icon/evelyns/128', 'B+', 184.08, 83.15, 0, '87.114.135.146', 'f8:e5:bd:43:bc:d8', 'Washington University in St. Louis', '604-817', '689-332-644', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'user', 17, 33, 17, 17, 17, '0000-00-00 00:00:00'),
(18, 'Logan', 'Torres', '', 32, 'male', 'logan.torres@x.dummyjson.com', '+81 507-434-8733', 'logant', '$2y$10$e1SNRxiKzB7TRvMJb6U67.Ho7/2utZHSdWi5xQtX2ApY8kHxApDF.', '1993-10-26', 'https://dummyjson.com/icon/logant/128', 'A+', 190.04, 72.43, 0, '155.98.15.162', '40:d:5c:1:7d:bf', 'University of Illinois--Urbana-Champaign', '576-218', '806-639-934', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'user', 18, 35, 18, 18, 18, '0000-00-00 00:00:00'),
(19, 'Abigail', 'Rivera', '', 29, 'female', 'abigail.rivera@x.dummyjson.com', '+91 228-363-7806', 'abigailr', '$2y$10$JU3FkBJeDCor.5XSnB5omuBqP1chG0ZmWJgVSB8op2QS1RzqBwQ7q', '1996-10-11', 'https://dummyjson.com/icon/abigailr/128', 'B+', 186.39, 74.61, 0, '19.183.240.94', '1d:a6:58:2a:e5:e4', 'California Institute of Technology (Caltech)', '173-637', '655-823-929', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Edge/97.0.1072.76 Safari/537.36', 'user', 19, 37, 19, 19, 19, '0000-00-00 00:00:00'),
(20, 'Jackson', 'Evans', '', 35, 'male', 'jackson.evans@x.dummyjson.com', '+44 468-628-6686', 'jacksone', '$2y$10$Og40QlLPQb1acufLw1Gd8O1IvKj/6KPjqPgUT/26uKriDzuLkjXwq', '1990-11-30', 'https://dummyjson.com/icon/jacksone/128', 'O-', 162.57, 74.37, 0, '221.127.144.198', '81:14:1:97:88:85', 'Ohio State University', '843-260', '248-787-886', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/97.0.4692.99 Safari/537.36', 'user', 20, 39, 20, 20, 20, '0000-00-00 00:00:00'),
(21, 'Madison', 'Collins', '', 27, 'female', 'madison.collins@x.dummyjson.com', '+81 259-957-5711', 'madisonc', '$2y$10$K3ZABZZ8kugqQzBMH.u3kOtR4p9dubqsn9RNDT4ErgB6Snf4EKo36', '1998-03-07', 'https://dummyjson.com/icon/madisonc/128', 'B-', 189.28, 56.96, 0, '85.34.1.204', '13:b0:d0:23:4d:26', 'University of Pennsylvania', '716-166', '457-258-950', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/97.0.4692.99 Safari/537.36', 'user', 21, 41, 21, 21, 21, '0000-00-00 00:00:00'),
(22, 'Elijah', 'Stewart', '', 34, 'male', 'elijah.stewart@x.dummyjson.com', '+44 468-357-7872', 'elijahs', '$2y$10$K.bhVqArYBnqvwVswCcj6uo8yxy9zL8KBAdh5IBTG9qCvfFXrYZWC', '1991-10-22', 'https://dummyjson.com/icon/elijahs/128', 'A-', 195.33, 81.64, 0, '23.87.135.62', '75:17:c6:35:fc:6d', 'Georgetown University', '520-394', '287-380-801', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'user', 22, 43, 22, 22, 22, '0000-00-00 00:00:00'),
(23, 'Chloe', 'Morales', '', 40, 'female', 'chloe.morales@x.dummyjson.com', '+92 468-541-7133', 'chloem', '$2y$10$pRNVsPcyAVlxLhcaEmnDE.a2AmWYLqSbiSfeIzxaWtDgmugp9tmnu', '1985-04-21', 'https://dummyjson.com/icon/chloem/128', 'O+', 185.07, 63.97, 0, '66.78.20.21', 'fc:f:29:e1:37:b8', 'Syracuse University', '913-597', '938-883-163', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'user', 23, 45, 23, 23, 23, '0000-00-00 00:00:00'),
(24, 'Mateo', 'Nguyen', '', 31, 'male', 'mateo.nguyen@x.dummyjson.com', '+1 341-597-6694', 'mateon', '$2y$10$faAjNMD/UJe043BPBn6KJepHboNYmyOsjxkd.9//0vMO/JW9.jMTu', '1994-06-02', 'https://dummyjson.com/icon/mateon/128', 'O+', 174.29, 59.98, 0, '192.57.144.7', 'a7:26:10:7a:36:29', 'Columbia University', '229-249', '416-877-230', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.69 Safari/537.36', 'user', 24, 47, 24, 24, 24, '0000-00-00 00:00:00'),
(25, 'Harper', 'Kelly', 'Evans', 28, 'female', 'harper.kelly@x.dummyjson.com', '+92 518-863-2863', 'harpere', '$2y$10$.hJuzoB3epxgPAk/qXitbOy1UEaRXSz.rXUxZOdUXWQktW5//jbt.', '1997-03-03', 'https://dummyjson.com/icon/harpere/128', 'AB-', 184.32, 81.69, 0, '174.111.61.162', 'b:ff:33:67:94:e4', 'Boston College', '592-557', '209-544-548', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/97.0.4692.99 Safari/537.36', 'user', 25, 49, 25, 25, 25, '0000-00-00 00:00:00'),
(26, 'Evelyn', 'Gonzalez', '', 36, 'female', 'evelyn.gonzalez@x.dummyjson.com', '+61 708-508-4638', 'evelyng', '$2y$10$ZKC7.q7z.Z1eluVBHad3D.jVUkNPgIl/FYcSrrU3tbhn5RpNTszpi', '1989-02-05', 'https://dummyjson.com/icon/evelyng/128', 'O+', 168.94, 58.47, 0, '42.52.74.232', '89:5e:5a:2a:72:42', 'Washington University in St. Louis', '569-275', '487-680-127', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/95.0.4638.54 Safari/537.36', 'user', 26, 51, 26, 26, 26, '0000-00-00 00:00:00'),
(27, 'Daniel', 'Cook', '', 42, 'male', 'daniel.cook@x.dummyjson.com', '+44 254-761-6843', 'danielc', '$2y$10$ffdqDGjozSDLeFlV0FKt1OoSo/i8dPokwizCxM9SnKH49aRMvibEq', '1983-12-25', 'https://dummyjson.com/icon/danielc/128', 'AB+', 186.21, 83.72, 0, '1.61.73.142', '6e:73:dc:3a:85:10', 'Columbia University', '585-905', '645-515-583', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:97.0) Gecko/20100101 Firefox/97.0', 'user', 27, 53, 27, 27, 27, '0000-00-00 00:00:00'),
(28, 'Lily', 'Lee', 'Brown', 30, 'female', 'lily.lee@x.dummyjson.com', '+1 808-757-9867', 'lilyb', '$2y$10$ce7XAIVS/hT42npIERQiCOUTmGtayCdD2F3vQ/CSKbTqMLCBx.FCi', '1995-12-03', 'https://dummyjson.com/icon/lilyb/128', 'AB-', 181.42, 51.49, 0, '67.184.255.96', '18:b6:c7:a:50:3f', 'Johns Hopkins University', '229-776', '358-185-671', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Edge/97.0.1072.76 Safari/537.36', 'user', 28, 55, 28, 28, 28, '0000-00-00 00:00:00'),
(29, 'Henry', 'Hill', '', 39, 'male', 'henry.hill@x.dummyjson.com', '+1 240-833-4680', 'henryh', '$2y$10$922m6wBfCGPNWXiSTAIcU.WD9eHKXN7BZOT3UczPsIo9prq81PGLy', '1986-08-19', 'https://dummyjson.com/icon/henryh/128', 'O-', 180.25, 95.84, 0, '194.43.55.202', 'fa:c3:1b:21:5f:44', 'University of Illinois--Urbana-Champaign', '118-957', '925-686-100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'user', 29, 57, 29, 29, 29, '0000-00-00 00:00:00'),
(30, 'Addison', 'Wright', '', 33, 'female', 'addison.wright@x.dummyjson.com', '+1 514-384-3300', 'addisonw', '$2y$10$/VzaVyt6Gx/sQhe.Ryurq.pV2uJsl68F0zrygwXQgo.A3Ljam.tGq', '1992-01-03', 'https://dummyjson.com/icon/addisonw/128', 'B+', 179.32, 76.93, 0, '11.35.69.81', 'fb:0:94:21:16:c', 'Syracuse University', '415-286', '804-492-390', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36', 'user', 30, 59, 30, 30, 30, '0000-00-00 00:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_companies_address_id` (`address_id`);

--
-- Indexes for table `crypto`
--
ALTER TABLE `crypto`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hair`
--
ALTER TABLE `hair`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_users_hair_id` (`hair_id`),
  ADD KEY `idx_users_address_id` (`address_id`),
  ADD KEY `idx_users_bank_id` (`bank_id`),
  ADD KEY `idx_users_crypto_id` (`crypto_id`),
  ADD KEY `idx_users_company_id` (`company_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `crypto`
--
ALTER TABLE `crypto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `hair`
--
ALTER TABLE `hair`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
