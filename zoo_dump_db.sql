-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : db
-- Généré le : mer. 10 déc. 2025 à 17:28
-- Version du serveur : 9.5.0
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `zoo`
--

-- --------------------------------------------------------

--
-- Structure de la table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add accidents', 7, 'add_accidents'),
(26, 'Can change accidents', 7, 'change_accidents'),
(27, 'Can delete accidents', 7, 'delete_accidents'),
(28, 'Can view accidents', 7, 'view_accidents'),
(29, 'Can add animal', 8, 'add_animal'),
(30, 'Can change animal', 8, 'change_animal'),
(31, 'Can delete animal', 8, 'delete_animal'),
(32, 'Can view animal', 8, 'view_animal'),
(33, 'Can add soigneur', 9, 'add_soigneur'),
(34, 'Can change soigneur', 9, 'change_soigneur'),
(35, 'Can delete soigneur', 9, 'delete_soigneur'),
(36, 'Can view soigneur', 9, 'view_soigneur'),
(37, 'Can add vaccin', 10, 'add_vaccin'),
(38, 'Can change vaccin', 10, 'change_vaccin'),
(39, 'Can delete vaccin', 10, 'delete_vaccin'),
(40, 'Can view vaccin', 10, 'view_vaccin'),
(41, 'Can add visite', 11, 'add_visite'),
(42, 'Can change visite', 11, 'change_visite'),
(43, 'Can delete visite', 11, 'delete_visite'),
(44, 'Can view visite', 11, 'view_visite');

-- --------------------------------------------------------

--
-- Structure de la table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$cW0zoxVaHw442t63dryYnx$amh+G/9y09IBF4J8nWYuM/iM4T58fL3u9AHn8+YzWnE=', '2025-12-09 15:55:54.469982', 1, 'admin', 'Noa', 'Pluquet', 'noapluquet2@gmail.com', 1, 1, '2025-12-07 21:59:28.000000'),
(2, 'pbkdf2_sha256$1000000$kUXHWmGGloxsG4K2XHZUEZ$gVmuO2dqvPXnjatIDksGTa1PPKJ97Z2Z9LnqDYwkX3U=', '2025-12-09 15:55:19.387290', 0, 'Eliott', 'Eliott', 'Viseur', '', 0, 1, '2025-12-07 22:13:37.000000'),
(3, 'pbkdf2_sha256$1000000$n2few13pU2tAdzZIQcQmBo$6KXy1He9Igi2xQjbJi+EusR0S2Q1NJ6tu0MaQK9k86g=', '2025-12-09 14:58:40.403773', 0, 'vicvanca', 'Victor', 'Vanca', 'vicvanca@gmail.com', 0, 1, '2025-12-08 19:11:30.000000');

-- --------------------------------------------------------

--
-- Structure de la table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL
) ;

--
-- Déchargement des données de la table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-12-07 22:13:38.154583', '2', 'Eliott', 1, '[{\"added\": {}}]', 4, 1),
(2, '2025-12-07 22:15:48.354513', '2', 'Eliott', 2, '[{\"changed\": {\"fields\": [\"First name\", \"Last name\"]}}]', 4, 1),
(3, '2025-12-07 22:16:05.103436', '1', 'admin', 2, '[{\"changed\": {\"fields\": [\"Username\", \"First name\", \"Last name\"]}}]', 4, 1),
(4, '2025-12-08 19:11:30.903805', '3', 'vicvanca', 1, '[{\"added\": {}}]', 4, 1),
(5, '2025-12-08 19:11:54.042134', '3', 'vicvanca', 2, '[{\"changed\": {\"fields\": [\"First name\", \"Last name\", \"Email address\"]}}]', 4, 1);

-- --------------------------------------------------------

--
-- Structure de la table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'zoo', 'accidents'),
(8, 'zoo', 'animal'),
(9, 'zoo', 'soigneur'),
(10, 'zoo', 'vaccin'),
(11, 'zoo', 'visite');

-- --------------------------------------------------------

--
-- Structure de la table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-12-07 21:52:22.021496'),
(2, 'auth', '0001_initial', '2025-12-07 21:52:32.503096'),
(3, 'admin', '0001_initial', '2025-12-07 21:52:35.944319'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-12-07 21:52:36.076383'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-12-07 21:52:36.258208'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-12-07 21:52:38.520574'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-12-07 21:52:39.707171'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-12-07 21:52:40.044430'),
(9, 'auth', '0004_alter_user_username_opts', '2025-12-07 21:52:40.158979'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-12-07 21:52:41.338138'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-12-07 21:52:41.485170'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-12-07 21:52:41.617139'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-12-07 21:52:42.962583'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-12-07 21:52:44.398188'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-12-07 21:52:44.767673'),
(16, 'auth', '0011_update_proxy_permissions', '2025-12-07 21:52:44.892524'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-12-07 21:52:46.345462'),
(18, 'sessions', '0001_initial', '2025-12-07 21:52:47.183342'),
(19, 'zoo', '0001_initial', '2025-12-07 21:52:53.059807'),
(20, 'zoo', '0002_alter_animal_table', '2025-12-08 18:56:22.379603'),
(21, 'zoo', '0003_rename_idvaccin_visite_vaccin_remove_vaccin_idvaccin', '2025-12-08 19:09:35.730386'),
(22, 'zoo', '0004_remove_soigneur_role_soigneur_age_and_more', '2025-12-08 20:24:33.213208'),
(23, 'zoo', '0005_remove_visite_vaccin_delete_vaccin', '2025-12-08 21:52:17.477648'),
(24, 'zoo', '0006_remove_visite_idvisite_visite_soigneur_visite_id', '2025-12-08 22:14:12.142875'),
(25, 'zoo', '0007_alter_visite_soigneur', '2025-12-08 22:19:53.135253');

-- --------------------------------------------------------

--
-- Structure de la table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('g65ixashwpxk21jaj7za61otwa6ynjwt', '.eJxVjMsOwiAQRf-FtSEgb5fu-w1kYBipGkhKuzL-uzbpQrf3nHNfLMK21riNssQZ2YVJdvrdEuRHaTvAO7Rb57m3dZkT3xV-0MGnjuV5Pdy_gwqjfmuLkEl5mUCRQSM0JuukkxYp4LnYJCwW75Qy6DE7ChkoeNCKnAYQgr0_AMM4mw:1vSwvj:npZMoHorvm4NOVXrxay9-oTXdDFt3TbTuUqp6CB9iHg', '2025-12-23 12:34:59.075540'),
('ib8ct164muwxovoss2mpecwq1wvyxzqg', '.eJxVjMsOwiAQRf-FtSEgb5fu-w1kYBipGkhKuzL-uzbpQrf3nHNfLMK21riNssQZ2YVJdvrdEuRHaTvAO7Rb57m3dZkT3xV-0MGnjuV5Pdy_gwqjfmuLkEl5mUCRQSM0JuukkxYp4LnYJCwW75Qy6DE7ChkoeNCKnAYQgr0_AMM4mw:1vSwnF:aXn-Ia96HEwTtzxc27FsRmon2vAJBFW6CwtI6bR7S_M', '2025-12-23 12:26:13.814371'),
('k2azv3lreixz96qb54c2upw8le5jvla4', '.eJxVjMsOwiAQRf-FtSEgb5fu-w1kYBipGkhKuzL-uzbpQrf3nHNfLMK21riNssQZ2YVJdvrdEuRHaTvAO7Rb57m3dZkT3xV-0MGnjuV5Pdy_gwqjfmuLkEl5mUCRQSM0JuukkxYp4LnYJCwW75Qy6DE7ChkoeNCKnAYQgr0_AMM4mw:1vSht2:NcO03bHRA4euEiX4vHXt361VO9AegwYT5mdLv7J9fzg', '2025-12-22 20:31:12.232050'),
('m2m3qdmhhf7prqdfqjgocxlrhqmxpajd', '.eJxVjMsOwiAQRf-FtSEgb5fu-w1kYBipGkhKuzL-uzbpQrf3nHNfLMK21riNssQZ2YVJdvrdEuRHaTvAO7Rb57m3dZkT3xV-0MGnjuV5Pdy_gwqjfmuLkEl5mUCRQSM0JuukkxYp4LnYJCwW75Qy6DE7ChkoeNCKnAYQgr0_AMM4mw:1vSNKC:v3S4lNXQ9fRIPJuKtmS1sp0PcICVXI-HbZNIEr7-LTQ', '2025-12-21 22:33:52.063330'),
('x932i87zcdt7e2cawjoej2utk5gymikh', '.eJxVjMsOwiAQRf-FtSEgb5fu-w1kYBipGkhKuzL-uzbpQrf3nHNfLMK21riNssQZ2YVJdvrdEuRHaTvAO7Rb57m3dZkT3xV-0MGnjuV5Pdy_gwqjfmuLkEl5mUCRQSM0JuukkxYp4LnYJCwW75Qy6DE7ChkoeNCKnAYQgr0_AMM4mw:1vSkM4:PabITAMsFibvbC_1h37oial09-vsr2b27sDVBJFRKYI', '2025-12-22 23:09:20.994911');

-- --------------------------------------------------------

--
-- Structure de la table `zoo_accidents`
--

CREATE TABLE `zoo_accidents` (
  `id` bigint NOT NULL,
  `DateAccident` date NOT NULL,
  `Commentaire` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `zoo_accidents`
--

INSERT INTO `zoo_accidents` (`id`, `DateAccident`, `Commentaire`) VALUES
(1, '2025-11-05', 'Eliott est tombé dans l\'enclos des Alligators');

-- --------------------------------------------------------

--
-- Structure de la table `zoo_animal`
--

CREATE TABLE `zoo_animal` (
  `id` bigint NOT NULL,
  `NomAnimal` varchar(200) NOT NULL,
  `Espece` varchar(200) NOT NULL,
  `DateNaissance` date NOT NULL,
  `DateArriveeZoo` date NOT NULL,
  `DateDepartZoo` date DEFAULT NULL,
  `Age` int NOT NULL,
  `RegimeAlimentaire` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `zoo_animal`
--

INSERT INTO `zoo_animal` (`id`, `NomAnimal`, `Espece`, `DateNaissance`, `DateArriveeZoo`, `DateDepartZoo`, `Age`, `RegimeAlimentaire`) VALUES
(0, 'Froggy', 'Grenouille ailée', '1789-04-05', '2024-02-09', NULL, 100000, 'Moustiques normaux'),
(1, 'Diddy', 'Ours Brun', '2013-05-05', '2014-06-02', '2056-07-02', 11, 'Fleurs, Miel pops '),
(2, 'Turbo', 'Escargot géant', '2010-03-15', '2015-07-21', NULL, 14, 'Géantes salades'),
(3, 'Edupython', 'Grand Python de Floride', '2018-11-02', '2019-03-13', NULL, 6, 'Humains'),
(4, 'Crocogoon', 'Crocodile du Texas', '2008-01-22', '2010-05-30', '2040-01-02', 16, 'Steaks, Champignons'),
(5, 'Tyrion', 'Crocodile du Québec', '2012-08-14', '2013-02-10', NULL, 12, 'Viande séchée, herbes rares'),
(6, 'Turbomouffle', 'Chat', '2021-04-01', '2022-01-11', NULL, 3, 'Lait, croquettes'),
(7, 'Bubble', 'Poisson', '2020-09-09', '2021-06-12', NULL, 4, 'Bulles sucrées, plancton'),
(8, 'Kikou', 'Panda', '2017-12-05', '2018-07-20', NULL, 7, 'Viande, fruits tropicaux'),
(9, 'Pou', 'Pou', '2014-02-12', '2016-03-19', '2050-04-01', 10, '150 Hamburgers/jour'),
(10, 'Roue', 'Panda Roux', '2019-06-18', '2020-01-03', NULL, 5, 'Bambou, pommes'),
(11, 'George', 'Hippocéros', '2009-11-25', '2011-04-15', NULL, 15, 'Nectar'),
(12, 'Ooh', 'Chouette Galactique', '2016-12-30', '2017-10-22', NULL, 8, 'Vers'),
(13, 'Phonk', 'Grenouille Ailée', '2023-05-10', '2024-02-01', NULL, 1, 'Moustiques, pollen sucré'),
(14, 'Princesse', 'Cerbère destructeur de mondes', '2011-04-17', '2014-08-28', NULL, 13, 'Autres chiens'),
(15, 'Turbonoisette', 'Écureuil', '2020-10-10', '2021-12-12', '2080-01-01', 4, 'Noisettes du cegep limoilou');

-- --------------------------------------------------------

--
-- Structure de la table `zoo_soigneur`
--

CREATE TABLE `zoo_soigneur` (
  `id` bigint NOT NULL,
  `Nom` varchar(200) NOT NULL,
  `Prenom` varchar(200) NOT NULL,
  `Age` int NOT NULL,
  `Specialisation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `zoo_soigneur`
--

INSERT INTO `zoo_soigneur` (`id`, `Nom`, `Prenom`, `Age`, `Specialisation`) VALUES
(0, 'Pupurlons', 'Mugrusse', 23, 'Gorilles et Oiseaux'),
(1, 'Villani', 'Cédric', 54, 'Grenouilles et Insectes'),
(2, 'Zole', 'Camille', 42, 'Pandas'),
(3, 'Afrit', 'Barack', 31, 'reptiliens');

-- --------------------------------------------------------

--
-- Structure de la table `zoo_visite`
--

CREATE TABLE `zoo_visite` (
  `DateDerniereVisite` date DEFAULT NULL,
  `DateDernierVaccin` date DEFAULT NULL,
  `Pathologie` varchar(32) DEFAULT NULL,
  `DescriptionVisite` varchar(255) DEFAULT NULL,
  `Animal_id` bigint NOT NULL,
  `Soigneur` varchar(32) NOT NULL,
  `id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `zoo_visite`
--

INSERT INTO `zoo_visite` (`DateDerniereVisite`, `DateDernierVaccin`, `Pathologie`, `DescriptionVisite`, `Animal_id`, `Soigneur`, `id`) VALUES
('2023-04-12', '2022-03-12', 'panne', 'controle technique', 14, 'Soigneur', 6);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Index pour la table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Index pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Index pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Index pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Index pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Index pour la table `zoo_accidents`
--
ALTER TABLE `zoo_accidents`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `zoo_animal`
--
ALTER TABLE `zoo_animal`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `zoo_soigneur`
--
ALTER TABLE `zoo_soigneur`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `zoo_visite`
--
ALTER TABLE `zoo_visite`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zoo_visite_Animal_id_ee9c815f_fk_zoo_animal_id` (`Animal_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT pour la table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `zoo_accidents`
--
ALTER TABLE `zoo_accidents`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `zoo_animal`
--
ALTER TABLE `zoo_animal`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT pour la table `zoo_soigneur`
--
ALTER TABLE `zoo_soigneur`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `zoo_visite`
--
ALTER TABLE `zoo_visite`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Contraintes pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Contraintes pour la table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Contraintes pour la table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Contraintes pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Contraintes pour la table `zoo_visite`
--
ALTER TABLE `zoo_visite`
  ADD CONSTRAINT `zoo_visite_Animal_id_ee9c815f_fk_zoo_animal_id` FOREIGN KEY (`Animal_id`) REFERENCES `zoo_animal` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
