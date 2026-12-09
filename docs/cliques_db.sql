-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 09, 2026 at 03:39 PM
-- Server version: 11.8.5-MariaDB-log
-- PHP Version: 8.5.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cliques_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `channels`
--

CREATE TABLE `channels` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `group_id` int(11) NOT NULL,
  `adult_gate` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `channels`
--

INSERT INTO `channels` (`id`, `name`, `group_id`, `adult_gate`) VALUES
(1, 'general', 1, 0),
(2, 'game-nights', 1, 0),
(3, 'general', 2, 0),
(4, 'shaders-and-code', 2, 0),
(5, 'general', 3, 1),
(6, 'noir-and-horror', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `channel_memberships`
--

CREATE TABLE `channel_memberships` (
  `user_id` int(11) NOT NULL,
  `channel_id` int(11) NOT NULL,
  `mod_status` tinyint(1) NOT NULL DEFAULT 0,
  `join_date` datetime NOT NULL DEFAULT current_timestamp(),
  `leave_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `channel_memberships`
--

INSERT INTO `channel_memberships` (`user_id`, `channel_id`, `mod_status`, `join_date`, `leave_date`) VALUES
(1, 1, 1, '2026-01-10 10:05:00', NULL),
(1, 2, 1, '2026-01-10 10:10:00', NULL),
(1, 5, 1, '2026-02-05 21:10:00', NULL),
(1, 6, 0, '2026-02-06 22:00:00', NULL),
(2, 1, 0, '2026-01-12 15:05:00', NULL),
(2, 2, 0, '2026-01-13 11:20:00', NULL),
(2, 3, 1, '2026-01-15 12:40:00', NULL),
(2, 4, 0, '2026-01-18 19:00:00', NULL),
(3, 1, 0, '2026-02-01 18:15:00', NULL),
(5, 3, 0, '2026-03-03 17:05:00', NULL),
(5, 5, 0, '2026-03-04 20:20:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT current_timestamp(),
  `adult_gate` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `groups`
--

INSERT INTO `groups` (`id`, `name`, `creation_date`, `adult_gate`) VALUES
(1, 'Montreal Board Gamers', '2026-01-10 10:00:00', 0),
(2, 'Indie Game Devs', '2026-01-15 12:30:00', 0),
(3, 'Late Night Cinema Club', '2026-02-05 21:00:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `group_memberships`
--

CREATE TABLE `group_memberships` (
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `mod_status` tinyint(1) NOT NULL DEFAULT 0,
  `join_date` datetime NOT NULL DEFAULT current_timestamp(),
  `leave_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_memberships`
--

INSERT INTO `group_memberships` (`user_id`, `group_id`, `mod_status`, `join_date`, `leave_date`) VALUES
(1, 1, 1, '2026-01-10 10:05:00', NULL),
(1, 2, 0, '2026-01-16 09:00:00', NULL),
(1, 3, 1, '2026-02-05 21:05:00', NULL),
(2, 1, 0, '2026-01-12 15:00:00', NULL),
(2, 2, 1, '2026-01-15 12:35:00', NULL),
(3, 1, 0, '2026-02-01 18:10:00', NULL),
(4, 1, 0, '2026-02-14 12:00:00', '2026-03-01 08:30:00'),
(5, 2, 0, '2026-03-03 17:00:00', NULL),
(5, 3, 0, '2026-03-04 20:15:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) NOT NULL,
  `body` text NOT NULL,
  `sent_time` datetime NOT NULL DEFAULT current_timestamp(),
  `sender_id` int(11) DEFAULT NULL,
  `channel_id` int(11) DEFAULT NULL,
  `edited` tinyint(1) NOT NULL DEFAULT 0,
  `original_body` text DEFAULT NULL,
  `censored_body` text DEFAULT NULL,
  `moderation_status` varchar(20) NOT NULL DEFAULT 'bypassed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `body`, `sent_time`, `sender_id`, `channel_id`, `edited`, `original_body`, `censored_body`, `moderation_status`) VALUES
(1, 'Anyone down for Brass: Birmingham this Thursday?', '2026-03-05 18:30:00', 1, 2, 0, NULL, NULL, 'approved'),
(2, 'Count me in! I can bring snacks.', '2026-03-05 18:35:12', 2, 2, 1, 'Count me in! Ill bring snacks.', NULL, 'approved'),
(3, 'Testing a new tilemap collision pass today.', '2026-03-06 10:15:00', 2, 4, 0, NULL, NULL, 'bypassed'),
(4, 'This message had some harsh words filtered out.', '2026-03-06 14:20:45', 3, 1, 0, 'This message had some [redacted] words filtered out.', 'This message had some *** words filtered out.', 'censored'),
(5, 'Archived announcement from a former member.', '2026-02-20 09:00:00', NULL, 1, 0, NULL, NULL, 'bypassed'),
(6, 'Double feature tonight at 10 PM.', '2026-03-07 20:00:00', 5, 5, 0, NULL, NULL, 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `user_email` varchar(50) NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT current_timestamp(),
  `user_birthday` date DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `warning_status` tinyint(1) NOT NULL DEFAULT 0
) ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `user_email`, `creation_date`, `user_birthday`, `password_hash`, `warning_status`) VALUES
(1, 'maya_chen', 'maya.chen@example.com', '2026-01-10 09:15:00', '1996-04-18', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 0),
(2, 'liam_k', 'liam.k@example.com', '2026-01-12 14:22:10', '1999-11-02', '$2y$10$7R7Q1v8mN2pL4xZ9wK3eO.uS6hJ1dF5gA8cB2nM4qP7tV0yW3xE6u', 0),
(3, 'zoe_rivera', 'zoe.rivera@example.com', '2026-02-01 18:05:30', '2010-07-25', '$2y$10$3K8mN1pQ5rT9vW2xY6zA4.bC7dE0fG3hI6jK9lM2nO5pQ8rS1tU4v', 1),
(4, 'noah_patel', 'noah.patel@example.com', '2026-02-14 11:40:00', NULL, '$2y$10$5P0qR4sT8uV2wX6yZ0aB3.cD7eF1gH5iJ9kL3mN7oP1qR5sT9uV3w', 0),
(5, 'chloe_dubois', 'chloe.dubois@example.com', '2026-03-03 16:50:20', '1994-09-12', '$2y$10$8A2bC6dE0fG4hI8jK2lM6.nO0pQ4rS8tU2vW6xY0zA4bC8dE2fG6h', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user_tokens`
--

CREATE TABLE `user_tokens` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `creation_date` datetime NOT NULL DEFAULT current_timestamp(),
  `expiration_date` datetime NOT NULL,
  `revoked_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_tokens`
--

INSERT INTO `user_tokens` (`id`, `user_id`, `token_hash`, `creation_date`, `expiration_date`, `revoked_date`) VALUES
(1, 1, 'a3f0c8e2b1d496758092f1e3c4b5a6d7e8f90123456789abcdef0123456789ab', '2026-12-01 08:00:00', '2027-01-01 08:00:00', NULL),
(2, 2, 'b4e1d9f3c2a587649103e2f4d5c6b7a8f9e0123456789abcdef0123456789cd', '2026-12-02 12:00:00', '2027-01-02 12:00:00', NULL),
(3, 3, 'c5f2e0a4d3b698750214f3e5c6d7a8b9e0f123456789abcdef0123456789ef', '2026-10-01 10:00:00', '2026-11-01 10:00:00', NULL),
(4, 5, 'd6a3f1b5e4c709861325a4f6d7e8b9c0f1a23456789abcdef012345678912', '2026-11-15 15:30:00', '2026-12-15 15:30:00', '2026-11-20 09:10:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `channels`
--
ALTER TABLE `channels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_channels_name` (`name`,`group_id`),
  ADD KEY `fk_channels_group` (`group_id`);

--
-- Indexes for table `channel_memberships`
--
ALTER TABLE `channel_memberships`
  ADD PRIMARY KEY (`user_id`,`channel_id`),
  ADD KEY `fk_ch_memberships_channel` (`channel_id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_memberships`
--
ALTER TABLE `group_memberships`
  ADD PRIMARY KEY (`user_id`,`group_id`),
  ADD KEY `fk_gr_memberships_group` (`group_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_messages_sender` (`sender_id`),
  ADD KEY `fk_messages_channel` (`channel_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `user_tokens`
--
ALTER TABLE `user_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_tokens_user` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `channels`
--
ALTER TABLE `channels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_tokens`
--
ALTER TABLE `user_tokens`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `channels`
--
ALTER TABLE `channels`
  ADD CONSTRAINT `fk_channels_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `channel_memberships`
--
ALTER TABLE `channel_memberships`
  ADD CONSTRAINT `fk_ch_memberships_channel` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ch_memberships_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `group_memberships`
--
ALTER TABLE `group_memberships`
  ADD CONSTRAINT `fk_gr_memberships_group` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_gr_memberships_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `fk_messages_channel` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_messages_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_tokens`
--
ALTER TABLE `user_tokens`
  ADD CONSTRAINT `fk_tokens_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
