-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 18, 2025 at 04:21 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gon`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookstable`
--

DROP TABLE IF EXISTS `bookstable`;
CREATE TABLE IF NOT EXISTS `bookstable` (
  `bookID` varchar(30) NOT NULL,
  `title` varchar(30) NOT NULL,
  `author` varchar(30) NOT NULL,
  `category` varchar(30) NOT NULL,
  `publisherYear` year NOT NULL,
  PRIMARY KEY (`bookID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bookstable`
--

INSERT INTO `bookstable` (`bookID`, `title`, `author`, `category`, `publisherYear`) VALUES
('1234', 'Basic PHP', 'Albert ', 'Educational', '2004'),
('1323', 'Lebro ni bron', 'Lebron James', 'sports', '2025');

-- --------------------------------------------------------

--
-- Table structure for table `borrowtable`
--

DROP TABLE IF EXISTS `borrowtable`;
CREATE TABLE IF NOT EXISTS `borrowtable` (
  `borrowID` int NOT NULL AUTO_INCREMENT,
  `bookID` varchar(30) NOT NULL,
  `memberID` varchar(30) NOT NULL,
  `staffID` varchar(30) NOT NULL,
  `borrowDate` date NOT NULL,
  PRIMARY KEY (`memberID`),
  UNIQUE KEY `borrowID` (`borrowID`,`bookID`,`memberID`,`staffID`),
  UNIQUE KEY `staffID` (`staffID`),
  KEY `bookID` (`bookID`),
  KEY `memberID` (`memberID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `borrowtable`
--

INSERT INTO `borrowtable` (`borrowID`, `bookID`, `memberID`, `staffID`, `borrowDate`) VALUES
(1, '1234', '', '2133', '2025-09-04'),
(2, '1323', '123', '', '2025-09-10');

-- --------------------------------------------------------

--
-- Table structure for table `memberstable`
--

DROP TABLE IF EXISTS `memberstable`;
CREATE TABLE IF NOT EXISTS `memberstable` (
  `memberID` varchar(30) NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  `mobile` varchar(30) NOT NULL,
  `address` varchar(30) NOT NULL,
  PRIMARY KEY (`memberID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `memberstable`
--

INSERT INTO `memberstable` (`memberID`, `name`, `email`, `password`, `mobile`, `address`) VALUES
('123', 'Psalmer G. Clarabal', 'gon@gmail.com', 'psalmer204', '0929312323', 'san nicholas, lapaz ilo-ilo ci'),
('231', 'Lebron Jemark', 'jemark@gmail.com', 'jemark204', '0929312324', 'Molo');

-- --------------------------------------------------------

--
-- Table structure for table `stafftable`
--

DROP TABLE IF EXISTS `stafftable`;
CREATE TABLE IF NOT EXISTS `stafftable` (
  `staffID` varchar(30) NOT NULL,
  `name` varchar(30) NOT NULL,
  `position` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  PRIMARY KEY (`staffID`),
  UNIQUE KEY `staffID` (`staffID`),
  UNIQUE KEY `staffID_2` (`staffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `stafftable`
--

INSERT INTO `stafftable` (`staffID`, `name`, `position`, `email`, `password`) VALUES
('2133', 'Kystal Anne Syco', 'instructor', 'Kystal@gmail.com', 'kystalanne2'),
('2344', 'Rasheed Calderon', 'instructor', 'rasheed@gmail.com', 'rasheed044');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `borrowtable`
--
ALTER TABLE `borrowtable`
  ADD CONSTRAINT `borrowtable_ibfk_1` FOREIGN KEY (`bookID`) REFERENCES `bookstable` (`bookID`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `stafftable`
--
ALTER TABLE `stafftable`
  ADD CONSTRAINT `stafftable_ibfk_1` FOREIGN KEY (`staffID`) REFERENCES `stafftable` (`staffID`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
