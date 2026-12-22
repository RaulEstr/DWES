-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: db
-- Tiempo de generación: 22-12-2026 a las 10:39:45
-- Versión del servidor: 8.0.46
-- Versión de PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bdrepartos2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bultos`
--

CREATE TABLE `bultos` (
  `id` int NOT NULL,
  `peso` float NOT NULL,
  `fragil` tinyint(1) NOT NULL,
  `urgente` tinyint(1) NOT NULL,
  `envio` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `bultos`
--

INSERT INTO `bultos` (`id`, `peso`, `fragil`, `urgente`, `envio`) VALUES
(1, 2.5, 0, 0, 1),
(2, 4, 1, 1, 1),
(3, 1.2, 0, 0, 2),
(4, 12.5, 1, 1, 3),
(5, 6, 0, 1, 3),
(6, 3.5, 1, 0, 3),
(7, 5, 0, 0, 4),
(8, 2, 0, 0, 4),
(9, 3.2, 1, 0, 5),
(10, 7.5, 0, 1, 6),
(11, 1.8, 1, 1, 6),
(12, 15, 0, 0, 7),
(13, 8.4, 1, 0, 7),
(14, 0.9, 0, 1, 8),
(15, 2.3, 0, 1, 8),
(16, 4.7, 1, 0, 9),
(17, 9.1, 0, 0, 9),
(18, 1.5, 1, 1, 9),
(19, 3, 0, 0, 10),
(20, 6.2, 1, 0, 10),
(21, 10, 0, 1, 11),
(22, 2.8, 0, 0, 11),
(23, 18.5, 1, 1, 12),
(24, 5.4, 1, 1, 12),
(25, 10.8, 0, 0, 13),
(26, 2.5, 0, 0, 14),
(27, 19.3, 1, 0, 15),
(28, 21.5, 0, 0, 15),
(29, 7.6, 0, 0, 16),
(30, 8.9, 1, 0, 16),
(31, 14.2, 0, 0, 16),
(32, 17.9, 1, 0, 17),
(33, 13, 0, 0, 17),
(34, 1.5, 0, 0, 18),
(35, 24.1, 0, 0, 18),
(36, 16.3, 0, 0, 18),
(37, 4.6, 0, 0, 18),
(38, 8.5, 0, 0, 19),
(39, 12.6, 1, 1, 19),
(40, 17.2, 0, 0, 20),
(41, 3.5, 0, 1, 21),
(42, 4.9, 0, 1, 22),
(43, 24.3, 0, 1, 23),
(44, 18.1, 1, 0, 23),
(45, 9.7, 0, 0, 24),
(46, 6.5, 0, 0, 24),
(47, 11.4, 1, 1, 25),
(48, 24.3, 0, 0, 25),
(49, 15, 0, 1, 25),
(50, 8.3, 0, 1, 26),
(51, 0.5, 0, 1, 26),
(52, 23.5, 1, 0, 27),
(53, 13.5, 0, 0, 27),
(54, 3.4, 0, 1, 28),
(55, 17.9, 1, 1, 28),
(56, 20.1, 0, 1, 28),
(57, 11.4, 0, 0, 29),
(58, 1.1, 0, 0, 30),
(59, 11.5, 1, 0, 30),
(60, 18.2, 0, 1, 30),
(61, 9.5, 0, 1, 30),
(62, 21.7, 0, 1, 31),
(63, 20.1, 1, 1, 31),
(64, 14, 1, 0, 31),
(65, 24.7, 0, 0, 32),
(66, 12.7, 1, 1, 33),
(67, 9.8, 1, 1, 34),
(68, 17.9, 0, 0, 34),
(69, 5.8, 1, 0, 34),
(70, 1, 0, 1, 35),
(71, 7.3, 1, 1, 36),
(72, 8.8, 1, 1, 36),
(73, 24.2, 0, 1, 37),
(74, 15.2, 1, 1, 37),
(75, 1.9, 1, 0, 38),
(76, 4.2, 1, 0, 39),
(77, 22.7, 0, 0, 40),
(78, 18.3, 1, 1, 40),
(79, 22.9, 0, 0, 40),
(80, 20.5, 0, 0, 41),
(81, 16.5, 0, 1, 41),
(82, 5.7, 0, 0, 41),
(83, 6.8, 0, 0, 41),
(84, 5.8, 0, 0, 42),
(85, 23.3, 0, 1, 43),
(86, 10.5, 0, 1, 43),
(87, 1.2, 0, 1, 44),
(88, 6.3, 0, 1, 44),
(89, 10.2, 0, 0, 45),
(90, 22.3, 0, 0, 46),
(91, 5.1, 1, 1, 46),
(92, 17, 0, 0, 47),
(93, 2.8, 1, 0, 47),
(94, 7.9, 0, 1, 48),
(95, 18.2, 0, 1, 49),
(96, 17.7, 1, 0, 49),
(97, 2.1, 0, 1, 49),
(98, 20.8, 0, 0, 50),
(99, 17, 0, 1, 51),
(100, 16.5, 1, 0, 52),
(101, 10.7, 1, 1, 52),
(102, 23.1, 1, 0, 52),
(103, 2.3, 1, 0, 53),
(104, 6.3, 0, 0, 53),
(105, 21.8, 0, 0, 54),
(106, 8.3, 0, 0, 54),
(107, 17.5, 1, 0, 54),
(108, 2.8, 0, 1, 55),
(109, 20.2, 1, 1, 56),
(110, 1.7, 0, 0, 57),
(111, 1, 0, 1, 57),
(112, 15.1, 0, 0, 57),
(113, 1.3, 1, 0, 58),
(114, 25, 0, 0, 58),
(115, 16.3, 0, 0, 58),
(116, 23.3, 1, 0, 59),
(117, 22.5, 1, 1, 59),
(118, 16.4, 0, 1, 60),
(119, 23.1, 0, 1, 60),
(120, 11.7, 0, 0, 60),
(121, 16.5, 0, 0, 61),
(122, 7.7, 1, 1, 62),
(123, 15.9, 0, 1, 62),
(124, 13.3, 0, 1, 63),
(125, 2, 1, 1, 64),
(126, 15.4, 0, 0, 64),
(127, 5, 1, 0, 64),
(128, 5.7, 0, 1, 64),
(129, 15.1, 0, 0, 65),
(130, 8.3, 0, 0, 65),
(131, 22.2, 0, 0, 66),
(132, 17.2, 1, 0, 67),
(133, 9.9, 1, 0, 67),
(134, 23.3, 0, 0, 67),
(135, 2.5, 1, 0, 68),
(136, 17.3, 1, 1, 69),
(137, 17, 0, 1, 70),
(138, 8, 0, 1, 70),
(139, 2.7, 0, 1, 70),
(140, 19.6, 0, 1, 70),
(141, 24.5, 1, 0, 71),
(142, 0.7, 0, 0, 72),
(143, 3, 0, 0, 72),
(144, 8.8, 0, 1, 72),
(149, 4.4, 0, 1, 74),
(150, 24.6, 0, 0, 75),
(151, 1.3, 1, 1, 75),
(152, 0.4, 0, 1, 76),
(153, 8.8, 1, 1, 76),
(154, 11.2, 0, 0, 76),
(155, 3.2, 0, 0, 77),
(156, 24, 1, 1, 77),
(157, 19.2, 0, 0, 78),
(158, 1.2, 0, 0, 79),
(159, 3.7, 1, 1, 79),
(160, 16.4, 0, 0, 79),
(161, 5.7, 0, 0, 80),
(162, 30, 1, 1, 81),
(163, 0.4, 1, 1, 81),
(164, 1.1, 0, 0, 82),
(165, 6, 1, 0, 82),
(166, 27.4, 0, 0, 82),
(167, 8.1, 0, 0, 83),
(168, 11.7, 1, 1, 83),
(169, 0.9, 0, 1, 83),
(170, 8.5, 0, 1, 83),
(171, 24.9, 0, 0, 84),
(172, 0.4, 1, 0, 85),
(173, 4.6, 0, 0, 85),
(174, 27.2, 0, 0, 85),
(175, 9.8, 0, 1, 86),
(176, 28.9, 0, 1, 87),
(177, 2, 0, 0, 87),
(178, 1.6, 0, 1, 88),
(179, 2.6, 1, 0, 88),
(180, 19.2, 0, 0, 88),
(181, 6.4, 0, 1, 89),
(182, 28.3, 1, 1, 89),
(183, 11.8, 0, 0, 90),
(184, 2, 0, 0, 91),
(185, 7.1, 1, 0, 91),
(186, 21.5, 0, 1, 91),
(187, 8.7, 1, 1, 92),
(188, 24, 1, 1, 93),
(189, 0.6, 0, 1, 93),
(190, 9.5, 1, 0, 93),
(191, 20.6, 1, 0, 93),
(192, 1.6, 0, 0, 94),
(193, 9.2, 0, 0, 94),
(194, 25.8, 0, 1, 94),
(195, 9.8, 0, 1, 95),
(196, 17.5, 0, 0, 95),
(197, 17.6, 0, 0, 96),
(198, 0.2, 1, 1, 97),
(199, 4.4, 1, 1, 97),
(200, 18.4, 0, 0, 97),
(201, 6.1, 0, 0, 98),
(202, 17, 0, 0, 99),
(203, 0.8, 0, 0, 99),
(204, 0.9, 0, 0, 100),
(205, 6, 0, 0, 100),
(206, 11.2, 0, 0, 100),
(207, 9.9, 1, 0, 101),
(208, 19, 0, 0, 101),
(209, 11.1, 1, 0, 102),
(210, 0.3, 0, 0, 103),
(211, 7.9, 0, 1, 103),
(212, 20.8, 1, 0, 103),
(213, 1.6, 0, 1, 103),
(214, 7.1, 1, 0, 104),
(215, 19.6, 0, 0, 105),
(216, 0.9, 1, 0, 105),
(217, 1.3, 1, 1, 106),
(218, 4.7, 0, 0, 106),
(219, 19.3, 1, 1, 106),
(220, 9.4, 0, 1, 107),
(221, 29.9, 0, 1, 107),
(222, 15.3, 0, 1, 108),
(223, 0.5, 1, 1, 109),
(224, 7.2, 1, 1, 109),
(225, 24.6, 0, 0, 109),
(226, 5.6, 0, 1, 110),
(227, 29.9, 0, 1, 111),
(228, 1.8, 0, 0, 111),
(229, 1.9, 1, 0, 112),
(230, 9.7, 0, 0, 112),
(231, 26.7, 0, 1, 112),
(232, 7.5, 0, 0, 113),
(233, 14.6, 1, 0, 113),
(234, 1.3, 1, 1, 113),
(235, 9.8, 1, 1, 113),
(236, 13.4, 0, 0, 114),
(237, 1.4, 1, 0, 115),
(238, 6.5, 0, 0, 115),
(239, 20.2, 1, 1, 115),
(240, 7.6, 0, 1, 116),
(241, 22.4, 0, 1, 117),
(242, 1.4, 1, 1, 117),
(243, 1.7, 0, 0, 118),
(244, 4.9, 1, 1, 118),
(245, 20.4, 1, 0, 118),
(246, 8.6, 0, 0, 119),
(247, 11.7, 0, 0, 119),
(248, 14.8, 0, 0, 120),
(249, 1.6, 1, 1, 121),
(250, 3.4, 0, 0, 121),
(251, 28.6, 0, 0, 121),
(252, 4, 0, 0, 122),
(253, 27.2, 1, 0, 123),
(254, 0.7, 1, 0, 123),
(255, 8.1, 0, 0, 123),
(256, 16, 0, 0, 123),
(257, 0.5, 0, 1, 124),
(258, 5, 1, 1, 124),
(259, 23.7, 0, 1, 124),
(260, 9.6, 0, 0, 125),
(261, 20.7, 0, 1, 125),
(262, 24.3, 1, 0, 126),
(263, 0.4, 1, 1, 127),
(264, 3.9, 0, 1, 127),
(265, 18.7, 1, 1, 127),
(266, 9.1, 1, 0, 128),
(267, 12.8, 0, 0, 129),
(268, 0.2, 0, 1, 129),
(269, 1.5, 1, 1, 130),
(270, 3.4, 0, 1, 130),
(271, 23.9, 0, 0, 130),
(272, 6.4, 0, 1, 131),
(273, 23.6, 0, 1, 131),
(274, 21.5, 0, 0, 132),
(275, 1.1, 0, 1, 133),
(276, 6.2, 0, 0, 133),
(277, 13.4, 1, 1, 133),
(278, 0.2, 0, 0, 133),
(279, 6.1, 0, 0, 134),
(280, 14.3, 0, 0, 135),
(281, 0.2, 0, 1, 135),
(282, 0.3, 1, 0, 136),
(283, 5.4, 0, 1, 136),
(284, 27.3, 0, 0, 136),
(285, 4.3, 1, 1, 137),
(286, 14.2, 1, 0, 137),
(287, 20.8, 0, 0, 138),
(288, 1.1, 1, 1, 139),
(289, 6, 0, 1, 139),
(290, 23.6, 1, 0, 139),
(291, 8.8, 0, 0, 140),
(292, 23.5, 1, 0, 141),
(293, 1.1, 0, 0, 141),
(294, 1.8, 0, 0, 142),
(295, 4.8, 0, 1, 142),
(296, 26.2, 1, 1, 142),
(297, 4.8, 0, 1, 143),
(298, 22.1, 0, 0, 143),
(299, 0.6, 0, 1, 143),
(300, 2.2, 0, 0, 143),
(301, 23.8, 0, 0, 144),
(302, 1.5, 1, 0, 145),
(303, 8.7, 1, 0, 145),
(304, 14.7, 0, 0, 145),
(305, 9, 1, 0, 146),
(306, 20.6, 0, 0, 147),
(307, 0.3, 0, 1, 147),
(308, 1.4, 0, 1, 148),
(309, 3.5, 1, 0, 148),
(310, 11.4, 0, 0, 148),
(311, 5, 1, 0, 149),
(312, 19.8, 1, 0, 149),
(313, 14.7, 0, 0, 150),
(314, 0.7, 1, 0, 151),
(315, 3.5, 1, 1, 151),
(316, 19.8, 0, 0, 151),
(317, 7.7, 1, 0, 152),
(318, 11, 0, 0, 153),
(319, 1.8, 1, 0, 153),
(320, 7.4, 0, 0, 153),
(321, 29.8, 1, 1, 153),
(322, 1.4, 1, 0, 154),
(323, 9.6, 0, 0, 154),
(324, 15.8, 0, 1, 154),
(325, 9.7, 0, 0, 155),
(326, 20.8, 0, 1, 155),
(327, 16, 0, 0, 156),
(328, 0.8, 0, 0, 157),
(329, 8.3, 0, 1, 157),
(330, 17.8, 0, 0, 157),
(331, 5.7, 0, 1, 158),
(332, 18, 0, 0, 159),
(333, 1.8, 0, 1, 159),
(334, 0.4, 0, 0, 160),
(335, 8.3, 1, 1, 160),
(336, 21.1, 1, 0, 160),
(337, 2.8, 0, 0, 161),
(338, 23, 0, 0, 161),
(339, 15.2, 0, 0, 162),
(340, 1.1, 0, 0, 163),
(341, 2.4, 0, 0, 163),
(342, 20.8, 0, 0, 163),
(343, 1.7, 0, 1, 163),
(344, 10, 1, 0, 164),
(345, 20.3, 0, 1, 165),
(346, 1.9, 0, 0, 165),
(347, 0.9, 0, 0, 166),
(348, 5.1, 0, 0, 166),
(349, 22.8, 1, 0, 166),
(350, 6.8, 0, 1, 167),
(351, 19.3, 1, 0, 167),
(352, 25.2, 1, 1, 168),
(353, 2, 0, 0, 169),
(354, 7.1, 0, 0, 169),
(355, 28.8, 0, 0, 169),
(356, 3.5, 0, 0, 170),
(357, 15.8, 0, 0, 171),
(358, 0.5, 0, 0, 171),
(359, 0.7, 0, 0, 172),
(360, 5.9, 0, 0, 172),
(361, 13.4, 0, 1, 172),
(362, 6, 0, 0, 173),
(363, 7, 0, 1, 173),
(364, 10, 1, 0, 91),
(365, 1, 0, 0, 5),
(366, 2, 1, 0, 5),
(367, 5, 0, 0, 5),
(368, 5, 0, 0, 1),
(369, 6, 1, 0, 13),
(370, 7, 0, 1, 13);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int NOT NULL,
  `usuario` int NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `nombre` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `usuario`, `direccion`, `nombre`) VALUES
(1, 1, 'Calle Mayor 15, 2ºA, Madrid', 'Ana García López'),
(2, 2, 'Avenida de la Constitución 42, Sevilla', 'Carlos Martínez Ruiz'),
(3, 3, 'Calle Gran Vía 88, 5ºB, Bilbao', 'Lucía Fernández Soto'),
(4, 7, 'Calle Alcalá 121, 1ºA, Barcelona', 'Elena Morales Castro'),
(5, 8, 'Calle Fuencarral 176, 4ºC, Málaga', 'Pablo Romero Herrera'),
(6, 9, 'Calle Colón 65, 3ºD, Zaragoza', 'Sara Alonso Jiménez'),
(7, 10, 'Calle Atocha 195, 4ºA, Oviedo', 'Diego Gutiérrez Molina'),
(8, 11, 'Calle Sierpes 122, ático, Murcia', 'Paula Vargas Ortega'),
(9, 12, 'Avenida Eduardo Dato 10, 1ºB, Vigo', 'Miguel Domínguez Ramos'),
(10, 13, 'Calle Colón 47, 2ºA, Madrid', 'Laura Gil Serrano'),
(11, 14, 'Calle Atocha 112, 6ºD, Sevilla', 'Adrián Blanco Suárez'),
(12, 15, 'Calle Alcalá 164, 4ºA, Bilbao', 'Marta Castro Delgado'),
(13, 16, 'Calle Serrano 128, 6ºD, Valencia', 'Hugo Ortiz Méndez'),
(14, 17, 'Avenida Diagonal 200, 3ºB, Barcelona', 'Claudia Rubio Cruz'),
(15, 18, 'Avenida del Puerto 148, 2ºC, Málaga', 'Daniel Marín Prieto'),
(16, 19, 'Calle Ercilla 138, 5ºB, Zaragoza', 'Alba Sanz Iglesias'),
(17, 20, 'Calle Fuencarral 190, 4ºC, Oviedo', 'Jorge Núñez Peña'),
(18, 21, 'Calle Colón 55, 2ºA, Murcia', 'Nerea Medina Flores');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envios`
--

CREATE TABLE `envios` (
  `id` int NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `telefono` varchar(9) NOT NULL,
  `estado` int NOT NULL,
  `fecha_entrega` date NOT NULL,
  `instrucciones` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `transportista` int DEFAULT NULL,
  `cliente` int DEFAULT NULL,
  `comision` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `envios`
--

INSERT INTO `envios` (`id`, `codigo`, `direccion`, `email`, `telefono`, `estado`, `fecha_entrega`, `instrucciones`, `transportista`, `cliente`, `comision`) VALUES
(1, 'SPKFUWE8P0KE5E5AM0C0', 'Calle Alcalá 120, 4ºD, Madrid', 'dest1@ejemplo.com', '612345601', 1, '2026-12-22', 'Entregar en portería si no hay nadie', NULL, 1, 12),
(2, 'SBDVCER6ZYIA6Q0UDZS4', 'Calle Sierpes 34, 1ºB, Sevilla', 'dest2@ejemplo.com', '612345602', 1, '2026-12-24', NULL, NULL, 2, 4),
(3, 'WM7F33HFGR9H3L7ANDU8', 'Calle Ercilla 19, 6ºA, Bilbao', 'dest3@ejemplo.com', '612345603', 1, '2026-12-21', 'Llamar 15 minutos antes de llegar', NULL, 3, 20),
(4, 'VD1PJQ8U1OA8FO7RGGLO', 'Paseo de la Castellana 200, Madrid', 'dest4@ejemplo.com', '612345604', 1, '2026-12-28', 'Horario de mañana preferiblemente', NULL, 1, 8),
(5, 'EX3N2B006SYP4CMR5EG9', 'Calle Serrano 55, 3ºC, Madrid', 'dest5@ejemplo.com', '612345605', 1, '2026-12-20', 'Timbre estropeado, llamar por teléfono', 1, 1, 10),
(6, '9Q8JTREW47YWT640OXEF', 'Avenida Eduardo Dato 69, Sevilla', 'dest6@ejemplo.com', '612345606', 2, '2026-12-23', NULL, 2, 2, 14),
(7, 'DF4FB0ZT36MDOEDEHZBT', 'Alameda Urquijo 72, bajo, Bilbao', 'dest7@ejemplo.com', '612345607', 2, '2026-12-22', 'Dejar en el local comercial de la planta baja', 3, 3, 18),
(8, 'OQJ0DYG3RD7JGGOIWZ0L', 'Calle Betis 12, 2ºA, Sevilla', 'dest8@ejemplo.com', '612345608', 3, '2026-12-18', 'Segundo portal a la izquierda', 1, 2, 7.5),
(9, 'INGS7GKXSPBUIBV3HE39', 'Calle Licenciado Poza 41, 3ºB, Bilbao', 'dest9@ejemplo.com', '612345609', 3, '2026-12-19', NULL, 2, 3, 16),
(10, 'WWQMEDX0OFAPOACX3W9J', 'Calle Fuencarral 84, 3ºC, Madrid', 'dest10@ejemplo.com', '612345610', 4, '2026-12-10', 'Recoge el vecino del 3ºC', 1, 1, 9),
(11, '6NEH9U2EAT0EM4LQPZ45', 'Calle San Jacinto 50, 1ºA, Sevilla', 'dest11@ejemplo.com', '612345611', 4, '2026-12-14', NULL, 2, 2, 15),
(12, '62JCCCA11GEJ4AV4URQ6', 'Plaza Moyúa 8, 5ºD, Bilbao', 'dest12@ejemplo.com', '612345612', 4, '2026-12-16', 'Material delicado, manipular con cuidado', 3, 3, 25),
(13, 'ANEIXWQKU7B40LNIGKCX', 'Calle Bravo Murillo 3, 4ºC, Valencia', 'dest13@ejemplo.com', '612345613', 1, '2026-12-20', 'Entregar en recepción a nombre del destinatario', NULL, 1, 2),
(14, 'KPLZEHCYOI2V1MV289CF', 'Calle Sierpes 158, 4ºA, Barcelona', 'dest14@ejemplo.com', '612345614', 1, '2026-12-27', 'No dejar en el buzón ni en la puerta', NULL, 2, 3),
(15, 'IU4P0Z8QUTBKKQK1EIJK', 'Calle Betis 132, bajo, Málaga', 'dest15@ejemplo.com', '612345615', 1, '2026-12-31', NULL, NULL, 3, 4),
(16, '9D9HTPDBC81VA1EN376H', 'Avenida Diagonal 36, 4ºA, Zaragoza', 'dest16@ejemplo.com', '612345616', 1, '2026-12-28', NULL, NULL, 4, 5),
(17, 'Z0IQT3T7CF2IOXS6ZUY5', 'Calle Atocha 166, 6ºD, Oviedo', 'dest17@ejemplo.com', '612345617', 1, '2026-12-30', 'Dejar en el local comercial de la planta baja', NULL, 5, 6),
(18, 'FDODE5KWRQFK0CBH085P', 'Calle Sierpes 15, bajo, Murcia', 'dest18@ejemplo.com', '612345618', 1, '2026-12-27', 'Material delicado, manipular con cuidado', NULL, 6, 7.5),
(19, '71YB7S6M0F8FI8D8INI4', 'Calle Licenciado Poza 106, 3ºD, Vigo', 'dest19@ejemplo.com', '612345619', 1, '2026-12-30', 'Recoge el vecino de enfrente si no estoy', NULL, 7, 8),
(20, '9WY7HCL1UQ5QMY6Z6MYL', 'Paseo de Gracia 110, bajo, Madrid', 'dest20@ejemplo.com', '612345620', 1, '2026-12-27', 'Entregar en recepción a nombre del destinatario', NULL, 8, 9),
(21, 'CABDYEK707G5QABPDSS4', 'Calle Bravo Murillo 96, 2ºA, Sevilla', 'dest21@ejemplo.com', '612345621', 1, '2026-12-24', 'Segundo portal a la izquierda', NULL, 9, 10),
(22, 'PF0Y7E5AGQIISGNQE3EU', 'Calle Mayor 187, 4ºA, Bilbao', 'dest22@ejemplo.com', '612345622', 1, '2026-12-21', 'Material delicado, manipular con cuidado', NULL, 10, 11),
(23, 'I1VK56S743G9OW2NIC4R', 'Calle Betis 112, 4ºC, Valencia', 'dest23@ejemplo.com', '612345623', 1, '2026-12-27', 'Material delicado, manipular con cuidado', NULL, 11, 12),
(24, 'G3B5P7QH7J2BRHYMIGKQ', 'Paseo de Gracia 106, 1ºB, Barcelona', 'dest24@ejemplo.com', '612345624', 1, '2026-12-28', 'Dejar en el local comercial de la planta baja', NULL, 12, 13.5),
(25, '3LMBY7LEL9M9GYYAK7HM', 'Calle Bravo Murillo 13, 3ºD, Málaga', 'dest25@ejemplo.com', '612345625', 1, '2026-12-31', 'Horario de mañana preferiblemente', NULL, 13, 14),
(26, 'CL5P0WDB1FUWO51E570N', 'Calle Ercilla 77, 5ºB, Zaragoza', 'dest26@ejemplo.com', '612345626', 1, '2026-12-30', 'Entregar en portería si no hay nadie', NULL, 14, 15),
(27, 'PUIU6SWTHT6HAA92NOG4', 'Calle Licenciado Poza 183, 2ºA, Oviedo', 'dest27@ejemplo.com', '612345627', 1, '2026-12-28', NULL, NULL, 15, 16),
(28, 'OKX3VIXGC3ZMLGJYPVFW', 'Plaza Moyúa 201, 5ºB, Murcia', 'dest28@ejemplo.com', '612345628', 1, '2026-12-23', 'Horario de tarde a partir de las 17:00', NULL, 16, 18),
(29, 'HYBTIZ94YNGVTLA8EDJH', 'Calle Bravo Murillo 185, 5ºB, Vigo', 'dest29@ejemplo.com', '612345629', 1, '2026-12-26', 'Recoge el vecino de enfrente si no estoy', NULL, 17, 20),
(30, 'QM63795X1QQDGO9UAHLQ', 'Avenida de la Constitución 13, 3ºD, Madrid', 'dest30@ejemplo.com', '612345630', 1, '2026-12-23', NULL, NULL, 18, 22),
(31, 'ED2OYPR7G3G4UMSCGPLK', 'Calle Fuencarral 109, 2ºA, Sevilla', 'dest31@ejemplo.com', '612345631', 2, '2026-12-26', 'Entregar en portería si no hay nadie', 1, 1, 25),
(32, 'YNK1TA2CXAWIIENASD77', 'Calle Uría 43, 3ºB, Bilbao', 'dest32@ejemplo.com', '612345632', 1, '2026-12-23', 'Llamar 15 minutos antes de llegar', 1, 2, 28),
(33, 'X4Q5JG26GN5B0M6EOMUD', 'Calle Atocha 135, 4ºA, Valencia', 'dest33@ejemplo.com', '612345633', 2, '2026-12-25', 'Material delicado, manipular con cuidado', 11, 3, 10.5),
(34, 'PYOTDW2SDUYXZTWE84TQ', 'Calle Gran Vía 150, bajo, Barcelona', 'dest34@ejemplo.com', '612345634', 2, '2026-12-23', 'Recoge el vecino de enfrente si no estoy', 16, 4, 22),
(35, 'ZWUNDVB9N8TNJVY37AJ5', 'Calle Serrano 79, 1ºB, Málaga', 'dest35@ejemplo.com', '612345635', 2, '2026-12-21', 'Entregar en portería si no hay nadie', 3, 5, 17),
(36, '4L8EWSDYFLDOJSYNJHCW', 'Calle Colón 195, 3ºD, Zaragoza', 'dest36@ejemplo.com', '612345636', 2, '2026-12-24', 'Recoge el vecino de enfrente si no estoy', 8, 6, 8.5),
(37, 'ZEDYRVL7N5CM6TWCYEO2', 'Calle Bravo Murillo 26, 6ºD, Oviedo', 'dest37@ejemplo.com', '612345637', 2, '2026-12-26', 'Dejar en el local comercial de la planta baja', 13, 7, 19),
(38, 'ZGYY2YVZJQW291KKOPBA', 'Avenida de la Constitución 25, 1ºA, Murcia', 'dest38@ejemplo.com', '612345638', 2, '2026-12-19', NULL, 18, 8, 24.5),
(39, 'A3RTHQFYJ9NP0GDX0OD9', 'Calle Betis 74, 3ºD, Vigo', 'dest39@ejemplo.com', '612345639', 2, '2026-12-22', 'Acceso por la calle trasera', 5, 9, 6.5),
(40, '933NQ8N2VGIO2LAG7J4R', 'Plaza Moyúa 215, 2ºA, Madrid', 'dest40@ejemplo.com', '612345640', 2, '2026-12-23', 'Recoge el vecino de enfrente si no estoy', 10, 10, 19),
(41, '222SWG9X60QWYY616IRP', 'Calle Atocha 173, 1ºA, Sevilla', 'dest41@ejemplo.com', '612345641', 2, '2026-12-28', 'Timbre estropeado, llamar por teléfono', 15, 11, 27),
(42, '0EO7EDMRGMRHCLVI50SE', 'Avenida de la Constitución 213, 2ºC, Bilbao', 'dest42@ejemplo.com', '612345642', 2, '2026-12-24', 'Dejar en el local comercial de la planta baja', 2, 12, 13.5),
(43, 'PLH8WFC3UOG8UK90HWCX', 'Alameda Urquijo 57, 3ºD, Valencia', 'dest43@ejemplo.com', '612345643', 2, '2026-12-20', NULL, 7, 13, 8.5),
(44, '2O89W5O0NFKL8NTPVXHW', 'Calle Uría 203, 2ºC, Barcelona', 'dest44@ejemplo.com', '612345644', 2, '2026-12-24', NULL, 12, 14, 22.5),
(45, '852ZRBCB361OKASIWD92', 'Calle Tetuán 138, 6ºD, Málaga', 'dest45@ejemplo.com', '612345645', 2, '2026-12-27', 'Horario de mañana preferiblemente', 17, 15, 21),
(46, '30K1E7DDYSNP2X5IX1AT', 'Calle Sierpes 83, 4ºC, Zaragoza', 'dest46@ejemplo.com', '612345646', 2, '2026-12-26', 'Horario de mañana preferiblemente', 4, 16, 10.5),
(47, 'FSCK40WDR7B6QJC2V9PT', 'Alameda Urquijo 107, 4ºA, Oviedo', 'dest47@ejemplo.com', '612345647', 2, '2026-12-25', 'Entregar en portería si no hay nadie', 9, 17, 20),
(48, 'CXYXMIHREVF1ECDR9G8T', 'Paseo de Gracia 144, ático, Murcia', 'dest48@ejemplo.com', '612345648', 3, '2026-12-19', 'No dejar en el buzón ni en la puerta', 14, 18, 17),
(49, 'PS91CFR0U4VIUU5HLVRS', 'Calle Alfonso I 211, bajo, Vigo', 'dest49@ejemplo.com', '612345649', 3, '2026-12-18', 'Dejar en el local comercial de la planta baja', 1, 1, 8.5),
(50, '259EBEQWYBZF08T4RKDM', 'Calle Mayor 179, 4ºC, Madrid', 'dest50@ejemplo.com', '612345650', 3, '2026-12-20', NULL, 6, 2, 8),
(51, '1HWT1O7FKZR9YI4F44QB', 'Alameda Urquijo 55, ático, Sevilla', 'dest51@ejemplo.com', '612345651', 3, '2026-12-19', 'No dejar en el buzón ni en la puerta', 11, 3, 19.5),
(52, '84H06RSIDLY1BG2SOERU', 'Plaza Moyúa 122, 1ºB, Bilbao', 'dest52@ejemplo.com', '612345652', 3, '2026-12-18', NULL, 16, 4, 25.5),
(53, '0MP5O0CYGU93Z2LIKCRV', 'Calle Atocha 186, 4ºA, Valencia', 'dest53@ejemplo.com', '612345653', 3, '2026-12-18', 'Horario de tarde a partir de las 17:00', 3, 5, 27.5),
(54, '902DZ7STYRVUEVHJAOY3', 'Calle Gran Vía 213, bajo, Barcelona', 'dest54@ejemplo.com', '612345654', 3, '2026-12-19', NULL, 8, 6, 7.5),
(55, 'UOBBO9DOYV3A37A39P1T', 'Calle Fuencarral 128, 5ºB, Málaga', 'dest55@ejemplo.com', '612345655', 3, '2026-12-20', 'Horario de tarde a partir de las 17:00', 13, 7, 21.5),
(56, '0WBUTGISK4X90YYIVQ0D', 'Calle Larios 6, 2ºC, Zaragoza', 'dest56@ejemplo.com', '612345656', 3, '2026-12-19', 'Entregar en portería si no hay nadie', 18, 8, 27),
(57, 'I95SEPITDSQZ2L54W43C', 'Calle Velázquez 120, 1ºB, Oviedo', 'dest57@ejemplo.com', '612345657', 3, '2026-12-18', 'No dejar en el buzón ni en la puerta', 5, 9, 11),
(58, '6G1K7N7KGOZX4IYGSSQ1', 'Avenida de la Constitución 13, 6ºD, Murcia', 'dest58@ejemplo.com', '612345658', 4, '2026-12-15', NULL, 10, 10, 20.5),
(59, 'OE5HBMLZCUZNI7CKJSRA', 'Alameda Urquijo 180, 4ºA, Vigo', 'dest59@ejemplo.com', '612345659', 4, '2026-12-11', NULL, 15, 11, 20.5),
(60, 'MQV27ZIM4U7W1D5VTMER', 'Calle Larios 101, 2ºA, Madrid', 'dest60@ejemplo.com', '612345660', 4, '2026-12-08', 'Recoge el vecino de enfrente si no estoy', 2, 12, 12),
(61, '9XLAGBMJDF8S27KG9I9D', 'Calle Velázquez 213, 4ºA, Sevilla', 'dest61@ejemplo.com', '612345661', 4, '2026-11-19', 'Recoge el vecino de enfrente si no estoy', 7, 13, 9),
(62, 'N8QL1MH1ECUPEAHGJT5K', 'Calle Sierpes 89, 1ºB, Bilbao', 'dest62@ejemplo.com', '612345662', 4, '2026-11-27', 'Acceso por la calle trasera', 12, 14, 17.5),
(63, 'JO0PFBWEDC6EQH9OFU2U', 'Avenida Eduardo Dato 67, 4ºC, Valencia', 'dest63@ejemplo.com', '612345663', 4, '2026-11-23', 'Horario de mañana preferiblemente', 17, 15, 26),
(64, 'LOR7P120EFJZ6JYZZKG1', 'Avenida Diagonal 203, 5ºB, Barcelona', 'dest64@ejemplo.com', '612345664', 4, '2026-12-15', NULL, 4, 16, 9),
(65, 'KNCST1LW4O6T3CQAQMY5', 'Calle Tetuán 107, 1ºB, Málaga', 'dest65@ejemplo.com', '612345665', 4, '2026-11-26', NULL, 9, 17, 19.5),
(66, '8GZ8YFNSK5RFFFWRCDQ3', 'Calle Sierpes 73, 4ºC, Zaragoza', 'dest66@ejemplo.com', '612345666', 4, '2026-11-26', 'Horario de tarde a partir de las 17:00', 14, 18, 18.5),
(67, 'SE4VMV7NTU77Y3PPTKUM', 'Alameda Urquijo 124, 1ºB, Oviedo', 'dest67@ejemplo.com', '612345667', 4, '2026-12-10', NULL, 1, 1, 17.5),
(68, 'EYUFZ5JM5Y4BYEYDRFY9', 'Calle Colón 42, 3ºB, Murcia', 'dest68@ejemplo.com', '612345668', 4, '2026-11-22', NULL, 6, 2, 15),
(69, 'HBK4JS5CZDOASEU2U0TD', 'Avenida del Puerto 207, bajo, Vigo', 'dest69@ejemplo.com', '612345669', 4, '2026-12-08', 'Segundo portal a la izquierda', 11, 3, 17),
(70, 'WYMGHMGK4QYMWMBR2RL3', 'Calle Sierpes 170, bajo, Madrid', 'dest70@ejemplo.com', '612345670', 4, '2026-11-24', 'Acceso por la calle trasera', 16, 4, 28),
(71, 'WZGHLRKNP0PLHYNIC66T', 'Calle Betis 121, 1ºB, Sevilla', 'dest71@ejemplo.com', '612345671', 4, '2026-12-08', 'Acceso por la calle trasera', 3, 5, 21.5),
(72, '4S93EGE8WMP8T1GYY5WO', 'Calle Colón 50, 1ºA, Bilbao', 'dest72@ejemplo.com', '612345672', 4, '2026-11-19', 'Segundo portal a la izquierda', 8, 6, 9.5),
(74, '5TCFBUWTO0MC2H2JUCJ5', 'Calle Princesa 10, ático, Barcelona', 'dest74@ejemplo.com', '615536881', 1, '2026-12-31', NULL, NULL, 2, 2.9),
(75, 'X2C89RI8LBHD0RKGZI3W', 'Avenida de la Constitución 160, 4ºA, Zaragoza', 'dest75@ejemplo.com', '627953515', 1, '2026-12-23', NULL, NULL, 3, 4.2),
(76, 'MAMFMIPWB6FQITGFAPM5', 'Calle Fuencarral 148, local 2, Murcia', 'dest76@ejemplo.com', '637249051', 1, '2027-01-01', NULL, NULL, 4, 5.6),
(77, 'ZDT1HVR92NIH5YVX6FNA', 'Calle Alfonso I 122, 1ºB, Murcia', 'dest77@ejemplo.com', '649879333', 1, '2026-12-21', NULL, NULL, 5, 7.4),
(78, 'U5G3LNE3A4UN9QLTM0FH', 'Ronda de Triana 130, 4ºC, Vigo', 'dest78@ejemplo.com', '656754550', 1, '2026-12-27', 'Material delicado, mantener siempre en vertical', NULL, 6, 8.3),
(79, 'IBP8394V7ZOKXS6M41JT', 'Calle Serrano 162, 4ºA, Vigo', 'dest79@ejemplo.com', '662021109', 1, '2027-01-08', NULL, NULL, 7, 10.1),
(80, 'JTPF8CGAX2M0QIQTRCQ4', 'Calle Velázquez 70, 3ºB, Granada', 'dest80@ejemplo.com', '673324622', 1, '2027-01-17', 'Dejar en el local comercial de la planta baja', NULL, 8, 11.5),
(81, 'LPQT6UAKWJ5MICOYVFCV', 'Calle Orense 62, 6ºD, Granada', 'dest81@ejemplo.com', '685873909', 1, '2027-01-13', 'Horario de tarde a partir de las 17:00', NULL, 9, 12.8),
(82, '1B4BBLNHQ4TPY1IJSSZB', 'Calle Gran Vía 43, 3ºD, A Coruña', 'dest82@ejemplo.com', '696388621', 1, '2027-01-08', NULL, NULL, 10, 13.7),
(83, '1PTWIGR3ZP1WF91WS3Q3', 'Calle Larios 103, ático, Sevilla', 'dest83@ejemplo.com', '713234663', 1, '2027-01-15', 'Acceso por la calle trasera, muelle de carga', NULL, 11, 15.5),
(84, 'BOIO5D61NOH0RI2OKTQO', 'Calle Bravo Murillo 246, local 2, Bilbao', 'dest84@ejemplo.com', '721114591', 1, '2027-01-14', 'Llamar 15 minutos antes de llegar', NULL, 12, 16.9),
(85, '24BIFZ2YGE0S841JD74N', 'Calle Muntaner 160, 3ºD, Valencia', 'dest85@ejemplo.com', '742110220', 1, '2027-01-10', NULL, NULL, 13, 17.7),
(86, '46C5ISMXVK0DAA9QR1WQ', 'Calle Licenciado Poza 166, 3ºD, Barcelona', 'dest86@ejemplo.com', '917617222', 1, '2027-01-06', 'Horario de mañana preferiblemente (09:00-13:00)', NULL, 14, 19.6),
(87, 'U3WO4EN33M1OV686TUV7', 'Avenida del Puerto 157, 2ºC, Málaga', 'dest87@ejemplo.com', '937549773', 1, '2026-12-25', 'Material delicado, mantener siempre en vertical', NULL, 15, 20.4),
(88, '9L3HVZYGGYCTKB7RAUXF', 'Avenida de la Constitución 197, 3ºB, Barcelona', 'dest88@ejemplo.com', '945777056', 1, '2027-01-04', 'Si está ausente, reintentar al día siguiente', NULL, 16, 22.3),
(89, 'HM8MIFFY5A2OPKYFMJ9G', 'Calle Licenciado Poza 54, 1ºA, Oviedo', 'dest89@ejemplo.com', '957252154', 1, '2027-01-16', NULL, NULL, 17, 23.1),
(90, 'YY5N1LBNH1MUI0U3Q3X7', 'Paseo de Gracia 123, 6ºD, Murcia', 'dest90@ejemplo.com', '966314082', 1, '2026-12-23', 'Requiere entrega en mano únicamente', 1, 18, 25),
(91, '5F4MDUTBRTT76EO8BO7E', 'Calle Balmes 3, 4ºC, Vigo', 'dest91@ejemplo.com', '606429812', 1, '2027-01-15', NULL, 1, 1, 26.3),
(92, '42ZVTKQW30KBZ9AZFMGR', 'Alameda Urquijo 225, local 2, Vigo', 'dest92@ejemplo.com', '613919422', 1, '2027-01-16', 'Material delicado, mantener siempre en vertical', 1, 2, 27.7),
(93, 'HDGYIUZPEVKUIFRZU445', 'Calle Uría 248, 6ºD, Córdoba', 'dest93@ejemplo.com', '623128893', 1, '2027-01-01', NULL, 1, 3, 28.5),
(94, 'NVLJI9B1W9OVGTPKPJS8', 'Calle Orense 249, bajo, Córdoba', 'dest94@ejemplo.com', '632355796', 1, '2026-12-27', NULL, 1, 4, 30.4),
(95, 'MCD44Q7YAZH3LTMDCAL6', 'Calle Alcalá 216, 5ºB, Córdoba', 'dest95@ejemplo.com', '643930986', 2, '2026-12-19', NULL, 1, 5, 31.7),
(96, 'QNWOIU3V3VO89ORPM0B6', 'Plaza Moyúa 86, 4ºA, Granada', 'dest96@ejemplo.com', '654383920', 1, '2026-12-22', 'Dejar en el local comercial de la planta baja', 1, 6, 32.6),
(97, '4FIJ1AMKI9P7D40QX1YA', 'Calle Atocha 61, 4ºC, A Coruña', 'dest97@ejemplo.com', '664680165', 4, '2027-01-05', NULL, 1, 7, 33.9),
(98, 'RS8X5IKTZA4SMPI4NZCE', 'Calle Mayor 143, 5ºB, Sevilla', 'dest98@ejemplo.com', '678592872', 2, '2026-12-26', 'Material delicado, mantener siempre en vertical', 16, 8, 34.5),
(99, 'F008OOHFIJUQAECBP198', 'Plaza Moyúa 219, 6ºD, Sevilla', 'dest99@ejemplo.com', '688695900', 2, '2026-12-23', 'Entregar en portería si no hay nadie', 5, 9, 14),
(100, 'XXC8TK3CAOCCC5HYKZQI', 'Calle Goya 62, 6ºD, Bilbao', 'dest100@ejemplo.com', '699476811', 2, '2026-12-20', 'Tocar el telefonillo y esperar unos segundos', 12, 10, 11),
(101, 'K3T7NNJHQX3B5REFU4RE', 'Calle Recoletos 122, esc. izq. 3º, Málaga', 'dest101@ejemplo.com', '713433464', 1, '2026-12-28', 'Recoge el vecino de enfrente si no estoy', 1, 11, 20.5),
(102, 'QOBCDG0SIVVO6PLH4CV7', 'Calle Serrano 111, bajo, Málaga', 'dest102@ejemplo.com', '723232429', 2, '2026-12-31', 'Si está ausente, reintentar al día siguiente', 8, 12, 25.5),
(103, 'FEB08QELHVAWIMU5SSFQ', 'Calle Larios 207, 2ºA, Oviedo', 'dest103@ejemplo.com', '746584897', 2, '2027-01-07', 'Llamar 15 minutos antes de llegar', 15, 13, 29),
(104, 'BTIEIIU6HHFX1HN7F2GS', 'Calle Orense 225, local 2, Zaragoza', 'dest104@ejemplo.com', '913240547', 2, '2027-01-07', 'Llamar 15 minutos antes de llegar', 4, 14, 15),
(105, 'WIFHL0X3M75Y4RMBBY05', 'Calle Alcalá 221, ático, Oviedo', 'dest105@ejemplo.com', '938382698', 2, '2027-01-07', NULL, 11, 15, 24),
(106, '69ND8HBRCQI4XWCXG0DZ', 'Avenida Diagonal 160, esc. izq. 3º, Alicante', 'dest106@ejemplo.com', '945716628', 2, '2027-01-02', 'Llamar 15 minutos antes de llegar', 18, 16, 37),
(107, 'ZX0VI3EK1J513LRHSTRG', 'Calle Orense 150, 4ºA, Córdoba', 'dest107@ejemplo.com', '958588320', 2, '2026-12-20', 'Entregar en portería si no hay nadie', 7, 17, 7),
(108, 'HKRMYSDQ5O4NM067F9F6', 'Calle Mayor 144, ático, Granada', 'dest108@ejemplo.com', '968075962', 2, '2026-12-31', NULL, 14, 18, 24),
(109, 'GTFD44VJH21M6TXHQD7B', 'Calle Licenciado Poza 114, 4ºA, A Coruña', 'dest109@ejemplo.com', '607706223', 2, '2026-12-25', 'Llamar antes para confirmar presencia', 3, 1, 15),
(110, 'X0CBKI3PT3O9L9H9WLPZ', 'Calle Atocha 94, 1ºB, Madrid', 'dest110@ejemplo.com', '619082069', 2, '2027-01-01', 'Edificio de oficinas, preguntar en planta 2', 10, 2, 17.5),
(111, 'WZ3M29ATDQLOUAPL19WG', 'Avenida de la Constitución 38, 5ºB, A Coruña', 'dest111@ejemplo.com', '624269641', 2, '2027-01-03', NULL, 17, 3, 30.5),
(112, 'C03A47DDCCB59IE0CSEP', 'Calle Licenciado Poza 62, 4ºC, Sevilla', 'dest112@ejemplo.com', '639489174', 2, '2027-01-03', 'Si está ausente, reintentar al día siguiente', 6, 4, 7),
(113, '0UVFHS6IUPOILGJY1WTI', 'Calle Alfonso I 64, 2ºC, Sevilla', 'dest113@ejemplo.com', '643040703', 2, '2027-01-03', 'Entregar en recepción a nombre del destinatario', 13, 5, 25),
(114, '9YXP0GVGE50OBKCUDYKC', 'Avenida del Cid 63, esc. izq. 3º, Barcelona', 'dest114@ejemplo.com', '655528932', 2, '2026-12-23', 'Llamar 15 minutos antes de llegar', 2, 6, 11.5),
(115, 'FFXF1C9DKHSC1XA3IFRT', 'Avenida Eduardo Dato 42, 4ºC, Málaga', 'dest115@ejemplo.com', '663013724', 2, '2026-12-21', 'Recoge el vecino de enfrente si no estoy', 9, 7, 12.5),
(116, '1IU7TQD99L1VQ4CIYCU0', 'Paseo de Gracia 226, 2ºA, Málaga', 'dest116@ejemplo.com', '678300517', 2, '2026-12-21', NULL, 16, 8, 22),
(117, 'RZZ9U2T2OKO1A0FIJTNB', 'Calle San Bernardo 10, ático, Oviedo', 'dest117@ejemplo.com', '684308689', 2, '2027-01-06', 'Material delicado, mantener siempre en vertical', 5, 9, 20.5),
(118, 'N1X6SNVPKF3852W9GAI9', 'Calle Ercilla 32, 3ºD, Murcia', 'dest118@ejemplo.com', '698069597', 2, '2026-12-25', 'No dejar en el buzón ni en la puerta', 12, 10, 11),
(119, 'PTVQJUCMFORC0OV9GKQZ', 'Calle Colón 182, 6ºD, Vigo', 'dest119@ejemplo.com', '713632865', 2, '2027-01-06', 'Timbre estropeado, llamar por teléfono', 1, 11, 17),
(120, '40LVX2ZV18QOONBF9O3T', 'Calle Princesa 158, 4ºC, Vigo', 'dest120@ejemplo.com', '728691649', 2, '2027-01-02', NULL, 8, 12, 25.5),
(121, 'HC1ITYWN6MMRHBFNHP91', 'Calle Gran Vía 55, 6ºD, Córdoba', 'dest121@ejemplo.com', '742734297', 2, '2026-12-26', 'Entregar en portería si no hay nadie', 15, 13, 32.5),
(122, '0585U4A1MF7U3W8V5NR5', 'Calle Colón 5, 3ºB, Granada', 'dest122@ejemplo.com', '911527180', 2, '2026-12-31', 'Recoge el vecino de enfrente si no estoy', 4, 14, 7.5),
(123, '8A0IC7LIO37L8MN449KM', 'Calle Alfonso I 122, ático, Córdoba', 'dest123@ejemplo.com', '937302786', 3, '2026-12-19', NULL, 12, 15, 29),
(124, 'HM9P74I7Q16ORFKJBKQG', 'Calle Muntaner 160, 3ºD, A Coruña', 'dest124@ejemplo.com', '941811746', 3, '2026-12-18', 'Entregar en portería si no hay nadie', 1, 16, 13),
(125, 'OP6P1ZRU4YPDM5A0R32C', 'Calle Serrano 133, 5ºB, Madrid', 'dest125@ejemplo.com', '952148889', 3, '2026-12-19', NULL, 8, 17, 8.5),
(126, 'SWJZO1S0YUP1UZ0R5VCM', 'Paseo de Gracia 75, bajo, Bilbao', 'dest126@ejemplo.com', '968949867', 3, '2026-12-21', 'Acceso por la calle trasera, muelle de carga', 15, 18, 26),
(127, 'EWPO6Q7PH1WU135V9X7J', 'Calle Balmes 16, ático, Valencia', 'dest127@ejemplo.com', '604929138', 3, '2026-12-21', 'Segundo portal a la izquierda', 4, 1, 3),
(128, 'OOEBVHJEAVS498AQCNLO', 'Alameda Urquijo 150, 1ºB, Valencia', 'dest128@ejemplo.com', '611457034', 3, '2026-12-18', 'Dejar en el local comercial de la planta baja', 11, 2, 18.5),
(129, 'LLRNI5CIPSF5YLW56XDR', 'Calle Larios 160, bajo, Málaga', 'dest129@ejemplo.com', '628745942', 3, '2026-12-21', 'Entregar en portería si no hay nadie', 18, 3, 33),
(130, '0BZKPA34DH9COJV7JSN7', 'Calle Recoletos 88, ático, Zaragoza', 'dest130@ejemplo.com', '637722895', 3, '2026-12-17', NULL, 7, 4, 19.5),
(131, 'Q80Q1BFO8INW88IGK29D', 'Calle Sierpes 181, 1ºB, Zaragoza', 'dest131@ejemplo.com', '648378451', 3, '2026-12-18', 'Timbre estropeado, llamar por teléfono', 14, 5, 22),
(132, 'F2LJ3IBOP63BAOLL7B0M', 'Plaza Moyúa 52, 2ºC, Murcia', 'dest132@ejemplo.com', '659432589', 3, '2026-12-21', 'Llamar 15 minutos antes de llegar', 3, 6, 25),
(133, '52VX7PG8RFRAW9WB43RX', 'Calle Alfonso I 17, esc. izq. 3º, Vigo', 'dest133@ejemplo.com', '664184366', 3, '2026-12-20', 'Segundo portal a la izquierda', 10, 7, 19),
(134, 'DQYOR8X83T11VB0XQODW', 'Calle Alcalá 238, 5ºB, Vigo', 'dest134@ejemplo.com', '679139106', 3, '2026-12-20', NULL, 17, 8, 27),
(135, '8HCNMV59LJXXH9AT1ASF', 'Alameda Urquijo 169, 6ºD, Córdoba', 'dest135@ejemplo.com', '683989699', 3, '2026-12-21', 'Acceso por la calle trasera, muelle de carga', 6, 9, 14.5),
(136, '2PNUJ7IVX28NOXTHE9GU', 'Calle Tetuán 213, 3ºB, Granada', 'dest136@ejemplo.com', '695179566', 3, '2026-12-18', 'No dejar en el buzón ni en la puerta', 13, 10, 12),
(137, 'WZ0VTX64VBWUQDL85A8T', 'Calle Mayor 103, ático, Granada', 'dest137@ejemplo.com', '716989205', 3, '2026-12-18', 'Timbre estropeado, llamar por teléfono', 2, 11, 24.5),
(138, 'FP0BAB8CFTCABIXVDLKH', 'Paseo de la Castellana 49, 4ºA, A Coruña', 'dest138@ejemplo.com', '726617303', 3, '2026-12-20', NULL, 9, 12, 11.5),
(139, 'TRPAG0IHSN7UCCN2JZJ3', 'Paseo de Gracia 145, ático, A Coruña', 'dest139@ejemplo.com', '742442270', 3, '2026-12-21', NULL, 16, 13, 28),
(140, 'ON6FRYZW6FHWL1EFV2A2', 'Calle San Bernardo 228, 6ºD, Sevilla', 'dest140@ejemplo.com', '919456089', 3, '2026-12-21', 'Llamar antes para confirmar presencia', 5, 14, 10.5),
(141, 'OP7X22J2SPOM0D84BLE9', 'Calle Serrano 118, 4ºC, Valencia', 'dest141@ejemplo.com', '938019335', 3, '2026-12-17', NULL, 12, 15, 14.5),
(142, 'XCR4XK4KMEQEIBXYF7KT', 'Paseo de Gracia 219, bajo, Bilbao', 'dest142@ejemplo.com', '946770787', 3, '2026-12-19', 'Segundo portal a la izquierda', 1, 16, 23.5),
(143, '8IZFQ6NP24DW7HROSW12', 'Ronda de Triana 30, ático, Málaga', 'dest143@ejemplo.com', '955973110', 3, '2026-12-17', NULL, 8, 17, 12.5),
(144, 'OJNENY7GXTT8LR7TLXND', 'Calle Ercilla 103, 1ºA, Málaga', 'dest144@ejemplo.com', '968751033', 3, '2026-12-19', 'Urbanización cerrada, indicar número de portal en garita', 15, 18, 28),
(145, '2UDCMV9J8R6O4ESJG1UF', 'Calle San Jacinto 128, bajo, Oviedo', 'dest145@ejemplo.com', '601338305', 3, '2026-12-17', 'Llamar 15 minutos antes de llegar', 4, 1, 3),
(146, 'CBKQM6L9M7O4RBZK8NFS', 'Calle Atocha 215, 1ºB, Murcia', 'dest146@ejemplo.com', '611632408', 3, '2026-12-17', 'Edificio de oficinas, preguntar en planta 2', 11, 2, 20),
(147, 'GVBUWQZYD2K7C10KG7NJ', 'Calle Muntaner 205, ático, Oviedo', 'dest147@ejemplo.com', '624767583', 3, '2026-12-18', 'Timbre estropeado, llamar por teléfono', 18, 3, 34),
(148, 'N914LN38KOWNHNM40IVV', 'Calle Betis 244, local 2, Murcia', 'dest148@ejemplo.com', '634464679', 4, '2026-10-22', 'Timbre estropeado, llamar por teléfono', 8, 4, 14),
(149, 'X50FNBAVFV3BBTL3JQ36', 'Calle Goya 111, bajo, Córdoba', 'dest149@ejemplo.com', '649699222', 4, '2026-11-26', 'Tocar el telefonillo y esperar unos segundos', 15, 5, 16.5),
(150, '3D3476MWZIU0CT9EZ8UW', 'Calle Balmes 79, 2ºA, Granada', 'dest150@ejemplo.com', '657557345', 4, '2026-12-08', NULL, 4, 6, 19),
(151, 'PM3S5843WS2PCJTM4WP9', 'Avenida Eduardo Dato 187, 1ºB, A Coruña', 'dest151@ejemplo.com', '668153146', 4, '2026-11-13', 'Recoge el vecino de enfrente si no estoy', 11, 7, 24.5),
(152, 'Z29YIWJ4FOMFUFZP2TQU', 'Paseo de Gracia 89, 3ºD, Madrid', 'dest152@ejemplo.com', '672900566', 4, '2026-11-07', 'Entregar en recepción a nombre del destinatario', 18, 8, 36),
(153, 'WS7Y23V021K8X0NWBJ8H', 'Calle San Bernardo 150, bajo, A Coruña', 'dest153@ejemplo.com', '681529607', 4, '2026-11-08', 'Llamar antes para confirmar presencia', 7, 9, 18.5),
(154, 'J2X9E6TR8ZXULOEA8SH6', 'Calle Ercilla 153, 4ºA, Sevilla', 'dest154@ejemplo.com', '699582723', 4, '2026-11-10', NULL, 14, 10, 14),
(155, 'P9O0R45IZMFPEY4Q4YU1', 'Calle Colón 49, ático, Valencia', 'dest155@ejemplo.com', '715978434', 4, '2026-11-22', 'Horario de tarde a partir de las 17:00', 3, 11, 16.5),
(156, 'TO5UUQNWLJUOWD2DB8ZX', 'Calle Alfonso I 2, 4ºC, Valencia', 'dest156@ejemplo.com', '723004491', 4, '2026-12-13', 'Material delicado, mantener siempre en vertical', 10, 12, 25.5),
(157, 'MPGGQ6LWRAJ5IRHDDTBC', 'Avenida de la Constitución 145, 5ºB, Barcelona', 'dest157@ejemplo.com', '746191355', 4, '2026-11-22', 'Si está ausente, reintentar al día siguiente', 17, 13, 34.5),
(158, '4K2CZ6255GECYV8GLV42', 'Calle Betis 100, 2ºA, Zaragoza', 'dest158@ejemplo.com', '916414358', 4, '2026-12-14', 'Requiere entrega en mano únicamente', 6, 14, 14.5),
(159, 'X0ETGJFD9BVVVSW0OSRP', 'Calle Atocha 186, 3ºD, Málaga', 'dest159@ejemplo.com', '933151000', 4, '2026-12-07', 'Llamar antes para confirmar presencia', 13, 15, 25),
(160, 'ZUIMDSJKGN21KKU6M800', 'Calle Muntaner 62, local 2, Murcia', 'dest160@ejemplo.com', '944194725', 4, '2026-10-19', 'Urbanización cerrada, indicar número de portal en garita', 2, 16, 16),
(161, 'WPV9I794NQE0TOW6C8UX', 'Avenida Eduardo Dato 58, 3ºD, Murcia', 'dest161@ejemplo.com', '952258485', 4, '2026-10-22', 'Requiere entrega en mano únicamente', 9, 17, 16.5),
(162, '51WNXODWGGS7RBFE6YIN', 'Paseo de Gracia 197, 4ºC, Vigo', 'dest162@ejemplo.com', '964423321', 4, '2026-11-16', NULL, 16, 18, 28.5),
(163, 'IBMY635U7F2IHVA15EU8', 'Ronda de Triana 193, bajo, Vigo', 'dest163@ejemplo.com', '606779567', 4, '2026-11-25', 'Dejar en el local comercial de la planta baja', 5, 1, 4),
(164, 'MRRHNNV523HVZDXI1MGM', 'Calle Ercilla 216, 1ºB, Córdoba', 'dest164@ejemplo.com', '619812878', 4, '2026-10-30', 'Si está ausente, reintentar al día siguiente', 12, 2, 15.5),
(165, 'YGG28YGUQK0DCDL5KC84', 'Calle Colón 247, 2ºC, A Coruña', 'dest165@ejemplo.com', '623101090', 4, '2026-12-07', 'Material delicado, mantener siempre en vertical', 1, 3, 19),
(166, 'PGGBQL92Z0UA2XQD6YQJ', 'Calle Atocha 7, 3ºD, Madrid', 'dest166@ejemplo.com', '636284025', 4, '2026-11-27', 'Recoge el vecino de enfrente si no estoy', 8, 4, 23),
(167, 'ZI0LXTXSN1R1W2P3P5AJ', 'Calle Sierpes 119, 3ºB, Madrid', 'dest167@ejemplo.com', '649018788', 4, '2026-12-04', 'Urbanización cerrada, indicar número de portal en garita', 15, 5, 24),
(168, 'CH7QT6J0USIB8CEUJ934', 'Calle Fuencarral 1, 4ºA, Sevilla', 'dest168@ejemplo.com', '652182372', 4, '2026-12-09', 'Entregar en portería si no hay nadie', 4, 6, 14),
(169, '2QVEEPVPF3VBIU486C8L', 'Calle Orense 233, ático, Bilbao', 'dest169@ejemplo.com', '667627674', 4, '2026-11-18', NULL, 11, 7, 22.5),
(170, 'Q9BR2Y8AP0SCOCAJEZB9', 'Calle Muntaner 59, 3ºD, Valencia', 'dest170@ejemplo.com', '673661183', 4, '2026-12-14', NULL, 18, 8, 28),
(171, '7E6ND1RSAFMS4R5VIDEV', 'Calle Fuencarral 117, 6ºD, Valencia', 'dest171@ejemplo.com', '689576493', 4, '2026-12-12', 'Llamar antes para confirmar presencia', 7, 9, 19),
(172, 'Q1TCJT4318C9KDCKMM3K', 'Calle Velázquez 70, ático, Barcelona', 'dest172@ejemplo.com', '695300655', 4, '2026-11-13', 'No dejar en el buzón ni en la puerta', 14, 10, 14),
(173, '0M3G8VMHTMPY9NQ2RRQK', 'prueba', 'prueba', '999999999', 1, '2026-12-22', NULL, NULL, 1, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estados`
--

CREATE TABLE `estados` (
  `id` int NOT NULL,
  `estado` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `estados`
--

INSERT INTO `estados` (`id`, `estado`) VALUES
(1, 'Creado'),
(2, 'Aceptado'),
(3, 'En reparto'),
(4, 'Entregado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencias`
--

CREATE TABLE `incidencias` (
  `id` int NOT NULL,
  `incidencia` varchar(500) NOT NULL,
  `envio` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `incidencias`
--

INSERT INTO `incidencias` (`id`, `incidencia`, `envio`) VALUES
(1, 'Retraso por congestión en la ruta de recogida', 6),
(2, 'Primer intento de entrega fallido, destinatario ausente', 8),
(3, 'Dirección incompleta, pendiente de confirmar piso', 9),
(4, 'Intento de entrega fallido, no respondía al telefonillo', 10),
(5, 'Entregado finalmente al vecino del 3ºC según instrucciones', 10),
(6, 'Primer intento de entrega fallido, destinatario ausente', 33),
(7, 'Segundo intento de entrega fallido, se deja aviso', 33),
(8, 'Retraso por congestión en la ruta de recogida', 34),
(9, 'Retraso por tráfico intenso en el acceso a la zona', 35),
(10, 'Dirección incompleta, pendiente de confirmar piso', 36),
(11, 'Teléfono de contacto no responde', 37),
(12, 'El portal estaba cerrado y no contestaba el telefonillo', 39),
(13, 'Embalaje exterior ligeramente golpeado, contenido revisado', 40),
(14, 'Incidencia climática temporal, entrega reprogramada', 42),
(15, 'Entregado finalmente al vecino según instrucciones', 43),
(16, 'Entregado en portería con firma del conserje', 44),
(17, 'El destinatario solicitó cambiar la franja horaria', 47),
(18, 'Dificultad para aparcar, ligero retraso en la descarga', 47),
(19, 'Número de calle poco visible, contacto telefónico realizado', 49),
(20, 'Acceso restringido por obras en la calle, entrega completada a pie', 51),
(21, 'Primer intento de entrega fallido, destinatario ausente', 52),
(22, 'Segundo intento de entrega fallido, se deja aviso', 56),
(23, 'Retraso por congestión en la ruta de recogida', 56),
(24, 'Retraso por tráfico intenso en el acceso a la zona', 57),
(25, 'Dirección incompleta, pendiente de confirmar piso', 57),
(26, 'Teléfono de contacto no responde', 62),
(27, 'El portal estaba cerrado y no contestaba el telefonillo', 69),
(28, 'Embalaje exterior ligeramente golpeado, contenido revisado', 71),
(29, 'Incidencia climática temporal, entrega reprogramada', 71),
(30, 'Entregado finalmente al vecino según instrucciones', 72),
(31, 'Retraso por congestión en la ruta de recogida', 99),
(32, 'Dirección incompleta, pendiente de confirmar piso', 119),
(33, 'Teléfono de contacto no responde', 115),
(34, 'El destinatario solicitó cambiar la franja horaria', 107),
(35, 'Embalaje exterior ligeramente golpeado, contenido revisado', 98),
(36, 'Incidencia climática temporal, entrega reprogramada', 117),
(37, 'Acceso restringido por obras en la calle', 100),
(38, 'Retraso por congestión en la ruta de recogida', 114),
(39, 'Primer intento de entrega fallido, destinatario ausente', 130),
(40, 'Retraso por congestión en la ruta de recogida', 130),
(41, 'Segundo intento de entrega fallido, se deja aviso', 136),
(42, 'Dirección incompleta, pendiente de confirmar piso', 136),
(43, 'El portal estaba cerrado y no contestaba al telefonillo', 145),
(44, 'Teléfono de contacto no responde', 145),
(45, 'Retraso por tráfico intenso en el acceso a la zona', 127),
(46, 'Dificultad para aparcar, ligero retraso en la descarga', 132),
(47, 'Número de calle poco visible, contacto telefónico realizado', 125),
(48, 'Ascensor averiado, entrega en piso superior retrasada', 144),
(49, 'Primer intento de entrega fallido, destinatario ausente', 147),
(50, 'Segundo intento de entrega fallido, se deja aviso', 124),
(51, 'El portal estaba cerrado y no contestaba al telefonillo', 140),
(52, 'Primer intento de entrega fallido, destinatario ausente', 167),
(53, 'Segundo intento de entrega fallido, se deja aviso', 167),
(54, 'Entregado finalmente al vecino según instrucciones', 167),
(55, 'Segundo intento de entrega fallido, se deja aviso', 154),
(56, 'Entregado en portería con firma del conserje', 154),
(57, 'El portal estaba cerrado y no contestaba al telefonillo', 157),
(58, 'Reintento completado tras confirmar nueva hora con el cliente', 157),
(59, 'Retraso por tráfico intenso en el acceso a la zona', 162),
(60, 'Entrega realizada en el punto alternativo indicado por teléfono', 162),
(61, 'Dificultad para aparcar, ligero retraso en la descarga', 166),
(62, 'Número de calle poco visible, contacto telefónico realizado', 160),
(63, 'Ascensor averiado, entrega en piso superior retrasada', 172),
(64, 'Primer intento de entrega fallido, destinatario ausente', 168),
(65, 'Segundo intento de entrega fallido, se deja aviso', 151);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos`
--

CREATE TABLE `tipos` (
  `id` int NOT NULL,
  `tipo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `tipos`
--

INSERT INTO `tipos` (`id`, `tipo`) VALUES
(1, 'Cliente'),
(2, 'Transportista');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transportistas`
--

CREATE TABLE `transportistas` (
  `id` int NOT NULL,
  `usuario` int NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `comision_minima` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `transportistas`
--

INSERT INTO `transportistas` (`id`, `usuario`, `nombre`, `comision_minima`) VALUES
(1, 4, 'Javier Sánchez Díaz', 5),
(2, 5, 'María Torres Vega', 10),
(3, 6, 'David Navarro Gil', 15),
(4, 22, 'Raúl Iglesias Cabrera', 3),
(5, 23, 'Beatriz Medina Campos', 4),
(6, 24, 'Sergio Garrido Cortés', 5),
(7, 25, 'Patricia Cortés Reyes', 6),
(8, 26, 'Iván Castillo Lozano', 7.5),
(9, 27, 'Cristina Lozano Cano', 8),
(10, 28, 'Óscar Guerrero Bravo', 9),
(11, 29, 'Natalia Cano Méndez', 10),
(12, 30, 'Rubén Prieto León', 11),
(13, 31, 'Andrea Cruz Herrera', 12),
(14, 32, 'Víctor Flores Aguilar', 14),
(15, 33, 'Irene Calvo Márquez', 15),
(16, 34, 'Marcos Vidal Herrera', 16),
(17, 35, 'Sofía León Santos', 18),
(18, 36, 'Alberto Herrero Pascual', 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `tipo` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `password`, `tipo`) VALUES
(1, 'cliente1@prueba.com', 'password', 1),
(2, 'cliente2@prueba.com', 'password', 1),
(3, 'cliente3@prueba.com', 'password', 1),
(4, 'transportista1@prueba.com', 'password', 2),
(5, 'transportista2@prueba.com', 'password', 2),
(6, 'transportista3@prueba.com', 'password', 2),
(7, 'cliente4@prueba.com', 'password', 1),
(8, 'cliente5@prueba.com', 'password', 1),
(9, 'cliente6@prueba.com', 'password', 1),
(10, 'cliente7@prueba.com', 'password', 1),
(11, 'cliente8@prueba.com', 'password', 1),
(12, 'cliente9@prueba.com', 'password', 1),
(13, 'cliente10@prueba.com', 'password', 1),
(14, 'cliente11@prueba.com', 'password', 1),
(15, 'cliente12@prueba.com', 'password', 1),
(16, 'cliente13@prueba.com', 'password', 1),
(17, 'cliente14@prueba.com', 'password', 1),
(18, 'cliente15@prueba.com', 'password', 1),
(19, 'cliente16@prueba.com', 'password', 1),
(20, 'cliente17@prueba.com', 'password', 1),
(21, 'cliente18@prueba.com', 'password', 1),
(22, 'transportista4@prueba.com', 'password', 2),
(23, 'transportista5@prueba.com', 'password', 2),
(24, 'transportista6@prueba.com', 'password', 2),
(25, 'transportista7@prueba.com', 'password', 2),
(26, 'transportista8@prueba.com', 'password', 2),
(27, 'transportista9@prueba.com', 'password', 2),
(28, 'transportista10@prueba.com', 'password', 2),
(29, 'transportista11@prueba.com', 'password', 2),
(30, 'transportista12@prueba.com', 'password', 2),
(31, 'transportista13@prueba.com', 'password', 2),
(32, 'transportista14@prueba.com', 'password', 2),
(33, 'transportista15@prueba.com', 'password', 2),
(34, 'transportista16@prueba.com', 'password', 2),
(35, 'transportista17@prueba.com', 'password', 2),
(36, 'transportista18@prueba.com', 'password', 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bultos`
--
ALTER TABLE `bultos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `envio` (`envio`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario` (`usuario`);

--
-- Indices de la tabla `envios`
--
ALTER TABLE `envios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `estado` (`estado`),
  ADD KEY `cliente` (`cliente`),
  ADD KEY `transportista` (`transportista`) USING BTREE;

--
-- Indices de la tabla `estados`
--
ALTER TABLE `estados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `envio` (`envio`);

--
-- Indices de la tabla `tipos`
--
ALTER TABLE `tipos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `transportistas`
--
ALTER TABLE `transportistas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario` (`usuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tipo` (`tipo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bultos`
--
ALTER TABLE `bultos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=371;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `envios`
--
ALTER TABLE `envios`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;

--
-- AUTO_INCREMENT de la tabla `estados`
--
ALTER TABLE `estados`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `incidencias`
--
ALTER TABLE `incidencias`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de la tabla `tipos`
--
ALTER TABLE `tipos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `transportistas`
--
ALTER TABLE `transportistas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bultos`
--
ALTER TABLE `bultos`
  ADD CONSTRAINT `bultos_ibfk_1` FOREIGN KEY (`envio`) REFERENCES `envios` (`id`);

--
-- Filtros para la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `clientes_ibfk_1` FOREIGN KEY (`usuario`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `envios`
--
ALTER TABLE `envios`
  ADD CONSTRAINT `envios_ibfk_1` FOREIGN KEY (`cliente`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `envios_ibfk_2` FOREIGN KEY (`estado`) REFERENCES `estados` (`id`),
  ADD CONSTRAINT `envios_ibfk_3` FOREIGN KEY (`transportista`) REFERENCES `transportistas` (`id`);

--
-- Filtros para la tabla `incidencias`
--
ALTER TABLE `incidencias`
  ADD CONSTRAINT `incidencias_ibfk_1` FOREIGN KEY (`envio`) REFERENCES `envios` (`id`);

--
-- Filtros para la tabla `transportistas`
--
ALTER TABLE `transportistas`
  ADD CONSTRAINT `transportistas_ibfk_1` FOREIGN KEY (`usuario`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`tipo`) REFERENCES `tipos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
