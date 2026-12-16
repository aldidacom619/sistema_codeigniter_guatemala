-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: db
-- Tiempo de generación: 29-03-2026 a las 16:11:36
-- Versión del servidor: 8.0.34
-- Versión de PHP: 8.2.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_proyecto_code4`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_addresses`
--

CREATE TABLE `sma_addresses` (
  `id` int NOT NULL,
  `company_id` int NOT NULL,
  `line1` varchar(50) NOT NULL,
  `line2` varchar(50) DEFAULT NULL,
  `city` varchar(25) NOT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `state` varchar(25) NOT NULL,
  `country` varchar(50) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_adjustments`
--

CREATE TABLE `sma_adjustments` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `note` text,
  `attachment` varchar(55) DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `count_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_adjustments`
--

INSERT INTO `sma_adjustments` (`id`, `date`, `reference_no`, `warehouse_id`, `note`, `attachment`, `created_by`, `updated_by`, `updated_at`, `count_id`) VALUES
(1, '2024-09-28 18:01:00', '2024/09/0001', 1, '', NULL, 5, NULL, NULL, NULL),
(2, '2025-09-18 19:50:00', '2025/09/0002', 1, '', NULL, 5, NULL, NULL, NULL),
(3, '2025-09-21 00:34:00', '2025/09/0003', 1, '', NULL, 5, NULL, NULL, NULL),
(4, '2025-09-23 01:52:00', '2025/09/0004', 1, '', NULL, 5, NULL, NULL, NULL),
(5, '2025-09-23 01:53:00', '2025/09/0005', 1, '', NULL, 5, NULL, NULL, NULL),
(6, '2025-09-23 01:54:00', '2025/09/0006', 1, '', NULL, 5, NULL, NULL, NULL),
(7, '2025-09-23 09:22:00', 'AJUSTES', 1, '&lt;p&gt;EJEMPLO AJUSTES&lt;&sol;p&gt;', NULL, 3, NULL, NULL, NULL),
(8, '2025-09-23 20:39:00', '2025/09/0007', 1, '', NULL, 3, NULL, NULL, NULL),
(9, '2025-09-27 17:56:00', 'AJUSTES DE PRUEBAS', 1, '', NULL, 3, NULL, NULL, NULL),
(10, '2025-09-28 17:05:00', '2025/09/0009', 1, '', NULL, 3, NULL, NULL, NULL),
(11, '2025-09-28 17:52:00', 'PRUEBA 6', 1, '', NULL, 3, NULL, NULL, NULL),
(12, '2025-12-06 16:06:00', '2025/12/0010', 1, '', NULL, 3, NULL, NULL, NULL),
(13, '2025-12-06 17:49:21', '2025/12/0011', 1, '', NULL, 4, NULL, NULL, NULL),
(14, '2025-12-06 18:28:37', '2025/12/0012', 1, '', NULL, 4, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_adjustment_items`
--

CREATE TABLE `sma_adjustment_items` (
  `id` int NOT NULL,
  `adjustment_id` int NOT NULL,
  `product_id` int NOT NULL,
  `option_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `type` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_adjustment_items`
--

INSERT INTO `sma_adjustment_items` (`id`, `adjustment_id`, `product_id`, `option_id`, `quantity`, `warehouse_id`, `serial_no`, `type`) VALUES
(2, 1, 3, 2, 12.0000, 1, '', 'subtraction'),
(3, 2, 3, 2, 12.0000, 1, '', 'addition'),
(4, 3, 3, NULL, 10.0000, 1, '', 'addition'),
(5, 4, 3, NULL, 20.0000, 1, '', 'subtraction'),
(6, 5, 3, NULL, 10.0000, 1, '', 'addition'),
(7, 6, 3, NULL, 10.0000, 1, '', 'addition'),
(8, 7, 10, NULL, 500.0000, 1, '', 'addition'),
(9, 7, 12, NULL, 500.0000, 1, '', 'addition'),
(10, 7, 11, NULL, 500.0000, 1, '', 'addition'),
(11, 8, 14, NULL, 200.0000, 1, NULL, 'addition'),
(13, 9, 15, NULL, 500.0000, 1, NULL, 'addition'),
(14, 9, 16, NULL, 500.0000, 1, NULL, 'addition'),
(15, 9, 17, NULL, 1000.0000, 1, NULL, 'addition'),
(16, 9, 18, NULL, 2000.0000, 1, NULL, 'addition'),
(17, 10, 19, NULL, 1000.0000, 1, NULL, 'addition'),
(18, 11, 20, NULL, 1000.0000, 1, NULL, 'addition'),
(19, 12, 24, NULL, 12.0000, 1, NULL, 'addition'),
(20, 13, 25, NULL, 20.0000, 1, NULL, 'addition'),
(21, 13, 26, NULL, 20.0000, 1, NULL, 'addition'),
(22, 13, 27, NULL, 20.0000, 1, NULL, 'addition'),
(23, 14, 28, NULL, 20.0000, 1, NULL, 'addition');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_attachments`
--

CREATE TABLE `sma_attachments` (
  `id` int NOT NULL,
  `subject_id` int NOT NULL,
  `subject_type` varchar(55) NOT NULL,
  `file_name` varchar(100) NOT NULL,
  `orig_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_brands`
--

CREATE TABLE `sma_brands` (
  `id` int NOT NULL,
  `code` varchar(20) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `image` varchar(50) DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_brands`
--

INSERT INTO `sma_brands` (`id`, `code`, `name`, `image`, `slug`, `description`) VALUES
(1, 'D1', 'General', NULL, 'general', 'General'),
(2, 'D2', 'Infarma', NULL, 'infarma', 'Infarma'),
(3, 'D3', 'Pharmadel', NULL, 'pharmadel', 'Pharmadel');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_calendar`
--

CREATE TABLE `sma_calendar` (
  `id` int NOT NULL,
  `title` varchar(55) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `start` datetime NOT NULL,
  `end` datetime DEFAULT NULL,
  `color` varchar(7) NOT NULL,
  `user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_captcha`
--

CREATE TABLE `sma_captcha` (
  `captcha_id` bigint UNSIGNED NOT NULL,
  `captcha_time` int UNSIGNED NOT NULL,
  `ip_address` varchar(16) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '0',
  `word` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_categories`
--

CREATE TABLE `sma_categories` (
  `id` int NOT NULL,
  `code` varchar(55) NOT NULL,
  `name` varchar(55) NOT NULL,
  `image` varchar(55) DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_categories`
--

INSERT INTO `sma_categories` (`id`, `code`, `name`, `image`, `parent_id`, `slug`, `description`) VALUES
(1, 'C1', 'General ', 'no_image.png', 0, 'general', 'Productos en general'),
(3, 'C2', 'Antibioticos', 'no_image.png', 0, 'antibioticos', 'Antibioticos'),
(4, 'C3', 'Analgesicos', 'no_image.png', 0, 'analgesicos', 'Analgesicos'),
(5, 'C6', 'OTROS', 'no_image.png', 0, 'otros', 'OTROS'),
(6, 'C5', 'LIMPIEZA', 'no_image.png', 0, 'limpieza', 'LIMPIEZA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_combo_items`
--

CREATE TABLE `sma_combo_items` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `item_code` varchar(20) NOT NULL,
  `quantity` decimal(12,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_companies`
--

CREATE TABLE `sma_companies` (
  `id` int NOT NULL,
  `group_id` int UNSIGNED DEFAULT NULL,
  `group_name` varchar(20) NOT NULL,
  `customer_group_id` int DEFAULT NULL,
  `customer_group_name` varchar(100) DEFAULT NULL,
  `name` varchar(55) NOT NULL,
  `company` varchar(255) NOT NULL,
  `vat_no` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(55) DEFAULT NULL,
  `state` varchar(55) DEFAULT NULL,
  `postal_code` varchar(8) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `cf1` varchar(100) DEFAULT NULL,
  `cf2` varchar(100) DEFAULT NULL,
  `cf3` varchar(100) DEFAULT NULL,
  `cf4` varchar(100) DEFAULT NULL,
  `cf5` varchar(100) DEFAULT NULL,
  `cf6` varchar(100) DEFAULT NULL,
  `invoice_footer` text,
  `payment_term` int DEFAULT '0',
  `logo` varchar(255) DEFAULT 'logo.png',
  `award_points` int DEFAULT '0',
  `deposit_amount` decimal(25,4) DEFAULT NULL,
  `price_group_id` int DEFAULT NULL,
  `price_group_name` varchar(50) DEFAULT NULL,
  `gst_no` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_companies`
--

INSERT INTO `sma_companies` (`id`, `group_id`, `group_name`, `customer_group_id`, `customer_group_name`, `name`, `company`, `vat_no`, `address`, `city`, `state`, `postal_code`, `country`, `phone`, `email`, `cf1`, `cf2`, `cf3`, `cf4`, `cf5`, `cf6`, `invoice_footer`, `payment_term`, `logo`, `award_points`, `deposit_amount`, `price_group_id`, `price_group_name`, `gst_no`) VALUES
(1, 3, 'customer', 1, 'General', 'Consumidor Final', 'CF', '', 'Ciudad', 'Guatemala', '', '46000', '', '46547575', 'consumidorfinal@gmail.com', '', '', '', '', '', '', NULL, 0, 'logo.png', 0, NULL, NULL, NULL, ''),
(2, 4, 'supplier', NULL, NULL, 'PROVEEDOR GENERAL', 'PROVEEDOR GENERAL', '', '3-15', 'Zona 3', 'Quetzaltenango ', '46050', 'Guatemala', '44445555', 'PROVEEDOR@GMAIL.com', '-', '-', '-', '-', '-', '-', NULL, 0, 'logo.png', 0, NULL, NULL, NULL, ''),
(3, NULL, 'biller', NULL, NULL, 'Juan José Gutierrez', 'DEPOSITO LA CENTRAL', '', '4-22 zona 1', 'Catarina', '', '', 'Guatemala ', '77765954', 'depositolacentral@gmail.com', '', '', '', '', '', '', 'Gracias por su compra, esperamos que regrese pronto.', 0, 'LOGO_LA_CENTRAL.png', 0, NULL, NULL, NULL, ''),
(4, 3, 'customer', 1, 'General', 'Juan Perez', '4444555', '', 'Ciudad', 'Ciudad', '', '', '', '5874698', 'juanperez@gmail.com', '', '', '', '', '', '', NULL, 0, 'logo.png', 0, NULL, 1, 'Default', ''),
(5, 3, 'customer', 4, 'New Customer (+10)', 'MAYORISTA', 'MY', '', '11111111111', 'Guatemala', '', '', '', '11111111111', '', '', '', '', '', '', '', NULL, 0, 'logo.png', 0, NULL, 2, 'mayoreo', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_costing`
--

CREATE TABLE `sma_costing` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `product_id` int DEFAULT NULL,
  `sale_item_id` int NOT NULL,
  `sale_id` int DEFAULT NULL,
  `purchase_item_id` int DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `purchase_net_unit_cost` decimal(25,4) DEFAULT NULL,
  `purchase_unit_cost` decimal(25,4) DEFAULT NULL,
  `sale_net_unit_price` decimal(25,4) NOT NULL,
  `sale_unit_price` decimal(25,4) NOT NULL,
  `quantity_balance` decimal(15,4) DEFAULT NULL,
  `inventory` tinyint(1) DEFAULT '0',
  `overselling` tinyint(1) DEFAULT '0',
  `option_id` int DEFAULT NULL,
  `purchase_id` int DEFAULT NULL,
  `transfer_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_costing`
--

INSERT INTO `sma_costing` (`id`, `date`, `product_id`, `sale_item_id`, `sale_id`, `purchase_item_id`, `quantity`, `purchase_net_unit_cost`, `purchase_unit_cost`, `sale_net_unit_price`, `sale_unit_price`, `quantity_balance`, `inventory`, `overselling`, `option_id`, `purchase_id`, `transfer_id`) VALUES
(7, '2024-09-28', 3, 7, 4, 4, 1.0000, 4.0000, 4.0000, 5.0000, 5.0000, 11.0000, 1, 0, NULL, NULL, NULL),
(8, '2025-09-20', 3, 8, 5, 4, 1.0000, 4.0000, 4.0000, 5.0000, 5.0000, 8.0000, 1, 0, NULL, NULL, NULL),
(9, '2025-09-23', 10, 9, 6, 8, 10.0000, 2.0000, 2.0000, 4.0000, 4.0000, 490.0000, 1, 0, NULL, NULL, NULL),
(10, '2025-09-23', 10, 10, 6, 8, 100.0000, 2.0000, 2.0000, 3.0000, 3.0000, 400.0000, 1, 0, NULL, NULL, NULL),
(11, '2025-09-23', 11, 11, 6, 10, 12.0000, 5.0000, 5.0000, 8.0000, 8.0000, 488.0000, 1, 0, NULL, NULL, NULL),
(17, '2025-09-23', 11, 17, 9, 10, 2.0000, 5.0000, 5.0000, 10.0000, 10.0000, 486.0000, 1, 0, NULL, NULL, NULL),
(18, '2025-09-23', 10, 18, 10, 8, 1.0000, 2.0000, 2.0000, 5.0000, 5.0000, 378.0000, 1, 0, NULL, NULL, NULL),
(20, '2025-09-27', 15, 20, 12, 12, 14.0000, 1.0000, 1.0000, 4.0000, 4.0000, 486.0000, 1, 0, NULL, NULL, NULL),
(21, '2025-09-27', 14, 21, 12, 11, 1.0000, 1.0000, 1.0000, 5.0000, 5.0000, 199.0000, 1, 0, NULL, NULL, NULL),
(25, '2025-09-27', 16, 25, 13, 13, 15.0000, 2.0000, 2.0000, 5.0000, 5.0000, 485.0000, 1, 0, NULL, NULL, NULL),
(26, '2025-09-27', 17, 26, 13, 14, 12.0000, 5.0000, 5.0000, 9.2500, 9.2500, 988.0000, 1, 0, NULL, NULL, NULL),
(27, '2025-09-27', 18, 27, 13, 15, 15.0000, 5.0000, 5.0000, 8.0000, 8.0000, 1985.0000, 1, 0, NULL, NULL, NULL),
(30, '2025-09-27', 15, 30, 14, 12, 2.0000, 1.0000, 1.0000, 5.0000, 5.0000, 484.0000, 1, 0, NULL, NULL, NULL),
(31, '2025-09-27', 16, 31, 14, 13, 5.0000, 2.0000, 2.0000, 6.0000, 6.0000, 480.0000, 1, 0, NULL, NULL, NULL),
(32, '2025-09-23', 10, 32, 7, 8, 12.0000, 2.0000, 2.0000, 4.5000, 4.5000, 367.0000, 1, 0, NULL, NULL, NULL),
(33, '2025-09-23', 16, 33, 7, 13, 4.0000, 2.0000, 2.0000, 6.0000, 6.0000, 476.0000, 1, 0, NULL, NULL, NULL),
(34, '2025-09-23', 15, 34, 7, 12, 10.0000, 1.0000, 1.0000, 4.0000, 4.0000, 474.0000, 1, 0, NULL, NULL, NULL),
(35, '2025-09-23', 18, 35, 7, 15, 15.0000, 5.0000, 5.0000, 8.0000, 8.0000, 1970.0000, 1, 0, NULL, NULL, NULL),
(39, '2025-09-27', 16, 39, 15, 13, 100.0000, 2.0000, 2.0000, 5.0000, 5.0000, 376.0000, 1, 0, NULL, NULL, NULL),
(40, '2025-09-27', 14, 40, 15, 11, 15.0000, 1.0000, 1.0000, 3.0000, 3.0000, 184.0000, 1, 0, NULL, NULL, NULL),
(41, '2025-09-27', 17, 41, 15, 14, 8.0000, 5.0000, 5.0000, 10.0000, 10.0000, 980.0000, 1, 0, NULL, NULL, NULL),
(42, '2025-09-27', 12, 42, 16, 9, 10.0000, 1.0000, 1.0000, 2.5000, 2.5000, 490.0000, 1, 0, NULL, NULL, NULL),
(43, '2025-09-27', 17, 43, 17, 14, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 979.0000, 1, 0, NULL, NULL, NULL),
(44, '2025-09-27', 14, 44, 18, 11, 20.0000, 1.0000, 1.0000, 3.0000, 3.0000, 164.0000, 1, 0, NULL, NULL, NULL),
(45, '2025-09-28', 12, 45, 19, 9, 60.0000, 1.0000, 1.0000, 2.0000, 2.0000, 430.0000, 1, 0, NULL, NULL, NULL),
(48, '2025-09-28', 20, 48, 22, 17, 20.0000, 10.0000, 10.0000, 18.0000, 18.0000, 980.0000, 1, 0, NULL, NULL, NULL),
(49, '2025-09-28', 20, 49, 23, 17, 10.0000, 10.0000, 10.0000, 18.0000, 18.0000, 970.0000, 1, 0, NULL, NULL, NULL),
(50, '2025-09-28', 19, 50, 23, 16, 10.0000, 10.0000, 10.0000, 18.0000, 18.0000, 990.0000, 1, 0, NULL, NULL, NULL),
(51, '2025-09-28', 18, 51, 23, 15, 10.0000, 5.0000, 5.0000, 9.0000, 9.0000, 1960.0000, 1, 0, NULL, NULL, NULL),
(52, '2025-09-28', 19, 52, 24, 16, 1.0000, 10.0000, 10.0000, 20.0000, 20.0000, 989.0000, 1, 0, NULL, NULL, NULL),
(53, '2025-09-28', 19, 53, 25, 16, 10.0000, 10.0000, 10.0000, 18.0000, 18.0000, 979.0000, 1, 0, NULL, NULL, NULL),
(56, '2025-09-28', 12, 56, 27, 9, 6.0000, 1.0000, 1.0000, 3.0000, 3.0000, 424.0000, 1, 0, NULL, NULL, NULL),
(58, '2025-09-28', 12, 58, 28, 9, 4.0000, 1.0000, 1.0000, 2.5000, 2.5000, 420.0000, 1, 0, NULL, NULL, NULL),
(59, '2025-09-28', 19, 59, 26, 16, 9.0000, 10.0000, 10.0000, 18.0000, 18.0000, 970.0000, 1, 0, NULL, NULL, NULL),
(60, '2025-10-02', 15, 60, 29, 12, 1.0000, 1.0000, 1.0000, 5.0000, 5.0000, 473.0000, 1, 0, NULL, NULL, NULL),
(61, '2025-10-02', 15, 61, 29, 12, 1.0000, 1.0000, 1.0000, 5.0000, 5.0000, 473.0000, 1, 0, NULL, NULL, NULL),
(62, '2025-10-09', 14, 62, 30, 11, 1.0000, 1.0000, 1.0000, 5.0000, 5.0000, 163.0000, 1, 0, NULL, NULL, NULL),
(63, '2025-10-09', 12, 63, 30, 9, 1.0000, 1.0000, 1.0000, 3.0000, 3.0000, 419.0000, 1, 0, NULL, NULL, NULL),
(64, '2025-12-06', 24, 64, 31, 18, 3.0000, 2.0000, 2.0000, 8.0000, 8.0000, 9.0000, 1, 0, NULL, NULL, NULL),
(65, '2025-12-06', 27, 65, 32, 21, 1.0000, 7.0000, 7.0000, 12.0000, 12.0000, 19.0000, 1, 0, NULL, NULL, NULL),
(66, '2025-12-06', 25, 66, 33, 19, 1.0000, 6.0000, 6.0000, 9.0000, 9.0000, 19.0000, 1, 0, NULL, NULL, NULL),
(67, '2025-12-15', 27, 67, 34, 21, 1.0000, 7.0000, 7.0000, 12.0000, 12.0000, 18.0000, 1, 0, NULL, NULL, NULL),
(68, '2025-12-15', 27, 68, 35, 21, 1.0000, 7.0000, 7.0000, 12.0000, 12.0000, 17.0000, 1, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_currencies`
--

CREATE TABLE `sma_currencies` (
  `id` int NOT NULL,
  `code` varchar(5) NOT NULL,
  `name` varchar(55) NOT NULL,
  `rate` decimal(12,4) NOT NULL,
  `auto_update` tinyint(1) NOT NULL DEFAULT '0',
  `symbol` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_currencies`
--

INSERT INTO `sma_currencies` (`id`, `code`, `name`, `rate`, `auto_update`, `symbol`) VALUES
(1, 'USD', 'US Dollar', 1.0000, 0, NULL),
(3, 'QTG', 'QUETZAL', 1.0000, 0, 'Q');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_customer_groups`
--

CREATE TABLE `sma_customer_groups` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `percent` int NOT NULL,
  `discount` tinyint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_customer_groups`
--

INSERT INTO `sma_customer_groups` (`id`, `name`, `percent`, `discount`) VALUES
(1, 'General', 0, NULL),
(2, 'Reseller', -5, NULL),
(3, 'Distributor', -15, NULL),
(4, 'New Customer (+10)', 10, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_date_format`
--

CREATE TABLE `sma_date_format` (
  `id` int NOT NULL,
  `js` varchar(20) NOT NULL,
  `php` varchar(20) NOT NULL,
  `sql` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_date_format`
--

INSERT INTO `sma_date_format` (`id`, `js`, `php`, `sql`) VALUES
(1, 'mm-dd-yyyy', 'm-d-Y', '%m-%d-%Y'),
(2, 'mm/dd/yyyy', 'm/d/Y', '%m/%d/%Y'),
(3, 'mm.dd.yyyy', 'm.d.Y', '%m.%d.%Y'),
(4, 'dd-mm-yyyy', 'd-m-Y', '%d-%m-%Y'),
(5, 'dd/mm/yyyy', 'd/m/Y', '%d/%m/%Y'),
(6, 'dd.mm.yyyy', 'd.m.Y', '%d.%m.%Y');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_deliveries`
--

CREATE TABLE `sma_deliveries` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sale_id` int NOT NULL,
  `do_reference_no` varchar(50) NOT NULL,
  `sale_reference_no` varchar(50) NOT NULL,
  `customer` varchar(55) NOT NULL,
  `address` varchar(1000) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `attachment` varchar(50) DEFAULT NULL,
  `delivered_by` varchar(50) DEFAULT NULL,
  `received_by` varchar(50) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_deposits`
--

CREATE TABLE `sma_deposits` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `company_id` int NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `paid_by` varchar(50) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_expenses`
--

CREATE TABLE `sma_expenses` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference` varchar(50) NOT NULL,
  `amount` decimal(25,4) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `created_by` varchar(55) NOT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_expense_categories`
--

CREATE TABLE `sma_expense_categories` (
  `id` int NOT NULL,
  `code` varchar(55) NOT NULL,
  `name` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_expense_categories`
--

INSERT INTO `sma_expense_categories` (`id`, `code`, `name`) VALUES
(1, 'G1', 'Gastos Fijos'),
(2, 'G2', 'Gastos Variables'),
(3, 'G3', 'Sueldos'),
(4, 'G4', 'Otros');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_gift_cards`
--

CREATE TABLE `sma_gift_cards` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `card_no` varchar(20) NOT NULL,
  `value` decimal(25,4) NOT NULL,
  `customer_id` int DEFAULT NULL,
  `customer` varchar(255) DEFAULT NULL,
  `balance` decimal(25,4) NOT NULL,
  `expiry` date DEFAULT NULL,
  `created_by` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_gift_card_topups`
--

CREATE TABLE `sma_gift_card_topups` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `card_id` int NOT NULL,
  `amount` decimal(15,4) NOT NULL,
  `created_by` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_groups`
--

CREATE TABLE `sma_groups` (
  `id` mediumint UNSIGNED NOT NULL,
  `name` varchar(20) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_groups`
--

INSERT INTO `sma_groups` (`id`, `name`, `description`) VALUES
(1, 'owner', 'Owner'),
(2, 'admin', 'Administrator'),
(3, 'customer', 'Customer'),
(4, 'supplier', 'Supplier'),
(5, 'ventas', 'Equipo de ventas'),
(6, 'administrador', 'Administradores');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_login_attempts`
--

CREATE TABLE `sma_login_attempts` (
  `id` mediumint UNSIGNED NOT NULL,
  `ip_address` varbinary(16) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` int UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_login_attempts`
--

INSERT INTO `sma_login_attempts` (`id`, `ip_address`, `login`, `time`) VALUES
(57, 0x3137322e31382e302e31, 'vendedor1', 1774661751);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_logs`
--

CREATE TABLE `sma_logs` (
  `id` int NOT NULL,
  `detail` varchar(190) NOT NULL,
  `model` longtext,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_logs`
--

INSERT INTO `sma_logs` (`id`, `detail`, `model`, `date`) VALUES
(1, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"2\",\"code\":\"86026109\",\"name\":\"PRODUCTO EJEMPLO 2\",\"unit\":\"2\",\"cost\":\"1.0000\",\"price\":\"2.0000\",\"alert_quantity\":\"0.0000\",\"image\":\"no_image.png\",\"category_id\":\"1\",\"subcategory_id\":null,\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"4.0000\",\"tax_rate\":\"1\",\"track_quantity\":\"0\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"\",\"tax_method\":\"0\",\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"2\",\"purchase_unit\":\"2\",\"brand\":\"0\",\"slug\":\"86026109\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"hide_pos\":\"0\"}}', '2024-03-03 16:43:37'),
(2, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"1\",\"code\":\"67922612\",\"name\":\"PRODUCTO 1\",\"unit\":\"2\",\"cost\":\"0.0000\",\"price\":\"1.0000\",\"alert_quantity\":\"0.0000\",\"image\":\"no_image.png\",\"category_id\":\"1\",\"subcategory_id\":null,\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"2.0000\",\"tax_rate\":\"1\",\"track_quantity\":\"0\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"\",\"tax_method\":\"0\",\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"2\",\"purchase_unit\":\"2\",\"brand\":\"0\",\"slug\":\"67922612\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"hide_pos\":\"0\"}}', '2024-03-03 16:43:41'),
(3, 'Sale is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"2\",\"date\":\"2024-02-12 11:08:35\",\"reference_no\":\"SALE\\/POS2024\\/02\\/0002\",\"customer_id\":\"1\",\"customer\":\"Walk-in Customer\",\"biller_id\":\"3\",\"biller\":\"Test Biller\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"6.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"6.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"2\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"4\",\"pos\":\"1\",\"paid\":\"6.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":null,\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":\"0.0000\",\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"6dc7808ea4751a7661d4097ad47ef8d83ff27a9ae3ed361cc7f108c74d80893f\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"2\",\"sale_id\":\"2\",\"product_id\":\"1\",\"product_code\":\"67922612\",\"product_name\":\"PRODUCTO 1\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"1.0000\",\"unit_price\":\"1.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"1.0000\",\"serial_no\":\"\",\"real_unit_price\":\"1.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null},{\"id\":\"3\",\"sale_id\":\"2\",\"product_id\":\"2\",\"product_code\":\"86026109\",\"product_name\":\"PRODUCTO EJEMPLO 2\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"2.0000\",\"unit_price\":\"2.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"2.0000\",\"serial_no\":\"\",\"real_unit_price\":\"2.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null},{\"id\":\"4\",\"sale_id\":\"2\",\"product_id\":\"1\",\"product_code\":\"67922612\",\"product_name\":\"PRODUCTO 1\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"1.0000\",\"unit_price\":\"1.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"1.0000\",\"serial_no\":\"\",\"real_unit_price\":\"1.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null},{\"id\":\"5\",\"sale_id\":\"2\",\"product_id\":\"2\",\"product_code\":\"86026109\",\"product_name\":\"PRODUCTO EJEMPLO 2\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"2.0000\",\"unit_price\":\"2.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"2.0000\",\"serial_no\":\"\",\"real_unit_price\":\"2.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null}]}', '2024-09-28 17:55:37'),
(4, 'Sale is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"3\",\"date\":\"2024-02-12 23:17:50\",\"reference_no\":\"SALE\\/POS2024\\/02\\/0003\",\"customer_id\":\"1\",\"customer\":\"Walk-in Customer\",\"biller_id\":\"3\",\"biller\":\"Test Biller\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"1.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"1.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"3\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"1\",\"pos\":\"1\",\"paid\":\"1.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":null,\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":\"0.0000\",\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"08bdb81486ea80ebb1dceee392330f97bf43026b6ea820a2d9e50d2c21bae77d\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"6\",\"sale_id\":\"3\",\"product_id\":\"1\",\"product_code\":\"67922612\",\"product_name\":\"PRODUCTO 1\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"1.0000\",\"unit_price\":\"1.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"1.0000\",\"serial_no\":\"\",\"real_unit_price\":\"1.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null}]}', '2024-09-28 17:55:43'),
(5, 'Purchase is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"1\",\"reference_no\":\"COMPRA DE PRUEBA\",\"date\":\"2024-02-12 10:57:00\",\"supplier_id\":\"2\",\"supplier\":\"PROVEEDOR GENERAL\",\"warehouse_id\":\"1\",\"note\":\"&lt;p&gt;COMPRA DE PRUEBA&lt;&sol;p&gt;\",\"total\":\"6.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"order_discount\":\"0.0000\",\"total_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"6.0000\",\"paid\":\"0.0000\",\"status\":\"received\",\"payment_status\":\"pending\",\"created_by\":\"1\",\"updated_by\":null,\"updated_at\":null,\"attachment\":\"0\",\"payment_term\":\"0\",\"due_date\":null,\"return_id\":null,\"surcharge\":\"0.0000\",\"return_purchase_ref\":null,\"purchase_id\":null,\"return_purchase_total\":\"0.0000\",\"cgst\":null,\"sgst\":null,\"igst\":null},\"items\":[{\"id\":\"1\",\"purchase_id\":\"1\",\"transfer_id\":null,\"product_id\":\"1\",\"product_code\":\"67922612\",\"product_name\":\"PRODUCTO 1\",\"option_id\":null,\"net_unit_cost\":\"0.0000\",\"quantity\":\"6.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"expiry\":null,\"subtotal\":\"0.0000\",\"quantity_balance\":\"2.0000\",\"date\":\"2024-02-12\",\"status\":\"received\",\"unit_cost\":\"0.0000\",\"real_unit_cost\":\"0.0000\",\"quantity_received\":\"6.0000\",\"supplier_part_no\":null,\"purchase_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"6.0000\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"base_unit_cost\":\"0.0000\"},{\"id\":\"2\",\"purchase_id\":\"1\",\"transfer_id\":null,\"product_id\":\"2\",\"product_code\":\"86026109\",\"product_name\":\"PRODUCTO EJEMPLO 2\",\"option_id\":null,\"net_unit_cost\":\"1.0000\",\"quantity\":\"6.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"expiry\":null,\"subtotal\":\"6.0000\",\"quantity_balance\":\"4.0000\",\"date\":\"2024-02-12\",\"status\":\"received\",\"unit_cost\":\"1.0000\",\"real_unit_cost\":\"1.0000\",\"quantity_received\":\"6.0000\",\"supplier_part_no\":null,\"purchase_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"6.0000\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"base_unit_cost\":\"1.0000\"}]}', '2024-09-28 17:55:54'),
(6, 'Purchase is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"2\",\"reference_no\":\"FACTURA 343542323556\",\"date\":\"2024-07-10 17:35:00\",\"supplier_id\":\"2\",\"supplier\":\"PROVEEDOR GENERAL\",\"warehouse_id\":\"1\",\"note\":\"\",\"total\":\"5250.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"order_discount\":\"0.0000\",\"total_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"5250.0000\",\"paid\":\"5250.0000\",\"status\":\"received\",\"payment_status\":\"paid\",\"created_by\":\"3\",\"updated_by\":null,\"updated_at\":null,\"attachment\":\"0\",\"payment_term\":\"0\",\"due_date\":null,\"return_id\":null,\"surcharge\":\"0.0000\",\"return_purchase_ref\":null,\"purchase_id\":null,\"return_purchase_total\":\"0.0000\",\"cgst\":null,\"sgst\":null,\"igst\":null},\"items\":[{\"id\":\"3\",\"purchase_id\":\"2\",\"transfer_id\":null,\"product_id\":\"5\",\"product_code\":\"SMA042MLBK\",\"product_name\":\"Telefono Samsung Galaxy A04e, Liberado,128GB (Celeste)\",\"option_id\":null,\"net_unit_cost\":\"1050.0000\",\"quantity\":\"5.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"expiry\":null,\"subtotal\":\"5250.0000\",\"quantity_balance\":\"5.0000\",\"date\":\"2024-07-10\",\"status\":\"received\",\"unit_cost\":\"1050.0000\",\"real_unit_cost\":\"1050.0000\",\"quantity_received\":\"5.0000\",\"supplier_part_no\":null,\"purchase_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"5.0000\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"base_unit_cost\":\"1050.0000\"}]}', '2024-09-28 17:55:58'),
(7, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"9\",\"code\":\"04264369\",\"name\":\"COCA COLA 355ML\",\"unit\":\"2\",\"cost\":\"4.0000\",\"price\":\"5.0000\",\"alert_quantity\":\"12.0000\",\"image\":\"no_image.png\",\"category_id\":\"3\",\"subcategory_id\":null,\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"0.0000\",\"tax_rate\":null,\"track_quantity\":\"1\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"<p>COCA COLA EN LATA<\\/p>\",\"tax_method\":null,\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"0\",\"purchase_unit\":\"0\",\"brand\":\"0\",\"slug\":\"04264369\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"hide_pos\":\"0\"}}', '2024-09-28 18:01:25'),
(8, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"11\",\"code\":\"67539418\",\"name\":\"VIROGRIP\",\"unit\":\"1\",\"cost\":\"5.0000\",\"price\":\"10.0000\",\"alert_quantity\":\"0.0000\",\"image\":\"no_image.png\",\"category_id\":\"1\",\"subcategory_id\":null,\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"486.0000\",\"tax_rate\":null,\"track_quantity\":\"0\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"\",\"tax_method\":null,\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"1\",\"purchase_unit\":\"1\",\"brand\":\"1\",\"slug\":\"virogrip\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"enable_bulk_pricing\":\"1\",\"hide_pos\":\"0\"}}', '2025-09-24 02:35:59'),
(9, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"13\",\"code\":\"91327965\",\"name\":\"PRUEBA 1\",\"unit\":\"1\",\"cost\":\"1.0000\",\"price\":\"5.0000\",\"alert_quantity\":\"0.0000\",\"image\":\"no_image.png\",\"category_id\":\"1\",\"subcategory_id\":null,\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"0.0000\",\"tax_rate\":null,\"track_quantity\":\"1\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"\",\"tax_method\":null,\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"1\",\"purchase_unit\":\"1\",\"brand\":\"1\",\"slug\":\"91327965\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"enable_bulk_pricing\":\"1\",\"hide_pos\":\"0\"}}', '2025-09-24 02:37:06'),
(10, 'Product is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"3\",\"code\":\"68919881\",\"name\":\"COCA COLA 355ML\",\"unit\":\"2\",\"cost\":\"4.0000\",\"price\":\"5.0000\",\"alert_quantity\":\"30.0000\",\"image\":\"484db600421afe47af57f64e1e64dd2e.png\",\"category_id\":\"3\",\"subcategory_id\":\"1\",\"cf1\":\"\",\"cf2\":\"\",\"cf3\":\"\",\"cf4\":\"\",\"cf5\":\"\",\"cf6\":\"\",\"quantity\":\"23.0000\",\"tax_rate\":null,\"track_quantity\":\"1\",\"details\":\"\",\"warehouse\":null,\"barcode_symbology\":\"code128\",\"file\":\"\",\"product_details\":\"<p>COCA COLA EN LATA<\\/p>\",\"tax_method\":null,\"type\":\"standard\",\"supplier1\":\"0\",\"supplier1price\":null,\"supplier2\":null,\"supplier2price\":null,\"supplier3\":null,\"supplier3price\":null,\"supplier4\":null,\"supplier4price\":null,\"supplier5\":null,\"supplier5price\":null,\"promotion\":null,\"promo_price\":null,\"start_date\":null,\"end_date\":null,\"supplier1_part_no\":\"\",\"supplier2_part_no\":null,\"supplier3_part_no\":null,\"supplier4_part_no\":null,\"supplier5_part_no\":null,\"sale_unit\":\"2\",\"purchase_unit\":\"2\",\"brand\":\"0\",\"slug\":\"68919881\",\"featured\":null,\"weight\":\"0.0000\",\"hsn_code\":null,\"views\":\"0\",\"hide\":\"0\",\"second_name\":\"\",\"enable_bulk_pricing\":\"1\",\"hide_pos\":\"0\"}}', '2025-09-24 02:37:36'),
(11, 'Sale is being deleted by superadmin (User Id: 5)', '{\"model\":{\"id\":\"1\",\"date\":\"2024-02-12 16:58:49\",\"reference_no\":\"SALE\\/POS2024\\/02\\/0001\",\"customer_id\":\"1\",\"customer\":\"Walk-in Customer\",\"biller_id\":\"3\",\"biller\":\"Test Biller\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"1.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"1.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"1\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"1\",\"pos\":\"1\",\"paid\":\"1.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":null,\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":\"0.0000\",\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"81418047634fa56fdd56e4fa2309236f3097807d2e4ae0de61eb5bb14368c38e\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"1\",\"sale_id\":\"1\",\"product_id\":\"1\",\"product_code\":\"67922612\",\"product_name\":\"PRODUCTO 1\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"1.0000\",\"unit_price\":\"1.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":\"1\",\"tax\":\"0\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"1.0000\",\"serial_no\":\"\",\"real_unit_price\":\"1.0000\",\"sale_item_id\":null,\"product_unit_id\":\"2\",\"product_unit_code\":\"U2\",\"unit_quantity\":\"1.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":\"NT\",\"tax_name\":\"No Tax\",\"tax_rate\":\"0.0000\",\"image\":null,\"details\":null,\"variant\":null,\"hsn_code\":null,\"second_name\":null,\"base_unit_id\":null,\"base_unit_code\":null}]}', '2025-09-25 00:34:22'),
(12, 'Sale is being deleted by superadmin (User Id: 5)', '{\"model\":{\"id\":\"8\",\"date\":\"2025-09-23 20:21:00\",\"reference_no\":\"EJEMPLO VENTA ADMINISTRATIVO\",\"customer_id\":\"1\",\"customer\":\"CF\",\"biller_id\":\"3\",\"biller\":\"TIENDA LA BENDICION\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"8.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"8.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"3\",\"updated_by\":\"3\",\"updated_at\":\"2025-09-23 20:22:53\",\"total_items\":\"2\",\"pos\":\"0\",\"paid\":\"8.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":\"0\",\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":null,\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"db1a08112653a0086d009316f9f68a46da1f14a3ef42567bd1de7549d7ec7df8\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"15\",\"sale_id\":\"8\",\"product_id\":\"10\",\"product_code\":\"81859745\",\"product_name\":\"ASPIRINA\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"5.0000\",\"unit_price\":\"5.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"5.0000\",\"serial_no\":\"\",\"real_unit_price\":\"5.0000\",\"sale_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"1.0000\",\"comment\":null,\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":null,\"tax_name\":null,\"tax_rate\":null,\"image\":\"no_image.png\",\"details\":\"\",\"variant\":null,\"hsn_code\":null,\"second_name\":\"\",\"base_unit_id\":\"1\",\"base_unit_code\":\"U1\"},{\"id\":\"16\",\"sale_id\":\"8\",\"product_id\":\"12\",\"product_code\":\"01207762\",\"product_name\":\"ALKASELTZER\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"3.0000\",\"unit_price\":\"3.0000\",\"quantity\":\"1.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"3.0000\",\"serial_no\":\"\",\"real_unit_price\":\"3.0000\",\"sale_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"1.0000\",\"comment\":null,\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":null,\"tax_name\":null,\"tax_rate\":null,\"image\":\"no_image.png\",\"details\":\"\",\"variant\":null,\"hsn_code\":null,\"second_name\":\"\",\"base_unit_id\":\"1\",\"base_unit_code\":\"U1\"}]}', '2025-09-27 18:59:34'),
(13, 'Sale is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"11\",\"date\":\"2025-09-27 11:51:00\",\"reference_no\":\"VENTA2025\\/09\\/0003\",\"customer_id\":\"1\",\"customer\":\"CF\",\"biller_id\":\"3\",\"biller\":\"TIENDA LA BENDICION\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"50.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"50.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"3\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"10\",\"pos\":\"0\",\"paid\":\"50.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":\"0\",\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":null,\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"6c7360d6c3c10d351279c7f592945b0679fd165d8132807c6b00bfdcb091f6be\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"19\",\"sale_id\":\"11\",\"product_id\":\"10\",\"product_code\":\"81859745\",\"product_name\":\"ASPIRINA\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"5.0000\",\"unit_price\":\"5.0000\",\"quantity\":\"10.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"50.0000\",\"serial_no\":\"\",\"real_unit_price\":\"5.0000\",\"sale_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"10.0000\",\"comment\":null,\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":null,\"tax_name\":null,\"tax_rate\":null,\"image\":\"no_image.png\",\"details\":\"\",\"variant\":null,\"hsn_code\":null,\"second_name\":\"\",\"base_unit_id\":\"1\",\"base_unit_code\":\"U1\"}]}', '2025-09-28 00:36:04'),
(14, 'Sale is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"20\",\"date\":\"2025-09-28 17:10:36\",\"reference_no\":\"VENTA\\/POS2025\\/09\\/0015\",\"customer_id\":\"1\",\"customer\":\"CF\",\"biller_id\":\"3\",\"biller\":\"TIENDA LA BENDICION\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"50.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"50.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"3\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"20\",\"pos\":\"1\",\"paid\":\"50.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":null,\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":\"0.0000\",\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"5ca395cfee98ea63653263d6a02f74da2fe5a36683171c93bc0441da4b472ba9\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"46\",\"sale_id\":\"20\",\"product_id\":\"12\",\"product_code\":\"01207762\",\"product_name\":\"ALKASELTZER\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"2.5000\",\"unit_price\":\"2.5000\",\"quantity\":\"20.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"50.0000\",\"serial_no\":\"\",\"real_unit_price\":\"2.5000\",\"sale_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"20.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":null,\"tax_name\":null,\"tax_rate\":null,\"image\":\"no_image.png\",\"details\":\"\",\"variant\":null,\"hsn_code\":null,\"second_name\":\"\",\"base_unit_id\":\"1\",\"base_unit_code\":\"U1\"}]}', '2025-09-28 23:27:45'),
(15, 'Sale is being deleted by admin (User Id: 3)', '{\"model\":{\"id\":\"21\",\"date\":\"2025-09-28 17:22:45\",\"reference_no\":\"VENTA\\/POS2025\\/09\\/0016\",\"customer_id\":\"1\",\"customer\":\"CF\",\"biller_id\":\"3\",\"biller\":\"TIENDA LA BENDICION\",\"warehouse_id\":\"1\",\"note\":\"\",\"staff_note\":\"\",\"total\":\"180.0000\",\"product_discount\":\"0.0000\",\"order_discount_id\":\"\",\"total_discount\":\"0.0000\",\"order_discount\":\"0.0000\",\"product_tax\":\"0.0000\",\"order_tax_id\":\"1\",\"order_tax\":\"0.0000\",\"total_tax\":\"0.0000\",\"shipping\":\"0.0000\",\"grand_total\":\"180.0000\",\"sale_status\":\"completed\",\"payment_status\":\"paid\",\"payment_term\":\"0\",\"due_date\":null,\"created_by\":\"3\",\"updated_by\":null,\"updated_at\":null,\"total_items\":\"10\",\"pos\":\"1\",\"paid\":\"180.0000\",\"return_id\":null,\"surcharge\":\"0.0000\",\"attachment\":null,\"return_sale_ref\":null,\"sale_id\":null,\"return_sale_total\":\"0.0000\",\"rounding\":\"0.0000\",\"suspend_note\":null,\"api\":\"0\",\"shop\":\"0\",\"address_id\":null,\"reserve_id\":null,\"hash\":\"d48fdba55249a3e86dc1a2a516665578f8dea98e5c22bc41f75f8114a3b17904\",\"manual_payment\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"payment_method\":null},\"items\":[{\"id\":\"47\",\"sale_id\":\"21\",\"product_id\":\"19\",\"product_code\":\"77764518\",\"product_name\":\"PRODUCTO PRUEBA 5\",\"product_type\":\"standard\",\"option_id\":null,\"net_unit_price\":\"18.0000\",\"unit_price\":\"18.0000\",\"quantity\":\"10.0000\",\"warehouse_id\":\"1\",\"item_tax\":\"0.0000\",\"tax_rate_id\":null,\"tax\":\"\",\"discount\":\"0\",\"item_discount\":\"0.0000\",\"subtotal\":\"180.0000\",\"serial_no\":\"\",\"real_unit_price\":\"18.0000\",\"sale_item_id\":null,\"product_unit_id\":\"1\",\"product_unit_code\":\"U1\",\"unit_quantity\":\"10.0000\",\"comment\":\"\",\"gst\":null,\"cgst\":null,\"sgst\":null,\"igst\":null,\"tax_code\":null,\"tax_name\":null,\"tax_rate\":null,\"image\":\"8392ce167a6dd745fadad40a287584df.jpg\",\"details\":\"\",\"variant\":null,\"hsn_code\":null,\"second_name\":\"\",\"base_unit_id\":\"1\",\"base_unit_code\":\"U1\"}]}', '2025-09-28 23:33:16');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_migrations`
--

CREATE TABLE `sma_migrations` (
  `version` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_migrations`
--

INSERT INTO `sma_migrations` (`version`) VALUES
(315);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_notifications`
--

CREATE TABLE `sma_notifications` (
  `id` int NOT NULL,
  `comment` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `from_date` datetime DEFAULT NULL,
  `till_date` datetime DEFAULT NULL,
  `scope` tinyint(1) NOT NULL DEFAULT '3'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_order_ref`
--

CREATE TABLE `sma_order_ref` (
  `ref_id` int NOT NULL,
  `date` date NOT NULL,
  `so` int NOT NULL DEFAULT '1',
  `qu` int NOT NULL DEFAULT '1',
  `po` int NOT NULL DEFAULT '1',
  `to` int NOT NULL DEFAULT '1',
  `pos` int NOT NULL DEFAULT '1',
  `do` int NOT NULL DEFAULT '1',
  `pay` int NOT NULL DEFAULT '1',
  `re` int NOT NULL DEFAULT '1',
  `rep` int NOT NULL DEFAULT '1',
  `ex` int NOT NULL DEFAULT '1',
  `ppay` int NOT NULL DEFAULT '1',
  `qa` int DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_order_ref`
--

INSERT INTO `sma_order_ref` (`ref_id`, `date`, `so`, `qu`, `po`, `to`, `pos`, `do`, `pay`, `re`, `rep`, `ex`, `ppay`, `qa`) VALUES
(1, '2015-03-01', 4, 1, 1, 1, 31, 1, 36, 1, 1, 1, 2, 13);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_payments`
--

CREATE TABLE `sma_payments` (
  `id` int NOT NULL,
  `date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `sale_id` int DEFAULT NULL,
  `return_id` int DEFAULT NULL,
  `purchase_id` int DEFAULT NULL,
  `reference_no` varchar(50) NOT NULL,
  `transaction_id` varchar(50) DEFAULT NULL,
  `paid_by` varchar(20) NOT NULL,
  `cheque_no` varchar(20) DEFAULT NULL,
  `cc_no` varchar(20) DEFAULT NULL,
  `cc_holder` varchar(25) DEFAULT NULL,
  `cc_month` varchar(2) DEFAULT NULL,
  `cc_year` varchar(4) DEFAULT NULL,
  `cc_type` varchar(20) DEFAULT NULL,
  `amount` decimal(25,4) NOT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `created_by` int NOT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `pos_paid` decimal(25,4) DEFAULT '0.0000',
  `pos_balance` decimal(25,4) DEFAULT '0.0000',
  `approval_code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_payments`
--

INSERT INTO `sma_payments` (`id`, `date`, `sale_id`, `return_id`, `purchase_id`, `reference_no`, `transaction_id`, `paid_by`, `cheque_no`, `cc_no`, `cc_holder`, `cc_month`, `cc_year`, `cc_type`, `amount`, `currency`, `created_by`, `attachment`, `type`, `note`, `pos_paid`, `pos_balance`, `approval_code`) VALUES
(5, '2024-09-28 18:23:24', 4, NULL, NULL, 'PAGO2024/09/0004', NULL, 'cash', '', '', '', '', '', '', 5.0000, NULL, 3, NULL, 'received', '', 5.0000, 0.0000, NULL),
(6, '2025-09-20 21:35:09', 5, NULL, NULL, 'PAGO2025/09/0005', NULL, 'cash', '', '', '', '', '', '', 5.0000, NULL, 5, NULL, 'received', '', 5.0000, 0.0000, NULL),
(7, '2025-09-23 09:26:18', 6, NULL, NULL, 'PAGO2025/09/0006', NULL, 'cash', '', '', '', '', '', '', 436.0000, NULL, 3, NULL, 'received', '', 436.0000, 0.0000, NULL),
(8, '2025-09-23 09:28:11', 7, NULL, NULL, 'PAGO2025/09/0007', NULL, 'cash', '', '', '', '', '', '', 45.0000, NULL, 3, NULL, 'received', '', 45.0000, 0.0000, NULL),
(9, '2025-09-23 20:23:00', 9, NULL, NULL, 'PAGO2025/09/0008', NULL, 'cash', '', '', '', '', '', 'Visa', 20.0000, NULL, 3, NULL, 'received', '', 0.0000, 0.0000, NULL),
(10, '2025-09-23 20:25:00', 10, NULL, NULL, 'PAGO2025/09/0009', NULL, 'cash', '', '', '', '', '', 'Visa', 5.0000, NULL, 3, NULL, 'received', '', 0.0000, 0.0000, NULL),
(13, '2025-09-27 17:59:57', 12, NULL, NULL, 'PAGO2025/09/0012', NULL, 'cash', '', '', '', '', '', '', 61.0000, NULL, 3, NULL, 'received', '', 61.0000, 0.0000, NULL),
(14, '2025-09-27 18:22:00', 13, NULL, NULL, 'PAGO2025/09/0013', NULL, 'cash', '', '', '', '', '', 'Visa', 306.0000, NULL, 3, NULL, 'received', '', 1148.7500, 0.0000, NULL),
(15, '2025-09-27 18:28:00', 14, NULL, NULL, 'PAGO2025/09/0014', NULL, 'cash', '', '', '', '', '', '', 110.0000, NULL, 3, NULL, 'received', '', 110.0000, 0.0000, NULL),
(16, '2025-09-27 18:30:00', 7, NULL, NULL, 'PAGO2025/09/0015', NULL, 'cash', '', '', '', '', '', 'Visa', 193.0000, NULL, 3, NULL, 'received', '', 193.0000, 0.0000, NULL),
(17, '2025-09-27 18:31:00', 15, NULL, NULL, 'PAGO2025/09/0015', NULL, 'cash', '', '', '', '', '', 'Visa', 625.0000, NULL, 3, NULL, 'received', '', 0.0000, 0.0000, NULL),
(18, '2025-09-27 18:37:55', 16, NULL, NULL, 'PAGO2025/09/0016', NULL, 'cash', '', '', '', '', '', '', 25.0000, NULL, 3, NULL, 'received', '', 25.0000, 0.0000, NULL),
(19, '2025-09-27 18:40:47', 17, NULL, NULL, 'PAGO2025/09/0017', NULL, 'cash', '', '', '', '', '', '', 10.0000, NULL, 3, NULL, 'received', '', 10.0000, 0.0000, NULL),
(20, '2025-09-27 18:44:25', 18, NULL, NULL, 'PAGO2025/09/0018', NULL, 'cash', '', '', '', '', '', '', 60.0000, NULL, 3, NULL, 'received', '', 60.0000, 0.0000, NULL),
(21, '2025-09-28 16:34:58', 19, NULL, NULL, 'PAGO2025/09/0019', NULL, 'cash', '', '', '', '', '', '', 120.0000, NULL, 3, NULL, 'received', '', 200.0000, 80.0000, NULL),
(25, '2025-09-28 17:54:56', 22, NULL, NULL, 'PAGO2025/09/0022', NULL, 'cash', '', '', '', '', '', '', 360.0000, NULL, 3, NULL, 'received', '', 400.0000, 40.0000, NULL),
(26, '2025-09-28 17:58:58', 23, NULL, NULL, 'PAGO2025/09/0023', NULL, 'cash', '', '', '', '', '', '', 450.0000, NULL, 3, NULL, 'received', '', 500.0000, 50.0000, NULL),
(27, '2025-09-28 18:07:23', 24, NULL, NULL, 'PAGO2025/09/0024', NULL, 'cash', '', '', '', '', '', '', 20.0000, NULL, 3, NULL, 'received', '', 20.0000, 0.0000, NULL),
(28, '2025-09-28 18:09:27', 25, NULL, NULL, 'PAGO2025/09/0025', NULL, 'cash', '', '', '', '', '', '', 180.0000, NULL, 3, NULL, 'received', '', 180.0000, 0.0000, NULL),
(29, '2025-09-28 18:25:00', 26, NULL, NULL, 'PAGO2025/09/0026', NULL, 'cash', '', '', '', '', '', 'Visa', 1602.0000, NULL, 3, NULL, 'received', '', 1500.0000, 0.0000, NULL),
(30, '2025-09-28 18:39:01', 27, NULL, NULL, 'PAGO2025/09/0027', NULL, 'cash', '', '', '', '', '', '', 18.0000, NULL, 3, NULL, 'received', '', 18.0000, 0.0000, NULL),
(31, '2025-09-28 18:45:00', 28, NULL, NULL, 'PAGO2025/09/0028', NULL, 'cash', '', '', '', '', '', '', 60.0000, NULL, 3, NULL, 'received', '', 60.0000, 0.0000, NULL),
(32, '2025-10-02 17:20:32', 29, NULL, NULL, 'PAGO2025/10/0029', NULL, 'cash', '', '', '', '', '', '', 10.0000, NULL, 3, NULL, 'received', '', 10.0000, 0.0000, NULL),
(33, '2025-10-09 17:49:03', 30, NULL, NULL, 'PAGO2025/10/0030', NULL, 'cash', '', '', '', '', '', '', 8.0000, NULL, 2, NULL, 'received', '', 8.0000, 0.0000, NULL),
(34, '2025-12-06 16:07:45', 31, NULL, NULL, 'PAGO2025/12/0031', NULL, 'cash', '', '', '', '', '', '', 24.0000, NULL, 3, NULL, 'received', '', 24.0000, 0.0000, NULL),
(35, '2025-12-06 17:24:12', 32, NULL, NULL, 'PAGO2025/12/0032', NULL, 'cash', '', '', '', '', '', '', 12.0000, NULL, 3, NULL, 'received', '', 12.0000, 0.0000, NULL),
(36, '2025-12-06 18:34:10', 33, NULL, NULL, 'PAGO2025/12/0033', NULL, 'cash', '', '', '', '', '', '', 9.0000, NULL, 4, NULL, 'received', '', 9.0000, 0.0000, NULL),
(37, '2025-12-15 18:48:00', 34, NULL, NULL, 'PAGO2025/12/0034', NULL, 'cash', '', '', '', '', '', '', 12.0000, NULL, 3, NULL, 'received', '', 100.0000, 88.0000, NULL),
(38, '2025-12-15 20:07:47', 35, NULL, NULL, 'PAGO2025/12/0035', NULL, 'cash', '', '', '', '', '', '', 12.0000, NULL, 3, NULL, 'received', '', 12.0000, 0.0000, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_paypal`
--

CREATE TABLE `sma_paypal` (
  `id` int NOT NULL,
  `active` tinyint NOT NULL,
  `account_email` varchar(255) NOT NULL,
  `paypal_currency` varchar(3) NOT NULL DEFAULT 'USD',
  `fixed_charges` decimal(25,4) NOT NULL DEFAULT '2.0000',
  `extra_charges_my` decimal(25,4) NOT NULL DEFAULT '3.9000',
  `extra_charges_other` decimal(25,4) NOT NULL DEFAULT '4.4000'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_paypal`
--

INSERT INTO `sma_paypal` (`id`, `active`, `account_email`, `paypal_currency`, `fixed_charges`, `extra_charges_my`, `extra_charges_other`) VALUES
(1, 1, 'mypaypal@paypal.com', 'USD', 0.0000, 0.0000, 0.0000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_permissions`
--

CREATE TABLE `sma_permissions` (
  `id` int NOT NULL,
  `group_id` int NOT NULL,
  `products-index` tinyint(1) DEFAULT '0',
  `products-add` tinyint(1) DEFAULT '0',
  `products-edit` tinyint(1) DEFAULT '0',
  `products-delete` tinyint(1) DEFAULT '0',
  `products-cost` tinyint(1) DEFAULT '0',
  `products-price` tinyint(1) DEFAULT '0',
  `quotes-index` tinyint(1) DEFAULT '0',
  `quotes-add` tinyint(1) DEFAULT '0',
  `quotes-edit` tinyint(1) DEFAULT '0',
  `quotes-pdf` tinyint(1) DEFAULT '0',
  `quotes-email` tinyint(1) DEFAULT '0',
  `quotes-delete` tinyint(1) DEFAULT '0',
  `sales-index` tinyint(1) DEFAULT '0',
  `sales-add` tinyint(1) DEFAULT '0',
  `sales-edit` tinyint(1) DEFAULT '0',
  `sales-pdf` tinyint(1) DEFAULT '0',
  `sales-email` tinyint(1) DEFAULT '0',
  `sales-delete` tinyint(1) DEFAULT '0',
  `purchases-index` tinyint(1) DEFAULT '0',
  `purchases-add` tinyint(1) DEFAULT '0',
  `purchases-edit` tinyint(1) DEFAULT '0',
  `purchases-pdf` tinyint(1) DEFAULT '0',
  `purchases-email` tinyint(1) DEFAULT '0',
  `purchases-delete` tinyint(1) DEFAULT '0',
  `transfers-index` tinyint(1) DEFAULT '0',
  `transfers-add` tinyint(1) DEFAULT '0',
  `transfers-edit` tinyint(1) DEFAULT '0',
  `transfers-pdf` tinyint(1) DEFAULT '0',
  `transfers-email` tinyint(1) DEFAULT '0',
  `transfers-delete` tinyint(1) DEFAULT '0',
  `customers-index` tinyint(1) DEFAULT '0',
  `customers-add` tinyint(1) DEFAULT '0',
  `customers-edit` tinyint(1) DEFAULT '0',
  `customers-delete` tinyint(1) DEFAULT '0',
  `suppliers-index` tinyint(1) DEFAULT '0',
  `suppliers-add` tinyint(1) DEFAULT '0',
  `suppliers-edit` tinyint(1) DEFAULT '0',
  `suppliers-delete` tinyint(1) DEFAULT '0',
  `sales-deliveries` tinyint(1) DEFAULT '0',
  `sales-add_delivery` tinyint(1) DEFAULT '0',
  `sales-edit_delivery` tinyint(1) DEFAULT '0',
  `sales-delete_delivery` tinyint(1) DEFAULT '0',
  `sales-email_delivery` tinyint(1) DEFAULT '0',
  `sales-pdf_delivery` tinyint(1) DEFAULT '0',
  `sales-gift_cards` tinyint(1) DEFAULT '0',
  `sales-add_gift_card` tinyint(1) DEFAULT '0',
  `sales-edit_gift_card` tinyint(1) DEFAULT '0',
  `sales-delete_gift_card` tinyint(1) DEFAULT '0',
  `pos-index` tinyint(1) DEFAULT '0',
  `sales-return_sales` tinyint(1) DEFAULT '0',
  `reports-index` tinyint(1) DEFAULT '0',
  `reports-warehouse_stock` tinyint(1) DEFAULT '0',
  `reports-quantity_alerts` tinyint(1) DEFAULT '0',
  `reports-expiry_alerts` tinyint(1) DEFAULT '0',
  `reports-products` tinyint(1) DEFAULT '0',
  `reports-daily_sales` tinyint(1) DEFAULT '0',
  `reports-monthly_sales` tinyint(1) DEFAULT '0',
  `reports-sales` tinyint(1) DEFAULT '0',
  `reports-payments` tinyint(1) DEFAULT '0',
  `reports-purchases` tinyint(1) DEFAULT '0',
  `reports-profit_loss` tinyint(1) DEFAULT '0',
  `reports-customers` tinyint(1) DEFAULT '0',
  `reports-suppliers` tinyint(1) DEFAULT '0',
  `reports-staff` tinyint(1) DEFAULT '0',
  `reports-register` tinyint(1) DEFAULT '0',
  `sales-payments` tinyint(1) DEFAULT '0',
  `purchases-payments` tinyint(1) DEFAULT '0',
  `purchases-expenses` tinyint(1) DEFAULT '0',
  `products-adjustments` tinyint(1) NOT NULL DEFAULT '0',
  `bulk_actions` tinyint(1) NOT NULL DEFAULT '0',
  `customers-deposits` tinyint(1) NOT NULL DEFAULT '0',
  `customers-delete_deposit` tinyint(1) NOT NULL DEFAULT '0',
  `products-barcode` tinyint(1) NOT NULL DEFAULT '0',
  `purchases-return_purchases` tinyint(1) NOT NULL DEFAULT '0',
  `reports-expenses` tinyint(1) NOT NULL DEFAULT '0',
  `reports-daily_purchases` tinyint(1) DEFAULT '0',
  `reports-monthly_purchases` tinyint(1) DEFAULT '0',
  `products-stock_count` tinyint(1) DEFAULT '0',
  `edit_price` tinyint(1) DEFAULT '0',
  `returns-index` tinyint(1) DEFAULT '0',
  `returns-add` tinyint(1) DEFAULT '0',
  `returns-edit` tinyint(1) DEFAULT '0',
  `returns-delete` tinyint(1) DEFAULT '0',
  `returns-email` tinyint(1) DEFAULT '0',
  `returns-pdf` tinyint(1) DEFAULT '0',
  `reports-tax` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_permissions`
--

INSERT INTO `sma_permissions` (`id`, `group_id`, `products-index`, `products-add`, `products-edit`, `products-delete`, `products-cost`, `products-price`, `quotes-index`, `quotes-add`, `quotes-edit`, `quotes-pdf`, `quotes-email`, `quotes-delete`, `sales-index`, `sales-add`, `sales-edit`, `sales-pdf`, `sales-email`, `sales-delete`, `purchases-index`, `purchases-add`, `purchases-edit`, `purchases-pdf`, `purchases-email`, `purchases-delete`, `transfers-index`, `transfers-add`, `transfers-edit`, `transfers-pdf`, `transfers-email`, `transfers-delete`, `customers-index`, `customers-add`, `customers-edit`, `customers-delete`, `suppliers-index`, `suppliers-add`, `suppliers-edit`, `suppliers-delete`, `sales-deliveries`, `sales-add_delivery`, `sales-edit_delivery`, `sales-delete_delivery`, `sales-email_delivery`, `sales-pdf_delivery`, `sales-gift_cards`, `sales-add_gift_card`, `sales-edit_gift_card`, `sales-delete_gift_card`, `pos-index`, `sales-return_sales`, `reports-index`, `reports-warehouse_stock`, `reports-quantity_alerts`, `reports-expiry_alerts`, `reports-products`, `reports-daily_sales`, `reports-monthly_sales`, `reports-sales`, `reports-payments`, `reports-purchases`, `reports-profit_loss`, `reports-customers`, `reports-suppliers`, `reports-staff`, `reports-register`, `sales-payments`, `purchases-payments`, `purchases-expenses`, `products-adjustments`, `bulk_actions`, `customers-deposits`, `customers-delete_deposit`, `products-barcode`, `purchases-return_purchases`, `reports-expenses`, `reports-daily_purchases`, `reports-monthly_purchases`, `products-stock_count`, `edit_price`, `returns-index`, `returns-add`, `returns-edit`, `returns-delete`, `returns-email`, `returns-pdf`, `reports-tax`) VALUES
(1, 5, 1, NULL, NULL, NULL, NULL, 1, 1, 1, 1, 1, 1, NULL, 1, 1, NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, 1, 1, 1, NULL, NULL, 1, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_pos_register`
--

CREATE TABLE `sma_pos_register` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `cash_in_hand` decimal(25,4) NOT NULL,
  `status` varchar(10) NOT NULL,
  `total_cash` decimal(25,4) DEFAULT NULL,
  `total_cheques` int DEFAULT NULL,
  `total_cc_slips` int DEFAULT NULL,
  `total_cash_submitted` decimal(25,4) DEFAULT NULL,
  `total_cheques_submitted` int DEFAULT NULL,
  `total_cc_slips_submitted` int DEFAULT NULL,
  `note` text,
  `closed_at` timestamp NULL DEFAULT NULL,
  `transfer_opened_bills` varchar(50) DEFAULT NULL,
  `closed_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_pos_register`
--

INSERT INTO `sma_pos_register` (`id`, `date`, `user_id`, `cash_in_hand`, `status`, `total_cash`, `total_cheques`, `total_cc_slips`, `total_cash_submitted`, `total_cheques_submitted`, `total_cc_slips_submitted`, `note`, `closed_at`, `transfer_opened_bills`, `closed_by`) VALUES
(1, '2024-02-12 16:48:52', 1, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '2024-02-12 17:08:21', 2, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '2024-02-13 01:33:39', 3, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, '2025-09-18 16:21:25', 5, 8919881.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, '2025-12-06 18:33:50', 4, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_pos_settings`
--

CREATE TABLE `sma_pos_settings` (
  `pos_id` int NOT NULL,
  `cat_limit` int NOT NULL,
  `pro_limit` int NOT NULL,
  `default_category` int NOT NULL,
  `default_customer` int NOT NULL,
  `default_biller` int NOT NULL,
  `display_time` varchar(3) NOT NULL DEFAULT 'yes',
  `cf_title1` varchar(255) DEFAULT NULL,
  `cf_title2` varchar(255) DEFAULT NULL,
  `cf_value1` varchar(255) DEFAULT NULL,
  `cf_value2` varchar(255) DEFAULT NULL,
  `receipt_printer` varchar(55) DEFAULT NULL,
  `cash_drawer_codes` varchar(55) DEFAULT NULL,
  `focus_add_item` varchar(55) DEFAULT NULL,
  `add_manual_product` varchar(55) DEFAULT NULL,
  `customer_selection` varchar(55) DEFAULT NULL,
  `add_customer` varchar(55) DEFAULT NULL,
  `toggle_category_slider` varchar(55) DEFAULT NULL,
  `toggle_subcategory_slider` varchar(55) DEFAULT NULL,
  `cancel_sale` varchar(55) DEFAULT NULL,
  `suspend_sale` varchar(55) DEFAULT NULL,
  `print_items_list` varchar(55) DEFAULT NULL,
  `finalize_sale` varchar(55) DEFAULT NULL,
  `today_sale` varchar(55) DEFAULT NULL,
  `open_hold_bills` varchar(55) DEFAULT NULL,
  `close_register` varchar(55) DEFAULT NULL,
  `keyboard` tinyint(1) NOT NULL,
  `pos_printers` varchar(255) DEFAULT NULL,
  `java_applet` tinyint(1) NOT NULL,
  `product_button_color` varchar(20) NOT NULL DEFAULT 'default',
  `tooltips` tinyint(1) DEFAULT '1',
  `paypal_pro` tinyint(1) DEFAULT '0',
  `stripe` tinyint(1) DEFAULT '0',
  `rounding` tinyint(1) DEFAULT '0',
  `char_per_line` tinyint DEFAULT '42',
  `pin_code` varchar(20) DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT 'purchase_code',
  `envato_username` varchar(50) DEFAULT 'envato_username',
  `version` varchar(10) DEFAULT '3.5.2',
  `after_sale_page` tinyint(1) DEFAULT '0',
  `item_order` tinyint(1) DEFAULT '0',
  `authorize` tinyint(1) DEFAULT '0',
  `toggle_brands_slider` varchar(55) DEFAULT NULL,
  `remote_printing` tinyint(1) DEFAULT '1',
  `printer` int DEFAULT NULL,
  `order_printers` varchar(55) DEFAULT NULL,
  `auto_print` tinyint(1) DEFAULT '0',
  `customer_details` tinyint(1) DEFAULT NULL,
  `local_printers` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_pos_settings`
--

INSERT INTO `sma_pos_settings` (`pos_id`, `cat_limit`, `pro_limit`, `default_category`, `default_customer`, `default_biller`, `display_time`, `cf_title1`, `cf_title2`, `cf_value1`, `cf_value2`, `receipt_printer`, `cash_drawer_codes`, `focus_add_item`, `add_manual_product`, `customer_selection`, `add_customer`, `toggle_category_slider`, `toggle_subcategory_slider`, `cancel_sale`, `suspend_sale`, `print_items_list`, `finalize_sale`, `today_sale`, `open_hold_bills`, `close_register`, `keyboard`, `pos_printers`, `java_applet`, `product_button_color`, `tooltips`, `paypal_pro`, `stripe`, `rounding`, `char_per_line`, `pin_code`, `purchase_code`, `envato_username`, `version`, `after_sale_page`, `item_order`, `authorize`, `toggle_brands_slider`, `remote_printing`, `printer`, `order_printers`, `auto_print`, `customer_details`, `local_printers`) VALUES
(1, 22, 20, 5, 1, 3, '1', 'GST Reg', 'VAT Reg', '123456789', '987654321', NULL, 'x1C', 'Ctrl+F3', 'Ctrl+Shift+M', 'Ctrl+Shift+C', 'Ctrl+Shift+A', 'Ctrl+F11', 'Ctrl+F12', 'F4', 'F7', 'F9', 'F8', 'Ctrl+F1', 'Ctrl+F2', 'Ctrl+F10', 0, NULL, 0, 'default', 0, 0, 0, 0, 42, NULL, 'purchase_code', 'envato_username', '3.5.2', 0, 0, 0, '', 1, NULL, 'null', 0, 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_price_groups`
--

CREATE TABLE `sma_price_groups` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_price_groups`
--

INSERT INTO `sma_price_groups` (`id`, `name`) VALUES
(1, 'Default'),
(2, 'mayoreo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_printers`
--

CREATE TABLE `sma_printers` (
  `id` int NOT NULL,
  `title` varchar(55) NOT NULL,
  `type` varchar(25) NOT NULL,
  `profile` varchar(25) NOT NULL,
  `char_per_line` tinyint UNSIGNED DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `ip_address` varbinary(45) DEFAULT NULL,
  `port` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_products`
--

CREATE TABLE `sma_products` (
  `id` int NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `unit` int DEFAULT NULL,
  `cost` decimal(25,4) DEFAULT NULL,
  `price` decimal(25,4) NOT NULL,
  `alert_quantity` decimal(15,4) DEFAULT '20.0000',
  `image` varchar(255) DEFAULT 'no_image.png',
  `category_id` int NOT NULL,
  `subcategory_id` int DEFAULT NULL,
  `cf1` varchar(255) DEFAULT NULL,
  `cf2` varchar(255) DEFAULT NULL,
  `cf3` varchar(255) DEFAULT NULL,
  `cf4` varchar(255) DEFAULT NULL,
  `cf5` varchar(255) DEFAULT NULL,
  `cf6` varchar(255) DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT '0.0000',
  `tax_rate` int DEFAULT NULL,
  `track_quantity` tinyint(1) DEFAULT '1',
  `details` varchar(1000) DEFAULT NULL,
  `warehouse` int DEFAULT NULL,
  `barcode_symbology` varchar(55) NOT NULL DEFAULT 'code128',
  `file` varchar(100) DEFAULT NULL,
  `product_details` text,
  `tax_method` tinyint(1) DEFAULT '0',
  `type` varchar(55) NOT NULL DEFAULT 'standard',
  `supplier1` int DEFAULT NULL,
  `supplier1price` decimal(25,4) DEFAULT NULL,
  `supplier2` int DEFAULT NULL,
  `supplier2price` decimal(25,4) DEFAULT NULL,
  `supplier3` int DEFAULT NULL,
  `supplier3price` decimal(25,4) DEFAULT NULL,
  `supplier4` int DEFAULT NULL,
  `supplier4price` decimal(25,4) DEFAULT NULL,
  `supplier5` int DEFAULT NULL,
  `supplier5price` decimal(25,4) DEFAULT NULL,
  `promotion` tinyint(1) DEFAULT '0',
  `promo_price` decimal(25,4) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `supplier1_part_no` varchar(50) DEFAULT NULL,
  `supplier2_part_no` varchar(50) DEFAULT NULL,
  `supplier3_part_no` varchar(50) DEFAULT NULL,
  `supplier4_part_no` varchar(50) DEFAULT NULL,
  `supplier5_part_no` varchar(50) DEFAULT NULL,
  `sale_unit` int DEFAULT NULL,
  `purchase_unit` int DEFAULT NULL,
  `brand` int DEFAULT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT NULL,
  `weight` decimal(10,4) DEFAULT NULL,
  `hsn_code` int DEFAULT NULL,
  `views` int NOT NULL DEFAULT '0',
  `hide` tinyint(1) NOT NULL DEFAULT '0',
  `second_name` varchar(255) DEFAULT NULL,
  `enable_bulk_pricing` tinyint(1) NOT NULL DEFAULT '0',
  `hide_pos` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_products`
--

INSERT INTO `sma_products` (`id`, `code`, `name`, `unit`, `cost`, `price`, `alert_quantity`, `image`, `category_id`, `subcategory_id`, `cf1`, `cf2`, `cf3`, `cf4`, `cf5`, `cf6`, `quantity`, `tax_rate`, `track_quantity`, `details`, `warehouse`, `barcode_symbology`, `file`, `product_details`, `tax_method`, `type`, `supplier1`, `supplier1price`, `supplier2`, `supplier2price`, `supplier3`, `supplier3price`, `supplier4`, `supplier4price`, `supplier5`, `supplier5price`, `promotion`, `promo_price`, `start_date`, `end_date`, `supplier1_part_no`, `supplier2_part_no`, `supplier3_part_no`, `supplier4_part_no`, `supplier5_part_no`, `sale_unit`, `purchase_unit`, `brand`, `slug`, `featured`, `weight`, `hsn_code`, `views`, `hide`, `second_name`, `enable_bulk_pricing`, `hide_pos`) VALUES
(10, '81859745', 'ASPIRINA', 1, 2.0000, 5.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 377.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '81859745', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(12, '01207762', 'ALKASELTZER', 1, 1.0000, 3.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 419.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '01207762', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(14, '33373074', 'VIRO GRIP', 1, 1.0000, 5.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 163.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, '33373074', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(15, '37542563', 'PRODUCTO PRUEBA 1', 1, 1.0000, 5.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 472.0000, NULL, 0, '', NULL, 'code128', '', '<p>PRODUCTO SIN LISTA DE PRECIOS</p>', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '37542563', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(16, '48049495', 'MEDICAMENTO PRUEBA 2', 1, 2.0000, 6.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 376.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, '48049495', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(17, '25043843', 'PRODUCTO PRUEBA 3', 1, 5.0000, 10.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 979.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '25043843', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(18, '81445862', 'PRODUCTO PRUEBA 4', 1, 5.0000, 10.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 1960.0000, NULL, 1, '', NULL, 'code128', '', '<p>PRODUCTO CON 3 REGLAS </p>', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, '81445862', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(19, '77764518', 'PRODUCTO PRUEBA 5', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 970.0000, NULL, 0, '', NULL, 'code128', '', '<p>PRODUCTO PRUEBA 5</p>', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '77764518', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(20, '75707842', 'PRODUCTO PRUEBA 6', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 970.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '75707842', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(21, 'PRD-002', 'Seven Up 500ml', 1, 45.0000, 75.0000, 15.0000, 'no_image.png', 3, NULL, 'CF1', 'CF2', 'CF3', 'CF4', 'CF5', 'CF6', 0.0000, 1, 1, 'Detalle Seven Up', NULL, 'code128', NULL, 'Factura Seven Up', 1, 'standard', NULL, 45.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 0, NULL, NULL, NULL, 'PY001', '', '', '', '', 1, 1, NULL, 'seven-up-500ml', NULL, NULL, 0, 0, 0, 'Gaseosa Lima Limón', 0, 0),
(22, '91610788', 'COMBO1', NULL, NULL, 8.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'combo', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 1, '91610788', NULL, 0.0000, NULL, 0, 0, '', 0, 0),
(23, '04194437', 'PRODUCTO OCULTO', 1, 1.0000, 2.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '04194437', NULL, 0.0000, NULL, 0, 0, '', 0, 1),
(24, '90569672', 'abarrotes 1', 1, 2.0000, 10.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 9.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'abarrotes-1', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(25, '7501017005024', 'BOTE CHILE LA COSTEÑA 220G', 1, 6.0000, 9.0000, 0.0000, '75b5159d2bec42e6e4c1dcca1ee09afa.png', 5, NULL, '', '', '', '', '', '', 19.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'bote-chile-la-costena-220g', NULL, 0.0000, NULL, 0, 0, '', 0, 0),
(26, '088313062267', 'BOTE FRIJOL DUCAL 156G', 2, 5.0000, 8.0000, 0.0000, '86c74aaa9959662feb60460a9f3dd6f2.png', 5, NULL, '', '', '', '', '', '', 20.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 2, 2, 0, 'bote-frijol-ducal-156g', NULL, 0.0000, NULL, 0, 0, '', 0, 0),
(27, '7501060500354', 'ACEITE PATRONA 450ML', 2, 7.0000, 12.0000, 0.0000, '5d47b8c3ab88626a7acf4006f21b9693.png', 5, NULL, '', '', '', '', '', '', 17.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 2, 2, 1, 'aceite-patrona', NULL, 0.0000, NULL, 0, 0, '', 0, 0),
(28, '758437001236', 'MUCHO NACHO 241G', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 5, NULL, '', '', '', '', '', '', 20.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '37780241', NULL, 0.0000, NULL, 0, 0, '', 1, 0),
(29, '46602036', 'MEDICAMENTO 5', 2, 1.0000, 2.0000, 0.0000, 'no_image.png', 4, NULL, '', '', '', '', '', '', 0.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 2, 2, 3, 'medicamento-5', NULL, 0.0000, NULL, 0, 0, '', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_product_photos`
--

CREATE TABLE `sma_product_photos` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_product_prices`
--

CREATE TABLE `sma_product_prices` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `price_group_id` int NOT NULL,
  `price` decimal(25,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_product_variants`
--

CREATE TABLE `sma_product_variants` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `name` varchar(55) NOT NULL,
  `cost` decimal(25,4) DEFAULT NULL,
  `price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_product_variants`
--

INSERT INTO `sma_product_variants` (`id`, `product_id`, `name`, `cost`, `price`, `quantity`) VALUES
(4, 21, 'Botella', NULL, NULL, NULL),
(5, 21, 'Lata', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_promos`
--

CREATE TABLE `sma_promos` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `product2buy` int NOT NULL,
  `product2get` int NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_purchases`
--

CREATE TABLE `sma_purchases` (
  `id` int NOT NULL,
  `reference_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `supplier_id` int NOT NULL,
  `supplier` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `note` varchar(1000) NOT NULL,
  `total` decimal(25,4) DEFAULT NULL,
  `product_discount` decimal(25,4) DEFAULT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `order_discount` decimal(25,4) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT NULL,
  `product_tax` decimal(25,4) DEFAULT NULL,
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `paid` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `status` varchar(55) DEFAULT '',
  `payment_status` varchar(20) DEFAULT 'pending',
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `payment_term` tinyint DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `return_id` int DEFAULT NULL,
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `return_purchase_ref` varchar(55) DEFAULT NULL,
  `purchase_id` int DEFAULT NULL,
  `return_purchase_total` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_purchase_items`
--

CREATE TABLE `sma_purchase_items` (
  `id` int NOT NULL,
  `purchase_id` int DEFAULT NULL,
  `transfer_id` int DEFAULT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_cost` decimal(25,4) NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int NOT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(20) DEFAULT NULL,
  `discount` varchar(20) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `expiry` date DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `quantity_balance` decimal(15,4) DEFAULT '0.0000',
  `date` date NOT NULL,
  `status` varchar(50) NOT NULL,
  `unit_cost` decimal(25,4) DEFAULT NULL,
  `real_unit_cost` decimal(25,4) DEFAULT NULL,
  `quantity_received` decimal(15,4) DEFAULT NULL,
  `supplier_part_no` varchar(50) DEFAULT NULL,
  `purchase_item_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `base_unit_cost` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_purchase_items`
--

INSERT INTO `sma_purchase_items` (`id`, `purchase_id`, `transfer_id`, `product_id`, `product_code`, `product_name`, `option_id`, `net_unit_cost`, `quantity`, `warehouse_id`, `item_tax`, `tax_rate_id`, `tax`, `discount`, `item_discount`, `expiry`, `subtotal`, `quantity_balance`, `date`, `status`, `unit_cost`, `real_unit_cost`, `quantity_received`, `supplier_part_no`, `purchase_item_id`, `product_unit_id`, `product_unit_code`, `unit_quantity`, `gst`, `cgst`, `sgst`, `igst`, `base_unit_cost`) VALUES
(4, NULL, NULL, 3, '68919881', 'COCA COLA 355ML', NULL, 4.0000, 12.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 48.0000, 8.0000, '2024-09-28', 'received', 4.0000, 4.0000, 12.0000, NULL, NULL, 2, 'U2', 12.0000, NULL, NULL, NULL, NULL, NULL),
(5, NULL, NULL, 3, '68919881', 'COCA COLA 355ML', 1, 4.0000, 5.0000, 1, 0.0000, NULL, NULL, NULL, NULL, NULL, 20.0000, 5.0000, '2025-09-18', 'received', 4.0000, NULL, 5.0000, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL),
(6, NULL, NULL, 3, '68919881', 'COCA COLA 355ML', 2, 4.0000, 5.0000, 1, 0.0000, NULL, NULL, NULL, NULL, NULL, 20.0000, 5.0000, '2025-09-18', 'received', 4.0000, NULL, 5.0000, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL),
(7, NULL, NULL, 3, '68919881', 'COCA COLA 355ML', 3, 4.0000, 5.0000, 1, 0.0000, NULL, NULL, NULL, NULL, NULL, 20.0000, 5.0000, '2025-09-18', 'received', 4.0000, NULL, 5.0000, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL),
(8, NULL, NULL, 10, '81859745', 'ASPIRINA', NULL, 2.0000, 500.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0000, 377.0000, '2025-09-23', 'received', 2.0000, 2.0000, 500.0000, NULL, NULL, 1, 'U1', 500.0000, NULL, NULL, NULL, NULL, NULL),
(9, NULL, NULL, 12, '01207762', 'ALKASELTZER', NULL, 1.0000, 500.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 500.0000, 419.0000, '2025-09-23', 'received', 1.0000, 1.0000, 500.0000, NULL, NULL, 1, 'U1', 500.0000, NULL, NULL, NULL, NULL, NULL),
(10, NULL, NULL, 11, '67539418', 'VIROGRIP', NULL, 5.0000, 500.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 2500.0000, 486.0000, '2025-09-23', 'received', 5.0000, 5.0000, 500.0000, NULL, NULL, 1, 'U1', 500.0000, NULL, NULL, NULL, NULL, NULL),
(11, NULL, NULL, 14, '33373074', 'VIRO GRIP', NULL, 1.0000, 200.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 200.0000, 163.0000, '2025-09-23', 'received', 1.0000, 1.0000, 200.0000, NULL, NULL, 1, 'U1', 200.0000, NULL, NULL, NULL, NULL, NULL),
(12, NULL, NULL, 15, '37542563', 'PRODUCTO PRUEBA 1', NULL, 1.0000, 500.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 500.0000, 472.0000, '2025-09-27', 'received', 1.0000, 1.0000, 500.0000, NULL, NULL, 1, 'U1', 500.0000, NULL, NULL, NULL, NULL, NULL),
(13, NULL, NULL, 16, '48049495', 'MEDICAMENTO PRUEBA 2', NULL, 2.0000, 500.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0000, 376.0000, '2025-09-27', 'received', 2.0000, 2.0000, 500.0000, NULL, NULL, 1, 'U1', 500.0000, NULL, NULL, NULL, NULL, NULL),
(14, NULL, NULL, 17, '25043843', 'PRODUCTO PRUEBA 3', NULL, 5.0000, 1000.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 5000.0000, 979.0000, '2025-09-27', 'received', 5.0000, 5.0000, 1000.0000, NULL, NULL, 1, 'U1', 1000.0000, NULL, NULL, NULL, NULL, NULL),
(15, NULL, NULL, 18, '81445862', 'PRODUCTO PRUEBA 4', NULL, 5.0000, 2000.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 10000.0000, 1960.0000, '2025-09-27', 'received', 5.0000, 5.0000, 2000.0000, NULL, NULL, 1, 'U1', 2000.0000, NULL, NULL, NULL, NULL, NULL),
(16, NULL, NULL, 19, '77764518', 'PRODUCTO PRUEBA 5', NULL, 10.0000, 1000.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 10000.0000, 970.0000, '2025-09-28', 'received', 10.0000, 10.0000, 1000.0000, NULL, NULL, 1, 'U1', 1000.0000, NULL, NULL, NULL, NULL, NULL),
(17, NULL, NULL, 20, '75707842', 'PRODUCTO PRUEBA 6', NULL, 10.0000, 1000.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 10000.0000, 970.0000, '2025-09-28', 'received', 10.0000, 10.0000, 1000.0000, NULL, NULL, 1, 'U1', 1000.0000, NULL, NULL, NULL, NULL, NULL),
(18, NULL, NULL, 24, '90569672', 'abarrotes 1', NULL, 2.0000, 12.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 24.0000, 9.0000, '2025-12-06', 'received', 2.0000, 2.0000, 12.0000, NULL, NULL, 1, 'U1', 12.0000, NULL, NULL, NULL, NULL, NULL),
(19, NULL, NULL, 25, '7501017005024', 'BOTE CHILE LA COSTEÑA 220G', NULL, 6.0000, 20.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 120.0000, 19.0000, '2025-12-06', 'received', 6.0000, 6.0000, 20.0000, NULL, NULL, 1, 'U1', 20.0000, NULL, NULL, NULL, NULL, NULL),
(20, NULL, NULL, 26, '088313062267', 'BOTE FRIJOL DUCAL 156G', NULL, 5.0000, 20.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 100.0000, 20.0000, '2025-12-06', 'received', 5.0000, 5.0000, 20.0000, NULL, NULL, 2, 'U2', 20.0000, NULL, NULL, NULL, NULL, NULL),
(21, NULL, NULL, 27, '7501060500354', 'ACEITE PATRONA 450ML', NULL, 7.0000, 20.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 140.0000, 17.0000, '2025-12-06', 'received', 7.0000, 7.0000, 20.0000, NULL, NULL, 2, 'U2', 20.0000, NULL, NULL, NULL, NULL, NULL),
(22, NULL, NULL, 28, '758437001236', 'MUCHO NACHO 241G', NULL, 10.0000, 20.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 200.0000, 20.0000, '2025-12-06', 'received', 10.0000, 10.0000, 20.0000, NULL, NULL, 1, 'U1', 20.0000, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_quantity_price_breaks`
--

CREATE TABLE `sma_quantity_price_breaks` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `min_qty` int NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `sma_quantity_price_breaks`
--

INSERT INTO `sma_quantity_price_breaks` (`id`, `product_id`, `min_qty`, `price`) VALUES
(14, 12, 6, 2.75),
(15, 12, 10, 2.50),
(16, 12, 50, 2.00),
(17, 12, 100, 1.75),
(18, 10, 10, 4.50),
(19, 10, 100, 3.00),
(22, 14, 6, 4.00),
(23, 14, 12, 3.00),
(30, 17, 10, 9.25),
(31, 18, 6, 9.00),
(32, 18, 12, 8.00),
(33, 18, 50, 7.00),
(34, 15, 10, 4.00),
(35, 15, 100, 3.50),
(36, 19, 10, 18.00),
(37, 19, 100, 15.00),
(38, 20, 10, 18.00),
(39, 20, 100, 15.00),
(40, 21, 6, 70.00),
(41, 21, 12, 65.00),
(42, 21, 24, 60.00),
(43, 16, 10, 5.00),
(44, 16, 100, 4.00),
(45, 24, 3, 8.00),
(46, 24, 6, 7.00),
(47, 28, 6, 18.00),
(48, 28, 12, 15.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_quotes`
--

CREATE TABLE `sma_quotes` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `internal_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT NULL,
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attachment` varchar(55) DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `supplier` varchar(55) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_quote_items`
--

CREATE TABLE `sma_quote_items` (
  `id` int NOT NULL,
  `quote_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_returns`
--

CREATE TABLE `sma_returns` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `staff_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT '0.0000',
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_items` smallint DEFAULT NULL,
  `paid` decimal(25,4) DEFAULT '0.0000',
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `shipping` decimal(25,4) DEFAULT '0.0000'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_return_items`
--

CREATE TABLE `sma_return_items` (
  `id` int NOT NULL,
  `return_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_sales`
--

CREATE TABLE `sma_sales` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `customer_id` int NOT NULL,
  `customer` varchar(55) NOT NULL,
  `biller_id` int NOT NULL,
  `biller` varchar(55) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `staff_note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `product_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount_id` varchar(20) DEFAULT NULL,
  `total_discount` decimal(25,4) DEFAULT '0.0000',
  `order_discount` decimal(25,4) DEFAULT '0.0000',
  `product_tax` decimal(25,4) DEFAULT '0.0000',
  `order_tax_id` int DEFAULT NULL,
  `order_tax` decimal(25,4) DEFAULT '0.0000',
  `total_tax` decimal(25,4) DEFAULT '0.0000',
  `shipping` decimal(25,4) DEFAULT '0.0000',
  `grand_total` decimal(25,4) NOT NULL,
  `sale_status` varchar(20) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `payment_term` tinyint DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_items` smallint DEFAULT NULL,
  `pos` tinyint(1) NOT NULL DEFAULT '0',
  `paid` decimal(25,4) DEFAULT '0.0000',
  `return_id` int DEFAULT NULL,
  `surcharge` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `return_sale_ref` varchar(55) DEFAULT NULL,
  `sale_id` int DEFAULT NULL,
  `return_sale_total` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `rounding` decimal(10,4) DEFAULT NULL,
  `suspend_note` varchar(255) DEFAULT NULL,
  `api` tinyint(1) DEFAULT '0',
  `shop` tinyint(1) DEFAULT '0',
  `address_id` int DEFAULT NULL,
  `reserve_id` int DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `manual_payment` varchar(55) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL,
  `payment_method` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_sales`
--

INSERT INTO `sma_sales` (`id`, `date`, `reference_no`, `customer_id`, `customer`, `biller_id`, `biller`, `warehouse_id`, `note`, `staff_note`, `total`, `product_discount`, `order_discount_id`, `total_discount`, `order_discount`, `product_tax`, `order_tax_id`, `order_tax`, `total_tax`, `shipping`, `grand_total`, `sale_status`, `payment_status`, `payment_term`, `due_date`, `created_by`, `updated_by`, `updated_at`, `total_items`, `pos`, `paid`, `return_id`, `surcharge`, `attachment`, `return_sale_ref`, `sale_id`, `return_sale_total`, `rounding`, `suspend_note`, `api`, `shop`, `address_id`, `reserve_id`, `hash`, `manual_payment`, `cgst`, `sgst`, `igst`, `payment_method`) VALUES
(4, '2024-09-28 18:23:24', 'VENTA/POS2024/09/0004', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 5.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 5.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 5.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '6375e924403c50fb5f7600d28d7f18701ad65f566a96476e5705d1a8f7d2d7c7', NULL, NULL, NULL, NULL, NULL),
(5, '2025-09-20 21:35:09', 'VENTA/POS2025/09/0005', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 5.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 5.0000, 'completed', 'paid', 0, NULL, 5, NULL, NULL, 1, 1, 5.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'd32d171ff3ffaee94063fb3eabf4e362e74d1419bbe161bd3e92b770764925fe', NULL, NULL, NULL, NULL, NULL),
(6, '2025-09-23 09:26:18', 'VENTA/POS2025/09/0006', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 436.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 436.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 122, 1, 436.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '154a2c16663f1c7d3cd19c83f2adf0c0119fb24857643ffa2cf5aa1525e8a128', NULL, NULL, NULL, NULL, NULL),
(7, '2025-09-23 09:28:00', 'VENTA/POS2025/09/0007', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 238.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 238.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-27 18:30:43', 41, 1, 238.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '339820b2a5fb171fb7b65d3228f2caf6d713c3c09c5049e93a0451cd0df5aff2', NULL, NULL, NULL, NULL, NULL),
(9, '2025-09-23 20:23:00', 'VENTA2025/09/0001', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 20.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 20.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 0, 20.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, NULL, NULL, 0, 0, NULL, NULL, 'cdbdd875b28294e9d0078535f732a2fa981d32dd83fcf3080c9d928cfffddaa8', NULL, NULL, NULL, NULL, NULL),
(10, '2025-09-23 20:25:00', 'VENTA2025/09/0002', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 5.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 5.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 0, 5.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, NULL, NULL, 0, 0, NULL, NULL, '009b7d66cd2dfe5e72925e58cdade419933c78c8b8c3f7906051e7161d8bb608', NULL, NULL, NULL, NULL, NULL),
(12, '2025-09-27 17:59:57', 'VENTA/POS2025/09/0008', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 61.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 61.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 15, 1, 61.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'e772154c9bc0f74dd660730bf534e2398e8b6e8956cc4100a15fe98c69319886', NULL, NULL, NULL, NULL, NULL),
(13, '2025-09-27 18:22:00', 'VENTA/POS2025/09/0009', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '&lt;p&gt;VENTA EDITADA&lt;&sol;p&gt;', '', 306.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 306.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-27 18:24:58', 42, 1, 306.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '8092bd855eee224b87d3ef61b34b1a8f75c6bd65427b29ecfa9562fe73a14688', NULL, NULL, NULL, NULL, NULL),
(14, '2025-09-27 18:28:00', 'VENTA/POS2025/09/0010', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 40.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 40.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-27 18:29:20', 7, 1, 110.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '4ba58d60f8871553ab4eaa26dccf35cd2dca4b868e80cf64cafb49309ae47cd3', NULL, NULL, NULL, NULL, NULL),
(15, '2025-09-27 18:31:00', 'VENTA PRUEBA ', 4, '4444555', 3, 'TIENDA LA BENDICION', 1, '', '', 625.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 625.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-27 18:33:13', 123, 0, 625.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, NULL, NULL, 0, 0, NULL, NULL, 'd220a7d511e06960ebf90efe80c711491090d508da7763f132051fdfc475bd6d', NULL, NULL, NULL, NULL, NULL),
(16, '2025-09-27 18:37:55', 'VENTA/POS2025/09/0011', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 25.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 25.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 10, 1, 25.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '9ca325ace46bf8411d1e374af539efd054cca3c7750d5ee0162016e9b1da84dd', NULL, NULL, NULL, NULL, NULL),
(17, '2025-09-27 18:40:47', 'VENTA/POS2025/09/0012', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 10.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 10.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 10.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'b0ac19bffb7cc1e0bc0b4de835d760b3230c60bd3dc8b8b5d319b2f1080b5a82', NULL, NULL, NULL, NULL, NULL),
(18, '2025-09-27 18:44:25', 'VENTA/POS2025/09/0013', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 60.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 60.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 20, 1, 60.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '29f9c1ea67e273e6b7f63817b965b28b1f16bac6a15b66fa13e445afd5c8e46b', NULL, NULL, NULL, NULL, NULL),
(19, '2025-09-28 16:34:58', 'VENTA/POS2025/09/0014', 4, '4444555', 3, 'TIENDA LA BENDICION', 1, '', '', 120.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 120.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 60, 1, 120.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '62ee32a31aeeb5c29475c8d972884333acd13c385180505a7712eae95a357548', NULL, NULL, NULL, NULL, NULL),
(22, '2025-09-28 17:54:56', 'VENTA/POS2025/09/0017', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 360.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 360.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 20, 1, 360.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '5e30954e8bc848adfbeec195908b1c093ca8af7198c059ad1f9605b93d871bce', NULL, NULL, NULL, NULL, NULL),
(23, '2025-09-28 17:58:58', 'VENTA/POS2025/09/0018', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 450.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 450.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 30, 1, 450.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '80d830dc25fa18cf70ceba79fecf6f548e09b9a620e4381c4bb60704bf5bffeb', NULL, NULL, NULL, NULL, NULL),
(24, '2025-09-28 18:07:23', 'VENTA/POS2025/09/0019', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 20.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 20.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 20.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '2594effde2e146867b06040ccd1e6d7a8640abf9267f341065f8622422b7bb20', NULL, NULL, NULL, NULL, NULL),
(25, '2025-09-28 18:09:27', 'VENTA/POS2025/09/0020', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 180.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 180.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 10, 1, 180.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '4a953ff4b99344f02997809f21b27a94fb33391a66e91201994b2ee5b320bfe6', NULL, NULL, NULL, NULL, NULL),
(26, '2025-09-28 18:25:00', 'VENTA/POS2025/09/0021', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 162.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 162.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-28 18:58:57', 9, 1, 1602.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '16a4ae16ae97982073ba090ed3dc92831f8aa630f58c55411078411e475dbf62', NULL, NULL, NULL, NULL, NULL),
(27, '2025-09-28 18:39:01', 'VENTA/POS2025/09/0022', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 18.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 18.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 6, 1, 18.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'f47ad7c7be4e6a7f0b377858fe8b136cee1cfb5fb45d9947e06a56889e4122b7', NULL, NULL, NULL, NULL, NULL),
(28, '2025-09-28 18:45:00', 'VENTA/POS2025/09/0023', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 10.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 10.0000, 'completed', 'paid', 0, NULL, 3, 3, '2025-09-28 18:52:12', 4, 1, 60.0000, NULL, 0.0000, '0', NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '7af9cb90e7fc9a90317388311f5d8c023351b513b42e2fa55a5d227e92b256ab', NULL, NULL, NULL, NULL, NULL),
(29, '2025-10-02 17:20:32', 'VENTA/POS2025/10/0024', 1, 'CF', 3, 'TIENDA LA BENDICION', 1, '', '', 10.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 10.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 1, 10.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '6472ac9fa616bffb5c28aaf41de3ef35759a0237bce5061b790a16697d859ed4', NULL, NULL, NULL, NULL, NULL),
(30, '2025-10-09 17:49:03', 'VENTA/POS2025/10/0025', 1, 'CF', 3, 'FAC TIENDA LA BENDICION', 1, '', '', 8.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 8.0000, 'completed', 'paid', 0, NULL, 2, NULL, NULL, 2, 1, 8.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '48245f0b08049f4ada403ee2715f68068376967f21690bb669dc930ce7961d86', NULL, NULL, NULL, NULL, NULL),
(31, '2025-12-06 16:07:45', 'VENTA/POS2025/12/0026', 1, 'CF', 3, 'FAC TIENDA LA BENDICION', 1, '', '', 24.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 24.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 3, 1, 24.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '621b4d6ed50832eb1f578d7c5e29bac09b9b254fc05ab5df1faf19c237c47e78', NULL, NULL, NULL, NULL, NULL),
(32, '2025-12-06 17:24:12', 'VENTA/POS2025/12/0027', 1, 'CF', 3, 'DEPOSITO LA CENTRAL', 1, '', '', 12.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 12.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 12.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '30dfe83dd0d1a9fccf1ef6b62279d198c45e40bdb0630bd75de966293a31d29d', NULL, NULL, NULL, NULL, NULL),
(33, '2025-12-06 18:34:10', 'VENTA/POS2025/12/0028', 1, 'CF', 3, 'DEPOSITO LA CENTRAL', 1, '', '', 9.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 9.0000, 'completed', 'paid', 0, NULL, 4, NULL, NULL, 1, 1, 9.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '904eca8b40526ff0652ce0fe12ac8ea2a46632c9cfbdedc22be67ea1178f2a15', NULL, NULL, NULL, NULL, NULL),
(34, '2025-12-15 18:48:00', 'VENTA/POS2025/12/0029', 1, 'CF', 3, 'DEPOSITO LA CENTRAL', 1, '', '', 12.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 12.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 12.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '742b1a0401ab6ebc77c0ce7f70d1c7e21dd3417ac871728ca195c7a46341f448', NULL, NULL, NULL, NULL, NULL),
(35, '2025-12-15 20:07:47', 'VENTA/POS2025/12/0030', 1, 'CF', 3, 'DEPOSITO LA CENTRAL', 1, '', '', 12.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 12.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 12.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'ac57a15294bcada30924e3ed139f0db7aa413a145658c1c66a3a4e6e6e568c82', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_sale_items`
--

CREATE TABLE `sma_sale_items` (
  `id` int NOT NULL,
  `sale_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `sale_item_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_sale_items`
--

INSERT INTO `sma_sale_items` (`id`, `sale_id`, `product_id`, `product_code`, `product_name`, `product_type`, `option_id`, `net_unit_price`, `unit_price`, `quantity`, `warehouse_id`, `item_tax`, `tax_rate_id`, `tax`, `discount`, `item_discount`, `subtotal`, `serial_no`, `real_unit_price`, `sale_item_id`, `product_unit_id`, `product_unit_code`, `unit_quantity`, `comment`, `gst`, `cgst`, `sgst`, `igst`) VALUES
(7, 4, 3, '68919881', 'COCA COLA 355ML', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 2, 'U2', 1.0000, '', NULL, NULL, NULL, NULL),
(8, 5, 3, '68919881', 'COCA COLA 355ML', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 2, 'U2', 1.0000, '', NULL, NULL, NULL, NULL),
(9, 6, 10, '81859745', 'ASPIRINA', 'standard', NULL, 4.0000, 4.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 40.0000, '', 4.0000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(10, 6, 10, '81859745', 'ASPIRINA', 'standard', NULL, 3.0000, 3.0000, 100.0000, 1, 0.0000, NULL, '', '0', 0.0000, 300.0000, '', 3.0000, NULL, 1, 'U1', 100.0000, '', NULL, NULL, NULL, NULL),
(11, 6, 11, '67539418', 'VIROGRIP', 'standard', NULL, 8.0000, 8.0000, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 96.0000, '', 8.0000, NULL, 1, 'U1', 12.0000, '', NULL, NULL, NULL, NULL),
(17, 9, 11, '67539418', 'VIROGRIP', 'standard', NULL, 10.0000, 10.0000, 2.0000, 1, 0.0000, NULL, '', '0', 0.0000, 20.0000, '', 10.0000, NULL, 1, 'U1', 2.0000, NULL, NULL, NULL, NULL, NULL),
(18, 10, 10, '81859745', 'ASPIRINA', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 1, 'U1', 1.0000, NULL, NULL, NULL, NULL, NULL),
(20, 12, 15, '37542563', 'PRODUCTO PRUEBA 1', 'standard', NULL, 4.0000, 4.0000, 14.0000, 1, 0.0000, NULL, '', '0', 0.0000, 56.0000, '', 4.0000, NULL, 1, 'U1', 14.0000, '', NULL, NULL, NULL, NULL),
(21, 12, 14, '33373074', 'VIRO GRIP', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(25, 13, 16, '48049495', 'MEDICAMENTO PRUEBA 2', 'standard', NULL, 5.0000, 5.0000, 15.0000, 1, 0.0000, NULL, '', '0', 0.0000, 75.0000, '', 5.0000, NULL, 1, 'U1', 15.0000, NULL, NULL, NULL, NULL, NULL),
(26, 13, 17, '25043843', 'PRODUCTO PRUEBA 3', 'standard', NULL, 9.2500, 9.2500, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 111.0000, '', 9.2500, NULL, 1, 'U1', 12.0000, NULL, NULL, NULL, NULL, NULL),
(27, 13, 18, '81445862', 'PRODUCTO PRUEBA 4', 'standard', NULL, 8.0000, 8.0000, 15.0000, 1, 0.0000, NULL, '', '0', 0.0000, 120.0000, '', 8.0000, NULL, 1, 'U1', 15.0000, NULL, NULL, NULL, NULL, NULL),
(30, 14, 15, '37542563', 'PRODUCTO PRUEBA 1', 'standard', NULL, 5.0000, 5.0000, 2.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 5.0000, NULL, 1, 'U1', 2.0000, NULL, NULL, NULL, NULL, NULL),
(31, 14, 16, '48049495', 'MEDICAMENTO PRUEBA 2', 'standard', NULL, 6.0000, 6.0000, 5.0000, 1, 0.0000, NULL, '', '0', 0.0000, 30.0000, '', 6.0000, NULL, 1, 'U1', 5.0000, NULL, NULL, NULL, NULL, NULL),
(32, 7, 10, '81859745', 'ASPIRINA', 'standard', NULL, 4.5000, 4.5000, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 54.0000, '', 4.5000, NULL, 1, 'U1', 12.0000, NULL, NULL, NULL, NULL, NULL),
(33, 7, 16, '48049495', 'MEDICAMENTO PRUEBA 2', 'standard', NULL, 6.0000, 6.0000, 4.0000, 1, 0.0000, NULL, '', '0', 0.0000, 24.0000, '', 6.0000, NULL, 1, 'U1', 4.0000, NULL, NULL, NULL, NULL, NULL),
(34, 7, 15, '37542563', 'PRODUCTO PRUEBA 1', 'standard', NULL, 4.0000, 4.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 40.0000, '', 4.0000, NULL, 1, 'U1', 10.0000, NULL, NULL, NULL, NULL, NULL),
(35, 7, 18, '81445862', 'PRODUCTO PRUEBA 4', 'standard', NULL, 8.0000, 8.0000, 15.0000, 1, 0.0000, NULL, '', '0', 0.0000, 120.0000, '', 8.0000, NULL, 1, 'U1', 15.0000, NULL, NULL, NULL, NULL, NULL),
(39, 15, 16, '48049495', 'MEDICAMENTO PRUEBA 2', 'standard', NULL, 5.0000, 5.0000, 100.0000, 1, 0.0000, NULL, '', '0', 0.0000, 500.0000, '', 5.0000, NULL, 1, 'U1', 100.0000, NULL, NULL, NULL, NULL, NULL),
(40, 15, 14, '33373074', 'VIRO GRIP', 'standard', NULL, 3.0000, 3.0000, 15.0000, 1, 0.0000, NULL, '', '0', 0.0000, 45.0000, '', 3.0000, NULL, 1, 'U1', 15.0000, NULL, NULL, NULL, NULL, NULL),
(41, 15, 17, '25043843', 'PRODUCTO PRUEBA 3', 'standard', NULL, 10.0000, 10.0000, 8.0000, 1, 0.0000, NULL, '', '0', 0.0000, 80.0000, '', 10.0000, NULL, 1, 'U1', 8.0000, NULL, NULL, NULL, NULL, NULL),
(42, 16, 12, '01207762', 'ALKASELTZER', 'standard', NULL, 2.5000, 2.5000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 25.0000, '', 2.5000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(43, 17, 17, '25043843', 'PRODUCTO PRUEBA 3', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 10.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(44, 18, 14, '33373074', 'VIRO GRIP', 'standard', NULL, 3.0000, 3.0000, 20.0000, 1, 0.0000, NULL, '', '0', 0.0000, 60.0000, '', 3.0000, NULL, 1, 'U1', 20.0000, '', NULL, NULL, NULL, NULL),
(45, 19, 12, '01207762', 'ALKASELTZER', 'standard', NULL, 2.0000, 2.0000, 60.0000, 1, 0.0000, NULL, '', '0', 0.0000, 120.0000, '', 2.0000, NULL, 1, 'U1', 60.0000, '', NULL, NULL, NULL, NULL),
(48, 22, 20, '75707842', 'PRODUCTO PRUEBA 6', 'standard', NULL, 18.0000, 18.0000, 20.0000, 1, 0.0000, NULL, '', '0', 0.0000, 360.0000, '', 18.0000, NULL, 1, 'U1', 20.0000, '', NULL, NULL, NULL, NULL),
(49, 23, 20, '75707842', 'PRODUCTO PRUEBA 6', 'standard', NULL, 18.0000, 18.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, '', 18.0000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(50, 23, 19, '77764518', 'PRODUCTO PRUEBA 5', 'standard', NULL, 18.0000, 18.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, '', 18.0000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(51, 23, 18, '81445862', 'PRODUCTO PRUEBA 4', 'standard', NULL, 9.0000, 9.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 90.0000, '', 9.0000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(52, 24, 19, '77764518', 'PRODUCTO PRUEBA 5', 'standard', NULL, 20.0000, 20.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 20.0000, '', 20.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(53, 25, 19, '77764518', 'PRODUCTO PRUEBA 5', 'standard', NULL, 18.0000, 18.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, '', 18.0000, NULL, 1, 'U1', 10.0000, '', NULL, NULL, NULL, NULL),
(56, 27, 12, '01207762', 'ALKASELTZER', 'standard', 0, 3.0000, 3.0000, 6.0000, 1, 0.0000, NULL, '', '0', 0.0000, 18.0000, '', 3.0000, NULL, 1, 'U1', 6.0000, '', NULL, NULL, NULL, NULL),
(58, 28, 12, '01207762', 'ALKASELTZER', 'standard', NULL, 2.5000, 2.5000, 4.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 2.5000, NULL, 1, 'U1', 4.0000, NULL, NULL, NULL, NULL, NULL),
(59, 26, 19, '77764518', 'PRODUCTO PRUEBA 5', 'standard', NULL, 18.0000, 18.0000, 9.0000, 1, 0.0000, NULL, '', '0', 0.0000, 162.0000, '', 18.0000, NULL, 1, 'U1', 9.0000, NULL, NULL, NULL, NULL, NULL),
(60, 29, 15, '37542563', 'PRODUCTO PRUEBA 1', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(61, 29, 15, '37542563', 'PRODUCTO PRUEBA 1', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(62, 30, 14, '33373074', 'VIRO GRIP', 'standard', NULL, 5.0000, 5.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 5.0000, '', 5.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(63, 30, 12, '01207762', 'ALKASELTZER', 'standard', NULL, 3.0000, 3.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 3.0000, '', 3.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(64, 31, 24, '90569672', 'abarrotes 1', 'standard', NULL, 8.0000, 8.0000, 3.0000, 1, 0.0000, NULL, '', '0', 0.0000, 24.0000, '', 8.0000, NULL, 1, 'U1', 3.0000, '', NULL, NULL, NULL, NULL),
(65, 32, 27, '7501060500354', 'ACEITE PATRONA 450ML', 'standard', NULL, 12.0000, 12.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 12.0000, '', 12.0000, NULL, 2, 'U2', 1.0000, '', NULL, NULL, NULL, NULL),
(66, 33, 25, '7501017005024', 'BOTE CHILE LA COSTEÑA 220G', 'standard', NULL, 9.0000, 9.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 9.0000, '', 9.0000, NULL, 1, 'U1', 1.0000, '', NULL, NULL, NULL, NULL),
(67, 34, 27, '7501060500354', 'ACEITE PATRONA 450ML', 'standard', NULL, 12.0000, 12.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 12.0000, '', 12.0000, NULL, 2, 'U2', 1.0000, '', NULL, NULL, NULL, NULL),
(68, 35, 27, '7501060500354', 'ACEITE PATRONA 450ML', 'standard', NULL, 12.0000, 12.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 12.0000, '', 12.0000, NULL, 2, 'U2', 1.0000, '', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_sessions`
--

CREATE TABLE `sma_sessions` (
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int UNSIGNED NOT NULL DEFAULT '0',
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_settings`
--

CREATE TABLE `sma_settings` (
  `setting_id` int NOT NULL,
  `logo` varchar(255) NOT NULL,
  `logo2` varchar(255) NOT NULL,
  `site_name` varchar(55) NOT NULL,
  `language` varchar(20) NOT NULL,
  `default_warehouse` int NOT NULL,
  `accounting_method` tinyint NOT NULL DEFAULT '0',
  `default_currency` varchar(3) NOT NULL,
  `default_tax_rate` int NOT NULL,
  `rows_per_page` int NOT NULL,
  `version` varchar(10) NOT NULL DEFAULT '1.0',
  `default_tax_rate2` int NOT NULL DEFAULT '0',
  `dateformat` int NOT NULL,
  `sales_prefix` varchar(20) DEFAULT NULL,
  `quote_prefix` varchar(20) DEFAULT NULL,
  `purchase_prefix` varchar(20) DEFAULT NULL,
  `transfer_prefix` varchar(20) DEFAULT NULL,
  `delivery_prefix` varchar(20) DEFAULT NULL,
  `payment_prefix` varchar(20) DEFAULT NULL,
  `return_prefix` varchar(20) DEFAULT NULL,
  `returnp_prefix` varchar(20) DEFAULT NULL,
  `expense_prefix` varchar(20) DEFAULT NULL,
  `item_addition` tinyint(1) NOT NULL DEFAULT '0',
  `theme` varchar(20) NOT NULL,
  `product_serial` tinyint NOT NULL,
  `default_discount` int NOT NULL,
  `product_discount` tinyint(1) NOT NULL DEFAULT '0',
  `discount_method` tinyint NOT NULL,
  `tax1` tinyint NOT NULL,
  `tax2` tinyint NOT NULL,
  `overselling` tinyint(1) NOT NULL DEFAULT '0',
  `restrict_user` tinyint NOT NULL DEFAULT '0',
  `restrict_calendar` tinyint NOT NULL DEFAULT '0',
  `timezone` varchar(100) DEFAULT NULL,
  `iwidth` int NOT NULL DEFAULT '0',
  `iheight` int NOT NULL,
  `twidth` int NOT NULL,
  `theight` int NOT NULL,
  `watermark` tinyint(1) DEFAULT NULL,
  `reg_ver` tinyint(1) DEFAULT NULL,
  `allow_reg` tinyint(1) DEFAULT NULL,
  `reg_notification` tinyint(1) DEFAULT NULL,
  `auto_reg` tinyint(1) DEFAULT NULL,
  `protocol` varchar(20) NOT NULL DEFAULT 'mail',
  `mailpath` varchar(55) DEFAULT '/usr/sbin/sendmail',
  `smtp_host` varchar(100) DEFAULT NULL,
  `smtp_user` varchar(100) DEFAULT NULL,
  `smtp_pass` varchar(255) DEFAULT NULL,
  `smtp_port` varchar(10) DEFAULT '25',
  `smtp_crypto` varchar(10) DEFAULT NULL,
  `corn` datetime DEFAULT NULL,
  `customer_group` int NOT NULL,
  `default_email` varchar(100) NOT NULL,
  `mmode` tinyint(1) NOT NULL,
  `bc_fix` tinyint NOT NULL DEFAULT '0',
  `auto_detect_barcode` tinyint(1) NOT NULL DEFAULT '0',
  `captcha` tinyint(1) NOT NULL DEFAULT '1',
  `reference_format` tinyint(1) NOT NULL DEFAULT '1',
  `racks` tinyint(1) DEFAULT '0',
  `attributes` tinyint(1) NOT NULL DEFAULT '0',
  `product_expiry` tinyint(1) NOT NULL DEFAULT '0',
  `decimals` tinyint NOT NULL DEFAULT '2',
  `qty_decimals` tinyint NOT NULL DEFAULT '2',
  `decimals_sep` varchar(2) NOT NULL DEFAULT '.',
  `thousands_sep` varchar(2) NOT NULL DEFAULT ',',
  `invoice_view` tinyint(1) DEFAULT '0',
  `default_biller` int DEFAULT NULL,
  `envato_username` varchar(50) DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT NULL,
  `rtl` tinyint(1) DEFAULT '0',
  `each_spent` decimal(15,4) DEFAULT NULL,
  `ca_point` tinyint DEFAULT NULL,
  `each_sale` decimal(15,4) DEFAULT NULL,
  `sa_point` tinyint DEFAULT NULL,
  `update` tinyint(1) DEFAULT '0',
  `sac` tinyint(1) DEFAULT '0',
  `display_all_products` tinyint(1) DEFAULT '0',
  `display_symbol` tinyint(1) DEFAULT NULL,
  `symbol` varchar(50) DEFAULT NULL,
  `remove_expired` tinyint(1) DEFAULT '0',
  `barcode_separator` varchar(2) NOT NULL DEFAULT '-',
  `set_focus` tinyint(1) NOT NULL DEFAULT '0',
  `price_group` int DEFAULT NULL,
  `barcode_img` tinyint(1) NOT NULL DEFAULT '1',
  `ppayment_prefix` varchar(20) DEFAULT 'POP',
  `disable_editing` smallint DEFAULT '90',
  `qa_prefix` varchar(55) DEFAULT NULL,
  `update_cost` tinyint(1) DEFAULT NULL,
  `apis` tinyint(1) NOT NULL DEFAULT '0',
  `state` varchar(100) DEFAULT NULL,
  `pdf_lib` varchar(20) DEFAULT 'dompdf',
  `use_code_for_slug` tinyint(1) DEFAULT NULL,
  `ws_barcode_type` varchar(10) DEFAULT 'weight',
  `ws_barcode_chars` tinyint DEFAULT NULL,
  `flag_chars` tinyint DEFAULT NULL,
  `item_code_start` tinyint DEFAULT NULL,
  `item_code_chars` tinyint DEFAULT NULL,
  `price_start` tinyint DEFAULT NULL,
  `price_chars` tinyint DEFAULT NULL,
  `price_divide_by` int DEFAULT NULL,
  `weight_start` tinyint DEFAULT NULL,
  `weight_chars` tinyint DEFAULT NULL,
  `weight_divide_by` int DEFAULT NULL,
  `ksa_qrcode` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_settings`
--

INSERT INTO `sma_settings` (`setting_id`, `logo`, `logo2`, `site_name`, `language`, `default_warehouse`, `accounting_method`, `default_currency`, `default_tax_rate`, `rows_per_page`, `version`, `default_tax_rate2`, `dateformat`, `sales_prefix`, `quote_prefix`, `purchase_prefix`, `transfer_prefix`, `delivery_prefix`, `payment_prefix`, `return_prefix`, `returnp_prefix`, `expense_prefix`, `item_addition`, `theme`, `product_serial`, `default_discount`, `product_discount`, `discount_method`, `tax1`, `tax2`, `overselling`, `restrict_user`, `restrict_calendar`, `timezone`, `iwidth`, `iheight`, `twidth`, `theight`, `watermark`, `reg_ver`, `allow_reg`, `reg_notification`, `auto_reg`, `protocol`, `mailpath`, `smtp_host`, `smtp_user`, `smtp_pass`, `smtp_port`, `smtp_crypto`, `corn`, `customer_group`, `default_email`, `mmode`, `bc_fix`, `auto_detect_barcode`, `captcha`, `reference_format`, `racks`, `attributes`, `product_expiry`, `decimals`, `qty_decimals`, `decimals_sep`, `thousands_sep`, `invoice_view`, `default_biller`, `envato_username`, `purchase_code`, `rtl`, `each_spent`, `ca_point`, `each_sale`, `sa_point`, `update`, `sac`, `display_all_products`, `display_symbol`, `symbol`, `remove_expired`, `barcode_separator`, `set_focus`, `price_group`, `barcode_img`, `ppayment_prefix`, `disable_editing`, `qa_prefix`, `update_cost`, `apis`, `state`, `pdf_lib`, `use_code_for_slug`, `ws_barcode_type`, `ws_barcode_chars`, `flag_chars`, `item_code_start`, `item_code_chars`, `price_start`, `price_chars`, `price_divide_by`, `weight_start`, `weight_chars`, `weight_divide_by`, `ksa_qrcode`) VALUES
(1, 'MINI_SUPER_LA_BENDICI.png', 'LOGO_COMFIA_SOFT_(1).png', 'DEPOSITO LA CENTRAL', 'spanish', 1, 0, 'QTG', 0, 10, '3.5.2', 1, 5, 'VENTA', 'COTIZACION', 'COMPRA', 'TRANSFERENCIA', 'DESPACHO', 'PAGO', 'DEVOLUCION', 'RETORNO', 'GASTO', 0, 'default', 0, 1, 1, 1, 0, 1, 0, 1, 0, 'America/Guatemala', 800, 800, 150, 150, 0, 0, 0, 0, NULL, 'mail', '/usr/sbin/sendmail', 'pop.gmail.com', 'contact@sma.tecdiary.org', 'jEFTM4T63AiQ9dsidxhPKt9CIg4HQjCN58n/RW9vmdC/UDXCzRLR469ziZ0jjpFlbOg43LyoSmpJLBkcAHh0Yw==', '25', NULL, NULL, 1, 'sistemadeventas@gmail.com', 0, 4, 1, 0, 2, 0, 1, 0, 2, 2, '.', ',', 0, 3, 'jmoralesr', '9f190f89-635c-4e07-956b-86a38f831f27', 0, NULL, NULL, NULL, NULL, 0, 0, 1, 1, 'Q', 0, '-', 0, 1, 1, 'POP', 90, '', 1, 0, 'AN', 'dompdf', 0, 'weight', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_skrill`
--

CREATE TABLE `sma_skrill` (
  `id` int NOT NULL,
  `active` tinyint NOT NULL,
  `account_email` varchar(255) NOT NULL DEFAULT 'testaccount2@moneybookers.com',
  `secret_word` varchar(20) NOT NULL DEFAULT 'mbtest',
  `skrill_currency` varchar(3) NOT NULL DEFAULT 'USD',
  `fixed_charges` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `extra_charges_my` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `extra_charges_other` decimal(25,4) NOT NULL DEFAULT '0.0000'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_skrill`
--

INSERT INTO `sma_skrill` (`id`, `active`, `account_email`, `secret_word`, `skrill_currency`, `fixed_charges`, `extra_charges_my`, `extra_charges_other`) VALUES
(1, 1, 'testaccount2@moneybookers.com', 'mbtest', 'USD', 0.0000, 0.0000, 0.0000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_stock_counts`
--

CREATE TABLE `sma_stock_counts` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reference_no` varchar(55) NOT NULL,
  `warehouse_id` int NOT NULL,
  `type` varchar(10) NOT NULL,
  `initial_file` varchar(50) NOT NULL,
  `final_file` varchar(50) DEFAULT NULL,
  `brands` varchar(50) DEFAULT NULL,
  `brand_names` varchar(100) DEFAULT NULL,
  `categories` varchar(50) DEFAULT NULL,
  `category_names` varchar(100) DEFAULT NULL,
  `note` text,
  `products` int DEFAULT NULL,
  `rows` int DEFAULT NULL,
  `differences` int DEFAULT NULL,
  `matches` int DEFAULT NULL,
  `missing` int DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `finalized` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_stock_count_items`
--

CREATE TABLE `sma_stock_count_items` (
  `id` int NOT NULL,
  `stock_count_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `product_variant` varchar(55) DEFAULT NULL,
  `product_variant_id` int DEFAULT NULL,
  `expected` decimal(15,4) NOT NULL,
  `counted` decimal(15,4) NOT NULL,
  `cost` decimal(25,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_suspended_bills`
--

CREATE TABLE `sma_suspended_bills` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_id` int NOT NULL,
  `customer` varchar(55) DEFAULT NULL,
  `count` int NOT NULL,
  `order_discount_id` varchar(20) DEFAULT NULL,
  `order_tax_id` int DEFAULT NULL,
  `total` decimal(25,4) NOT NULL,
  `biller_id` int DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL,
  `created_by` int NOT NULL,
  `suspend_note` varchar(255) DEFAULT NULL,
  `shipping` decimal(15,4) DEFAULT '0.0000',
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_suspended_items`
--

CREATE TABLE `sma_suspended_items` (
  `id` int NOT NULL,
  `suspend_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `net_unit_price` decimal(25,4) NOT NULL,
  `unit_price` decimal(25,4) NOT NULL,
  `quantity` decimal(15,4) DEFAULT '0.0000',
  `warehouse_id` int DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `discount` varchar(55) DEFAULT NULL,
  `item_discount` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `option_id` int DEFAULT NULL,
  `product_type` varchar(20) DEFAULT NULL,
  `real_unit_price` decimal(25,4) DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_tax_rates`
--

CREATE TABLE `sma_tax_rates` (
  `id` int NOT NULL,
  `name` varchar(55) NOT NULL,
  `code` varchar(10) DEFAULT NULL,
  `rate` decimal(12,4) NOT NULL,
  `type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_tax_rates`
--

INSERT INTO `sma_tax_rates` (`id`, `name`, `code`, `rate`, `type`) VALUES
(1, 'No Tax', 'NT', 0.0000, '2'),
(2, 'VAT @10%', 'VAT10', 10.0000, '1'),
(3, 'GST @6%', 'GST', 6.0000, '1'),
(4, 'VAT @20%', 'VT20', 20.0000, '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_transfers`
--

CREATE TABLE `sma_transfers` (
  `id` int NOT NULL,
  `transfer_no` varchar(55) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `from_warehouse_id` int NOT NULL,
  `from_warehouse_code` varchar(55) NOT NULL,
  `from_warehouse_name` varchar(55) NOT NULL,
  `to_warehouse_id` int NOT NULL,
  `to_warehouse_code` varchar(55) NOT NULL,
  `to_warehouse_name` varchar(55) NOT NULL,
  `note` varchar(1000) DEFAULT NULL,
  `total` decimal(25,4) DEFAULT NULL,
  `total_tax` decimal(25,4) DEFAULT NULL,
  `grand_total` decimal(25,4) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `status` varchar(55) NOT NULL DEFAULT 'pending',
  `shipping` decimal(25,4) NOT NULL DEFAULT '0.0000',
  `attachment` varchar(55) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_transfer_items`
--

CREATE TABLE `sma_transfer_items` (
  `id` int NOT NULL,
  `transfer_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_code` varchar(55) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `option_id` int DEFAULT NULL,
  `expiry` date DEFAULT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `tax_rate_id` int DEFAULT NULL,
  `tax` varchar(55) DEFAULT NULL,
  `item_tax` decimal(25,4) DEFAULT NULL,
  `net_unit_cost` decimal(25,4) DEFAULT NULL,
  `subtotal` decimal(25,4) DEFAULT NULL,
  `quantity_balance` decimal(15,4) NOT NULL,
  `unit_cost` decimal(25,4) DEFAULT NULL,
  `real_unit_cost` decimal(25,4) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `warehouse_id` int DEFAULT NULL,
  `product_unit_id` int DEFAULT NULL,
  `product_unit_code` varchar(10) DEFAULT NULL,
  `unit_quantity` decimal(15,4) NOT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `cgst` decimal(25,4) DEFAULT NULL,
  `sgst` decimal(25,4) DEFAULT NULL,
  `igst` decimal(25,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_units`
--

CREATE TABLE `sma_units` (
  `id` int NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(55) NOT NULL,
  `base_unit` int DEFAULT NULL,
  `operator` varchar(1) DEFAULT NULL,
  `unit_value` varchar(55) DEFAULT NULL,
  `operation_value` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_units`
--

INSERT INTO `sma_units` (`id`, `code`, `name`, `base_unit`, `operator`, `unit_value`, `operation_value`) VALUES
(1, 'U1', 'UNIDAD', NULL, NULL, NULL, NULL),
(2, 'U2', 'PIEZA', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_users`
--

CREATE TABLE `sma_users` (
  `id` int UNSIGNED NOT NULL,
  `last_ip_address` varbinary(45) DEFAULT NULL,
  `ip_address` varbinary(45) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(40) NOT NULL,
  `salt` varchar(40) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `activation_code` varchar(40) DEFAULT NULL,
  `forgotten_password_code` varchar(40) DEFAULT NULL,
  `forgotten_password_time` int UNSIGNED DEFAULT NULL,
  `remember_code` varchar(40) DEFAULT NULL,
  `created_on` int UNSIGNED NOT NULL,
  `last_login` int UNSIGNED DEFAULT NULL,
  `active` tinyint UNSIGNED DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(55) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `group_id` int UNSIGNED NOT NULL,
  `warehouse_id` int UNSIGNED DEFAULT NULL,
  `biller_id` int UNSIGNED DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `show_cost` tinyint(1) DEFAULT '0',
  `show_price` tinyint(1) DEFAULT '0',
  `award_points` int DEFAULT '0',
  `view_right` tinyint(1) NOT NULL DEFAULT '0',
  `edit_right` tinyint(1) NOT NULL DEFAULT '0',
  `allow_discount` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_users`
--

INSERT INTO `sma_users` (`id`, `last_ip_address`, `ip_address`, `username`, `password`, `salt`, `email`, `activation_code`, `forgotten_password_code`, `forgotten_password_time`, `remember_code`, `created_on`, `last_login`, `active`, `first_name`, `last_name`, `company`, `phone`, `avatar`, `gender`, `group_id`, `warehouse_id`, `biller_id`, `company_id`, `show_cost`, `show_price`, `award_points`, `view_right`, `edit_right`, `allow_discount`) VALUES
(2, 0x3137322e31382e302e31, 0x3139302e3134332e3139312e313038, 'vendedor1', 'a1b2c3d4e5b970347d174ca0676c03cfcff0f5cb', NULL, 'vendedor1@gmail.com', NULL, NULL, NULL, '889c0b61f14a530071e87971a5e7f35f68a1889b', 1707757316, 1767055119, 1, 'Vendedor1 ', 'Vendedor1', 'COMFIA SOFT', '444555', NULL, 'male', 5, 1, 3, NULL, NULL, 1, 0, 0, 0, 0),
(3, 0x3137322e31382e302e31, 0x3139302e3134332e3139312e313038, 'admin', 'a1b2c3d4e5b970347d174ca0676c03cfcff0f5cb', NULL, 'webadmin@gmail.com', NULL, NULL, NULL, NULL, 1707758541, 1765964415, 1, 'Web', 'Master', 'DEMO SISTEMAS', '44445555', NULL, 'male', 1, NULL, NULL, NULL, 0, 0, 0, 1, 0, 0),
(4, 0x3137322e31382e302e31, 0x3139302e3134332e3139312e313838, 'administrador', 'a1b2c3d4e5b970347d174ca0676c03cfcff0f5cb', NULL, 'administrador@gmail.com', NULL, NULL, NULL, '4d08e3f1f981ba9cb2040f56491ac39acf950a83', 1709487632, 1774661774, 1, 'Administrador', 'Administrador', 'DEMOSISTEMAS', '44445555', NULL, 'male', 6, 1, 3, NULL, 1, 1, 0, 1, 1, 1),
(5, 0x3137322e31382e302e31, 0x3139302e3134332e3139312e3335, 'superadmin', 'a1b2c3d4e5b970347d174ca0676c03cfcff0f5cb', NULL, 'superadmin@gmail.com', NULL, NULL, NULL, '8b8b45c4e3375e55c7112b53c0b56e550541ce1c', 1758074262, 1766115708, 1, 'Superusuario', 'Dueño ', 'Demo Sistemas', '45454554', NULL, 'male', 1, NULL, NULL, NULL, 0, 0, 0, 1, 0, 0),
(6, NULL, 0x3138362e3135312e3131392e313133, 'devgt', 'a1b2c3d4e5b970347d174ca0676c03cfcff0f5cb', NULL, 'devgt@gmail.com', NULL, NULL, NULL, NULL, 1759519489, 1759519489, 1, 'dev', 'gt', 'General', '44445555', NULL, 'male', 2, 0, 0, NULL, 0, 0, 0, 1, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_user_logins`
--

CREATE TABLE `sma_user_logins` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `company_id` int DEFAULT NULL,
  `ip_address` varbinary(16) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_variants`
--

CREATE TABLE `sma_variants` (
  `id` int NOT NULL,
  `name` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_warehouses`
--

CREATE TABLE `sma_warehouses` (
  `id` int NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `map` varchar(255) DEFAULT NULL,
  `phone` varchar(55) DEFAULT NULL,
  `email` varchar(55) DEFAULT NULL,
  `price_group_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_warehouses`
--

INSERT INTO `sma_warehouses` (`id`, `code`, `name`, `address`, `map`, `phone`, `email`, `price_group_id`) VALUES
(1, 'S1', 'DEPOSITO LA CENTRAL', '<p>2av 4-35 Zona 4, Catarina</p>', NULL, '77769684', 'depositolacentral@gmail.com', 0),
(3, 'S2', 'SUCURSAL II', '<p>SS</p>', NULL, '555557555', 'SUCURSALII@GMAIL.COM', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_warehouses_products`
--

CREATE TABLE `sma_warehouses_products` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `rack` varchar(55) DEFAULT NULL,
  `avg_cost` decimal(25,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_warehouses_products`
--

INSERT INTO `sma_warehouses_products` (`id`, `product_id`, `warehouse_id`, `quantity`, `rack`, `avg_cost`) VALUES
(6, 4, 1, 0.0000, NULL, 0.0000),
(7, 5, 1, 0.0000, NULL, 1050.0000),
(8, 6, 1, 0.0000, NULL, 1.0000),
(9, 7, 1, 0.0000, NULL, 2.0000),
(10, 8, 1, 0.0000, NULL, 1.0000),
(11, 1, 1, 0.0000, NULL, 0.0000),
(12, 2, 1, 0.0000, NULL, 3.0000),
(14, 10, 1, 377.0000, NULL, 2.0000),
(16, 12, 1, 419.0000, NULL, 1.0000),
(18, 14, 1, 163.0000, NULL, 1.0000),
(19, 15, 1, 472.0000, NULL, 1.0000),
(20, 16, 1, 376.0000, NULL, 2.0000),
(21, 17, 1, 979.0000, NULL, 5.0000),
(22, 18, 1, 1960.0000, NULL, 5.0000),
(23, 19, 1, 970.0000, NULL, 10.0000),
(24, 20, 1, 970.0000, NULL, 10.0000),
(25, 21, 1, 0.0000, NULL, 0.0000),
(26, 22, 1, 0.0000, NULL, 0.0000),
(27, 22, 3, 0.0000, NULL, 0.0000),
(28, 23, 1, 0.0000, NULL, 1.0000),
(29, 23, 3, 0.0000, NULL, 1.0000),
(30, 24, 1, 9.0000, NULL, 2.0000),
(31, 24, 3, 0.0000, NULL, 2.0000),
(32, 25, 1, 19.0000, NULL, 6.0000),
(33, 25, 3, 0.0000, NULL, 6.0000),
(34, 26, 1, 20.0000, NULL, 5.0000),
(35, 26, 3, 0.0000, NULL, 5.0000),
(36, 27, 1, 17.0000, NULL, 7.0000),
(37, 27, 3, 0.0000, NULL, 7.0000),
(38, 28, 1, 20.0000, NULL, 10.0000),
(39, 28, 3, 0.0000, NULL, 10.0000),
(40, 29, 1, 0.0000, NULL, 1.0000),
(41, 29, 3, 0.0000, NULL, 1.0000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_warehouses_products_variants`
--

CREATE TABLE `sma_warehouses_products_variants` (
  `id` int NOT NULL,
  `option_id` int NOT NULL,
  `product_id` int NOT NULL,
  `warehouse_id` int NOT NULL,
  `quantity` decimal(15,4) NOT NULL,
  `rack` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `sma_addresses`
--
ALTER TABLE `sma_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_id` (`company_id`);

--
-- Indices de la tabla `sma_adjustments`
--
ALTER TABLE `sma_adjustments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `warehouse_id` (`warehouse_id`);

--
-- Indices de la tabla `sma_adjustment_items`
--
ALTER TABLE `sma_adjustment_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `adjustment_id` (`adjustment_id`);

--
-- Indices de la tabla `sma_attachments`
--
ALTER TABLE `sma_attachments`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_brands`
--
ALTER TABLE `sma_brands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `name` (`name`);

--
-- Indices de la tabla `sma_calendar`
--
ALTER TABLE `sma_calendar`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_captcha`
--
ALTER TABLE `sma_captcha`
  ADD PRIMARY KEY (`captcha_id`),
  ADD KEY `word` (`word`);

--
-- Indices de la tabla `sma_categories`
--
ALTER TABLE `sma_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_combo_items`
--
ALTER TABLE `sma_combo_items`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_companies`
--
ALTER TABLE `sma_companies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `group_id` (`group_id`),
  ADD KEY `group_id_2` (`group_id`);

--
-- Indices de la tabla `sma_costing`
--
ALTER TABLE `sma_costing`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_currencies`
--
ALTER TABLE `sma_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_customer_groups`
--
ALTER TABLE `sma_customer_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_date_format`
--
ALTER TABLE `sma_date_format`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_deliveries`
--
ALTER TABLE `sma_deliveries`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_deposits`
--
ALTER TABLE `sma_deposits`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_expenses`
--
ALTER TABLE `sma_expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_expense_categories`
--
ALTER TABLE `sma_expense_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_gift_cards`
--
ALTER TABLE `sma_gift_cards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `card_no` (`card_no`);

--
-- Indices de la tabla `sma_gift_card_topups`
--
ALTER TABLE `sma_gift_card_topups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `card_id` (`card_id`);

--
-- Indices de la tabla `sma_groups`
--
ALTER TABLE `sma_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_login_attempts`
--
ALTER TABLE `sma_login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_logs`
--
ALTER TABLE `sma_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_notifications`
--
ALTER TABLE `sma_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_order_ref`
--
ALTER TABLE `sma_order_ref`
  ADD PRIMARY KEY (`ref_id`);

--
-- Indices de la tabla `sma_payments`
--
ALTER TABLE `sma_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_paypal`
--
ALTER TABLE `sma_paypal`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_permissions`
--
ALTER TABLE `sma_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_pos_register`
--
ALTER TABLE `sma_pos_register`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_pos_settings`
--
ALTER TABLE `sma_pos_settings`
  ADD PRIMARY KEY (`pos_id`);

--
-- Indices de la tabla `sma_price_groups`
--
ALTER TABLE `sma_price_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `name` (`name`);

--
-- Indices de la tabla `sma_printers`
--
ALTER TABLE `sma_printers`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_products`
--
ALTER TABLE `sma_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `id` (`id`),
  ADD KEY `id_2` (`id`),
  ADD KEY `category_id_2` (`category_id`),
  ADD KEY `unit` (`unit`),
  ADD KEY `brand` (`brand`);

--
-- Indices de la tabla `sma_product_photos`
--
ALTER TABLE `sma_product_photos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_product_prices`
--
ALTER TABLE `sma_product_prices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `price_group_id` (`price_group_id`);

--
-- Indices de la tabla `sma_product_variants`
--
ALTER TABLE `sma_product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_product_id_name` (`product_id`,`name`);

--
-- Indices de la tabla `sma_promos`
--
ALTER TABLE `sma_promos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_purchases`
--
ALTER TABLE `sma_purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_purchase_items`
--
ALTER TABLE `sma_purchase_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_id` (`purchase_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `sma_quantity_price_breaks`
--
ALTER TABLE `sma_quantity_price_breaks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `sma_quotes`
--
ALTER TABLE `sma_quotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_quote_items`
--
ALTER TABLE `sma_quote_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_id` (`quote_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `sma_returns`
--
ALTER TABLE `sma_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_return_items`
--
ALTER TABLE `sma_return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `return_id` (`return_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `product_id_2` (`product_id`,`return_id`),
  ADD KEY `return_id_2` (`return_id`,`product_id`);

--
-- Indices de la tabla `sma_sales`
--
ALTER TABLE `sma_sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_sale_items`
--
ALTER TABLE `sma_sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `product_id_2` (`product_id`,`sale_id`),
  ADD KEY `sale_id_2` (`sale_id`,`product_id`);

--
-- Indices de la tabla `sma_sessions`
--
ALTER TABLE `sma_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`);

--
-- Indices de la tabla `sma_settings`
--
ALTER TABLE `sma_settings`
  ADD PRIMARY KEY (`setting_id`);

--
-- Indices de la tabla `sma_skrill`
--
ALTER TABLE `sma_skrill`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_stock_counts`
--
ALTER TABLE `sma_stock_counts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `warehouse_id` (`warehouse_id`);

--
-- Indices de la tabla `sma_stock_count_items`
--
ALTER TABLE `sma_stock_count_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_count_id` (`stock_count_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `sma_suspended_bills`
--
ALTER TABLE `sma_suspended_bills`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_suspended_items`
--
ALTER TABLE `sma_suspended_items`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_tax_rates`
--
ALTER TABLE `sma_tax_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_transfers`
--
ALTER TABLE `sma_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_transfer_items`
--
ALTER TABLE `sma_transfer_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transfer_id` (`transfer_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `sma_units`
--
ALTER TABLE `sma_units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `base_unit` (`base_unit`);

--
-- Indices de la tabla `sma_users`
--
ALTER TABLE `sma_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `group_id` (`group_id`,`warehouse_id`,`biller_id`),
  ADD KEY `group_id_2` (`group_id`,`company_id`);

--
-- Indices de la tabla `sma_user_logins`
--
ALTER TABLE `sma_user_logins`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_variants`
--
ALTER TABLE `sma_variants`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_warehouses`
--
ALTER TABLE `sma_warehouses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indices de la tabla `sma_warehouses_products`
--
ALTER TABLE `sma_warehouses_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `warehouse_id` (`warehouse_id`);

--
-- Indices de la tabla `sma_warehouses_products_variants`
--
ALTER TABLE `sma_warehouses_products_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `option_id` (`option_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `warehouse_id` (`warehouse_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `sma_addresses`
--
ALTER TABLE `sma_addresses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_adjustments`
--
ALTER TABLE `sma_adjustments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `sma_adjustment_items`
--
ALTER TABLE `sma_adjustment_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `sma_attachments`
--
ALTER TABLE `sma_attachments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_brands`
--
ALTER TABLE `sma_brands`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `sma_calendar`
--
ALTER TABLE `sma_calendar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_captcha`
--
ALTER TABLE `sma_captcha`
  MODIFY `captcha_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_categories`
--
ALTER TABLE `sma_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sma_combo_items`
--
ALTER TABLE `sma_combo_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_companies`
--
ALTER TABLE `sma_companies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sma_costing`
--
ALTER TABLE `sma_costing`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT de la tabla `sma_currencies`
--
ALTER TABLE `sma_currencies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `sma_customer_groups`
--
ALTER TABLE `sma_customer_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sma_date_format`
--
ALTER TABLE `sma_date_format`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sma_deliveries`
--
ALTER TABLE `sma_deliveries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_deposits`
--
ALTER TABLE `sma_deposits`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_expenses`
--
ALTER TABLE `sma_expenses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_expense_categories`
--
ALTER TABLE `sma_expense_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sma_gift_cards`
--
ALTER TABLE `sma_gift_cards`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_gift_card_topups`
--
ALTER TABLE `sma_gift_card_topups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_groups`
--
ALTER TABLE `sma_groups`
  MODIFY `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sma_login_attempts`
--
ALTER TABLE `sma_login_attempts`
  MODIFY `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT de la tabla `sma_logs`
--
ALTER TABLE `sma_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `sma_notifications`
--
ALTER TABLE `sma_notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sma_order_ref`
--
ALTER TABLE `sma_order_ref`
  MODIFY `ref_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sma_payments`
--
ALTER TABLE `sma_payments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de la tabla `sma_permissions`
--
ALTER TABLE `sma_permissions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_pos_register`
--
ALTER TABLE `sma_pos_register`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sma_price_groups`
--
ALTER TABLE `sma_price_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_printers`
--
ALTER TABLE `sma_printers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_products`
--
ALTER TABLE `sma_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `sma_product_photos`
--
ALTER TABLE `sma_product_photos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_product_prices`
--
ALTER TABLE `sma_product_prices`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sma_product_variants`
--
ALTER TABLE `sma_product_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sma_promos`
--
ALTER TABLE `sma_promos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_purchases`
--
ALTER TABLE `sma_purchases`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_purchase_items`
--
ALTER TABLE `sma_purchase_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `sma_quantity_price_breaks`
--
ALTER TABLE `sma_quantity_price_breaks`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de la tabla `sma_quotes`
--
ALTER TABLE `sma_quotes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_quote_items`
--
ALTER TABLE `sma_quote_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_returns`
--
ALTER TABLE `sma_returns`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_return_items`
--
ALTER TABLE `sma_return_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_sales`
--
ALTER TABLE `sma_sales`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de la tabla `sma_sale_items`
--
ALTER TABLE `sma_sale_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT de la tabla `sma_stock_counts`
--
ALTER TABLE `sma_stock_counts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_stock_count_items`
--
ALTER TABLE `sma_stock_count_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_suspended_bills`
--
ALTER TABLE `sma_suspended_bills`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_suspended_items`
--
ALTER TABLE `sma_suspended_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_tax_rates`
--
ALTER TABLE `sma_tax_rates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sma_transfers`
--
ALTER TABLE `sma_transfers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_transfer_items`
--
ALTER TABLE `sma_transfer_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_units`
--
ALTER TABLE `sma_units`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_users`
--
ALTER TABLE `sma_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `sma_user_logins`
--
ALTER TABLE `sma_user_logins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_variants`
--
ALTER TABLE `sma_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses`
--
ALTER TABLE `sma_warehouses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses_products`
--
ALTER TABLE `sma_warehouses_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses_products_variants`
--
ALTER TABLE `sma_warehouses_products_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `sma_quantity_price_breaks`
--
ALTER TABLE `sma_quantity_price_breaks`
  ADD CONSTRAINT `sma_quantity_price_breaks_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `sma_products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
