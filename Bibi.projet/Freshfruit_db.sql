-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 15 fév. 2026 à 09:23
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `freshfruits_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

CREATE TABLE `categorie` (
  `ID_CATEGORIE` int(11) NOT NULL,
  `CATHEGORIE_NOM` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `ID_CLIENT` int(11) NOT NULL,
  `ID_USER_` int(11) DEFAULT NULL,
  `ADRESSE` text DEFAULT NULL,
  `VILLE` varchar(256) DEFAULT NULL,
  `PAYS` varchar(256) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `ID_COMMANDE` int(11) NOT NULL,
  `ID_CLIENT` int(11) DEFAULT NULL,
  `ID_PAIEMENT` int(11) DEFAULT NULL,
  `ID_LIVRAISON` int(11) DEFAULT NULL,
  `DATE_COMMANDE_` date DEFAULT NULL,
  `TOTAL_` bigint(20) DEFAULT NULL,
  `STATUT_COMMANDE` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `lignecommande`
--

CREATE TABLE `lignecommande` (
  `ID_LIGNE` int(11) NOT NULL,
  `ID_PRODUIT` int(11) DEFAULT NULL,
  `ID_COMMANDE` int(11) DEFAULT NULL,
  `QUANTITE` int(11) DEFAULT NULL,
  `PRIX_UNITAIRE` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `livraison`
--

CREATE TABLE `livraison` (
  `ID_LIVRAISON` int(11) NOT NULL,
  `ID_COMMANDE` int(11) DEFAULT NULL,
  `ADRESSE_LIVRAISON` text DEFAULT NULL,
  `DATE_LIVRAISON` date DEFAULT NULL,
  `STATUT_LIVRAISON` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `paiement`
--

CREATE TABLE `paiement` (
  `ID_PAIEMENT` int(11) NOT NULL,
  `ID_COMMANDE` int(11) DEFAULT NULL,
  `DATE_PAIEMENT` date DEFAULT NULL,
  `MONTANT_` bigint(20) DEFAULT NULL,
  `MODE_PAIEMENT` varchar(256) DEFAULT NULL,
  `STATUT_PAIEMENT` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `ID_PRODUIT` int(11) NOT NULL,
  `ID_CATEGORIE` int(11) DEFAULT NULL,
  `PRODUI_NOM` varchar(150) DEFAULT NULL,
  `DESCRIPTION_` text DEFAULT NULL,
  `PRIX` bigint(20) DEFAULT NULL,
  `STOCK_` int(11) DEFAULT NULL,
  `IMAGE_` varchar(1024) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`ID_PRODUIT`, `ID_CATEGORIE`, `PRODUI_NOM`, `DESCRIPTION_`, `PRIX`, `STOCK_`, `IMAGE_`) VALUES
(4, NULL, 'Banane', 'Bananes douces et fraîches', 800, 100, 'image/bananas.jpg'),
(5, NULL, 'Fraise', 'Fraises rouges juteuses', 1500, 50, 'image/fraise.jpg'),
(6, NULL, 'Orange', 'Oranges pleines de vitamines', 1000, 80, 'image/Orange.jpg'),
(7, NULL, 'Pastèque', 'Pastèque rafraîchissante', 3000, 30, 'image/pastèque.png'),
(8, NULL, 'Raisin', 'Raisins sucrés sans pépins', 2000, 60, 'image/raisin.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `ID_USER` int(11) NOT NULL,
  `EMAIL` varchar(100) NOT NULL,
  `PASSWORD` varchar(255) NOT NULL,
  `ROLE` enum('client','admin') DEFAULT 'client'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`ID_USER`, `EMAIL`, `PASSWORD`, `ROLE`) VALUES
(1, 'kafandobibiane4@gmail.com', '$2y$10$a7idC3p8jf.pLPwg3QCmIu5j3R3bQkaBNnqxxaUqbJb.GLSw1r6VS', 'client'),
(4, 'wallacedarius6496@gmail.com', '$2y$10$7OLnYgkrBw53asPxAaRIAut5l37vr0GbnKhoQoUyfmoqZgRwwV0.a', 'client');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`ID_CATEGORIE`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`ID_CLIENT`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`ID_COMMANDE`),
  ADD KEY `ID_CLIENT` (`ID_CLIENT`),
  ADD KEY `ID_PAIEMENT` (`ID_PAIEMENT`),
  ADD KEY `ID_LIVRAISON` (`ID_LIVRAISON`);

--
-- Index pour la table `lignecommande`
--
ALTER TABLE `lignecommande`
  ADD PRIMARY KEY (`ID_LIGNE`),
  ADD KEY `ID_PRODUIT` (`ID_PRODUIT`),
  ADD KEY `ID_COMMANDE` (`ID_COMMANDE`);

--
-- Index pour la table `livraison`
--
ALTER TABLE `livraison`
  ADD PRIMARY KEY (`ID_LIVRAISON`);

--
-- Index pour la table `paiement`
--
ALTER TABLE `paiement`
  ADD PRIMARY KEY (`ID_PAIEMENT`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`ID_PRODUIT`),
  ADD KEY `ID_CATEGORIE` (`ID_CATEGORIE`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID_USER`),
  ADD UNIQUE KEY `EMAIL` (`EMAIL`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `ID_CATEGORIE` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `client`
--
ALTER TABLE `client`
  MODIFY `ID_CLIENT` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `ID_COMMANDE` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `lignecommande`
--
ALTER TABLE `lignecommande`
  MODIFY `ID_LIGNE` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `livraison`
--
ALTER TABLE `livraison`
  MODIFY `ID_LIVRAISON` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `paiement`
--
ALTER TABLE `paiement`
  MODIFY `ID_PAIEMENT` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `produit`
--
ALTER TABLE `produit`
  MODIFY `ID_PRODUIT` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `ID_USER` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`ID_CLIENT`) REFERENCES `client` (`ID_CLIENT`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`ID_PAIEMENT`) REFERENCES `paiement` (`ID_PAIEMENT`),
  ADD CONSTRAINT `commande_ibfk_3` FOREIGN KEY (`ID_LIVRAISON`) REFERENCES `livraison` (`ID_LIVRAISON`);

--
-- Contraintes pour la table `lignecommande`
--
ALTER TABLE `lignecommande`
  ADD CONSTRAINT `lignecommande_ibfk_1` FOREIGN KEY (`ID_PRODUIT`) REFERENCES `produit` (`ID_PRODUIT`),
  ADD CONSTRAINT `lignecommande_ibfk_2` FOREIGN KEY (`ID_COMMANDE`) REFERENCES `commande` (`ID_COMMANDE`);

--
-- Contraintes pour la table `produit`
--
ALTER TABLE `produit`
  ADD CONSTRAINT `produit_ibfk_1` FOREIGN KEY (`ID_CATEGORIE`) REFERENCES `categorie` (`ID_CATEGORIE`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
