-- Création de la base de données si elle n'existe pas
CREATE DATABASE IF NOT EXISTS mediatek86;
USE mediatek86;

-- Création de l'utilisateur (Remplacez 'admin_rh' et 'votre_mdp' par ceux demandés dans le sujet ou ceux de votre code C#)
CREATE USER IF NOT EXISTS 'admin_rh'@'localhost' IDENTIFIED BY 'votre_mdp';

-- On donne tous les droits à cet utilisateur uniquement sur cette base
GRANT ALL PRIVILEGES ON mediatek86.* TO 'admin_rh'@'localhost';
FLUSH PRIVILEGES;

-- --------------------------------------------------------
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : sam. 14 mars 2026 à 03:52
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `mediatek86`
--

-- --------------------------------------------------------

--
-- Structure de la table `absence`
--

DROP TABLE IF EXISTS `absence`;
CREATE TABLE IF NOT EXISTS `absence` (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_personnel` mediumint DEFAULT NULL,
  `id_motif` mediumint DEFAULT NULL,
  `date` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `absence`
--

INSERT INTO `absence` (`id`, `id_personnel`, `id_motif`, `date`) VALUES
(1, 6, 3, 'Mar 31, 2025'),
(2, 1, 2, 'Jun 15, 2025'),
(3, 7, 4, 'Jun 9, 2025'),
(4, 4, 1, 'May 8, 2025'),
(5, 4, 2, 'Jun 27, 2025'),
(6, 2, 2, 'Apr 22, 2025'),
(7, 9, 2, 'May 23, 2025'),
(8, 5, 2, 'May 3, 2025'),
(9, 5, 3, 'Apr 2, 2025'),
(10, 1, 4, 'Jun 28, 2025'),
(11, 7, 2, 'Jun 22, 2025'),
(12, 5, 3, 'Jun 8, 2025'),
(13, 5, 3, 'Apr 22, 2025'),
(14, 2, 3, 'Jun 22, 2025'),
(15, 6, 4, 'Jun 12, 2025'),
(16, 2, 2, 'May 22, 2025'),
(17, 1, 2, 'Apr 4, 2025'),
(18, 5, 2, 'May 9, 2025'),
(19, 5, 2, 'Jun 6, 2025'),
(20, 9, 3, 'Jul 6, 2025'),
(21, 5, 2, 'Apr 25, 2025'),
(22, 10, 1, 'Apr 19, 2025'),
(23, 7, 3, 'Jun 16, 2025'),
(24, 8, 2, 'Apr 20, 2025'),
(25, 9, 3, 'Apr 26, 2025'),
(26, 2, 4, 'Jun 26, 2025'),
(27, 2, 2, 'May 23, 2025'),
(28, 7, 2, 'Apr 10, 2025'),
(29, 8, 2, 'Jul 7, 2025'),
(30, 1, 4, 'Jun 23, 2025'),
(31, 2, 2, 'Mar 24, 2025'),
(32, 7, 2, 'Mar 13, 2025'),
(33, 10, 2, 'Apr 2, 2025'),
(34, 7, 2, 'May 9, 2025'),
(35, 3, 3, 'Mar 25, 2025'),
(36, 7, 1, 'Mar 15, 2025'),
(37, 5, 1, 'Mar 28, 2025'),
(38, 2, 4, 'May 11, 2025'),
(39, 7, 1, 'May 17, 2025'),
(40, 9, 4, 'Apr 7, 2025'),
(41, 6, 3, 'Mar 29, 2025'),
(42, 4, 1, 'Apr 27, 2025'),
(43, 7, 4, 'May 9, 2025'),
(44, 5, 3, 'Apr 19, 2025'),
(45, 2, 1, 'May 19, 2025'),
(46, 7, 2, 'Apr 20, 2025'),
(47, 6, 3, 'Apr 3, 2025'),
(48, 5, 4, 'May 5, 2025'),
(49, 4, 3, 'Jun 4, 2025'),
(50, 4, 1, 'May 9, 2025');

-- --------------------------------------------------------

--
-- Structure de la table `motif`
--

DROP TABLE IF EXISTS `motif`;
CREATE TABLE IF NOT EXISTS `motif` (
  `idmotif` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`idmotif`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `motif`
--

INSERT INTO `motif` (`idmotif`, `libelle`) VALUES
(1, 'vacances'),
(2, 'maladie'),
(3, 'motif familial'),
(4, 'congé parental');

-- --------------------------------------------------------

--
-- Structure de la table `mytable`
--

DROP TABLE IF EXISTS `mytable`;
CREATE TABLE IF NOT EXISTS `mytable` (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_personnel` mediumint DEFAULT NULL,
  `id_motif` mediumint DEFAULT NULL,
  `date` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `mytable`
--

INSERT INTO `mytable` (`id`, `id_personnel`, `id_motif`, `date`) VALUES
(1, 6, 3, 'Mar 31, 2025'),
(2, 1, 2, 'Jun 15, 2025'),
(3, 7, 4, 'Jun 9, 2025'),
(4, 4, 1, 'May 8, 2025'),
(5, 4, 2, 'Jun 27, 2025'),
(6, 2, 2, 'Apr 22, 2025'),
(7, 9, 2, 'May 23, 2025'),
(8, 5, 2, 'May 3, 2025'),
(9, 5, 3, 'Apr 2, 2025'),
(10, 1, 4, 'Jun 28, 2025'),
(11, 7, 2, 'Jun 22, 2025'),
(12, 5, 3, 'Jun 8, 2025'),
(13, 5, 3, 'Apr 22, 2025'),
(14, 2, 3, 'Jun 22, 2025'),
(15, 6, 4, 'Jun 12, 2025'),
(16, 2, 2, 'May 22, 2025'),
(17, 1, 2, 'Apr 4, 2025'),
(18, 5, 2, 'May 9, 2025'),
(19, 5, 2, 'Jun 6, 2025'),
(20, 9, 3, 'Jul 6, 2025'),
(21, 5, 2, 'Apr 25, 2025'),
(22, 10, 1, 'Apr 19, 2025'),
(23, 7, 3, 'Jun 16, 2025'),
(24, 8, 2, 'Apr 20, 2025'),
(25, 9, 3, 'Apr 26, 2025'),
(26, 2, 4, 'Jun 26, 2025'),
(27, 2, 2, 'May 23, 2025'),
(28, 7, 2, 'Apr 10, 2025'),
(29, 8, 2, 'Jul 7, 2025'),
(30, 1, 4, 'Jun 23, 2025'),
(31, 2, 2, 'Mar 24, 2025'),
(32, 7, 2, 'Mar 13, 2025'),
(33, 10, 2, 'Apr 2, 2025'),
(34, 7, 2, 'May 9, 2025'),
(35, 3, 3, 'Mar 25, 2025'),
(36, 7, 1, 'Mar 15, 2025'),
(37, 5, 1, 'Mar 28, 2025'),
(38, 2, 4, 'May 11, 2025'),
(39, 7, 1, 'May 17, 2025'),
(40, 9, 4, 'Apr 7, 2025'),
(41, 6, 3, 'Mar 29, 2025'),
(42, 4, 1, 'Apr 27, 2025'),
(43, 7, 4, 'May 9, 2025'),
(44, 5, 3, 'Apr 19, 2025'),
(45, 2, 1, 'May 19, 2025'),
(46, 7, 2, 'Apr 20, 2025'),
(47, 6, 3, 'Apr 3, 2025'),
(48, 5, 4, 'May 5, 2025'),
(49, 4, 3, 'Jun 4, 2025'),
(50, 4, 1, 'May 9, 2025');

-- --------------------------------------------------------

--
-- Structure de la table `personnel`
--

DROP TABLE IF EXISTS `personnel`;
CREATE TABLE IF NOT EXISTS `personnel` (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `Nom` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `prenom` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tel` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_service` mediumint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `personnel`
--

INSERT INTO `personnel` (`id`, `Nom`, `prenom`, `tel`, `id_service`) VALUES
(1, 'Blanchard', 'Cally', '02 54 31 25 18', 2),
(2, 'Duke', 'Lacy', '08 33 34 08 05', 1),
(3, 'Bernard', 'Wylie', '05 47 35 06 68', 1),
(4, 'Lynn', 'Halla', '03 22 63 35 53', 2),
(5, 'Kaufman', 'Avram', '03 55 97 45 79', 3),
(6, 'Navarro', 'Lila', '04 69 26 62 86', 3),
(7, 'Mccray', 'Dylan', '05 85 93 45 17', 1),
(8, 'Houston', 'Yuri', '07 32 42 77 24', 2),
(9, 'Lambert', 'Alana', '07 49 17 28 25', 2),
(10, 'Ochoa', 'Sierra', '04 56 92 52 44', 1);

-- --------------------------------------------------------

--
-- Structure de la table `responsable`
--

DROP TABLE IF EXISTS `responsable`;
CREATE TABLE IF NOT EXISTS `responsable` (
  `login` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `pwd` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `responsable`
--

INSERT INTO `responsable` (`login`, `pwd`) VALUES
('admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918'),
('admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918'),
('admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918');

-- --------------------------------------------------------

--
-- Structure de la table `service`
--

DROP TABLE IF EXISTS `service`;
CREATE TABLE IF NOT EXISTS `service` (
  `idservice` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`idservice`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `service`
--

INSERT INTO `service` (`idservice`, `nom`) VALUES
(1, 'administratif'),
(2, 'médiation culturelle'),
(3, 'prêt');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
