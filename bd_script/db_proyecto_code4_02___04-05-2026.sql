-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: db
-- Tiempo de generación: 04-05-2026 a las 19:49:06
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
-- Base de datos: `db_proyecto_code4_2`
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
(1, '2026-03-22 19:15:00', 'PRUEBAS', 1, '', NULL, 2, NULL, NULL, NULL),
(2, '2026-04-09 14:07:00', '2026/04/0001', 1, '', NULL, 3, NULL, NULL, NULL),
(3, '2026-04-09 14:09:00', '2026/04/0002', 1, '', NULL, 3, NULL, NULL, NULL),
(4, '2026-04-18 13:53:00', 'PRUEBAS', 1, '', NULL, 3, NULL, NULL, NULL),
(5, '2026-04-29 01:57:00', '2026/04/0003', 1, '', NULL, 3, NULL, NULL, NULL);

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
(1, 1, 5, NULL, 24.0000, 1, '', 'addition'),
(2, 1, 4, NULL, 50.0000, 1, '', 'addition'),
(3, 1, 3, NULL, 200.0000, 1, '', 'addition'),
(4, 2, 17, NULL, 100.0000, 1, '', 'addition'),
(5, 3, 20, NULL, 100.0000, 1, '', 'addition'),
(6, 4, 21, NULL, 100.0000, 1, '', 'addition'),
(7, 5, 24, NULL, 100.0000, 1, '', 'addition');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_api_keys`
--

CREATE TABLE `sma_api_keys` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `reference` varchar(40) NOT NULL,
  `key` varchar(40) NOT NULL,
  `level` int NOT NULL,
  `ignore_limits` tinyint(1) NOT NULL DEFAULT '0',
  `is_private_key` tinyint(1) NOT NULL DEFAULT '0',
  `ip_addresses` text,
  `date_created` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_api_limits`
--

CREATE TABLE `sma_api_limits` (
  `id` int NOT NULL,
  `uri` varchar(255) NOT NULL,
  `count` int NOT NULL,
  `hour_started` int NOT NULL,
  `api_key` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_api_logs`
--

CREATE TABLE `sma_api_logs` (
  `id` int NOT NULL,
  `uri` varchar(255) NOT NULL,
  `method` varchar(6) NOT NULL,
  `params` text,
  `api_key` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `time` int NOT NULL,
  `rtime` float DEFAULT NULL,
  `authorized` varchar(1) NOT NULL,
  `response_code` smallint DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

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
(1, 'M1', 'GENERAL', NULL, 'general', 'MARCAS GENERALES'),
(2, 'M2', 'BAYER', NULL, 'bayer', 'BAYER');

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
-- Estructura de tabla para la tabla `sma_cart`
--

CREATE TABLE `sma_cart` (
  `id` varchar(40) NOT NULL,
  `time` varchar(30) NOT NULL,
  `user_id` int DEFAULT NULL,
  `data` text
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
(1, 'C1', 'GENERAL ', NULL, 0, 'general', 'General');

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
(1, 3, 'customer', 1, 'General', 'Walk-in Customer', 'Walk-in Customer', '', 'Customer Address', 'Petaling Jaya', 'Selangor', '46000', 'Malaysia', '0123456789', 'customer@tecdiary.com', '', '', '', '', '', '', NULL, 0, 'logo.png', 0, NULL, NULL, NULL, NULL),
(2, 4, 'supplier', NULL, NULL, 'Test Supplier', 'Supplier Company Name', NULL, 'Supplier Address', 'Petaling Jaya', 'Selangor', '46050', 'Malaysia', '0123456789', 'supplier@tecdiary.com', '-', '-', '-', '-', '-', '-', NULL, 0, 'logo.png', 0, NULL, NULL, NULL, NULL),
(3, NULL, 'biller', NULL, NULL, 'Adminisrtrador', 'Sucursal Principal', '5555', 'Biller adddress', 'City', '', '', 'Country', '012345678', 'saleem@tecdiary.com', '', '', '', '', '', '', ' Thank you for shopping with us. Please come again', 0, 'logo1.png', 0, NULL, NULL, NULL, ''),
(4, NULL, 'biller', NULL, NULL, 'Administrador II', 'SUCURSAL II', '', 'Ciudad', 'City', '', '', '', '44445555', 'administrador2@gmail.com', '', '', '', '', '', '', '', 0, 'logo.png', 0, NULL, NULL, NULL, ''),
(5, 4, 'supplier', NULL, NULL, 'JUAN PEREZ', 'PROVEEDOR GENERAL', '', 'ZONA 1 ', 'GUATEMALA', '', '', '', '56667889', 'PROVEEDORGENERAL@GMAIL.COM', '', '', '', '', '', '', NULL, 0, 'logo.png', 0, NULL, NULL, NULL, '');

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
(1, '2026-03-22', 4, 1, 1, 4, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 49.0000, 1, 0, NULL, NULL, NULL),
(2, '2026-03-22', 5, 2, 1, 3, 1.0000, 25.0000, 25.0000, 50.0000, 50.0000, 23.0000, 1, 0, NULL, NULL, NULL),
(3, '2026-03-22', 3, 3, 1, 5, 1.0000, 0.5000, 0.5000, 1.0000, 1.0000, 199.0000, 1, 0, NULL, NULL, NULL),
(4, '2026-03-22', 1, 4, 1, 1, 1.0000, 1.0000, 1.0000, 2.0000, 2.0000, 11.0000, 1, 0, NULL, 1, NULL),
(5, '2026-03-22', 4, 5, 2, 4, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 48.0000, 1, 0, NULL, NULL, NULL),
(6, '2026-03-22', 5, 6, 2, 3, 1.0000, 25.0000, 25.0000, 50.0000, 50.0000, 22.0000, 1, 0, NULL, NULL, NULL),
(7, '2026-03-22', 3, 7, 2, 5, 1.0000, 0.5000, 0.5000, 1.0000, 1.0000, 198.0000, 1, 0, NULL, NULL, NULL),
(8, '2026-03-22', 1, 8, 2, 1, 1.0000, 1.0000, 1.0000, 2.0000, 2.0000, 10.0000, 1, 0, NULL, 1, NULL),
(9, '2026-04-09', 2, 9, 3, 2, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 11.0000, 1, 0, NULL, 1, NULL),
(10, '2026-04-09', 20, 10, 4, 7, 1.0000, 100.0000, 100.0000, 20.0000, 20.0000, 99.0000, 1, 0, NULL, NULL, NULL),
(11, '2026-04-09', 20, 11, 5, 7, 2.0000, 100.0000, 100.0000, 20.0000, 20.0000, 97.0000, 1, 0, NULL, NULL, NULL),
(12, '2026-04-09', 20, 12, 6, 7, 12.0000, 100.0000, 100.0000, 101.0000, 101.0000, 85.0000, 1, 0, NULL, NULL, NULL),
(17, '2026-04-09', 20, 13, 11, 7, 12.0000, 100.0000, 100.0000, 101.0000, 101.0000, 73.0000, 1, 0, NULL, NULL, NULL),
(18, '2026-04-09', 2, 14, 11, 2, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 10.0000, 1, 0, NULL, 1, NULL),
(19, '2026-04-09', 20, 15, 12, 7, 12.0000, 100.0000, 100.0000, 101.0000, 101.0000, 61.0000, 1, 0, NULL, NULL, NULL),
(20, '2026-04-09', 2, 16, 12, 2, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 9.0000, 1, 0, NULL, 1, NULL),
(21, '2026-04-09', 20, 17, 13, 7, 36.0000, 100.0000, 100.0000, 100.0000, 100.0000, 25.0000, 1, 0, NULL, NULL, NULL),
(22, '2026-04-17', 3, 18, 14, 5, 1.0000, 0.5000, 0.5000, 1.0000, 1.0000, 197.0000, 1, 0, NULL, NULL, NULL),
(23, '2026-04-17', 5, 19, 14, 3, 1.0000, 25.0000, 25.0000, 50.0000, 50.0000, 21.0000, 1, 0, NULL, NULL, NULL),
(24, '2026-04-17', 17, 20, 14, 6, 1.0000, 100.0000, 100.0000, 150.0000, 150.0000, 99.0000, 1, 0, NULL, NULL, NULL),
(25, '2026-04-17', 20, 21, 14, 7, 1.0000, 100.0000, 100.0000, 20.0000, 20.0000, 24.0000, 1, 0, NULL, NULL, NULL),
(26, '2026-04-17', 2, 22, 14, 2, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 8.0000, 1, 0, NULL, 1, NULL),
(27, '2026-04-17', 4, 23, 14, 4, 1.0000, 5.0000, 5.0000, 10.0000, 10.0000, 47.0000, 1, 0, NULL, NULL, NULL),
(28, '2026-04-17', 3, 24, 15, 5, 1.0000, 0.5000, 0.5000, 1.0000, 1.0000, 196.0000, 1, 0, NULL, NULL, NULL),
(29, '2026-04-17', 5, 25, 15, 3, 1.0000, 25.0000, 25.0000, 50.0000, 50.0000, 20.0000, 1, 0, NULL, NULL, NULL),
(30, '2026-04-18', 2, 26, 16, 2, 5.0000, 5.0000, 5.0000, 10.0000, 10.0000, 3.0000, 1, 0, NULL, 1, NULL),
(31, '2026-04-18', 21, 27, 17, 8, 21.0000, 1.0000, 1.0000, 12.0000, 12.0000, 79.0000, 1, 0, NULL, NULL, NULL),
(32, '2026-04-21', 21, 28, 18, 8, 1.0000, 1.0000, 1.0000, 180.0000, 180.0000, 78.0000, 1, 0, NULL, NULL, NULL),
(33, '2026-04-21', 21, 29, 19, 8, 1.0000, 1.0000, 1.0000, 15.0000, 15.0000, 77.0000, 1, 0, NULL, NULL, NULL),
(34, '2026-04-21', 21, 30, 20, 8, 1.0000, 1.0000, 1.0000, 15.0000, 15.0000, 76.0000, 1, 0, NULL, NULL, NULL),
(35, '2026-04-21', 21, 31, 21, 8, 1.0000, 1.0000, 1.0000, 180.0000, 180.0000, 75.0000, 1, 0, NULL, NULL, NULL),
(36, '2026-04-21', 21, 32, 22, 8, 1.0000, 1.0000, 1.0000, 180.0000, 180.0000, 74.0000, 1, 0, NULL, NULL, NULL),
(37, '2026-04-21', 21, 33, 23, 8, 1.0000, 1.0000, 1.0000, 15.0000, 15.0000, 73.0000, 1, 0, NULL, NULL, NULL),
(38, '2026-04-21', 21, 34, 24, 8, 10.0000, 1.0000, 1.0000, 180.0000, 180.0000, 63.0000, 1, 0, NULL, NULL, NULL),
(39, '2026-04-25', 21, 35, 25, 8, 1.0000, 1.0000, 1.0000, 10.0000, 10.0000, 62.0000, 1, 0, NULL, NULL, NULL),
(40, '2026-04-29', 24, 36, 26, 9, 1.0000, 10.0000, 10.0000, 18.0000, 18.0000, 99.0000, 1, 0, NULL, NULL, NULL);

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
(2, 'EUR', 'EURO', 0.7340, 0, NULL);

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
(5, 'ventas', 'Vendedores'),
(6, 'pruebas', 'PRUBAS_GRUPOS');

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

--
-- Volcado de datos para la tabla `sma_notifications`
--

INSERT INTO `sma_notifications` (`id`, `comment`, `date`, `from_date`, `till_date`, `scope`) VALUES
(1, '<p> Y el hombre bueno del buen tesoro de su corazón, saca lo bueno</p>', '2014-08-15 06:00:57', '2015-01-01 00:00:00', '2017-01-01 00:00:00', 3);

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
(1, '2015-03-01', 1, 1, 1, 1, 23, 1, 23, 1, 1, 1, 1, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_pages`
--

CREATE TABLE `sma_pages` (
  `id` int NOT NULL,
  `name` varchar(15) NOT NULL,
  `title` varchar(60) NOT NULL,
  `description` varchar(180) NOT NULL,
  `slug` varchar(55) DEFAULT NULL,
  `body` text NOT NULL,
  `active` tinyint(1) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `order_no` tinyint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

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
(1, '2026-03-22 19:17:49', 1, NULL, NULL, 'IPAY2026/03/0001', NULL, 'cash', '', '', '', '', '', '', 63.0000, NULL, 2, NULL, 'received', '', 63.0000, 0.0000, NULL),
(2, '2026-03-22 19:38:13', 2, NULL, NULL, 'IPAY2026/03/0002', NULL, 'cash', '', '', '', '', '', '', 63.0000, NULL, 2, NULL, 'received', '', 63.0000, 0.0000, NULL),
(3, '2026-04-09 16:30:03', 3, NULL, NULL, 'IPAY2026/04/0003', NULL, 'cash', '', '', '', '', '', '', 10.0000, NULL, 3, NULL, 'received', '', 10.0000, 0.0000, NULL),
(4, '2026-04-09 16:31:18', 4, NULL, NULL, 'IPAY2026/04/0004', NULL, 'cash', '', '', '', '', '', '', 20.0000, NULL, 3, NULL, 'received', '', 20.0000, 0.0000, NULL),
(5, '2026-04-09 16:33:10', 5, NULL, NULL, 'IPAY2026/04/0005', NULL, 'cash', '', '', '', '', '', '', 40.0000, NULL, 3, NULL, 'received', '', 40.0000, 0.0000, NULL),
(6, '2026-04-09 16:33:43', 6, NULL, NULL, 'IPAY2026/04/0006', NULL, 'cash', '', '', '', '', '', '', 101.0000, NULL, 3, NULL, 'received', '', 101.0000, 0.0000, NULL),
(7, '2026-04-09 17:30:46', 11, NULL, NULL, 'IPAY2026/04/0007', NULL, 'cash', '', '', '', '', '', '', 111.0000, NULL, 3, NULL, 'received', '', 111.0000, 0.0000, NULL),
(8, '2026-04-09 17:33:44', 12, NULL, NULL, 'IPAY2026/04/0008', NULL, 'cash', '', '', '', '', '', '', 111.0000, NULL, 3, NULL, 'received', '', 111.0000, 0.0000, NULL),
(9, '2026-04-09 17:34:41', 13, NULL, NULL, 'IPAY2026/04/0009', NULL, 'cash', '', '', '', '', '', '', 300.0000, NULL, 3, NULL, 'received', '', 300.0000, 0.0000, NULL),
(10, '2026-04-17 11:07:14', 14, NULL, NULL, 'IPAY2026/04/0010', NULL, 'cash', '', '', '', '', '', '', 241.0000, NULL, 3, NULL, 'received', '', 241.0000, 0.0000, NULL),
(11, '2026-04-17 20:43:02', 15, NULL, NULL, 'IPAY2026/04/0011', NULL, 'cash', '', '', '', '', '', '', 51.0000, NULL, 3, NULL, 'received', '', 51.0000, 0.0000, NULL),
(12, '2026-04-18 16:46:35', 16, NULL, NULL, 'IPAY2026/04/0012', NULL, 'cash', '', '', '', '', '', '', 50.0000, NULL, 3, NULL, 'received', '', 50.0000, 0.0000, NULL),
(13, '2026-04-18 17:16:12', 17, NULL, NULL, 'IPAY2026/04/0013', NULL, 'cash', '', '', '', '', '', '', 252.0000, NULL, 3, NULL, 'received', '', 252.0000, 0.0000, NULL),
(14, '2026-04-22 01:49:04', 18, NULL, NULL, 'IPAY2026/04/0014', NULL, 'cash', '', '', '', '', '', '', 180.0000, NULL, 3, NULL, 'received', '', 180.0000, 0.0000, NULL),
(15, '2026-04-22 01:51:07', 19, NULL, NULL, 'IPAY2026/04/0015', NULL, 'cash', '', '', '', '', '', '', 15.0000, NULL, 3, NULL, 'received', '', 15.0000, 0.0000, NULL),
(16, '2026-04-22 01:54:53', 20, NULL, NULL, 'IPAY2026/04/0016', NULL, 'cash', '', '', '', '', '', '', 15.0000, NULL, 3, NULL, 'received', '', 15.0000, 0.0000, NULL),
(17, '2026-04-22 01:58:28', 21, NULL, NULL, 'IPAY2026/04/0017', NULL, 'cash', '', '', '', '', '', '', 180.0000, NULL, 3, NULL, 'received', '', 180.0000, 0.0000, NULL),
(18, '2026-04-22 02:03:52', 22, NULL, NULL, 'IPAY2026/04/0018', NULL, 'cash', '', '', '', '', '', '', 180.0000, NULL, 3, NULL, 'received', '', 180.0000, 0.0000, NULL),
(19, '2026-04-22 02:04:00', 23, NULL, NULL, 'IPAY2026/04/0019', NULL, 'cash', '', '', '', '', '', '', 15.0000, NULL, 3, NULL, 'received', '', 15.0000, 0.0000, NULL),
(20, '2026-04-22 02:04:15', 24, NULL, NULL, 'IPAY2026/04/0020', NULL, 'cash', '', '', '', '', '', '', 180.0000, NULL, 3, NULL, 'received', '', 180.0000, 0.0000, NULL),
(21, '2026-04-25 21:12:56', 25, NULL, NULL, 'IPAY2026/04/0021', NULL, 'cash', '', '', '', '', '', '', 10.0000, NULL, 3, NULL, 'received', '', 10.0000, 0.0000, NULL),
(22, '2026-04-29 10:25:58', 26, NULL, NULL, 'IPAY2026/04/0022', NULL, 'cash', '', '', '', '', '', '', 18.0000, NULL, 3, NULL, 'received', '', 18.0000, 0.0000, NULL);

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
  `sales_cobro_mayorista` tinyint(1) NOT NULL DEFAULT '0',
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

INSERT INTO `sma_permissions` (`id`, `group_id`, `products-index`, `products-add`, `products-edit`, `products-delete`, `products-cost`, `products-price`, `quotes-index`, `quotes-add`, `quotes-edit`, `quotes-pdf`, `quotes-email`, `quotes-delete`, `sales-index`, `sales-add`, `sales-edit`, `sales-pdf`, `sales-email`, `sales-delete`, `purchases-index`, `purchases-add`, `purchases-edit`, `purchases-pdf`, `purchases-email`, `purchases-delete`, `transfers-index`, `transfers-add`, `transfers-edit`, `transfers-pdf`, `transfers-email`, `transfers-delete`, `customers-index`, `customers-add`, `customers-edit`, `customers-delete`, `suppliers-index`, `suppliers-add`, `suppliers-edit`, `suppliers-delete`, `sales-deliveries`, `sales-add_delivery`, `sales-edit_delivery`, `sales-delete_delivery`, `sales-email_delivery`, `sales-pdf_delivery`, `sales-gift_cards`, `sales-add_gift_card`, `sales-edit_gift_card`, `sales-delete_gift_card`, `pos-index`, `sales-return_sales`, `sales_cobro_mayorista`, `reports-index`, `reports-warehouse_stock`, `reports-quantity_alerts`, `reports-expiry_alerts`, `reports-products`, `reports-daily_sales`, `reports-monthly_sales`, `reports-sales`, `reports-payments`, `reports-purchases`, `reports-profit_loss`, `reports-customers`, `reports-suppliers`, `reports-staff`, `reports-register`, `sales-payments`, `purchases-payments`, `purchases-expenses`, `products-adjustments`, `bulk_actions`, `customers-deposits`, `customers-delete_deposit`, `products-barcode`, `purchases-return_purchases`, `reports-expenses`, `reports-daily_purchases`, `reports-monthly_purchases`, `products-stock_count`, `edit_price`, `returns-index`, `returns-add`, `returns-edit`, `returns-delete`, `returns-email`, `returns-pdf`, `reports-tax`) VALUES
(1, 5, 1, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, 1, 1, NULL, 1, 1, NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, 1, 1, 1, NULL, NULL, 1, 1, 1, NULL, NULL, 1, 1, 1, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 1, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, NULL, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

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
(1, '2026-03-22 11:06:44', 2, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '2026-03-29 21:57:05', 3, 0.0000, 'open', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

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
(1, 22, 20, 1, 1, 3, '1', 'GST Reg', 'VAT Reg', '123456789', '987654321', 'BIXOLON SRP-350II', 'x1C', 'Ctrl+F3', 'Ctrl+Shift+M', 'Ctrl+Shift+C', 'Ctrl+Shift+A', 'Ctrl+F11', 'Ctrl+F12', 'F4', 'F7', 'F9', 'F8', 'Ctrl+F1', 'Ctrl+F2', 'Ctrl+F10', 1, 'BIXOLON SRP-350II, BIXOLON SRP-350II', 0, 'default', 1, 0, 0, 0, 42, NULL, 'purchase_code', 'envato_username', '3.5.2', 0, 0, 0, NULL, 1, NULL, NULL, 0, NULL, NULL);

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
(1, 'Default');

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
  `supplier_price` decimal(25,4) DEFAULT '0.0000',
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
  `hide_pos` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_products`
--

INSERT INTO `sma_products` (`id`, `code`, `name`, `unit`, `cost`, `price`, `alert_quantity`, `image`, `category_id`, `subcategory_id`, `cf1`, `cf2`, `cf3`, `cf4`, `cf5`, `cf6`, `quantity`, `tax_rate`, `track_quantity`, `details`, `warehouse`, `barcode_symbology`, `file`, `product_details`, `tax_method`, `type`, `supplier1`, `supplier1price`, `supplier2`, `supplier2price`, `supplier3`, `supplier3price`, `supplier4`, `supplier4price`, `supplier5`, `supplier5price`, `supplier_price`, `promotion`, `promo_price`, `start_date`, `end_date`, `supplier1_part_no`, `supplier2_part_no`, `supplier3_part_no`, `supplier4_part_no`, `supplier5_part_no`, `sale_unit`, `purchase_unit`, `brand`, `slug`, `featured`, `weight`, `hsn_code`, `views`, `hide`, `second_name`, `hide_pos`) VALUES
(1, '6', 'PRODUCTO 1', 1, 1.0000, 2.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 10.0000, 1, 0, '', NULL, 'code128', '', '<p>NINGUNO</p>', 0, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'producto-1', NULL, 0.0000, NULL, 0, 0, '', 0),
(2, '7', 'PRODUCTO 2', 1, 5.0000, 10.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 3.0000, 1, 0, '<p>DETALLES DE PRODUCTO PARA FACTURA</p>', NULL, 'code128', '', '<p>DETALLES DE PRODUCTO</p>', 0, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'producto-2', NULL, 0.0000, NULL, 0, 0, '', 0),
(3, '1', 'LAPICERO BIC', 1, 0.5000, 1.0000, 0.0000, 'e2b3c0ef0540c165e5bed446e1abfd39.jpg', 1, NULL, '', '', '', '', '', '', 196.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, '69947697', NULL, 0.0000, NULL, 0, 0, '', 0),
(4, '3', 'SOBRE LECHE NIDO', 1, 5.0000, 10.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 47.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'sobre-leche-nido', NULL, 0.0000, NULL, 0, 0, '', 0),
(5, '5', 'MARTILLO TRUPER 16 OZ DIEGO 5', 1, 25.0000, 50.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 20.0000, NULL, 0, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 1, 'martillo-truper-16-oz-diego', NULL, 0.0000, NULL, 0, 0, '', 0),
(6, '8', 'SOFTALDI', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 0, 'softaldi', NULL, 0.0000, NULL, 0, 0, '', 0),
(7, '9', 'SOFTALDI 2', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 0, 'softaldi33', NULL, 0.0000, NULL, 0, 0, '', 0),
(8, '10', 'CAFE', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'cafe544', NULL, 0.0000, NULL, 0, 0, '', 0),
(9, '11', 'POANES', 1, 100.0000, 50.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'poanesSDFSAF', NULL, 0.0000, NULL, 0, 0, '', 0),
(10, '12', 'PRODUCTO 4', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 1, 'asasdfasas', NULL, 0.0000, NULL, 0, 0, '', 0),
(11, '13', 'PRODUCTO 5', 2, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 2, 2, 1, 'dddddd', NULL, 0.0000, NULL, 0, 0, '', 0),
(12, '14', 'PRODUCTO 6', 2, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 0, 'fsdfgdsffff', NULL, 0.0000, NULL, 0, 0, '', 0),
(13, '15', 'PRODUCTO 7', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 0, 'softaldiss', NULL, 0.0000, NULL, 0, 0, '', 0),
(14, '16', 'PRODUCTO 3', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'producto-11', NULL, 0.0000, NULL, 0, 0, '', 0),
(15, '17', 'PRODUCTO 8', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'dsfasdf', NULL, 0.0000, NULL, 0, 0, '', 0),
(16, '18', 'PRODUCTO 9', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'ghghghgh', NULL, 0.0000, NULL, 0, 0, '', 0),
(17, '2', 'PRODUCTO 10', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 99.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'softaldi3423', NULL, 0.0000, NULL, 0, 0, '', 0),
(18, '19', 'PRODUCTO 12', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'presentacion', NULL, 0.0000, NULL, 0, 0, '', 0),
(19, '20', 'PRODUCTO 11', 1, 100.0000, 150.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'softaldi33333333', NULL, 0.0000, NULL, 0, 0, '', 0),
(20, '4', 'PRODUCTO 12', 1, 100.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 24.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'softaldi444444444444', NULL, 0.0000, NULL, 0, 0, '', 0),
(21, '4F4D5D4', 'NUEVO PRODUCTO', 1, 1.0000, 15.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 62.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'nuevo-producto', NULL, 0.0000, NULL, 0, 0, '', 0),
(22, 'PROD13', 'PRODUCTO 13', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0, 0, 2, 'producto-13', NULL, 0.0000, NULL, 0, 0, '', 0),
(23, 'PROD14', 'PRODUCTO 14', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 0.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 0, 'producto-14', NULL, 0.0000, NULL, 0, 0, '', 0),
(24, 'PROD15', 'PRODUCTO 15', 1, 10.0000, 20.0000, 0.0000, 'no_image.png', 1, NULL, '', '', '', '', '', '', 99.0000, NULL, 1, '', NULL, 'code128', '', '', NULL, 'standard', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, 1, 2, 'producto-15', NULL, 0.0000, NULL, 0, 0, '', 0);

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
-- Estructura de tabla para la tabla `sma_product_presentations`
--

CREATE TABLE `sma_product_presentations` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `tipo` varchar(4) DEFAULT 'PRE',
  `unit_id` int DEFAULT '1',
  `name` varchar(100) DEFAULT NULL,
  `factor` decimal(10,4) DEFAULT '0.0000',
  `factor_limit` decimal(10,4) DEFAULT '0.0000',
  `price` decimal(15,4) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `sort_order` tinyint DEFAULT '0',
  `calculo_mayorista` varchar(2) NOT NULL DEFAULT 'NO',
  `status` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `sma_product_presentations`
--

INSERT INTO `sma_product_presentations` (`id`, `product_id`, `tipo`, `unit_id`, `name`, `factor`, `factor_limit`, `price`, `is_default`, `sort_order`, `calculo_mayorista`, `status`, `created_at`) VALUES
(1, 21, 'PRE', 1, 'UNIDAD - 1', 1.0000, 0.0000, 15.0000, 1, 0, 'NO', 1, '2026-04-17 19:57:15'),
(2, 21, 'PRE', 4, 'BLISTER - 10', 10.0000, 0.0000, 180.0000, 0, 0, 'NO', 1, '2026-04-17 19:57:15'),
(3, 21, 'ESTC', 1, 'UNIDAD (1 - 20)', 1.0000, 20.0000, 15.0000, 0, 0, 'NO', 1, '2026-04-17 19:57:15'),
(5, 21, 'ESTC', 1, 'UNIDAD (21 - 40)', 21.0000, 40.0000, 12.0000, 0, 0, 'NO', 1, '2026-04-18 07:08:13'),
(6, 18, 'PRE', 1, 'UNIDAD - 1', 1.0000, 0.0000, 150.0000, 1, 0, 'NO', 1, '2026-04-18 07:13:47'),
(7, 10, 'PRE', 1, 'UNIDAD - 1', 1.0000, 0.0000, 150.0000, 1, 0, 'NO', 1, '2026-04-18 07:17:54'),
(8, 10, 'PRE', 3, 'CAJA - 10', 10.0000, 0.0000, 1100.0000, 0, 0, 'NO', 1, '2026-04-18 07:17:54'),
(9, 21, 'PRE', 8, 'MAYORISTA - 1', 1.0000, 0.0000, 10.0000, 0, 0, 'SI', 1, '2026-04-25 09:49:40'),
(10, 21, 'PRE', 3, 'CAJA - 50', 50.0000, 0.0000, 650.0000, 0, 0, 'NO', 1, '2026-04-25 10:01:36'),
(11, 22, 'PRE', 1, 'UNIDAD', 1.0000, 0.0000, 20.0000, 1, 0, 'NO', 1, '2026-04-25 18:35:47'),
(12, 22, 'PRE', 8, 'MAYORISTA - 1', 1.0000, 0.0000, 15.0000, 0, 0, 'NO', 1, '2026-04-25 18:35:47'),
(13, 23, 'PRE', 1, 'UNIDAD', 1.0000, 0.0000, 20.0000, 1, 0, 'NO', 1, '2026-04-25 18:39:56'),
(14, 23, 'PRE', 8, 'MAYORISTA - 1', 1.0000, 0.0000, 15.0000, 0, 0, 'NO', 1, '2026-04-25 18:39:56'),
(15, 24, 'PRE', 1, 'UNIDAD - 1', 1.0000, 0.0000, 20.0000, 1, 0, 'SI', 1, '2026-04-25 18:40:53'),
(16, 24, 'PRE', 8, 'MAYORISTA', 1.0000, 0.0000, 18.0000, 0, 0, 'NO', 1, '2026-04-25 18:40:53'),
(17, 24, 'PRE', 4, 'BLISTER - 10', 10.0000, 0.0000, 190.0000, 0, 0, 'SI', 1, '2026-04-28 20:00:25');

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

--
-- Volcado de datos para la tabla `sma_purchases`
--

INSERT INTO `sma_purchases` (`id`, `reference_no`, `date`, `supplier_id`, `supplier`, `warehouse_id`, `note`, `total`, `product_discount`, `order_discount_id`, `order_discount`, `total_discount`, `product_tax`, `order_tax_id`, `order_tax`, `total_tax`, `shipping`, `grand_total`, `paid`, `status`, `payment_status`, `created_by`, `updated_by`, `updated_at`, `attachment`, `payment_term`, `due_date`, `return_id`, `surcharge`, `return_purchase_ref`, `purchase_id`, `return_purchase_total`, `cgst`, `sgst`, `igst`) VALUES
(1, 'COMPRA DE PRUEBA', '2026-03-22 11:35:00', 5, 'PROVEEDOR GENERAL', 1, '', 72.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 72.0000, 0.0000, 'received', 'pending', 2, NULL, NULL, NULL, 0, NULL, NULL, 0.0000, NULL, NULL, 0.0000, NULL, NULL, NULL);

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
(1, 1, NULL, 1, '22213817', 'PRODUCTO 1', NULL, 1.0000, 12.0000, 1, 0.0000, 1, '0', '0', 0.0000, NULL, 12.0000, 10.0000, '2026-03-22', 'received', 1.0000, 1.0000, 12.0000, NULL, NULL, 1, '101', 12.0000, NULL, NULL, NULL, NULL, 1.0000),
(2, 1, NULL, 2, '56877389', 'PRODUCTO 2', NULL, 5.0000, 12.0000, 1, 0.0000, 1, '0', '0', 0.0000, NULL, 60.0000, 3.0000, '2026-03-22', 'received', 5.0000, 5.0000, 12.0000, NULL, NULL, 1, '101', 12.0000, NULL, NULL, NULL, NULL, 5.0000),
(3, NULL, NULL, 5, '09531481', 'MARTILLO TRUPER 16 OZ', NULL, 25.0000, 24.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 600.0000, 20.0000, '2026-03-22', 'received', 25.0000, 25.0000, 24.0000, NULL, NULL, 1, '101', 24.0000, NULL, NULL, NULL, NULL, 25.0000),
(4, NULL, NULL, 4, '61275235', 'SOBRE LECHE NIDO', NULL, 5.0000, 50.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 250.0000, 47.0000, '2026-03-22', 'received', 5.0000, 5.0000, 50.0000, NULL, NULL, 1, '101', 50.0000, NULL, NULL, NULL, NULL, 5.0000),
(5, NULL, NULL, 3, '69947697', 'LAPICERO BIC', NULL, 0.5000, 200.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 100.0000, 196.0000, '2026-03-22', 'received', 0.5000, 0.5000, 200.0000, NULL, NULL, 1, '101', 200.0000, NULL, NULL, NULL, NULL, 0.5000),
(6, NULL, NULL, 17, '2342fd2', 'SOFTALDI3423', NULL, 100.0000, 100.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 10000.0000, 99.0000, '2026-04-09', 'received', 100.0000, 100.0000, 100.0000, NULL, NULL, 1, '101', 100.0000, NULL, NULL, NULL, NULL, 100.0000),
(7, NULL, NULL, 20, '4343434444444444', '61900SOFTALD', NULL, 100.0000, 100.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 10000.0000, 24.0000, '2026-04-09', 'received', 100.0000, 100.0000, 100.0000, NULL, NULL, 1, '101', 100.0000, NULL, NULL, NULL, NULL, 100.0000),
(8, NULL, NULL, 21, '4F4D5D4', 'NUEVO PRODUCTO', NULL, 1.0000, 100.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 100.0000, 62.0000, '2026-04-18', 'received', 1.0000, 1.0000, 100.0000, NULL, NULL, 1, '101', 100.0000, NULL, NULL, NULL, NULL, 1.0000),
(9, NULL, NULL, 24, 'PROD15', 'PRODUCTO 15', NULL, 10.0000, 100.0000, 1, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0000, 99.0000, '2026-04-28', 'received', 10.0000, 10.0000, 100.0000, NULL, NULL, 1, '101', 100.0000, NULL, NULL, NULL, NULL, 10.0000);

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
(1, '2026-03-22 19:17:49', 'SALE/POS2026/03/0001', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 63.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 63.0000, 'completed', 'paid', 0, NULL, 2, NULL, NULL, 4, 1, 63.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '69a0685dc8352a58865a287b4d91d3b0b069c58b67bbb962a0a4386eab1e255d', NULL, NULL, NULL, NULL, NULL),
(2, '2026-03-22 19:38:13', 'SALE/POS2026/03/0002', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 63.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 63.0000, 'completed', 'paid', 0, NULL, 2, NULL, NULL, 4, 1, 63.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '0117bb5fd07e0d63739e622f4d2837bff24523ddb0e8c877ae2b7e7bd02d791e', NULL, NULL, NULL, NULL, NULL),
(3, '2026-04-09 16:30:03', 'SALE/POS2026/04/0003', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 10.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 10.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 10.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'aa6b2558e66169ec8b371fd6ee19becaf6b5bad2d6ac54c4dbbb67b19afdafdb', NULL, NULL, NULL, NULL, NULL),
(4, '2026-04-09 16:31:18', 'SALE/POS2026/04/0004', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 20.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 20.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 20.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '7c4ae200af5defba38797152d9fe78cd1f5180921b3977d79e3b1e623a2dfcd3', NULL, NULL, NULL, NULL, NULL),
(5, '2026-04-09 16:33:10', 'SALE/POS2026/04/0005', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 40.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 40.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 1, 40.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '338dd5ef71e9ecfe739c644f200e83284079c0f14f163b5b4072e29ed4252d4e', NULL, NULL, NULL, NULL, NULL),
(6, '2026-04-09 16:33:43', 'SALE/POS2026/04/0006', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 101.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 101.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 101.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '11bc39717077306ae73d10c32b857fa30817d33751b5e683cf28e85de888ea6e', NULL, NULL, NULL, NULL, NULL),
(11, '2026-04-09 17:30:46', 'SALE/POS2026/04/0007', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 111.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 111.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 1, 111.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '75c571b4290a918aeb3f5115515c2f2b7c1b5437926b4ca4a70ba5420fcb3521', NULL, NULL, NULL, NULL, NULL),
(12, '2026-04-09 17:33:44', 'SALE/POS2026/04/0008', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 111.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 111.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 1, 111.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'd1dec26bba0a8077f79218d4ea0327ec43d37010514d70ff1499810b1af3684d', NULL, NULL, NULL, NULL, NULL),
(13, '2026-04-09 17:34:41', 'SALE/POS2026/04/0009', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 300.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 300.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 3, 1, 300.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '28dae438c43d9beed1dacb75a54a5fa3a8f4ab100e0165c54017cfa23a682b90', NULL, NULL, NULL, NULL, NULL),
(14, '2026-04-17 11:07:14', 'SALE/POS2026/04/0010', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 241.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 241.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 6, 1, 241.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '72ac821d0d9c00e03c2d7071bcec1d343279df26c8e2ffe58022e2d735b81011', NULL, NULL, NULL, NULL, NULL),
(15, '2026-04-17 20:43:02', 'SALE/POS2026/04/0011', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 51.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 51.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 2, 1, 51.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'f5c74ddf4dbec362dc58b08a400cfbb21b61ea607d84673401ea7d50dbe20b40', NULL, NULL, NULL, NULL, NULL),
(16, '2026-04-18 16:46:35', 'SALE/POS2026/04/0012', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 50.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 50.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 5, 1, 50.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '1582fdfadb2f993ed07c66332361b29828cc0a63e7a21e74229127f8790595e7', NULL, NULL, NULL, NULL, NULL),
(17, '2026-04-18 17:16:12', 'SALE/POS2026/04/0013', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 252.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 252.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 21, 1, 252.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '35e778f6b0763815f53ec95aa170a05994e8c96010dbb412b96988c17392e2d6', NULL, NULL, NULL, NULL, NULL),
(18, '2026-04-22 01:49:04', 'SALE/POS2026/04/0014', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 180.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 180.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 180.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'd0c765fddc99701a3f8263d931c5e87dda8c6e0db724ee411eaf15abca0fe23e', NULL, NULL, NULL, NULL, NULL),
(19, '2026-04-22 01:51:07', 'SALE/POS2026/04/0015', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 15.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 15.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 15.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '5a28793f111f6a30d4e4c5406f9032addefc8810c8d93f99ae177ca803a6fcc4', NULL, NULL, NULL, NULL, NULL),
(20, '2026-04-22 01:54:53', 'SALE/POS2026/04/0016', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 15.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 15.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 15.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '2a16a6ae26d7910083cb6085058f2f3ebecd163073bc8155cd60e711d7105b2d', NULL, NULL, NULL, NULL, NULL),
(21, '2026-04-22 01:58:28', 'SALE/POS2026/04/0017', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 180.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 180.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 180.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, 'a1119b6835200d531532bbf5bba4b2e1bb0b3582c8d1f0c031c0c1688e3ba9e8', NULL, NULL, NULL, NULL, NULL),
(22, '2026-04-22 02:03:52', 'SALE/POS2026/04/0018', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 180.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 180.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 180.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '4d6b08246ad8d9b38faa2914e76c937feaebfe663d332c422a1d85d4dd8ac98b', NULL, NULL, NULL, NULL, NULL),
(23, '2026-04-22 02:04:00', 'SALE/POS2026/04/0019', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 15.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 15.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 15.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '087129d0167a88c50ab32267e333af200620e96934c6d1429f57183b14f5870f', NULL, NULL, NULL, NULL, NULL),
(24, '2026-04-22 02:04:15', 'SALE/POS2026/04/0020', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 180.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 180.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 180.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '0355728aefc59ff709bf0e20127b0e68ae53be2e0ba29ca19d258be2a7bdaa5f', NULL, NULL, NULL, NULL, NULL),
(25, '2026-04-25 21:12:56', 'SALE/POS2026/04/0021', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 10.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 10.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 10.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '5976934ad514504c2d1d87bd27b7f6905709d1e5e7274a6e481b84630525a233', NULL, NULL, NULL, NULL, NULL),
(26, '2026-04-29 10:25:58', 'SALE/POS2026/04/0022', 1, 'Walk-in Customer', 3, 'Sucursal Principal', 1, '', '', 18.0000, 0.0000, '', 0.0000, 0.0000, 0.0000, 1, 0.0000, 0.0000, 0.0000, 18.0000, 'completed', 'paid', 0, NULL, 3, NULL, NULL, 1, 1, 18.0000, NULL, 0.0000, NULL, NULL, NULL, 0.0000, 0.0000, NULL, 0, 0, NULL, NULL, '4bb51a01f9ae2b10af8a24955c542a3b6f14ebf45c7e0c6dbde9f7d7cec8aa41', NULL, NULL, NULL, NULL, NULL);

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
  `igst` decimal(25,4) DEFAULT NULL,
  `presentation_id` int DEFAULT NULL,
  `presentation_factor` decimal(10,4) NOT NULL DEFAULT '1.0000',
  `presentation_label` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_sale_items`
--

INSERT INTO `sma_sale_items` (`id`, `sale_id`, `product_id`, `product_code`, `product_name`, `product_type`, `option_id`, `net_unit_price`, `unit_price`, `quantity`, `warehouse_id`, `item_tax`, `tax_rate_id`, `tax`, `discount`, `item_discount`, `subtotal`, `serial_no`, `real_unit_price`, `sale_item_id`, `product_unit_id`, `product_unit_code`, `unit_quantity`, `comment`, `gst`, `cgst`, `sgst`, `igst`, `presentation_id`, `presentation_factor`, `presentation_label`) VALUES
(1, 1, 4, '61275235', 'SOBRE LECHE NIDO', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(2, 1, 5, '09531481', 'MARTILLO TRUPER 16 OZ', 'standard', NULL, 50.0000, 50.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 50.0000, '', 50.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(3, 1, 3, '69947697', 'LAPICERO BIC', 'standard', NULL, 1.0000, 1.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 1.0000, '', 1.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(4, 1, 1, '22213817', 'PRODUCTO 1', 'standard', NULL, 2.0000, 2.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 2.0000, '', 2.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(5, 2, 4, '61275235', 'SOBRE LECHE NIDO', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(6, 2, 5, '09531481', 'MARTILLO TRUPER 16 OZ', 'standard', NULL, 50.0000, 50.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 50.0000, '', 50.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(7, 2, 3, '69947697', 'LAPICERO BIC', 'standard', NULL, 1.0000, 1.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 1.0000, '', 1.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(8, 2, 1, '22213817', 'PRODUCTO 1', 'standard', NULL, 2.0000, 2.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 2.0000, '', 2.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(9, 3, 2, '56877389', 'PRODUCTO 2 (UNIDAD * 1)', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, '', 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(10, 4, 20, '4343434444444444', '61900SOFTALD (UNIDAD s * 1)', 'standard', 0, 20.0000, 20.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 20.0000, '', 20.0000, NULL, NULL, NULL, 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(11, 5, 20, '4343434444444444', '61900SOFTALD (UNIDAD s * 1)', 'standard', NULL, 20.0000, 20.0000, 2.0000, 1, 0.0000, NULL, '', '0', 0.0000, 40.0000, '', 20.0000, NULL, 1, '101', 2.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(12, 6, 20, '4343434444444444', '61900SOFTALD (BLISTER12 * 12)', 'standard', 0, 101.0000, 101.0000, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 101.0000, '', 101.0000, NULL, NULL, NULL, 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(13, 11, 20, '4343434444444444', '61900SOFTALD (BLISTER12 * 12)', 'standard', 0, 101.0000, 101.0000, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 101.0000, NULL, 101.0000, NULL, 4, '', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(14, 11, 2, '56877389', 'PRODUCTO 2 (UNIDAD * 1)', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, NULL, 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(15, 12, 20, '4343434444444444', '61900SOFTALD (BLISTER12 * 12)', 'standard', 0, 101.0000, 101.0000, 12.0000, 1, 0.0000, NULL, '', '0', 0.0000, 101.0000, NULL, 101.0000, NULL, 4, '', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(16, 12, 2, '56877389', 'PRODUCTO 2 (UNIDAD * 1)', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, NULL, 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(17, 13, 20, '4343434444444444', '61900SOFTALD (BLISTER12 * 12)', 'standard', 0, 100.0000, 100.0000, 36.0000, 1, 0.0000, NULL, '', '0', 0.0000, 300.0000, NULL, 100.0000, NULL, 4, '', 3.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(18, 14, 3, '1', 'LAPICERO BIC (UNIDAD * 1)', 'standard', NULL, 1.0000, 1.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 1.0000, NULL, 1.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(19, 14, 5, '5', 'MARTILLO TRUPER 16 OZ DIEGO 5 (UNIDAD * 1)', 'standard', NULL, 50.0000, 50.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 50.0000, NULL, 50.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(20, 14, 17, '2', 'PRODUCTO 10 (UNIDAD * 1)', 'standard', NULL, 150.0000, 150.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 150.0000, NULL, 150.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(21, 14, 20, '4', 'PRODUCTO 12 (UNIDAD s * 1)', 'standard', NULL, 20.0000, 20.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 20.0000, NULL, 20.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(22, 14, 2, '7', 'PRODUCTO 2 (UNIDAD * 1)', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, NULL, 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(23, 14, 4, '3', 'SOBRE LECHE NIDO (UNIDAD * 1)', 'standard', NULL, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, NULL, 10.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(24, 15, 3, '1', 'LAPICERO BIC (UNIDAD * 1)', 'standard', NULL, 1.0000, 1.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 1.0000, NULL, 1.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(25, 15, 5, '5', 'MARTILLO TRUPER 16 OZ DIEGO 5 (UNIDAD * 1)', 'standard', NULL, 50.0000, 50.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 50.0000, NULL, 50.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(26, 16, 2, '7', 'PRODUCTO 2 (UNIDAD - 1)', 'standard', NULL, 10.0000, 10.0000, 5.0000, 1, 0.0000, NULL, '', '0', 0.0000, 50.0000, NULL, 10.0000, NULL, 1, '101', 5.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(27, 17, 21, '4F4D5D4', 'NUEVO PRODUCTO (UNIDAD - 1)', 'standard', NULL, 12.0000, 12.0000, 21.0000, 1, 0.0000, NULL, '', '0', 0.0000, 252.0000, NULL, 12.0000, NULL, 1, '101', 21.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(28, 18, 21, '4F4D5D4', 'NUEVO PRODUCTO', 'standard', 0, 180.0000, 180.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, NULL, 180.0000, NULL, 0, NULL, 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(29, 19, 21, '4F4D5D4', 'NUEVO PRODUCTO (UNIDAD - 1)', 'standard', NULL, 15.0000, 15.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 15.0000, NULL, 15.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(30, 20, 21, '4F4D5D4', 'NUEVO PRODUCTO (UNIDAD - 1)', 'standard', NULL, 15.0000, 15.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 15.0000, NULL, 15.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(31, 21, 21, '4F4D5D4', 'NUEVO PRODUCTO', 'standard', 0, 180.0000, 180.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, NULL, 180.0000, NULL, 0, NULL, 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(32, 22, 21, '4F4D5D4', 'NUEVO PRODUCTO', 'standard', 0, 180.0000, 180.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, NULL, 180.0000, NULL, 0, NULL, 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(33, 23, 21, '4F4D5D4', 'NUEVO PRODUCTO (UNIDAD - 1)', 'standard', NULL, 15.0000, 15.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 15.0000, NULL, 15.0000, NULL, 1, '101', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(34, 24, 21, '4F4D5D4', 'NUEVO PRODUCTO (BLISTER - 10)', 'standard', 0, 180.0000, 180.0000, 10.0000, 1, 0.0000, NULL, '', '0', 0.0000, 180.0000, NULL, 180.0000, NULL, 4, '', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(35, 25, 21, '4F4D5D4', 'NUEVO PRODUCTO (UNIDAD - 1)', 'standard', 0, 10.0000, 10.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 10.0000, NULL, 10.0000, NULL, 8, '', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL),
(36, 26, 24, 'PROD15', 'PRODUCTO 15', 'standard', 0, 18.0000, 18.0000, 1.0000, 1, 0.0000, NULL, '', '0', 0.0000, 18.0000, NULL, 18.0000, NULL, 8, '', 1.0000, '', NULL, NULL, NULL, NULL, NULL, 1.0000, NULL);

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

--
-- Volcado de datos para la tabla `sma_sessions`
--

INSERT INTO `sma_sessions` (`id`, `ip_address`, `timestamp`, `data`) VALUES
('31f39d8006ad82f24a148683594877138f124915', '172.18.0.1', 1777571601, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537313630313b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b5f5f63695f766172737c613a313a7b733a373a226d657373616765223b733a333a226f6c64223b7d),
('462c61d365595ca5a9aef9d38f78afdde64fe335', '172.18.0.1', 1777569614, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373536393631343b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b),
('508693d6757130a5b746d1fb39be0d94e62fb482', '172.18.0.1', 1777571195, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537313139353b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b),
('643805ee37a34c00bbf1516e72aafbdd8913d5dc', '172.18.0.1', 1777574799, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537343739393b7265717565737465645f706167657c733a353a2261646d696e223b6964656e746974797c733a393a2276656e6465646f7231223b757365726e616d657c733a393a2276656e6465646f7231223b656d61696c7c733a31383a2276656e6465646f7240676d61696c2e636f6d223b757365725f69647c733a313a2234223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373734313531303036223b6c6173745f69707c733a31353a223139302e3134332e3139312e313136223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2235223b77617265686f7573655f69647c733a313a2231223b766965775f72696768747c733a313a2230223b656469745f72696768747c733a313a2231223b616c6c6f775f646973636f756e747c733a313a2231223b62696c6c65725f69647c733a313a2233223b636f6d70616e795f69647c4e3b73686f775f636f73747c4e3b73686f775f70726963657c4e3b6c6173745f61637469766974797c693a313737373537333830393b5f5f63695f766172737c613a313a7b733a353a226572726f72223b733a333a226f6c64223b7d),
('666d0e8d7f2c1884cf56cd350cefd149c7c66494', '172.18.0.1', 1777572475, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537323437353b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b637372666b65797c733a383a224b4530665063516b223b5f5f63695f766172737c613a323a7b733a373a22637372666b6579223b733a333a226e6577223b733a393a226373726676616c7565223b733a333a226e6577223b7d6373726676616c75657c733a32303a225154684479367a4b493863476b5a466d30396a77223b),
('70d51906a425b47175b8e89433dd911c1353d021', '172.18.0.1', 1777578632, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537383632373b7265717565737465645f706167657c733a353a2261646d696e223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353638313637223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b),
('7f9df66eb3ac70a7ce7fa6892e43eb25db4504a3', '172.18.0.1', 1777777601, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373737373539393b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b),
('88bd5d26dc2bb97c88953175cc6dd5641be39f2d', '172.18.0.1', 1777573661, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537333636313b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b6c6173745f61637469766974797c693a313737373537323932343b72656769737465725f69647c733a313a2231223b636173685f696e5f68616e647c733a363a22302e30303030223b72656769737465725f6f70656e5f74696d657c733a31393a22323032362d30332d32322030373a30363a3434223b),
('96fe8d42880039f4399900c9e8cd5db5c0c101d6', '172.18.0.1', 1777577138, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537373035363b6964656e746974797c733a353a2261646d696e223b757365726e616d657c733a353a2261646d696e223b656d61696c7c733a31353a2261646d696e40676d61696c2e636f6d223b757365725f69647c733a313a2233223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353734383236223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2236223b77617265686f7573655f69647c733a313a2231223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2233223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b6c6173745f61637469766974797c693a313737373537373133383b72656769737465725f69647c733a313a2232223b636173685f696e5f68616e647c733a363a22302e30303030223b72656769737465725f6f70656e5f74696d657c733a31393a22323032362d30332d32392031373a35373a3035223b),
('a5b6cc94dc5b02778d47453839d2e3a2474e4ccd', '172.18.0.1', 1777577056, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537373035363b6964656e746974797c733a353a2261646d696e223b757365726e616d657c733a353a2261646d696e223b656d61696c7c733a31353a2261646d696e40676d61696c2e636f6d223b757365725f69647c733a313a2233223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353734383236223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2236223b77617265686f7573655f69647c733a313a2231223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2233223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b6c6173745f61637469766974797c693a313737373537373030393b72656769737465725f69647c733a313a2232223b636173685f696e5f68616e647c733a363a22302e30303030223b72656769737465725f6f70656e5f74696d657c733a31393a22323032362d30332d32392031373a35373a3035223b),
('bbe82d927e4fdecfa3114d89f657df211dba94c5', '172.18.0.1', 1777575586, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537353538363b6964656e746974797c733a353a2261646d696e223b757365726e616d657c733a353a2261646d696e223b656d61696c7c733a31353a2261646d696e40676d61696c2e636f6d223b757365725f69647c733a313a2233223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737343539303430223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2232223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b6c6173745f61637469766974797c693a313737373537353033343b72656769737465725f69647c733a313a2232223b636173685f696e5f68616e647c733a363a22302e30303030223b72656769737465725f6f70656e5f74696d657c733a31393a22323032362d30332d32392031373a35373a3035223b),
('bc642f15258c2d9e4af70208cf4a797e842191a6', '172.18.0.1', 1777576612, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537363631323b6964656e746974797c733a353a2261646d696e223b757365726e616d657c733a353a2261646d696e223b656d61696c7c733a31353a2261646d696e40676d61696c2e636f6d223b757365725f69647c733a313a2233223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353734383236223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2236223b77617265686f7573655f69647c733a313a2231223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2233223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b6c6173745f61637469766974797c693a313737373537363435383b72656769737465725f69647c733a313a2232223b636173685f696e5f68616e647c733a363a22302e30303030223b72656769737465725f6f70656e5f74696d657c733a31393a22323032362d30332d32392031373a35373a3035223b),
('df41874a313d2d4a41cc5c5b1389d8370c146fb3', '172.18.0.1', 1777578627, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537383632373b7265717565737465645f706167657c733a353a2261646d696e223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353638313637223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b5f5f63695f766172737c613a333a7b733a373a226d657373616765223b733a333a226f6c64223b733a373a22637372666b6579223b733a333a226e6577223b733a393a226373726676616c7565223b733a333a226e6577223b7d637372666b65797c733a383a227a544c5162646879223b6373726676616c75657c733a32303a226d704266746c5952546b49447a6f735761486951223b),
('e3fda87d8786aed476853d5af81dab3aaca191e2', '172.18.0.1', 1777572137, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537323133373b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b),
('fc092702e70e1541de770003bb6f9d4d1bfd743c', '172.18.0.1', 1777572924, 0x5f5f63695f6c6173745f726567656e65726174657c693a313737373537323932343b7265717565737465645f706167657c733a33353a2261646d696e2f73797374656d5f73657474696e67732f7065726d697373696f6e732f35223b6964656e746974797c733a31303a22737570657261646d696e223b757365726e616d657c733a31303a22737570657261646d696e223b656d61696c7c733a31343a22636f726540676d61696c2e636f6d223b757365725f69647c733a313a2232223b6f6c645f6c6173745f6c6f67696e7c733a31303a2231373737353532313838223b6c6173745f69707c733a31303a223137322e31382e302e31223b6176617461727c4e3b67656e6465727c733a343a226d616c65223b67726f75705f69647c733a313a2231223b77617265686f7573655f69647c733a313a2230223b766965775f72696768747c733a313a2231223b656469745f72696768747c733a313a2230223b616c6c6f775f646973636f756e747c733a313a2230223b62696c6c65725f69647c733a313a2230223b636f6d70616e795f69647c4e3b73686f775f636f73747c733a313a2230223b73686f775f70726963657c733a313a2230223b637372666b65797c733a383a22663170446556696d223b5f5f63695f766172737c613a323a7b733a373a22637372666b6579223b733a333a226e6577223b733a393a226373726676616c7565223b733a333a226e6577223b7d6373726676616c75657c733a32303a2239794c387a655a366b4650344b4d455567775169223b);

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
(1, 'logo2.png', 'LOGO_COMERCIAL.png', 'MINISUPER BELEN', 'spanish', 1, 0, 'USD', 0, 10, '3.5.2', 1, 5, 'SALE', 'QUOTE', 'PO', 'TR', 'DO', 'IPAY', 'SR', 'PR', '', 0, 'default', 1, 1, 1, 1, 0, 1, 0, 1, 0, 'America/Guatemala', 800, 800, 150, 150, 0, 0, 0, 0, NULL, 'mail', '/usr/sbin/sendmail', 'pop.gmail.com', 'contact@sma.tecdiary.org', 'jEFTM4T63AiQ9dsidxhPKt9CIg4HQjCN58n/RW9vmdC/UDXCzRLR469ziZ0jjpFlbOg43LyoSmpJLBkcAHh0Yw==', '25', NULL, NULL, 1, 'contact@tecdiary.com', 0, 4, 1, 0, 2, 1, 0, 1, 2, 2, '.', ',', 0, 3, 'comfiasistemas', 'e79c0e2e-420a-4e86-bf93-a28ae31e095a', 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, '', 0, '-', 0, 1, 1, 'POP', 90, '', 0, 0, 'AN', 'dompdf', 0, 'weight', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_shop_settings`
--

CREATE TABLE `sma_shop_settings` (
  `shop_id` int NOT NULL,
  `shop_name` varchar(55) NOT NULL,
  `description` varchar(160) NOT NULL,
  `warehouse` int NOT NULL,
  `biller` int NOT NULL,
  `about_link` varchar(55) NOT NULL,
  `terms_link` varchar(55) NOT NULL,
  `privacy_link` varchar(55) NOT NULL,
  `contact_link` varchar(55) NOT NULL,
  `payment_text` varchar(100) NOT NULL,
  `follow_text` varchar(100) NOT NULL,
  `facebook` varchar(55) NOT NULL,
  `twitter` varchar(55) DEFAULT NULL,
  `google_plus` varchar(55) DEFAULT NULL,
  `instagram` varchar(55) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(55) DEFAULT NULL,
  `cookie_message` varchar(180) DEFAULT NULL,
  `cookie_link` varchar(55) DEFAULT NULL,
  `slider` text,
  `shipping` int DEFAULT NULL,
  `purchase_code` varchar(100) DEFAULT 'purchase_code',
  `envato_username` varchar(50) DEFAULT 'envato_username',
  `version` varchar(10) DEFAULT '3.5.0',
  `logo` varchar(55) DEFAULT NULL,
  `bank_details` varchar(255) DEFAULT NULL,
  `products_page` tinyint(1) DEFAULT NULL,
  `hide0` tinyint(1) DEFAULT '0',
  `products_description` varchar(255) DEFAULT NULL,
  `private` tinyint(1) DEFAULT '0',
  `hide_price` tinyint(1) DEFAULT '0',
  `stripe` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_shop_settings`
--

INSERT INTO `sma_shop_settings` (`shop_id`, `shop_name`, `description`, `warehouse`, `biller`, `about_link`, `terms_link`, `privacy_link`, `contact_link`, `payment_text`, `follow_text`, `facebook`, `twitter`, `google_plus`, `instagram`, `phone`, `email`, `cookie_message`, `cookie_link`, `slider`, `shipping`, `purchase_code`, `envato_username`, `version`, `logo`, `bank_details`, `products_page`, `hide0`, `products_description`, `private`, `hide_price`, `stripe`) VALUES
(1, 'SMA Shop', 'Stock Manager Advance - SMA Shop - Demo Ecommerce Shop that would help you to sell your products from your site.', 1, 3, 'about', 'terms-conditions', 'privacy-policy', 'contact', 'We accept PayPal or you can pay with your credit/debit cards.', 'Please click the link below to follow us on social media.', 'http://facebook.com/tecdiary', 'http://twitter.com/tecdiary', '', '', '010 1234 567', 'info@tecdiary.com', 'We use cookies to improve your experience on our website. By browsing this website, you agree to our use of cookies.', '', '[{\"image\":\"s1.jpg\",\"link\":\"http:\\/\\/ci.dev\\/sma\\/shop\\/products\",\"caption\":\"\"},{\"image\":\"s2.jpg\",\"link\":\"\",\"caption\":\"\"},{\"image\":\"s3.jpg\",\"link\":\"\",\"caption\":\"\"},{\"link\":\"\",\"caption\":\"\"},{\"link\":\"\",\"caption\":\"\"}]', 0, '', 'envato_username', '3.5.0', 'sma-shop.png', NULL, NULL, 0, NULL, 0, 0, 0);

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
-- Estructura de tabla para la tabla `sma_sms_settings`
--

CREATE TABLE `sma_sms_settings` (
  `id` int NOT NULL,
  `auto_send` tinyint(1) DEFAULT NULL,
  `config` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `sma_sms_settings`
--

INSERT INTO `sma_sms_settings` (`id`, `auto_send`, `config`) VALUES
(1, NULL, '{\"gateway\":\"Log\",\"Log\":{}');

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
(1, '101', 'UNIDAD', NULL, NULL, NULL, NULL),
(2, '102', 'DOCENA', NULL, NULL, NULL, NULL),
(3, '103', 'CAJA', NULL, NULL, NULL, NULL),
(4, '', 'BLISTER', NULL, NULL, NULL, NULL),
(5, '', 'PAQUETE', NULL, NULL, NULL, NULL),
(6, '', 'MEDIA CAJA', NULL, NULL, NULL, NULL),
(7, '', 'FARDO', NULL, NULL, NULL, NULL),
(8, '', 'MAYORISTA', NULL, NULL, NULL, NULL);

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
(1, 0x3138362e3135312e3131392e3737, 0x0000, 'owner', '93e284002d11d01e87a6f8ee2b68fb5c2ccf7dc3', NULL, 'owner@tecdiary.com', NULL, NULL, NULL, NULL, 1351661704, 1765897898, 1, 'Owner', 'Owner', 'Stock Manager', '012345678', NULL, 'male', 1, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0),
(2, 0x3137322e31382e302e31, 0x3138362e3135312e3131392e3737, 'superadmin', 'a7fe05c2b786165b5cb5e4520fceddeb261eddeb', NULL, 'core@gmail.com', NULL, NULL, NULL, 'c4d9027632de20607a6f1c11f6f4bffad931fadf', 1765898090, 1777575630, 1, 'superadmin', 'superadmin', 'Core', '11112222', NULL, 'male', 1, 0, 0, NULL, 0, 0, 0, 1, 0, 0),
(3, 0x3137322e31382e302e31, 0x3138362e3135312e3131392e3737, 'admin', '03af0203751d481228179afb890b1e291bd081e1', NULL, 'admin@gmail.com', NULL, NULL, NULL, '1389607c9b45cbca65357d21c3904d095400c840', 1765898163, 1777575696, 1, 'admin', 'admin', 'Core', '222233333', NULL, 'male', 6, 1, 3, NULL, 0, 0, 0, 1, 0, 0),
(4, 0x3137322e31382e302e31, 0x3138362e3135312e3131392e3737, 'vendedor1', 'afdd2f789cb0e6e90f2ea9cc3ce6a9c7d05436c8', NULL, 'vendedor@gmail.com', NULL, NULL, NULL, '037eea4e148558b22c32b3ad83497dafecb03d80', 1765898290, 1777573778, 1, 'Vendedor', 'Vendedor', 'Core', '33333333', NULL, 'male', 5, 1, 3, NULL, NULL, NULL, 0, 0, 1, 1);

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

--
-- Volcado de datos para la tabla `sma_user_logins`
--

INSERT INTO `sma_user_logins` (`id`, `user_id`, `company_id`, `ip_address`, `login`, `time`) VALUES
(1, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 01:42:52'),
(2, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 01:44:44'),
(3, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 01:46:58'),
(4, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 01:55:49'),
(5, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 09:03:12'),
(6, 1, NULL, 0x3138362e3135312e3131392e3737, 'owner@tecdiary.com', '2025-12-16 09:11:38'),
(7, 3, NULL, 0x3138362e3135312e3131392e3737, 'admin', '2025-12-16 11:49:21'),
(8, 3, NULL, 0x3138362e3135312e3131392e3737, 'admin', '2025-12-29 19:19:52'),
(9, 2, NULL, 0x3139302e3134332e3139312e3139, 'superadmin', '2026-03-21 05:35:34'),
(10, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-21 21:41:36'),
(11, 3, NULL, 0x3139302e3134332e3139312e313136, 'admin', '2026-03-21 21:42:02'),
(12, 4, NULL, 0x3139302e3134332e3139312e313136, 'Vendedor1', '2026-03-21 21:43:26'),
(13, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-21 21:44:08'),
(14, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-21 21:49:42'),
(15, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-22 04:53:12'),
(16, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-22 11:06:39'),
(17, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-22 18:40:30'),
(18, 2, NULL, 0x3139302e3134332e3139312e313136, 'superadmin', '2026-03-22 19:06:31'),
(19, 2, NULL, 0x3138392e32382e39342e323036, 'superadmin', '2026-03-23 19:23:47'),
(20, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 18:17:03'),
(21, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 20:40:38'),
(22, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 20:51:14'),
(23, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 21:03:50'),
(24, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 21:41:45'),
(25, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-03-29 21:49:01'),
(26, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-08 00:02:35'),
(27, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-08 22:29:29'),
(28, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-09 08:58:01'),
(29, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-17 10:17:04'),
(30, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-17 20:42:33'),
(31, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-18 09:41:46'),
(32, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-18 11:05:53'),
(33, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-18 16:06:51'),
(34, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-22 00:34:47'),
(35, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-25 13:24:17'),
(36, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-25 20:23:45'),
(37, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-28 23:52:43'),
(38, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-29 08:37:20'),
(39, 2, NULL, 0x3137322e31382e302e31, 'superadmin', '2026-04-30 10:29:48'),
(40, 2, NULL, 0x3137322e31382e302e31, 'superadmin', '2026-04-30 14:56:07'),
(41, 4, NULL, 0x3137322e31382e302e31, 'Vendedor1', '2026-04-30 16:29:38'),
(42, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-30 16:47:06'),
(43, 2, NULL, 0x3137322e31382e302e31, 'superadmin', '2026-04-30 17:00:30'),
(44, 3, NULL, 0x3137322e31382e302e31, 'admin', '2026-04-30 17:01:36');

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
(1, 'WHI', 'Sucursal Principal', '<p>Address, City</p>', NULL, '012345678', 'whi@tecdiary.com', 0),
(2, 'WHII', 'Sucursal II', '<p>Warehouse 2, Jalan Sultan Ismail, 54000, Kuala Lumpur</p>', NULL, '0105292122', 'whii@tecdiary.com', 0);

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
(1, 1, 1, 10.0000, NULL, 1.0000),
(2, 1, 2, 0.0000, NULL, 1.0000),
(3, 2, 1, 3.0000, NULL, 5.0000),
(4, 2, 2, 0.0000, NULL, 5.0000),
(5, 3, 1, 196.0000, NULL, 0.5000),
(6, 3, 2, 0.0000, NULL, 0.5000),
(7, 4, 1, 47.0000, NULL, 5.0000),
(8, 4, 2, 0.0000, NULL, 5.0000),
(9, 5, 1, 20.0000, NULL, 25.0000),
(10, 5, 2, 0.0000, NULL, 25.0000),
(11, 6, 1, 0.0000, NULL, 100.0000),
(12, 6, 2, 0.0000, NULL, 100.0000),
(13, 7, 1, 0.0000, NULL, 100.0000),
(14, 7, 2, 0.0000, NULL, 100.0000),
(15, 8, 1, 0.0000, NULL, 100.0000),
(16, 8, 2, 0.0000, NULL, 100.0000),
(17, 9, 1, 0.0000, NULL, 100.0000),
(18, 9, 2, 0.0000, NULL, 100.0000),
(19, 10, 1, 0.0000, NULL, 100.0000),
(20, 10, 2, 0.0000, NULL, 100.0000),
(21, 11, 1, 0.0000, NULL, 100.0000),
(22, 11, 2, 0.0000, NULL, 100.0000),
(23, 12, 1, 0.0000, NULL, 100.0000),
(24, 12, 2, 0.0000, NULL, 100.0000),
(25, 13, 1, 0.0000, NULL, 100.0000),
(26, 13, 2, 0.0000, NULL, 100.0000),
(27, 14, 1, 0.0000, NULL, 100.0000),
(28, 14, 2, 0.0000, NULL, 100.0000),
(29, 15, 1, 0.0000, NULL, 100.0000),
(30, 15, 2, 0.0000, NULL, 100.0000),
(31, 16, 1, 0.0000, NULL, 100.0000),
(32, 16, 2, 0.0000, NULL, 100.0000),
(33, 17, 1, 99.0000, NULL, 100.0000),
(34, 17, 2, 0.0000, NULL, 100.0000),
(35, 18, 1, 0.0000, NULL, 100.0000),
(36, 18, 2, 0.0000, NULL, 100.0000),
(37, 19, 1, 0.0000, NULL, 100.0000),
(38, 19, 2, 0.0000, NULL, 100.0000),
(39, 20, 1, 24.0000, NULL, 100.0000),
(40, 20, 2, 0.0000, NULL, 100.0000),
(41, 21, 1, 62.0000, NULL, 1.0000),
(42, 21, 2, 0.0000, NULL, 1.0000),
(43, 22, 1, 0.0000, NULL, 10.0000),
(44, 22, 2, 0.0000, NULL, 10.0000),
(45, 23, 1, 0.0000, NULL, 10.0000),
(46, 23, 2, 0.0000, NULL, 10.0000),
(47, 24, 1, 99.0000, NULL, 10.0000),
(48, 24, 2, 0.0000, NULL, 10.0000);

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

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sma_wishlist`
--

CREATE TABLE `sma_wishlist` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL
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
-- Indices de la tabla `sma_api_keys`
--
ALTER TABLE `sma_api_keys`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_api_limits`
--
ALTER TABLE `sma_api_limits`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_api_logs`
--
ALTER TABLE `sma_api_logs`
  ADD PRIMARY KEY (`id`);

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
-- Indices de la tabla `sma_cart`
--
ALTER TABLE `sma_cart`
  ADD PRIMARY KEY (`id`);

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
-- Indices de la tabla `sma_pages`
--
ALTER TABLE `sma_pages`
  ADD PRIMARY KEY (`id`);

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
-- Indices de la tabla `sma_product_presentations`
--
ALTER TABLE `sma_product_presentations`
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
-- Indices de la tabla `sma_shop_settings`
--
ALTER TABLE `sma_shop_settings`
  ADD PRIMARY KEY (`shop_id`);

--
-- Indices de la tabla `sma_skrill`
--
ALTER TABLE `sma_skrill`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `sma_sms_settings`
--
ALTER TABLE `sma_sms_settings`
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
-- Indices de la tabla `sma_wishlist`
--
ALTER TABLE `sma_wishlist`
  ADD PRIMARY KEY (`id`);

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sma_adjustment_items`
--
ALTER TABLE `sma_adjustment_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `sma_api_keys`
--
ALTER TABLE `sma_api_keys`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_api_limits`
--
ALTER TABLE `sma_api_limits`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_api_logs`
--
ALTER TABLE `sma_api_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_attachments`
--
ALTER TABLE `sma_attachments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_brands`
--
ALTER TABLE `sma_brands`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `sma_currencies`
--
ALTER TABLE `sma_currencies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `sma_logs`
--
ALTER TABLE `sma_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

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
-- AUTO_INCREMENT de la tabla `sma_pages`
--
ALTER TABLE `sma_pages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_payments`
--
ALTER TABLE `sma_payments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `sma_permissions`
--
ALTER TABLE `sma_permissions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_pos_register`
--
ALTER TABLE `sma_pos_register`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_price_groups`
--
ALTER TABLE `sma_price_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sma_printers`
--
ALTER TABLE `sma_printers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_products`
--
ALTER TABLE `sma_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `sma_product_photos`
--
ALTER TABLE `sma_product_photos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_product_presentations`
--
ALTER TABLE `sma_product_presentations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `sma_product_prices`
--
ALTER TABLE `sma_product_prices`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_product_variants`
--
ALTER TABLE `sma_product_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_promos`
--
ALTER TABLE `sma_promos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_purchases`
--
ALTER TABLE `sma_purchases`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sma_purchase_items`
--
ALTER TABLE `sma_purchase_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `sma_sale_items`
--
ALTER TABLE `sma_sale_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `sma_sms_settings`
--
ALTER TABLE `sma_sms_settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `sma_users`
--
ALTER TABLE `sma_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sma_user_logins`
--
ALTER TABLE `sma_user_logins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `sma_variants`
--
ALTER TABLE `sma_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses`
--
ALTER TABLE `sma_warehouses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses_products`
--
ALTER TABLE `sma_warehouses_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de la tabla `sma_warehouses_products_variants`
--
ALTER TABLE `sma_warehouses_products_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sma_wishlist`
--
ALTER TABLE `sma_wishlist`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
