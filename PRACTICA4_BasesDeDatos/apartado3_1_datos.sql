-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 01-12-2026 a las 16:10:56
-- Versión del servidor: 8.4.13-0ubuntu0.26.04.2
-- Versión de PHP: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
SET FOREIGN_KEY_CHECKS = 0;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `iroom`
--

--
-- Volcado de datos para la tabla `alarma`
--

INSERT INTO `alarma` (`id`, `sensorId`, `criticidad`, `tipo`, `texto`, `estado`, `fechaActivacion`, `fechaAck`, `fechaCese`, `tipoCese`) VALUES
(1, 1, 1, 'Umbral superior', 'Temperatura por encima de 26 C', 'Cesada', '2026-11-30 14:00:00', '2026-11-30 14:05:00', '2026-11-30 15:00:00', 'Automatico'),
(2, 2, 1, 'Umbral inferior', 'Humedad por debajo de 30 %', 'Reconocida', '2026-11-30 14:00:00', '2026-11-30 14:10:00', NULL, NULL),
(3, 3, 2, 'Umbral superior', 'Luz por encima de 800 lux', 'Activa', '2026-11-30 14:00:00', NULL, NULL, NULL),
(4, 4, 1, 'Umbral inferior', 'Temperatura por debajo de 18 C', 'Activa', '2026-11-30 08:00:00', NULL, NULL, NULL);

--
-- Volcado de datos para la tabla `capturaImagen`
--

INSERT INTO `capturaImagen` (`id`, `imagen`, `tamanoX`, `tamanoY`, `resolucion`, `fecha`, `parametroId`, `sensorId`) VALUES
(1, 0x616c63616c612e6a7067, 800, 500, 72, '2026-11-30 12:00:00', 3, 3),
(2, 0x6d61647269642e6a7067, 800, 500, 72, '2026-11-30 12:00:00', 3, 5);

--
-- Volcado de datos para la tabla `capturaValor`
--

INSERT INTO `capturaValor` (`id`, `valor`, `sensorId`, `fecha`, `parametroId`) VALUES
(1, 22.5000, 1, '2026-11-30 08:00:00', 1),
(2, 27.8000, 1, '2026-11-30 14:00:00', 1),
(3, 45.0000, 2, '2026-11-30 08:00:00', 2),
(4, 25.0000, 2, '2026-11-30 14:00:00', 2),
(5, 450.0000, 3, '2026-11-30 08:00:00', 3),
(6, 950.0000, 3, '2026-11-30 14:00:00', 3),
(7, 16.2000, 4, '2026-11-30 08:00:00', 1),
(8, 21.0000, 4, '2026-11-30 14:00:00', 1);

--
-- Volcado de datos para la tabla `concentrador`
--

INSERT INTO `concentrador` (`id`, `nombre`, `descripcion`, `clave_externa`, `gisLatitud`, `gisLongitud`, `macAddress`, `numeroSerie`, `categoriaEqId`, `ipAddress`, `ipPort`, `accessURL`) VALUES
(1, 'CONC-ALCALA', 'Concentrador de Alcala de Henares', 'EXT-C001', 40.482300, -3.363500, '00:1A:2B:3C:4D:01', 'SN-C-0001', 1, '192.168.1.10', 8080, 'http://192.168.1.10:8080'),
(2, 'CONC-MADRID', 'Concentrador de Madrid', 'EXT-C002', 40.416775, -3.703790, '00:1A:2B:3C:4D:02', 'SN-C-0002', 1, '192.168.1.11', 8080, 'http://192.168.1.11:8080');

--
-- Volcado de datos para la tabla `parametro`
--

INSERT INTO `parametro` (`id`, `categoriaEqId`, `nombre`, `descripcion`, `periodicidad`, `unidades`, `umbralUp1`, `umbralUp2`, `umbralUp3`, `umbralUp4`, `umbralDown1`, `umbralDown2`, `umbralDown3`, `umbralDown4`) VALUES
(1, 1, 'Temperatura', 'Temperatura del aire', 60, 'C', 26.00, 28.00, 30.00, 35.00, 18.00, 16.00, 14.00, 10.00),
(2, 1, 'Humedad', 'Humedad relativa', 300, '%', 60.00, 70.00, 80.00, 90.00, 30.00, 25.00, 20.00, 15.00),
(3, 1, 'Luz', 'Nivel de iluminacion', 60, 'lux', 800.00, 1000.00, 1500.00, 2000.00, 100.00, 50.00, 20.00, 0.00),
(4, 1, 'Ruido', 'Nivel de ruido', 60, 'dB', 55.00, 65.00, 75.00, 85.00, 0.00, 0.00, 0.00, 0.00);

--
-- Volcado de datos para la tabla `sensor`
--

INSERT INTO `sensor` (`id`, `nombre`, `descripcion`, `clave_externa`, `gisLatitud`, `gisLongitud`, `num`, `macAddress`, `numeroSerie`, `concentradorId`, `categoriaEqId`) VALUES
(1, 'TEMP-ALC', 'Sensor de temperatura de Alcala', 'EXT-S001', 40.482300, -3.363500, 1, '00:1A:2B:3C:5E:01', 'SN-S-0001', 1, 1),
(2, 'HUM-ALC', 'Sensor de humedad de Alcala', 'EXT-S002', 40.482300, -3.363500, 2, '00:1A:2B:3C:5E:02', 'SN-S-0002', 1, 1),
(3, 'LUZ-ALC', 'Sensor de luz de Alcala', 'EXT-S003', 40.482300, -3.363500, 3, '00:1A:2B:3C:5E:03', 'SN-S-0003', 1, 1),
(4, 'TEMP-MAD', 'Sensor de temperatura de Madrid', 'EXT-S004', 40.416775, -3.703790, 1, '00:1A:2B:3C:5E:04', 'SN-S-0004', 2, 1),
(5, 'MOV-MAD', 'Sensor de movimiento de Madrid', 'EXT-S005', 40.416775, -3.703790, 2, '00:1A:2B:3C:5E:05', 'SN-S-0005', 2, 2);
SET FOREIGN_KEY_CHECKS = 1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
