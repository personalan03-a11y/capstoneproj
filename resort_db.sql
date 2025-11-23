-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 23, 2025 at 04:23 AM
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
-- Database: `resort_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `last_login`, `created_at`) VALUES
(1, 'Rommel', '$2y$10$pGSVKW0/aSwy9y5GM/XqeOzij0nRcnHzw3L76SytUOJvaYIbV0UvW', '2025-11-21 14:16:30', '2025-10-15 16:46:13'),
(2, 'Reynalyn', '$2y$10$iwpe6AstglUe7e.DSE9Iu.fvREhCAkTKsEOj.2oq2jFgF4YhlmhGG', '2025-11-05 13:13:09', '2025-10-29 20:09:35');

-- --------------------------------------------------------

--
-- Table structure for table `admin_logs`
--

CREATE TABLE `admin_logs` (
  `id` int(11) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `action` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_logs`
--

INSERT INTO `admin_logs` (`id`, `admin_username`, `action`, `timestamp`) VALUES
(1, 'ADMIN', 'Set booking #18 to Confirmed', '2025-11-05 12:53:09'),
(2, 'ADMIN', 'Deleted booking #17', '2025-11-05 13:12:42'),
(3, 'SUPERADMIN', 'Updated site controls', '2025-11-05 13:13:14'),
(4, 'Rommel', 'Updated site controls', '2025-11-12 12:35:14'),
(5, 'Rommel', 'Set booking #16 to Deleted', '2025-11-12 12:35:22'),
(6, 'rommel', 'Updated site controls', '2025-11-18 16:59:19'),
(7, 'rommel', 'Set booking #18 to Deleted', '2025-11-18 16:59:30'),
(8, 'Rommel', 'Set booking #19 to Confirmed', '2025-11-20 15:08:54'),
(9, 'rommel', 'Updated site controls', '2025-11-20 16:48:36'),
(10, 'rommel', 'Updated site controls', '2025-11-20 16:50:56'),
(11, 'rommel', 'Updated site controls', '2025-11-20 17:44:57'),
(12, 'rommel', 'Updated site controls', '2025-11-20 17:45:22'),
(13, 'rommel', 'Updated site controls', '2025-11-20 17:46:24');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `room_type` varchar(100) NOT NULL,
  `package` varchar(100) DEFAULT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `add_ons` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `promos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `payment_method` varchar(50) NOT NULL,
  `special_requests` text DEFAULT NULL,
  `total_price` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Pending',
  `booking_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_email`, `full_name`, `phone`, `room_type`, `package`, `check_in`, `check_out`, `add_ons`, `promos`, `payment_method`, `special_requests`, `total_price`, `status`, `booking_date`) VALUES
(26, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Deluxe Suite', 'Adventure Package', '2025-11-21', '2025-11-22', '{\"Karaoke Room\":2000,\"Late Checkout\":1000}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'GCash', '', '8,000', 'Pending', '2025-11-21 00:15:13'),
(27, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', NULL, '2025-11-21', '2025-11-22', '{\"Late Checkout\":1000,\"Karaoke Room\":2000,\"Extra Room\":3000,\"Romantic Room Setup\":1800,\"Private Chef Service\":2500}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'PayMongo (Full) | link_dKWXQFdQ4jcQKRRw2nFf9ynw', '', '12,300', 'Booked (Paid)', '2025-11-21 14:15:20'),
(28, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Deluxe Suite', NULL, '2025-11-22', '2025-11-23', '{\"Spa and Massage\":1200,\"Private Chef Service\":2500}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'PayMongo (Downpayment) | link_fV8bXcSwAmV3rBXzV4c5', '', '8,700', 'Pending Payment', '2025-11-21 14:17:22'),
(29, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Family Villa', NULL, '2025-11-21', '2025-11-22', '{\"Karaoke Room\":2000,\"Extra Room\":3000,\"Romantic Room Setup\":1800,\"Private Chef Service\":2500}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'PayMongo (Downpayment) | link_Ljzf1VJbZYtszL4ixGMY', '', '19,800', 'Pending Payment', '2025-11-23 02:08:18'),
(30, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', NULL, '2025-11-23', '2025-11-26', '{\"Karaoke Room\":2000,\"Late Checkout\":1000}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'Xendit (Full) | 6922719747eed06a2ce067a5', '', '12,000', 'Booked (Paid)', '2025-11-23 02:29:42'),
(31, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', NULL, '2025-11-23', '2025-11-26', '{\"Spa and Massage\":1200}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'Xendit (Full) | 692275029101a99ffd9a9242', '', '10,200', 'Booked (Paid)', '2025-11-23 02:44:17'),
(32, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', 'Adventure Package', '2025-11-23', '2025-11-24', '{\"Late Checkout\":1000}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'Xendit (Full) | 692279b39101a99ffd9a9608', '', '3,000', 'Pending Payment', '2025-11-23 03:04:19'),
(33, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', NULL, '2025-11-23', '2025-11-24', '{\"Karaoke Room\":2000}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'Xendit (Full)', '', '4,000', 'Pending Payment', '2025-11-23 03:06:40'),
(34, 'rommelcrisostomo306@gmail.com', 'Rommel Crisostomo', '(+63) 909 566 0455', 'Standard Room', NULL, '2025-11-23', '2025-11-24', '{\"Late Checkout\":1000}', '[{\"name\":\"Weekend Getaway\",\"tag\":\"\\u20b11500 OFF\"}]', 'PayPal (Full)', '', '3,000', 'Pending Payment', '2025-11-23 03:13:38');

-- --------------------------------------------------------

--
-- Table structure for table `front_desk_users`
--

CREATE TABLE `front_desk_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `front_desk_users`
--

INSERT INTO `front_desk_users` (`id`, `username`, `password`, `created_at`) VALUES
(0, 'admin', '$2y$10$vYX5mf4T7yldaEQhkhXPjeJLpl1TMtOjnpiFbWJbt2GpN/11VIcOC', '2025-11-20 10:57:27');

-- --------------------------------------------------------

--
-- Table structure for table `site_controls`
--

CREATE TABLE `site_controls` (
  `id` int(11) NOT NULL,
  `item_type` enum('date','room','package','addon','payment') NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `is_disabled` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_controls`
--

INSERT INTO `site_controls` (`id`, `item_type`, `item_name`, `is_disabled`) VALUES
(1, 'room', 'Standard Room', 0),
(2, 'room', 'Deluxe Suite', 0),
(3, 'package', 'Honeymoon Package', 0),
(4, 'package', 'Family Fun Package', 0),
(5, 'addon', 'Extra Room', 0),
(6, 'addon', 'Karaoke Room', 0),
(7, 'addon', 'Late Checkout', 0),
(8, 'payment', 'Cash', 0),
(9, 'date', '2025-10-15', 0),
(10, 'addon', 'Romantic Room Setup', 0),
(11, 'package', 'Adventure Package', 0),
(12, 'room', 'Family Villa', 0),
(13, 'date', '2025-10-16', 0),
(29, 'date', '2025-10-17', 0),
(32, 'date', '2025-10-18', 0),
(57, 'package', 'Wellness Retreat Package', 0),
(85, 'room', 'Presidential Suite', 0),
(92, 'addon', 'Private Chef Service', 0),
(93, 'payment', 'GCash', 0),
(118, 'date', '2025-10-19', 0),
(119, 'date', '2025-10-20', 0),
(140, 'date', '2025-11-21', 0),
(146, 'date', '2025-11-25', 0);

-- --------------------------------------------------------

--
-- Table structure for table `super_admins`
--

CREATE TABLE `super_admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `super_admins`
--

INSERT INTO `super_admins` (`id`, `username`, `password`) VALUES
(1, 'Rommel', '$2y$10$igRXsO719G4TZjulkcG7R.OKh90yOwAOr94byFxP98aEKoP9XUjs6');

-- --------------------------------------------------------

--
-- Table structure for table `system_logs`
--

CREATE TABLE `system_logs` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `action` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_logs`
--

INSERT INTO `system_logs` (`id`, `user_email`, `action`, `timestamp`) VALUES
(1, 'rommelcrisostomo306@gmail.com', 'New booking created: Deluxe Suite', '2025-11-05 12:41:29'),
(2, 'rommelcrisostomo306@gmail.com', 'New booking created: Deluxe Suite', '2025-11-20 14:19:47'),
(3, 'rommelcrisostomo306@gmail.com', 'New booking created: Deluxe Suite', '2025-11-21 00:15:14'),
(4, 'System', 'Auto-verified PayMongo payment for Booking #27', '2025-11-21 14:16:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) NOT NULL DEFAULT 'default.png',
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `email`, `password`, `profile_picture`, `last_login`, `created_at`) VALUES
(5, 'Rommel Crisostomo', 'rommelcrisostomo306@gmail.com', '$2y$10$wCZk8kQa4D0c4oNENNHhbegLkRwmnW4vH2.AZ.howQHYbWmgRYjqa', 'user_5_1760716292.jpg', '2025-11-21 22:14:47', '2025-09-29 14:12:34'),
(6, 'Reynalyn Merced', 'reynalynmerced02@gmail.com', '$2y$10$7DbvBZdJXo9VKR0/IDolaOTdRcGlQsC2HGZDGwH6k6zWcZeFn28ju', 'default.png', NULL, '2025-09-29 14:28:34'),
(9, 'Rommel Pogi', 'michellecrisostomo1015@gmail.com', '$2y$10$o7Jp3aJ1m8SUIXlIYAjOc.Nwv0fNB3piWZcc0hTswtTD8VvIk9WXi', 'default.png', NULL, '2025-10-29 20:08:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_controls`
--
ALTER TABLE `site_controls`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_item` (`item_type`,`item_name`);

--
-- Indexes for table `super_admins`
--
ALTER TABLE `super_admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admin_logs`
--
ALTER TABLE `admin_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `site_controls`
--
ALTER TABLE `site_controls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `super_admins`
--
ALTER TABLE `super_admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `system_logs`
--
ALTER TABLE `system_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
