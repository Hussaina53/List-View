-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2025 at 02:13 PM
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
-- Database: `crud_ui`
--

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` int(20) NOT NULL,
  `quantity` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` int(10) NOT NULL,
  `updated_by` int(10) DEFAULT NULL,
  `is_active` smallint(10) NOT NULL DEFAULT 0 COMMENT '0-active,1-inactive',
  `image` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `name`, `description`, `price`, `quantity`, `created_at`, `updated_at`, `created_by`, `updated_by`, `is_active`, `image`) VALUES
(1, 'text1', 'lorem ipsum', 20, 'per no.', '2025-09-01 11:43:26', NULL, 1, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(2, 'text1', 'lorem ipsum', 20, 'per no.', '2025-09-01 12:52:06', NULL, 1, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(3, 'ghjklm', 'tyhjmk', 0, NULL, '2025-09-01 12:51:45', NULL, 0, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(4, 'ghjklm', 'tyhjmk', 0, NULL, '2025-09-01 12:52:13', NULL, 0, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(17, 'ghjklm11', 'test', 101, NULL, '2025-09-04 13:47:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_09_04/email.png'),
(18, 'ghjklm34', 'test67', 85, NULL, '2025-09-01 14:14:21', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(19, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(20, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(21, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(22, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(23, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(24, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(25, 'ghjklm', 'test', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(26, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(27, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(28, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(29, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(30, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(31, 'Hussaina Habib', 'tfghbjkm', 45, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(32, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(33, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(34, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(35, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(36, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(37, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(38, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(39, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(40, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:07:37', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(41, 'Hussaina Habib', '', 0, NULL, '2025-09-01 12:56:55', NULL, 0, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_25/hussaina2.jpeg'),
(42, 'Hussaina Habib', '', 0, NULL, '2025-09-01 11:56:55', NULL, 0, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_25/hussaina.jpeg'),
(43, 'card title', 'This is a longer card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.', 45, NULL, '2025-09-01 11:57:19', NULL, 0, NULL, 1, 'http://localhost:8080/uploadPics/2025_08_26/landscape.jpg'),
(44, 'new', 'awsrdfgvhjk', 101, NULL, '2025-09-08 11:21:19', NULL, 0, NULL, 0, NULL),
(45, 'new2', 'TRGYUHJ', 101, NULL, '2025-09-08 11:20:53', NULL, 0, NULL, 0, NULL),
(46, 'new23', 'FGFGH', 101, NULL, '2025-09-08 11:20:50', NULL, 0, NULL, 0, NULL),
(47, 'new89', 'hgjkm', 90, NULL, '2025-09-04 14:02:02', NULL, 0, NULL, 0, 'http://localhost:8080/uploadPics/2025_09_04/landscape%20%281%29.jpg'),
(48, 'hello', 'this is', 80, 'per no', '2025-09-05 12:37:17', NULL, 0, NULL, 0, NULL),
(49, 'hi3', 'tdesc', 45, 'per no.3s', '2025-09-05 12:37:17', NULL, 0, NULL, 0, NULL),
(50, 'hello', 'this is', 80, 'per no', '2025-09-05 12:41:35', NULL, 0, NULL, 0, NULL),
(51, 'hello', 'this is', 80, 'per no', '2025-09-05 12:42:39', NULL, 0, NULL, 0, NULL),
(52, 'hello', 'this is', 80, 'per no', '2025-09-05 12:42:55', NULL, 0, NULL, 0, NULL),
(53, 'hello', 'this is', 80, 'per no', '2025-09-05 12:43:32', NULL, 0, NULL, 0, NULL),
(54, 'hello', 'this is', 80, 'per no', '2025-09-05 12:44:07', NULL, 0, NULL, 0, NULL),
(55, 'hello', 'this is', 80, 'per no', '2025-09-05 12:44:56', NULL, 0, NULL, 0, NULL),
(56, 'hello', 'this is', 80, 'per no', '2025-09-05 12:54:08', NULL, 0, NULL, 0, NULL),
(57, 'husaom', 'test', 190, 'per each', '2025-09-05 12:54:08', NULL, 0, NULL, 0, NULL),
(58, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-05 12:54:08', NULL, 0, NULL, 0, NULL),
(59, 'hello', 'this is', 80, 'per no', '2025-09-05 12:59:51', NULL, 0, NULL, 0, NULL),
(60, 'husaom', 'test', 190, 'per each', '2025-09-05 12:59:51', NULL, 0, NULL, 0, NULL),
(61, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-05 12:59:51', NULL, 0, NULL, 0, NULL),
(62, 'hello', 'this is', 80, 'per no', '2025-09-05 13:00:45', NULL, 0, NULL, 0, NULL),
(63, 'husaom', 'test', 190, 'per each', '2025-09-05 13:00:45', NULL, 0, NULL, 0, NULL),
(64, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-05 13:00:45', NULL, 0, NULL, 0, NULL),
(65, 'hello', 'this is', 80, 'per no', '2025-09-05 13:01:17', NULL, 0, NULL, 0, NULL),
(66, 'husaom', 'test', 190, 'per each', '2025-09-05 13:01:17', NULL, 0, NULL, 0, NULL),
(67, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-05 13:01:17', NULL, 0, NULL, 0, NULL),
(68, 'hello', 'this is', 80, 'per no', '2025-09-05 13:02:36', NULL, 0, NULL, 0, NULL),
(69, 'husaom', 'test', 190, 'per each', '2025-09-05 13:02:36', NULL, 0, NULL, 0, NULL),
(70, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-05 13:02:36', NULL, 0, NULL, 0, NULL),
(71, 'hello', 'this is', 80, 'per no', '2025-09-08 07:47:31', NULL, 0, NULL, 0, NULL),
(72, 'husaom', 'test', 190, 'per each', '2025-09-08 07:47:31', NULL, 0, NULL, 0, NULL),
(73, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-08 07:47:31', NULL, 0, NULL, 0, NULL),
(74, 'hello', 'this is', 80, 'per no', '2025-09-08 08:01:00', NULL, 0, NULL, 0, NULL),
(75, 'husaom', 'test', 190, 'per each', '2025-09-08 08:01:00', NULL, 0, NULL, 0, NULL),
(76, 'tester', 'tyest0', 52, 'per no.3s', '2025-09-08 08:01:00', NULL, 0, NULL, 0, NULL),
(77, 'h90', 'this is', 557, 'per no', '2025-09-08 08:03:53', NULL, 0, NULL, 0, NULL),
(78, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:03:53', NULL, 0, NULL, 0, NULL),
(79, 'pithu', 'test', 102, 'per each', '2025-09-08 08:03:53', NULL, 0, NULL, 0, NULL),
(80, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:03:53', NULL, 0, NULL, 0, NULL),
(81, 'h90', 'this is', 557, 'per no', '2025-09-08 08:05:43', NULL, 0, NULL, 0, NULL),
(82, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:05:43', NULL, 0, NULL, 0, NULL),
(83, 'pithu', 'test', 102, 'per each', '2025-09-08 08:05:43', NULL, 0, NULL, 0, NULL),
(84, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:05:43', NULL, 0, NULL, 0, NULL),
(85, 'h90', 'this is', 557, 'per no', '2025-09-08 08:06:15', NULL, 0, NULL, 0, NULL),
(86, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:06:15', NULL, 0, NULL, 0, NULL),
(87, 'pithu', 'test', 102, 'per each', '2025-09-08 08:06:15', NULL, 0, NULL, 0, NULL),
(88, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:06:15', NULL, 0, NULL, 0, NULL),
(89, 'h90', 'this is', 557, 'per no', '2025-09-08 08:07:06', NULL, 0, NULL, 0, NULL),
(90, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:07:06', NULL, 0, NULL, 0, NULL),
(91, 'pithu', 'test', 102, 'per each', '2025-09-08 08:07:06', NULL, 0, NULL, 0, NULL),
(92, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:07:06', NULL, 0, NULL, 0, NULL),
(93, 'h90', 'this is', 557, 'per no', '2025-09-08 08:08:43', NULL, 0, NULL, 0, NULL),
(94, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:08:43', NULL, 0, NULL, 0, NULL),
(95, 'pithu', 'test', 102, 'per each', '2025-09-08 08:08:43', NULL, 0, NULL, 0, NULL),
(96, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:08:43', NULL, 0, NULL, 0, NULL),
(97, 'h90', 'this is', 557, 'per no', '2025-09-08 08:09:08', NULL, 0, NULL, 0, NULL),
(98, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 08:09:08', NULL, 0, NULL, 0, NULL),
(99, 'pithu', 'test', 102, 'per each', '2025-09-08 08:09:08', NULL, 0, NULL, 0, NULL),
(100, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 08:09:08', NULL, 0, NULL, 0, NULL),
(101, 'h90', 'this is', 557, 'per no', '2025-09-08 10:06:25', NULL, 0, NULL, 0, NULL),
(102, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 10:06:25', NULL, 0, NULL, 0, NULL),
(103, 'pithu', 'test', 102, 'per each', '2025-09-08 10:06:25', NULL, 0, NULL, 0, NULL),
(104, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 10:06:25', NULL, 0, NULL, 0, NULL),
(105, 'h90', 'this is', 557, 'per no', '2025-09-08 10:12:00', NULL, 0, NULL, 0, NULL),
(106, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 10:12:00', NULL, 0, NULL, 0, NULL),
(107, 'pithu', 'test', 102, 'per each', '2025-09-10 12:27:58', NULL, 0, NULL, 1, NULL),
(108, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 10:12:00', NULL, 0, NULL, 0, NULL),
(109, 'h90', 'this is', 557, 'per no', '2025-09-08 10:15:56', NULL, 0, NULL, 0, NULL),
(110, 'terti9', 'tdesc', 908, 'per no.3s', '2025-09-08 10:15:56', NULL, 0, NULL, 0, NULL),
(111, 'tesryi,2', 'tyest0', 65, 'per no.3s', '2025-09-08 10:15:56', NULL, 0, NULL, 0, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
