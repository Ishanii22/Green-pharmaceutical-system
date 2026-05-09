-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 09, 2026 at 05:58 PM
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
-- Database: `green_pharmaceuticals`
--

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `client_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_no` varchar(15) DEFAULT NULL,
  `building_no` varchar(50) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `client_type` enum('Hospital','Pharmacy') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`client_id`, `username`, `password`, `email`, `phone_no`, `building_no`, `street`, `city`, `client_type`) VALUES
(1, 'nawaloka_admin', 'pass123', 'info@nawaloka.com', '0112345678', 'No. 23', 'Sri \r\nJayewardenepura Mawatha', 'Colombo', 'Hospital'),
(4, 'ishumadhu416@gmail.com', 'YES', 'dilshanipharm@gmail.com', '6756', '55', '77', '667', 'Hospital'),
(5, 'admin', 'admin123', 'dilshanirathnayeka92@gmail.com', '5456', 'ghgh', 'ggh', 'vtyf', 'Pharmacy'),
(6, 'ishani', '67', 'dilshanirathnayeka92@gmail.com', '554', 'gnvj', 'bbj', 'vhj', 'Hospital'),
(7, 'Nawaloka', 'admin123', 'Nawaloka@gmail.com', '0756789008', '65', 'Duplication Road', 'Colombo', 'Hospital');

-- --------------------------------------------------------

--
-- Table structure for table `hospital`
--

CREATE TABLE `hospital` (
  `client_id` int(11) NOT NULL,
  `hospital_name` varchar(100) NOT NULL,
  `branch` varchar(50) DEFAULT NULL,
  `director_name` varchar(100) DEFAULT NULL,
  `ward_count` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital`
--

INSERT INTO `hospital` (`client_id`, `hospital_name`, `branch`, `director_name`, `ward_count`) VALUES
(1, 'Nawaloka Hospital', 'Colombo 02', 'Dr. Jayantha Dharmadasa', 15),
(4, '', '', '', 0),
(6, 'ghvgh', 'hb', 'nmh', 7),
(7, 'Nawaloka', 'Colombo', 'Sarath', 4);

-- --------------------------------------------------------

--
-- Table structure for table `medicine_stock`
--

CREATE TABLE `medicine_stock` (
  `medicine_id` int(11) NOT NULL,
  `generic_name` varchar(100) NOT NULL,
  `brand_name` varchar(100) NOT NULL,
  `dosage` varchar(50) DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `expiry_date` date NOT NULL,
  `current_quantity` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicine_stock`
--

INSERT INTO `medicine_stock` (`medicine_id`, `generic_name`, `brand_name`, `dosage`, `unit_price`, `expiry_date`, `current_quantity`) VALUES
(1, 'Paracetamol', 'Panadol', '500mg', 5.50, '2026-12-31', 4999),
(2, 'Amoxicillin', 'Amoxil', '250mg', 25.00, '2025-06-15', 1200),
(3, 'Metformin', 'Glucophage', '500mg', 15.00, '2027-01-20', 795),
(5, 'Panadol (Paracetamol)', 'Panadol (Paracetamol)', '500mg', 5000.00, '2026-02-13', 5),
(6, 'Panadol (Paracetamol)', 'Panadol (Paracetamol)', '500mg', 5000.00, '2026-02-13', 5),
(7, 'Panadol (Paracetamol)', 'Panadol (Paracetamol)', '500mg', 5000.00, '2026-02-13', 5);

-- --------------------------------------------------------

--
-- Table structure for table `pharmacy`
--

CREATE TABLE `pharmacy` (
  `client_id` int(11) NOT NULL,
  `pharmacy_name` varchar(100) NOT NULL,
  `pharmacist_reg_no` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharmacy`
--

INSERT INTO `pharmacy` (`client_id`, `pharmacy_name`, `pharmacist_reg_no`) VALUES
(5, 'tfty', '45');

-- --------------------------------------------------------

--
-- Table structure for table `sales_item`
--

CREATE TABLE `sales_item` (
  `sales_order_id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_item`
--

INSERT INTO `sales_item` (`sales_order_id`, `medicine_id`, `quantity`, `unit_price`) VALUES
(1, 1, 100, 5.50),
(1, 2, 20, 25.00),
(2, 1, 3, 5.50),
(2, 3, 1, 15.00),
(3, 3, 1, 15.00),
(4, 1, 1, 5.50),
(4, 3, 1, 15.00),
(5, 1, 1, 5.50),
(5, 3, 4, 15.00),
(6, 1, 1, 5.50),
(6, 3, 4, 15.00),
(7, 1, 1, 5.50),
(7, 3, 5, 15.00),
(8, 1, 4, 5.50),
(8, 3, 6, 15.00),
(9, 1, 5, 5.50),
(9, 3, 6, 15.00),
(10, 1, 5, 5.50),
(11, 3, 27, 15.00);

-- --------------------------------------------------------

--
-- Table structure for table `sales_order`
--

CREATE TABLE `sales_order` (
  `sales_order_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `total_amount` decimal(15,2) DEFAULT 0.00,
  `status` enum('Pending','Approved','Dispatched','Cancelled') NOT NULL DEFAULT 'Pending',
  `client_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_order`
--

INSERT INTO `sales_order` (`sales_order_id`, `order_date`, `total_amount`, `status`, `client_id`) VALUES
(1, '2026-01-31 21:42:28', 1100.00, 'Pending', 1),
(2, '2026-01-31 21:47:20', 31.50, 'Pending', 4),
(3, '2026-01-31 21:47:38', 15.00, 'Pending', 4),
(4, '2026-02-01 16:43:12', 20.50, 'Pending', 4),
(5, '2026-04-30 22:35:50', 65.50, 'Pending', 7),
(6, '2026-04-30 22:36:58', 65.50, 'Pending', 7),
(7, '2026-04-30 22:56:55', 80.50, 'Approved', 5),
(8, '2026-05-08 20:07:13', 112.00, 'Pending', 7),
(9, '2026-05-08 20:07:41', 117.50, 'Pending', 7),
(10, '2026-05-08 20:08:00', 27.50, 'Pending', 7),
(11, '2026-05-08 20:08:17', 405.00, 'Pending', 7);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`client_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `hospital`
--
ALTER TABLE `hospital`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `medicine_stock`
--
ALTER TABLE `medicine_stock`
  ADD PRIMARY KEY (`medicine_id`);

--
-- Indexes for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `sales_item`
--
ALTER TABLE `sales_item`
  ADD PRIMARY KEY (`sales_order_id`,`medicine_id`),
  ADD KEY `medicine_id` (`medicine_id`);

--
-- Indexes for table `sales_order`
--
ALTER TABLE `sales_order`
  ADD PRIMARY KEY (`sales_order_id`),
  ADD KEY `client_id` (`client_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `medicine_stock`
--
ALTER TABLE `medicine_stock`
  MODIFY `medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `sales_order`
--
ALTER TABLE `sales_order`
  MODIFY `sales_order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hospital`
--
ALTER TABLE `hospital`
  ADD CONSTRAINT `hospital_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`) ON DELETE CASCADE;

--
-- Constraints for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD CONSTRAINT `pharmacy_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`) ON DELETE CASCADE;

--
-- Constraints for table `sales_item`
--
ALTER TABLE `sales_item`
  ADD CONSTRAINT `sales_item_ibfk_1` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_order` (`sales_order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_item_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicine_stock` (`medicine_id`);

--
-- Constraints for table `sales_order`
--
ALTER TABLE `sales_order`
  ADD CONSTRAINT `sales_order_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
