-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : sam. 27 juil. 2024 à 12:34
-- Version du serveur : 10.11.8-MariaDB-cll-lve
-- Version de PHP : 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `u725224633_stormtools`
--

-- --------------------------------------------------------

--
-- Structure de la table `characters`
--

CREATE TABLE `characters` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `undername` varchar(255) NOT NULL,
  `tool_1` int(11) DEFAULT NULL,
  `tool_2` int(11) DEFAULT NULL,
  `tool_3` int(11) DEFAULT NULL,
  `tool_4` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `characters`
--

INSERT INTO `characters` (`id`, `name`, `undername`, `tool_1`, `tool_2`, `tool_3`, `tool_4`) VALUES
(1, 'Naruto Uzumaki', '(Sage of the Six Paths Mode)', 1, 8, 2, 12),
(2, 'Naruto Uzumaki', '(Kurama Link Mode)', 1, 8, 2, 12),
(3, 'Naruto Uzumaki', '(Tailed Beast Bomb)', 1, 8, 2, 12),
(4, 'Naruto Uzumaki', '(Sage Art: Massive Rasengan Mega Barrage)', 1, 8, 2, 12),
(5, 'Naruto Uzumaki', '(Sage Mode)', 1, 8, 2, 12),
(6, 'Naruto Uzumaki', '', 1, 8, 2, 12),
(7, 'Sakura Haruno', '', 1, 7, 5, 12),
(8, 'Sai', '', 1, 9, 3, 13),
(9, 'Kakashi Hatake', '(Double Sharingan)', 1, 9, 4, 11),
(10, 'Kakashi Hatake', '(The Great Ninja War)', 1, 9, 4, 11),
(11, 'Kakashi Hatake', '', 1, 9, 4, 11),
(12, 'Might Guy', '(The Great Ninja War)', 1, 10, 5, 13),
(13, 'Might Guy', '', 1, 10, 5, 13),
(14, 'Yamato', '', 1, 8, 3, 11),
(15, 'Shikamaru Nara', '', 1, 9, 3, 13),
(16, 'Choji Akimichi', '', 1, 8, 5, 12),
(17, 'Ino Yamanaka', '', 1, 10, 3, 6),
(18, 'Neji Hyuga', '', 1, 7, 3, 11),
(19, 'Rock Lee', '', 1, 8, 4, 12),
(20, 'Tenten', '', 1, 7, 2, 12),
(21, 'Kiba Inuzuka', '', 1, 8, 2, 11),
(22, 'Shino Aburame', '', 1, 8, 3, 12),
(23, 'Hinata Hyuga', '', 1, 10, 3, 12),
(24, 'Asuma Sarutobi', '', 1, 10, 2, 12),
(25, 'Konohamaru Sarutobi', '', 1, 9, 7, 13),
(26, 'Shisui Uchiha', '', 1, 10, 4, 11),
(27, 'Iruka Umino', '', 1, 9, 2, 8),
(28, 'Kushina Uzumaki', '', 1, 8, 5, 13),
(29, 'Jiraiya', '', 1, 8, 3, 11),
(30, 'The First Hokage: Hashirama Senju', '(Reanimation)', 1, 7, 2, 10),
(31, 'The First Hokage: Hashirama Senju', '', 1, 7, 2, 10),
(32, 'The Second Hokage: Tobirama Senju', '', 1, 7, 12, 8),
(33, 'The Third Hokage: Hiruzen Sarutobi', '', 1, 12, 4, 7),
(34, 'Minato Namikaze', '(Reanimation)', 1, 9, 4, 11),
(35, 'Minato Namikaze', '', 1, 9, 4, 11),
(36, 'Tsunade', '', 1, 8, 5, 11),
(37, 'Danzo Shimura', '', 1, 4, 3, 7),
(38, 'Kakashi Hatake', '(Childhood)', 1, 13, 2, 7),
(39, 'Obito Uchiha', '(Childhood)', 1, 13, 3, 7),
(40, 'Rin Nohara', '', 1, 7, 15, 12),
(41, 'Naruto Uzumaki', '(THE LAST)', 1, 8, 2, 12),
(42, 'Sasuke Uchiha', '(THE LAST)', 1, 10, 4, 7),
(43, 'Hanabi Hyuga', '', 1, 7, 3, 10),
(44, 'Hanabi Hyuga', '(Shippuden)', 1, 7, 3, 10),
(45, 'Mecha-Naruto', '', 1, 8, 2, 12),
(46, 'Sasuke Uchiha', '(Rinne Sharingan)', 1, 10, 4, 7),
(47, 'Sasuke Uchiha', '(Eternal Mangekyo Sharingan)', 1, 10, 4, 7),
(48, 'Sasuke Uchiha', '(The Five Kage Summit)', 1, 10, 4, 7),
(49, 'Sasuke Uchiha', '(The Taka)', 1, 10, 4, 7),
(50, 'Sasuke Uchiha', '', 1, 10, 4, 7),
(51, 'Orochimaru', '', 1, 7, 3, 6),
(52, 'Kabuto Yakushi', '(Sage Mode)', 1, 7, 4, 6),
(53, 'Kabuto Yakushi', '(Snake Cape)', 1, 7, 4, 6),
(54, 'Kabuto Yakushi', '', 1, 7, 3, 6),
(55, 'Suigetsu Hozuki', '', 1, 7, 2, 13),
(56, 'Jugo', '', 1, 8, 5, 12),
(57, 'Karin', '', 1, 9, 3, 11),
(58, 'Kimimaro', '', 1, 12, 4, 10),
(59, 'Jirobo', '', 1, 9, 4, 11),
(60, 'Kidomaru', '', 1, 7, 2, 10),
(61, 'Sakon/Ukon', '', 1, 7, 2, 10),
(62, 'Tayuya', '', 1, 16, 17, 18),
(63, 'Kazekage: Gaara', '(The Great Ninja War)', 1, 10, 3, 12),
(64, 'Kazekage: Gaara', '(The Five Kage Summit)', 1, 10, 3, 12),
(65, 'Kazekage: Gaara', '', 1, 10, 3, 12),
(66, 'Kankuro', '', 1, 8, 2, 6),
(67, 'Temari', '', 1, 7, 4, 11),
(68, 'Raikage: Ay', '', 1, 4, 2, 9),
(69, 'Killer Bee', '(Shark Skin)', 1, 10, 4, 12),
(70, 'Killer Bee', '', 1, 10, 4, 12),
(71, 'Darui', '', 1, 9, 4, 11),
(72, 'Tsuchikage: Ohnoki', '', 1, 8, 3, 9),
(73, 'Mizukage: Mei Terumi', '', 1, 13, 5, 10),
(74, 'Mifune', '', 1, 4, 5, 13),
(75, 'Yugito Ni\'i', '', 1, 10, 4, 13),
(76, 'Yagura', '', 1, 10, 3, 12),
(77, 'Roshi', '', 1, 8, 2, 12),
(78, 'Han', '', 1, 10, 5, 13),
(79, 'Utakata', '', 1, 7, 6, 11),
(80, 'Fuu', '', 1, 7, 4, 12),
(81, 'The Fourth Kazekage', '', 1, 9, 3, 12),
(82, 'The Third Raikage', '', 1, 4, 5, 12),
(83, 'The Second Tsuchikage', '', 1, 8, 2, 9),
(84, 'The Second Mizukage', '', 1, 10, 4, 11),
(85, 'Hanzo', '', 1, 11, 2, 6),
(86, 'Chiyo', '', 1, 9, 3, 11),
(87, 'Madara Uchiha', '(Six Paths)', 1, 7, 2, 12),
(88, 'Madara Uchiha', '(Reanimation Release)', 1, 7, 2, 10),
(89, 'Madara Uchiha', '', 1, 7, 2, 10),
(90, 'Kaguya Otsutsuki', '', 19, 20, 21, 22),
(91, 'Indra Otsutsuki', '', 1, 7, 2, 10),
(92, 'Ashura Otsutsuki', '', 1, 7, 2, 10),
(93, 'Obito Uchiha', '(The Ten Tails Jinchuriki)', 1, 10, 2, 12),
(94, 'Obito Uchiha', '', 1, 10, 2, 12),
(95, 'Tobi', '(The Great Ninja War)', 1, 8, 12, 13),
(96, 'Tobi', '', 1, 8, 3, 13),
(97, 'Masked Man', '', 1, 8, 12, 13),
(98, 'Obito Uchiha', '(Berserk)', 1, 7, 2, 12),
(99, 'Pain', '', 1, 7, 2, 11),
(100, 'Nagato', '', 1, 8, 3, 11),
(101, 'Konan', '', 1, 7, 3, 11),
(102, 'Itachi Uchiha', '', 1, 9, 3, 11),
(103, 'Kisame Hoshigaki', '', 1, 10, 5, 12),
(104, 'Kakuzu', '', 1, 7, 3, 11),
(105, 'Hidan', '', 1, 10, 2, 12),
(106, 'Deidara', '', 1, 10, 2, 13),
(107, 'Sasori', '', 1, 8, 3, 6),
(108, 'Naruto Uzumaki', '(Part 1)', 1, 8, 2, 9),
(109, 'Sasuke Uchiha', '(Part 1, Second Outfit)', 1, 7, 4, 10),
(110, 'Sasuke Uchiha', '(Part 1)', 1, 7, 4, 10),
(111, 'Sakura Haruno', '(Part 1)', 1, 12, 14, 11),
(112, 'Shikamaru Nara', '(Part 1)', 1, 8, 4, 9),
(113, 'Choji Akimichi', '(Part 1)', 1, 10, 1, 3),
(114, 'Ino Yamanaka', '(Part 1)', 1, 10, 14, 11),
(115, 'Neji Hyuga', '(Part 1)', 1, 8, 3, 9),
(116, 'Rock Lee', '(Part 1)', 1, 13, 2, 8),
(117, 'Tenten', '(Part 1)', 1, 7, 9, 10),
(118, 'Kiba Inuzuka', '(Part 1)', 1, 12, 4, 10),
(119, 'Shino Aburame', '(Part 1)', 1, 6, 7, 12),
(120, 'Hinata Hyuga', '(Part 1)', 1, 7, 14, 3),
(121, 'Gaara', '(Part 1)', 1, 12, 2, 7),
(122, 'Kankuro', '(Part 1)', 1, 6, 8, 7),
(123, 'Temari', '(Part 1)', 1, 9, 4, 8),
(124, 'Zabuza Momochi', '', 1, 10, 5, 7),
(125, 'Haku', '', 1, 10, 4, 13),
(126, 'Boruto Uzumaki', '(Karma)', 1, 7, 3, 10),
(127, 'Boruto Uzumaki', '(The Chunin Exam)', 1, 7, 3, 10),
(128, 'Boruto Uzumaki', '(Scientific Ninja Tool)', 1, 7, 3, 10),
(129, 'Boruto Uzumaki', '', 1, 7, 3, 10),
(130, 'Sarada Uchiha', '(Chidori: One Thousand Birds)', 1, 7, 2, 12),
(131, 'Sarada Uchiha', '', 1, 7, 2, 12),
(132, 'Mitsuki', '', 1, 8, 3, 6),
(133, 'Kawaki', '', 1, 8, 2, 12),
(134, 'Naruto Uzumaki', '(Baryon Mode)', 1, 8, 2, 12),
(135, 'Naruto Uzumaki', '(BORUTO)', 1, 8, 2, 12),
(136, 'Sasuke Uchiha', '(Supporting Kage)', 1, 10, 4, 7),
(137, 'Sasuke Uchiha', '(BORUTO)', 1, 10, 4, 7),
(138, 'Sakura Uchiha', '(BORUTO)', 1, 7, 5, 12),
(139, 'Hinata Uzumaki', '(BORUTO)', 1, 10, 3, 12),
(140, 'Shikamaru Nara', '(BORUTO)', 1, 9, 3, 13),
(141, 'Choji Akimichi', '(BORUTO)', 1, 8, 5, 12),
(142, 'Ino Yamanaka', '(BORUTO)', 1, 10, 3, 6),
(143, 'Sai Yamanaka', '(BORUTO)', 1, 9, 3, 13),
(144, 'Rock Lee', '(BORUTO)', 1, 8, 4, 12),
(145, 'Tenten', '(BORUTO)', 1, 7, 2, 12),
(146, 'Kiba Inuzuka', '(BORUTO)', 1, 8, 2, 11),
(147, 'Shino Aburame', '(BORUTO)', 1, 8, 3, 12),
(148, 'Kazekage: Gaara', '(BORUTO)', 1, 10, 3, 12),
(149, 'Kankuro', '(BORUTO)', 1, 8, 2, 6),
(150, 'Temari Nara', '(BORUTO)', 1, 7, 4, 11),
(151, 'Darui', '(Raikage: Ay)', 1, 9, 4, 11),
(152, 'Momoshiki Otsutsuki', '', 1, 7, 4, 12),
(153, 'Kinshiki Otsutsuki', '', 1, 8, 2, 13),
(154, 'Jigen', '', 1, 7, 4, 12),
(155, 'Koji Kashin', '', 1, 8, 3, 11),
(156, 'Delta', '', 1, 9, 4, 11),
(157, 'Boro', '', 1, 12, 7, 11),
(158, 'Hagoromo Otsutsuki', '', 1, 7, 2, 10),
(159, 'Isshiki Otsutsuki', '', 1, 7, 4, 12),
(160, 'Kurenai Yuhi', '', 1, 9, 7, 13),
(161, 'Kawaki', '(Karma Progression)', 1, 8, 2, 12);
(162, 'Nanashi', '', 1, 8, 2, 12);

-- --------------------------------------------------------

--
-- Structure de la table `tools`
--

CREATE TABLE `tools` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `effect` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tools`
--

INSERT INTO `tools` (`id`, `name`, `effect`) VALUES
(1, 'Guard Break', 'Breaks the opponent\'s guard and stuns them for a few seconds.'),
(2, 'Food Pill', 'Using this increases attack power for a short time. When you have high gauge and want to finish things quickly or your opponent has low Substitution Gauge, using this will make your combos really tack on the damage.'),
(3, 'Tortoiseshell Pill', 'Using this increases defense power for a short time. It works great as insurance if your Substitution Gauge is empty, or perhaps when both you and your opponent have high gauge during a close match.'),
(4, 'Shot Run Pill', 'Using this increases movement speed for a short time. Since mobility increases while in use, it can be beneficial for both offensive and defensive purposes such as advancing, retreating, scouting, or even evading.'),
(5, 'Power Mochi', 'Use this ninja tool to increase the damage you deal to an opponent\'s Guard, making it easier to trigger a Guard Break for a short time. This is especially effective against opponents that Guard often or when their Substitution Gauge is low. You can also force them to use their Substitution Jutsu with this as well.'),
(6, 'Poison Tag', 'Throw this tag at an opponent. If it hits them, they will suffer damage caused by poison for a short duration. Once the poison takes effect, their Health will decrease gradually. As opposed to damage dealt by combos, poison will always inflict a fixed amount of damage.'),
(7, 'Paper Bomb', 'Throw this tag at an opponent. If it hits, it will explode, sending your opponent flying. Like most ninja tools, this paper bomb flies fast, making it easier to hit with. Try using it for a sudden counterattack or to put some distance between you and your opponent.'),
(8, 'Bomb Ball', 'This small sphere can be thrown forward. If it hits, it will explode, sending your opponent flying. While the explosion will deal less damage than that of a paper bomb, it will render your opponent more vulnerable to a follow-up attack.'),
(9, 'Kunai Rain', 'Set up a small parachute in midair. After a set duration, it will explode and launch kunai at your opponent. Because it activates independently, it can be used in various\r\nsituations. Try using it as a defensive measure when your Substitution Gauge is low or as an extra attack to finish off\r\nyour opponent.'),
(10, 'Burst Kunai', 'Place this bag on the ground and kunai will shoot out towards your opponent after a short duration. Because it will activate independently, it can be used in many\r\nsituations. Try using it as a defensive measure when your Substitution Gauge is low or as an extra attack to finish off your opponent.'),
(11, 'Exhaustion Tag', 'Throw this tag at an opponent. If it hits them, their attack power will decrease for a short duration. Striking your opponent with it while they have high gauge or while your own Substitution Gauge is low can be an effective way to prevent yourself from taking too much damage. It can also be used as filler during a combo.'),
(12, 'Defense Breaking Tag', 'Throw this tag at an opponent. If it hits them, their defense will decrease for a short duration. Use this to\r\nopen up opportunities to deal even greater damage if their Substitution Gauge is low. It can also be used as filler during a combo.'),
(13, 'Sluggish Tag', 'Throw this tag at an opponent. If it hits them, their movement speed will decrease for a short time. Since this inhibits their mobility, it\'s easier to set up attack\r\nopportunities. It can also be used to connect with other combos.'),
(14, 'Chakra Recovery Potion', 'Use this to recover chakra. A set amount of chakra will quickly be restored, so it\'s especially effective when you\'re preparing for a clash or just need that little bit more for the big finish.'),
(15, 'Deluxe Chakra Recovery Potion', 'Use this to recover chakra. Compared to the regular Chakra Recovery Potion, this recovers much more.\r\nCombine it with use of strong ninjutsu with high chakra consumption in the right moment to turn the tide of battle.'),
(16, 'Doki 1', 'Tayuya will summon one of her three Doki.'),
(17, 'Doki 2', 'Tayuya will summon one of her three Doki.'),
(18, 'Doki 3', 'Tayuya will summon one of her three Doki.'),
(19, 'Previous Field', 'Kaguya with this will restore the original field.'),
(20, 'Lava Field', 'Kaguya with this will turn the field into lava.'),
(21, 'Desert Field', 'Kaguya with this will turn the field into desert.'),
(22, 'Ice Field', 'Kaguya with this will turn the field into ice.');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `characters`
--
ALTER TABLE `characters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tool_1` (`tool_1`),
  ADD KEY `tool_2` (`tool_2`),
  ADD KEY `tool_3` (`tool_3`),
  ADD KEY `tool_4` (`tool_4`);

--
-- Index pour la table `tools`
--
ALTER TABLE `tools`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `characters`
--
ALTER TABLE `characters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT pour la table `tools`
--
ALTER TABLE `tools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `characters`
--
ALTER TABLE `characters`
  ADD CONSTRAINT `characters_ibfk_1` FOREIGN KEY (`tool_1`) REFERENCES `tools` (`id`),
  ADD CONSTRAINT `characters_ibfk_2` FOREIGN KEY (`tool_2`) REFERENCES `tools` (`id`),
  ADD CONSTRAINT `characters_ibfk_3` FOREIGN KEY (`tool_3`) REFERENCES `tools` (`id`),
  ADD CONSTRAINT `characters_ibfk_4` FOREIGN KEY (`tool_4`) REFERENCES `tools` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
