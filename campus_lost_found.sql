-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 09, 2025 at 02:09 PM
-- Server version: 5.7.24
-- PHP Version: 8.0.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `campus_lost_found`
--

-- --------------------------------------------------------

--
-- Table structure for table `found_items`
--

CREATE TABLE `found_items` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `found_datetime` datetime DEFAULT NULL,
  `description` text,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `found_items`
--

INSERT INTO `found_items` (`id`, `user_id`, `title`, `category`, `location`, `found_datetime`, `description`, `image_path`, `created_at`) VALUES
(6, 1, 'Black Backpack', 'Bag', 'Library', '2025-06-01 14:30:00', 'A medium-sized black backpack with a red zipper.', 'images/backpack.jpg', '2025-06-09 13:40:14'),
(7, 2, 'iPhone 12', 'Electronics', 'Cafeteria', '2025-06-02 09:15:00', 'Silver iPhone 12 found near the coffee machine.', 'images/iphone12.jpg', '2025-06-09 13:40:14'),
(8, 3, 'Blue Water Bottle', 'Bottle', 'Gym', '2025-06-03 18:45:00', 'A reusable blue water bottle with a dented cap.', 'images/waterbottle.jpg', '2025-06-09 13:40:14'),
(9, 1, 'Black Wallet', 'Wallet', 'Main Hall', '2025-06-05 12:10:00', 'Black leather wallet containing ID and cash.', 'images/wallet.jpg', '2025-06-09 13:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `phone`, `password`, `created_at`) VALUES
(1, 'Abdulnur', 'husabd@gmail.com', '123-456-1234', '$2y$10$rMbNwJG7GxxmfiZiW61OdOOBjwI0El1j1pJcXzCiFtD7aVxpSrdgu', '2025-05-13 14:59:49'),
(2, 'moamin', 'hussenabdunur@gmail.com', '123-456-1234', '$2y$10$CGdZ8bOVgDP8Z4RIKITZCuaEKr.av5bnNrDc6R9S5PHnIkcNjD99y', '2025-05-15 06:58:34'),
(3, 'Abdulnur3', 'hussulnur@gmail.com', '123-456-1234', '$2y$10$Vn8cBjRD4hzMMRYd83wHjea1S.rxEXsLd1cr3jVGDle.6vHkAUoKm', '2025-06-09 11:11:12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `found_items`
--
ALTER TABLE `found_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `found_items`
--
ALTER TABLE `found_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `found_items`
--
ALTER TABLE `found_items`
  ADD CONSTRAINT `found_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
