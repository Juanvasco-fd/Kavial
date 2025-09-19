-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 23-08-2025 a las 01:02:18
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `kavial`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivos_mensaje`
--

CREATE TABLE `archivos_mensaje` (
  `id_archivo` bigint(20) UNSIGNED NOT NULL,
  `id_mensaje` bigint(20) UNSIGNED NOT NULL,
  `tipo` enum('IMAGEN','AUDIO','VIDEO','DOCUMENTO') NOT NULL,
  `url` varchar(255) NOT NULL,
  `peso_bytes` int(10) UNSIGNED DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `fecha_subida` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivos_mensaje`
--

INSERT INTO `archivos_mensaje` (`id_archivo`, `id_mensaje`, `tipo`, `url`, `peso_bytes`, `metadata`, `fecha_subida`) VALUES
(1, 2, 'IMAGEN', 'https://ejemplo.com/fotos/choque1.jpg', 523000, NULL, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivos_reporte`
--

CREATE TABLE `archivos_reporte` (
  `id_archivo` bigint(20) UNSIGNED NOT NULL,
  `id_reporte` bigint(20) UNSIGNED NOT NULL,
  `tipo` enum('IMAGEN','AUDIO','VIDEO','DOCUMENTO') NOT NULL,
  `url` varchar(255) NOT NULL,
  `fecha_subida` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivos_reporte`
--

INSERT INTO `archivos_reporte` (`id_archivo`, `id_reporte`, `tipo`, `url`, `fecha_subida`) VALUES
(1, 1, 'IMAGEN', 'https://ejemplo.com/fotos/choque_reporte.jpg', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentarios_reporte`
--

CREATE TABLE `comentarios_reporte` (
  `id_comentario` bigint(20) UNSIGNED NOT NULL,
  `id_reporte` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `texto` text NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `comentarios_reporte`
--

INSERT INTO `comentarios_reporte` (`id_comentario`, `id_reporte`, `id_usuario`, `texto`, `fecha`) VALUES
(1, 1, 1, 'Gracias por el reporte, policía ya informada.', '2025-08-22 22:56:08'),
(2, 1, 2, 'Tomen la vía por la 33 como alterna.', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `destinos`
--

CREATE TABLE `destinos` (
  `id_destino` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `latitud` decimal(10,7) NOT NULL,
  `longitud` decimal(10,7) NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `destinos`
--

INSERT INTO `destinos` (`id_destino`, `id_usuario`, `nombre`, `latitud`, `longitud`, `fecha_creacion`) VALUES
(1, 2, 'Casa', 6.2450000, -75.5700000, '2025-08-22 22:56:08'),
(2, 2, 'Trabajo', 6.2490000, -75.5650000, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupos`
--

CREATE TABLE `grupos` (
  `id_grupo` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `tipo` enum('GENERAL','ACCIDENTES','TRAFICO','DERRUMBES','SOCIAL','OTRO') DEFAULT 'GENERAL',
  `privado` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `grupos`
--

INSERT INTO `grupos` (`id_grupo`, `nombre`, `descripcion`, `tipo`, `privado`, `fecha_creacion`) VALUES
(1, 'Accidentes Medellín', 'Reportes en tiempo real en Medellín', 'ACCIDENTES', 0, '2025-08-22 22:56:08'),
(2, 'Social KAVIAL', 'Grupo general para la comunidad', 'SOCIAL', 0, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mantenimientos`
--

CREATE TABLE `mantenimientos` (
  `id_mantenimiento` bigint(20) UNSIGNED NOT NULL,
  `id_vehiculo` int(10) UNSIGNED NOT NULL,
  `tipo` enum('SOAT','TECNOMECANICA','ACEITE','LLANTAS','OTRO') NOT NULL,
  `fecha_programada` date DEFAULT NULL,
  `fecha_realizada` date DEFAULT NULL,
  `km_programado` int(10) UNSIGNED DEFAULT NULL,
  `km_realizado` int(10) UNSIGNED DEFAULT NULL,
  `estado` enum('PENDIENTE','HECHO','VENCIDO') DEFAULT 'PENDIENTE',
  `nota` varchar(255) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mantenimientos`
--

INSERT INTO `mantenimientos` (`id_mantenimiento`, `id_vehiculo`, `tipo`, `fecha_programada`, `fecha_realizada`, `km_programado`, `km_realizado`, `estado`, `nota`, `fecha_creacion`) VALUES
(1, 1, 'SOAT', '2025-09-11', NULL, NULL, NULL, 'PENDIENTE', 'SOAT por vencer', '2025-08-22 22:56:08'),
(2, 1, 'TECNOMECANICA', '2025-10-06', NULL, NULL, NULL, 'PENDIENTE', 'Tecnomecánica próxima', '2025-08-22 22:56:08'),
(3, 1, 'ACEITE', NULL, NULL, NULL, NULL, 'PENDIENTE', 'Cambio a los 75.000 km', '2025-08-22 22:56:08'),
(4, 1, 'LLANTAS', NULL, NULL, NULL, NULL, 'PENDIENTE', 'Revisar desgaste', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `id_mensaje` bigint(20) UNSIGNED NOT NULL,
  `id_grupo` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `texto` text DEFAULT NULL,
  `tipo` enum('TEXTO','SISTEMA') DEFAULT 'TEXTO',
  `id_mensaje_responde` bigint(20) UNSIGNED DEFAULT NULL,
  `editado` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_edicion` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mensajes`
--

INSERT INTO `mensajes` (`id_mensaje`, `id_grupo`, `id_usuario`, `texto`, `tipo`, `id_mensaje_responde`, `editado`, `fecha_creacion`, `fecha_edicion`) VALUES
(1, 1, 1, 'Bienvenidos al grupo de Accidentes Medellín.', 'TEXTO', NULL, 0, '2025-08-22 22:56:08', NULL),
(2, 1, 2, 'Acabo de ver un choque leve en la Av. 10, tráfico lento.', 'TEXTO', NULL, 0, '2025-08-22 22:56:08', NULL),
(3, 1, 1, '¿Hay heridos? ¿Alguna vía alterna?', 'TEXTO', 2, 0, '2025-08-22 22:56:08', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id_notificacion` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `tipo` enum('MANTENIMIENTO','REPORTE','MENSAJE','SISTEMA') NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `cuerpo` varchar(255) DEFAULT NULL,
  `relacionado_tipo` enum('NINGUNO','REPORTE','MANTENIMIENTO','MENSAJE') DEFAULT 'NINGUNO',
  `relacionado_id` bigint(20) UNSIGNED DEFAULT NULL,
  `leido` tinyint(1) NOT NULL DEFAULT 0,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notificaciones`
--

INSERT INTO `notificaciones` (`id_notificacion`, `id_usuario`, `tipo`, `titulo`, `cuerpo`, `relacionado_tipo`, `relacionado_id`, `leido`, `fecha`) VALUES
(1, 2, 'MANTENIMIENTO', 'SOAT por vencer', 'Tu SOAT vence pronto. Renueva a tiempo.', 'MANTENIMIENTO', 1, 0, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publicidad`
--

CREATE TABLE `publicidad` (
  `id_publicidad` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `tipo` enum('BANNER','POPUP','VIDEO') DEFAULT 'BANNER',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publicidad`
--

INSERT INTO `publicidad` (`id_publicidad`, `titulo`, `descripcion`, `imagen_url`, `link_url`, `tipo`, `fecha_inicio`, `fecha_fin`, `estado`, `fecha_creacion`) VALUES
(1, 'SOAT Seguros', 'Renueva tu SOAT con 10% de descuento', 'https://ejemplo.com/banners/soat.jpg', 'https://aseguradora.example/soat', 'BANNER', '2025-08-22', '2025-10-21', 'activo', '2025-08-22 22:56:08'),
(2, 'Taller Rápido', 'Cambio de aceite y revisión en 30 minutos', 'https://ejemplo.com/banners/taller.jpg', 'https://taller.example', 'BANNER', '2025-08-22', '2025-11-20', 'activo', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reacciones_mensaje`
--

CREATE TABLE `reacciones_mensaje` (
  `id_reaccion` bigint(20) UNSIGNED NOT NULL,
  `id_mensaje` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `tipo` enum('LIKE','LOVE','APLAUSO','CARITA_TRISTE','CARITA_FELIZ') NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reacciones_mensaje`
--

INSERT INTO `reacciones_mensaje` (`id_reaccion`, `id_mensaje`, `id_usuario`, `tipo`, `fecha`) VALUES
(1, 2, 1, 'LIKE', '2025-08-22 22:56:08'),
(2, 2, 2, 'APLAUSO', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id_reporte` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `tipo` enum('ACCIDENTE','TRAFICO','DERRUMBE','PELIGRO','OTRO') NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `latitud` decimal(10,7) NOT NULL,
  `longitud` decimal(10,7) NOT NULL,
  `estado` enum('ACTIVO','RESUELTO','DESCARTADO') DEFAULT 'ACTIVO',
  `fecha_reporte` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reportes`
--

INSERT INTO `reportes` (`id_reporte`, `id_usuario`, `tipo`, `titulo`, `descripcion`, `latitud`, `longitud`, `estado`, `fecha_reporte`) VALUES
(1, 2, 'ACCIDENTE', 'Choque leve en Av. 10', 'Dos vehículos, sin heridos', 6.2518400, -75.5635900, 'ACTIVO', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` tinyint(3) UNSIGNED NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`) VALUES
(1, 'ADMIN'),
(4, 'ALCALDIA'),
(3, 'POLICIA'),
(2, 'USUARIO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `id_ruta` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `origen_lat` decimal(10,7) NOT NULL,
  `origen_lng` decimal(10,7) NOT NULL,
  `destino_lat` decimal(10,7) NOT NULL,
  `destino_lng` decimal(10,7) NOT NULL,
  `distancia_km` decimal(8,2) DEFAULT NULL,
  `duracion_min` int(10) UNSIGNED DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rutas`
--

INSERT INTO `rutas` (`id_ruta`, `id_usuario`, `origen_lat`, `origen_lng`, `destino_lat`, `destino_lng`, `distancia_km`, `duracion_min`, `fecha_creacion`) VALUES
(1, 2, 6.2450000, -75.5700000, 6.2490000, -75.5650000, 5.20, 15, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `id_rol` tinyint(3) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `id_rol`, `nombre`, `correo`, `contrasena`, `telefono`, `fecha_registro`) VALUES
(1, 1, 'Admin KAVIAL', 'admin@kavial.com', '0a5bc3e342432f1bad92ffd51b785343ec72906cdba6a26131060b008e786656', '3000000000', '2025-08-22 22:56:08'),
(2, 2, 'Dani', 'dani@kavial.com', 'e134427cdcd6a2c8e1fe19b787a3c27d2bc53b2ed5b1becbf6b2065b0fbb941b', '3001234567', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios_grupos`
--

CREATE TABLE `usuarios_grupos` (
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `id_grupo` int(10) UNSIGNED NOT NULL,
  `rol_en_grupo` enum('MIEMBRO','MODERADOR','ADMIN') DEFAULT 'MIEMBRO',
  `fecha_union` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios_grupos`
--

INSERT INTO `usuarios_grupos` (`id_usuario`, `id_grupo`, `rol_en_grupo`, `fecha_union`) VALUES
(1, 1, 'ADMIN', '2025-08-22 22:56:08'),
(2, 1, 'MIEMBRO', '2025-08-22 22:56:08'),
(2, 2, 'MIEMBRO', '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id_vehiculo` int(10) UNSIGNED NOT NULL,
  `id_usuario` int(10) UNSIGNED NOT NULL,
  `placa` varchar(10) NOT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `anio` smallint(5) UNSIGNED DEFAULT NULL,
  `km_actual` int(10) UNSIGNED DEFAULT 0,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id_vehiculo`, `id_usuario`, `placa`, `marca`, `modelo`, `anio`, `km_actual`, `fecha_registro`) VALUES
(1, 2, 'ABC123', 'Chevrolet', 'Spark', 2019, 73500, '2025-08-22 22:56:08');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `v_mantenimientos_por_vencer_30dias`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `v_mantenimientos_por_vencer_30dias` (
`id_mantenimiento` bigint(20) unsigned
,`id_vehiculo` int(10) unsigned
,`tipo` enum('SOAT','TECNOMECANICA','ACEITE','LLANTAS','OTRO')
,`fecha_programada` date
,`fecha_realizada` date
,`km_programado` int(10) unsigned
,`km_realizado` int(10) unsigned
,`estado` enum('PENDIENTE','HECHO','VENCIDO')
,`nota` varchar(255)
,`fecha_creacion` timestamp
,`dias_para_vencer` int(7)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `v_mantenimientos_por_vencer_30dias`
--
DROP TABLE IF EXISTS `v_mantenimientos_por_vencer_30dias`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_mantenimientos_por_vencer_30dias`  AS SELECT `m`.`id_mantenimiento` AS `id_mantenimiento`, `m`.`id_vehiculo` AS `id_vehiculo`, `m`.`tipo` AS `tipo`, `m`.`fecha_programada` AS `fecha_programada`, `m`.`fecha_realizada` AS `fecha_realizada`, `m`.`km_programado` AS `km_programado`, `m`.`km_realizado` AS `km_realizado`, `m`.`estado` AS `estado`, `m`.`nota` AS `nota`, `m`.`fecha_creacion` AS `fecha_creacion`, to_days(`m`.`fecha_programada`) - to_days(curdate()) AS `dias_para_vencer` FROM `mantenimientos` AS `m` WHERE `m`.`fecha_programada` is not null AND `m`.`estado` = 'PENDIENTE' AND `m`.`fecha_programada` <= curdate() + interval 30 day ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `archivos_mensaje`
--
ALTER TABLE `archivos_mensaje`
  ADD PRIMARY KEY (`id_archivo`),
  ADD KEY `idx_archivos_mensaje` (`id_mensaje`,`tipo`);

--
-- Indices de la tabla `archivos_reporte`
--
ALTER TABLE `archivos_reporte`
  ADD PRIMARY KEY (`id_archivo`),
  ADD KEY `id_reporte` (`id_reporte`);

--
-- Indices de la tabla `comentarios_reporte`
--
ALTER TABLE `comentarios_reporte`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `idx_comentarios_reporte_fecha` (`id_reporte`,`fecha`);

--
-- Indices de la tabla `destinos`
--
ALTER TABLE `destinos`
  ADD PRIMARY KEY (`id_destino`),
  ADD KEY `idx_destinos_usuario` (`id_usuario`);

--
-- Indices de la tabla `grupos`
--
ALTER TABLE `grupos`
  ADD PRIMARY KEY (`id_grupo`);

--
-- Indices de la tabla `mantenimientos`
--
ALTER TABLE `mantenimientos`
  ADD PRIMARY KEY (`id_mantenimiento`),
  ADD KEY `idx_mantenimientos_vehiculo` (`id_vehiculo`,`tipo`,`estado`),
  ADD KEY `idx_mantenimientos_programados` (`fecha_programada`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`id_mensaje`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_mensaje_responde` (`id_mensaje_responde`),
  ADD KEY `idx_mensajes_grupo_fecha` (`id_grupo`,`fecha_creacion`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id_notificacion`),
  ADD KEY `idx_notificaciones_usuario_fecha` (`id_usuario`,`fecha`);

--
-- Indices de la tabla `publicidad`
--
ALTER TABLE `publicidad`
  ADD PRIMARY KEY (`id_publicidad`),
  ADD KEY `idx_publicidad_estado_fecha` (`estado`,`fecha_inicio`,`fecha_fin`);

--
-- Indices de la tabla `reacciones_mensaje`
--
ALTER TABLE `reacciones_mensaje`
  ADD PRIMARY KEY (`id_reaccion`),
  ADD UNIQUE KEY `uq_reaccion_unica` (`id_mensaje`,`id_usuario`,`tipo`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id_reporte`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `idx_reportes_tipo_fecha` (`tipo`,`fecha_reporte`),
  ADD KEY `idx_reportes_geo_fecha` (`latitud`,`longitud`,`fecha_reporte`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id_ruta`),
  ADD KEY `idx_rutas_usuario_fecha` (`id_usuario`,`fecha_creacion`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD UNIQUE KEY `telefono` (`telefono`),
  ADD KEY `id_rol` (`id_rol`);

--
-- Indices de la tabla `usuarios_grupos`
--
ALTER TABLE `usuarios_grupos`
  ADD PRIMARY KEY (`id_usuario`,`id_grupo`),
  ADD KEY `id_grupo` (`id_grupo`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id_vehiculo`),
  ADD UNIQUE KEY `placa` (`placa`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `archivos_mensaje`
--
ALTER TABLE `archivos_mensaje`
  MODIFY `id_archivo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `archivos_reporte`
--
ALTER TABLE `archivos_reporte`
  MODIFY `id_archivo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `comentarios_reporte`
--
ALTER TABLE `comentarios_reporte`
  MODIFY `id_comentario` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `destinos`
--
ALTER TABLE `destinos`
  MODIFY `id_destino` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `grupos`
--
ALTER TABLE `grupos`
  MODIFY `id_grupo` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `mantenimientos`
--
ALTER TABLE `mantenimientos`
  MODIFY `id_mantenimiento` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `id_mensaje` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id_notificacion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `publicidad`
--
ALTER TABLE `publicidad`
  MODIFY `id_publicidad` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `reacciones_mensaje`
--
ALTER TABLE `reacciones_mensaje`
  MODIFY `id_reaccion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id_reporte` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id_ruta` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id_vehiculo` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `archivos_mensaje`
--
ALTER TABLE `archivos_mensaje`
  ADD CONSTRAINT `archivos_mensaje_ibfk_1` FOREIGN KEY (`id_mensaje`) REFERENCES `mensajes` (`id_mensaje`) ON DELETE CASCADE;

--
-- Filtros para la tabla `archivos_reporte`
--
ALTER TABLE `archivos_reporte`
  ADD CONSTRAINT `archivos_reporte_ibfk_1` FOREIGN KEY (`id_reporte`) REFERENCES `reportes` (`id_reporte`) ON DELETE CASCADE;

--
-- Filtros para la tabla `comentarios_reporte`
--
ALTER TABLE `comentarios_reporte`
  ADD CONSTRAINT `comentarios_reporte_ibfk_1` FOREIGN KEY (`id_reporte`) REFERENCES `reportes` (`id_reporte`) ON DELETE CASCADE,
  ADD CONSTRAINT `comentarios_reporte_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `destinos`
--
ALTER TABLE `destinos`
  ADD CONSTRAINT `destinos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `mantenimientos`
--
ALTER TABLE `mantenimientos`
  ADD CONSTRAINT `mantenimientos_ibfk_1` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculos` (`id_vehiculo`) ON DELETE CASCADE;

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`id_grupo`) REFERENCES `grupos` (`id_grupo`) ON DELETE CASCADE,
  ADD CONSTRAINT `mensajes_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `mensajes_ibfk_3` FOREIGN KEY (`id_mensaje_responde`) REFERENCES `mensajes` (`id_mensaje`) ON DELETE SET NULL;

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reacciones_mensaje`
--
ALTER TABLE `reacciones_mensaje`
  ADD CONSTRAINT `reacciones_mensaje_ibfk_1` FOREIGN KEY (`id_mensaje`) REFERENCES `mensajes` (`id_mensaje`) ON DELETE CASCADE,
  ADD CONSTRAINT `reacciones_mensaje_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `reportes_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD CONSTRAINT `rutas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);

--
-- Filtros para la tabla `usuarios_grupos`
--
ALTER TABLE `usuarios_grupos`
  ADD CONSTRAINT `usuarios_grupos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuarios_grupos_ibfk_2` FOREIGN KEY (`id_grupo`) REFERENCES `grupos` (`id_grupo`) ON DELETE CASCADE;

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `vehiculos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
