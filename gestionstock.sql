-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : jeu. 15 jan. 2026 à 21:32
-- Version du serveur : 12.1.2-MariaDB
-- Version de PHP : 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestionstock`
--

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

DROP TABLE IF EXISTS `facture`;
CREATE TABLE IF NOT EXISTS `facture` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date_facture` date NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

DROP TABLE IF EXISTS `produit`;
CREATE TABLE IF NOT EXISTS `produit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `stock` int(11) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `type_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `type_id` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id`, `nom`, `stock`, `prix`, `type_id`) VALUES
(1, 'Clavier USB', 50, '25.99', 2),
(2, 'Souris Optique', 80, '15.50', 2),
(3, 'Laptop Dell', 10, '899.99', 3),
(4, 'Switch Cisco', 5, '1200.00', 4),
(5, 'SSD 1To', 30, '99.99', 1),
(6, 'Routeur Pro', 12, '350.00', 4),
(7, 'Serveur HP', 3, '4500.00', 5),
(8, 'Chargeur USB-C', 60, '19.99', 1),
(10, 'Batterie externe', 25, '29.99', 1),
(11, 'Alimentation PC', 15, '59.99', 1),
(12, 'Webcam HD', 20, '49.99', 2),
(13, 'Casque audio', 30, '69.99', 2),
(14, 'Laptop HP', 8, '849.99', 3),
(15, 'Tablette Samsung', 12, '399.99', 3),
(16, 'Ultrabook Lenovo', 5, '1099.99', 3),
(17, 'Switch Netgear', 7, '450.00', 4),
(18, 'Switch TP-Link', 10, '299.99', 4),
(19, 'Serveur Dell PowerEdge', 2, '5100.00', 5),
(20, 'Serveur Lenovo', 4, '3900.00', 5),
(21, 'Serveur Supermicro', 1, '6100.00', 5);

-- --------------------------------------------------------

--
-- Structure de la table `typeproduit`
--

DROP TABLE IF EXISTS `typeproduit`;
CREATE TABLE IF NOT EXISTS `typeproduit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `typeproduit`
--

INSERT INTO `typeproduit` (`id`, `libelle`) VALUES
(1, 'alimentation'),
(2, 'périphérique'),
(3, 'matériel portable'),
(4, 'switch'),
(5, 'serveur');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `role` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `username`, `role`) VALUES
(1, 'admin', 'admin'),
(2, 'paul', 'gestionnaire'),
(3, 'lea', 'vendeur'),
(4, 'max', 'lecteur'),
(5, 'api', 'api');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `facture`
--
ALTER TABLE `facture`
  ADD CONSTRAINT `1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);

--
-- Contraintes pour la table `produit`
--
ALTER TABLE `produit`
  ADD CONSTRAINT `1` FOREIGN KEY (`type_id`) REFERENCES `typeproduit` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
