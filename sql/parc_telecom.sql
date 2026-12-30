-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 30, 2026 at 12:59 PM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `parc_telecom`
--

-- --------------------------------------------------------

--
-- Table structure for table `equipement`
--

DROP TABLE IF EXISTS `equipement`;
CREATE TABLE IF NOT EXISTS `equipement` (
  `id_equipement` int NOT NULL AUTO_INCREMENT,
  `id_site` int NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adresse_ip` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `etat` enum('en_service','panne','maintenance') COLLATE utf8mb4_unicode_ci DEFAULT 'en_service',
  PRIMARY KEY (`id_equipement`),
  KEY `id_site` (`id_site`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `equipement`
--

INSERT INTO `equipement` (`id_equipement`, `id_site`, `type`, `reference`, `adresse_ip`, `etat`) VALUES
(1, 1, 'routeur', 'A-RTR-01', '10.1.0.1', 'panne'),
(2, 1, 'commutateur', 'A-SW-01', '10.1.0.2', 'en_service'),
(3, 1, 'commutateur', 'A-SW-02', '10.1.0.3', 'en_service'),
(4, 1, 'point d\'accès', 'A-AP-01', '10.1.0.4', 'en_service'),
(5, 1, 'point d\'accès', 'A-AP-02', '10.1.0.5', 'en_service'),
(6, 1, 'onduleur', 'A-UPS-01', '10.1.0.6', 'en_service'),
(7, 2, 'routeur', 'B-RTR-01', '10.2.0.1', 'en_service'),
(8, 2, 'commutateur', 'B-SW-01', '10.2.0.2', 'en_service'),
(9, 2, 'commutateur', 'B-SW-02', '10.2.0.3', 'en_service'),
(10, 2, 'point d\'accès', 'B-AP-01', '10.2.0.4', 'en_service'),
(11, 2, 'onduleur', 'B-UPS-01', '10.2.0.5', 'en_service'),
(12, 3, 'routeur', 'C-RTR-01', '10.3.0.1', 'en_service'),
(13, 3, 'commutateur', 'C-SW-01', '10.3.0.2', 'en_service'),
(14, 3, 'point d\'accès', 'C-AP-01', '10.3.0.3', 'en_service'),
(15, 3, 'onduleur', 'C-UPS-01', '10.3.0.4', 'maintenance');

-- --------------------------------------------------------

--
-- Table structure for table `incident`
--

DROP TABLE IF EXISTS `incident`;
CREATE TABLE IF NOT EXISTS `incident` (
  `id_incident` int NOT NULL AUTO_INCREMENT,
  `id_equipement` int NOT NULL,
  `debut` datetime NOT NULL,
  `fin` datetime DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_incident`),
  KEY `id_equipement` (`id_equipement`)
) ;

--
-- Dumping data for table `incident`
--

INSERT INTO `incident` (`id_incident`, `id_equipement`, `debut`, `fin`, `description`) VALUES
(1, 1, '2026-12-29 21:07:05', NULL, 'Routeur injoignable'),
(2, 7, '2026-12-26 21:47:05', '2026-12-26 22:17:05', 'Redémarrage du routeur'),
(3, 8, '2026-12-27 21:47:05', '2026-12-27 23:17:05', 'Coupure du commutateur');

-- --------------------------------------------------------

--
-- Table structure for table `mesure`
--

DROP TABLE IF EXISTS `mesure`;
CREATE TABLE IF NOT EXISTS `mesure` (
  `id_mesure` int NOT NULL AUTO_INCREMENT,
  `id_equipement` int NOT NULL,
  `date_heure` datetime NOT NULL,
  `temps_reponse_ms` int DEFAULT NULL,
  `disponible` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_mesure`),
  KEY `id_equipement` (`id_equipement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site`
--

DROP TABLE IF EXISTS `site`;
CREATE TABLE IF NOT EXISTS `site` (
  `id_site` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ville` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_site`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site`
--

INSERT INTO `site` (`id_site`, `nom`, `ville`) VALUES
(1, 'Site A', 'Tunis'),
(2, 'Site B', 'Bizerte'),
(3, 'Site C', 'Sfax');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `equipement`
--
ALTER TABLE `equipement`
  ADD CONSTRAINT `equipement_ibfk_1` FOREIGN KEY (`id_site`) REFERENCES `site` (`id_site`);

--
-- Constraints for table `incident`
--
ALTER TABLE `incident`
  ADD CONSTRAINT `incident_ibfk_1` FOREIGN KEY (`id_equipement`) REFERENCES `equipement` (`id_equipement`) ON DELETE CASCADE;

--
-- Constraints for table `mesure`
--
ALTER TABLE `mesure`
  ADD CONSTRAINT `mesure_ibfk_1` FOREIGN KEY (`id_equipement`) REFERENCES `equipement` (`id_equipement`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
