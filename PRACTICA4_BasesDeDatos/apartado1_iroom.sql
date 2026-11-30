-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 30-11-2026 a las 09:30:27
-- Versión del servidor: 8.4.13-0ubuntu0.26.04.2
-- Versión de PHP: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `iroom`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoriaEquipo`
--

CREATE TABLE `categoriaEquipo` (
  `id` int NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoriaEquipo`
--

INSERT INTO `categoriaEquipo` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Ambiental', 'Sensores de temperatura, humedad y luz'),
(2, 'Seguridad', 'Sensores de movimiento y puertas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `concentrador`
--

CREATE TABLE `concentrador` (
  `id` int NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `clave_externa` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `gisLatitud` decimal(9,6) DEFAULT NULL,
  `gisLongitud` decimal(9,6) DEFAULT NULL,
  `macAddress` varchar(17) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `numeroSerie` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `categoriaEqId` int NOT NULL,
  `ipAddress` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ipPort` int DEFAULT NULL,
  `accessURL` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `parametro`
--

CREATE TABLE `parametro` (
  `id` int NOT NULL,
  `categoriaEqId` int NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `periodicidad` int DEFAULT NULL,
  `unidades` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `umbralUp1` decimal(10,2) NOT NULL,
  `umbralUp2` decimal(10,2) NOT NULL,
  `umbralUp3` decimal(10,2) NOT NULL,
  `umbralUp4` decimal(10,2) NOT NULL,
  `umbralDown1` decimal(10,2) NOT NULL,
  `umbralDown2` decimal(10,2) NOT NULL,
  `umbralDown3` decimal(10,2) NOT NULL,
  `umbralDown4` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sensor`
--

CREATE TABLE `sensor` (
  `id` int NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `clave_externa` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `gisLatitud` decimal(9,6) DEFAULT NULL,
  `gisLongitud` decimal(9,6) DEFAULT NULL,
  `num` int DEFAULT NULL,
  `macAddress` varchar(17) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `numeroSerie` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `concentradorId` int NOT NULL,
  `categoriaEqId` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoriaEquipo`
--
ALTER TABLE `categoriaEquipo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `concentrador`
--
ALTER TABLE `concentrador`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoriaEqId` (`categoriaEqId`);

--
-- Indices de la tabla `parametro`
--
ALTER TABLE `parametro`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoriaEqId` (`categoriaEqId`);

--
-- Indices de la tabla `sensor`
--
ALTER TABLE `sensor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `concentradorId` (`concentradorId`),
  ADD KEY `categoriaEqId` (`categoriaEqId`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `concentrador`
--
ALTER TABLE `concentrador`
  ADD CONSTRAINT `concentrador_ibfk_1` FOREIGN KEY (`categoriaEqId`) REFERENCES `categoriaEquipo` (`id`);

--
-- Filtros para la tabla `parametro`
--
ALTER TABLE `parametro`
  ADD CONSTRAINT `parametro_ibfk_1` FOREIGN KEY (`categoriaEqId`) REFERENCES `categoriaEquipo` (`id`);

--
-- Filtros para la tabla `sensor`
--
ALTER TABLE `sensor`
  ADD CONSTRAINT `sensor_ibfk_1` FOREIGN KEY (`concentradorId`) REFERENCES `concentrador` (`id`),
  ADD CONSTRAINT `sensor_ibfk_2` FOREIGN KEY (`categoriaEqId`) REFERENCES `categoriaEquipo` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
