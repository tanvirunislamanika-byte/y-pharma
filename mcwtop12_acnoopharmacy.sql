-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 15, 2026 at 01:42 AM
-- Server version: 10.11.16-MariaDB-log
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mcwtop12_acnoopharmacy`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `imageUrl` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `name`, `imageUrl`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Special offers', 'uploads/25/02/1739422328-162.svg', 1, '2025-02-12 22:54:44', '2025-02-13 10:52:08'),
(2, 'Super Sales Up to 30% OFF', 'uploads/25/02/1739379295-429.svg', 1, '2025-02-12 22:54:55', '2025-02-13 10:41:00'),
(3, 'Pharmaceutical Medicine', 'uploads/25/02/1739422308-651.svg', 1, '2025-02-12 22:55:08', '2025-02-13 10:51:49');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `image` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `descriptions` longtext DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `meta` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `user_id`, `title`, `slug`, `image`, `status`, `descriptions`, `tags`, `meta`, `created_at`, `updated_at`) VALUES
(1, 1, 'How can pharmacy management softwares improve daily.', 'how-can-pharmacy-management-softwares-improve-daily', 'uploads/25/02/1738836201-27.svg', 1, 'Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary', '[\"Six curiosity\",\"Customer Service in Retail\"]', '{\"title\":\"Good Customer Service in Retail: 9 Characteristics\",\"description\":\"Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary\"}', '2024-04-16 17:11:24', '2025-02-06 16:03:21'),
(2, 1, 'How can pharmacy management software improve daily operation?', 'how-can-pharmacy-management-software-improve-daily-operation', 'uploads/25/02/1738836190-853.svg', 1, 'Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary', '[\"Risks of Inventory\"]', '{\"title\":\"What Are the 10 Risks of Inventory Transfer?\",\"description\":\"Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary\"}', '2024-04-16 17:12:53', '2025-02-06 16:03:10'),
(3, 1, 'How can pharmacy managements software improve daily', 'how-can-pharmacy-managements-software-improve-daily', 'uploads/25/02/1738836177-837.svg', 1, 'Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary', '[\"Trends to Watch\",\"Grocery\"]', '{\"title\":\"What is the Store of the Future? 8 Trends to Watch Out For\",\"description\":\"Blessing welcomed ladyship she met humo ured sir breeding her. Six curiosity day assurance bed necessary\"}', '2024-04-16 17:15:42', '2025-02-06 16:02:57'),
(4, 1, 'How can pharmacy managements software improve daily operations?', 'how-can-pharmacy-managements-software-improve-daily-operations', 'uploads/25/02/1738836164-901.svg', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been .', '[\"payslip\", \"payment\", \"Inventory\"]', '{\"title\":\"Provident quis nequ\",\"description\":\"Lorem Ipsum is simply dummy\"}', '2025-01-08 10:57:31', '2025-02-06 16:02:44'),
(5, 1, 'How can pharmacy management software improve daily', 'how-can-pharmacy-management-software-improve-daily', 'uploads/25/02/1738836151-567.svg', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been .', '[\"Shop\", \"Grocery\"]', '{\"title\":\"Aut fugit officia v\",\"description\":\"Suscipit non volupta\"}', '2025-01-08 10:59:01', '2025-02-06 16:02:31'),
(6, 1, 'How can pharmacy management software improve daily operations?', 'how-can-pharmacy-management-software-improve-daily-operations', 'uploads/25/02/1738836135-31.svg', 1, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been .', '[\"Meat\", \"Pos Sale\"]', '{\"title\":\"Sunt et reprehenderi\",\"description\":\"Soluta aliquip quam\"}', '2025-01-08 11:00:42', '2025-02-06 16:02:15');

-- --------------------------------------------------------

--
-- Table structure for table `box_sizes`
--

CREATE TABLE `box_sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE `businesses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `plan_subscribe_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_category_id` bigint(20) UNSIGNED NOT NULL,
  `companyName` varchar(191) NOT NULL,
  `will_expire` date DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `phoneNumber` varchar(191) DEFAULT NULL,
  `pictureUrl` varchar(191) DEFAULT NULL,
  `subscriptionDate` timestamp NULL DEFAULT NULL,
  `remainingShopBalance` double(10,2) NOT NULL DEFAULT 0.00,
  `shopOpeningBalance` double(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `business_categories`
--

CREATE TABLE `business_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `business_categories`
--

INSERT INTO `business_categories` (`id`, `name`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pharmacy Store', 'Retail pharmacy for medicines and healthcare products.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(2, 'Medical Supply Store', 'Store for medical equipment and supplies.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(3, 'Health & Wellness Store', 'Retail store for vitamins, supplements, and health products.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(4, 'Cosmetic & Beauty Store', 'Store for skincare, cosmetics, and beauty products.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(5, 'Home Care Store', 'Store offering home healthcare products and essentials.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(6, 'Diagnostic Center', 'Center for diagnostic and lab tests.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(7, 'Herbal & Natural Store', 'Store for herbal and natural healthcare products.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(8, 'Pet Pharmacy', 'Store for pet medications and healthcare products.', 1, '2026-03-15 07:08:21', '2026-03-15 07:08:21');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `categoryName` varchar(191) NOT NULL,
  `description` varchar(191) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `comment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `comment` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `country_name` varchar(191) DEFAULT NULL,
  `code` varchar(10) NOT NULL,
  `rate` double(10,2) DEFAULT NULL,
  `symbol` varchar(10) DEFAULT NULL,
  `position` varchar(20) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `country_name`, `code`, `rate`, `symbol`, `position`, `status`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan Afghani', 'Afghanistan', 'AFN', 67.27, '؋', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(2, 'Albania Lek', 'Albania', 'ALL', 91.47, 'L', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(3, 'Algerian Dinar', 'Algeria', 'DZD', 133.08, 'دج', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(4, 'US Dollar', NULL, 'USD', 1.00, '$', 'left', 0, 0, NULL, '2026-03-15 07:36:36'),
(5, 'Angolan Kwanza', 'Angola', 'AOA', 910.98, 'Kz', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(6, 'Argentine Peso', 'Argentina', 'ARS', 1007.68, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(7, 'Armenian Dram', 'Armenia', 'AMD', 389.25, '֏', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(8, 'Aruban Guilder', 'Aruba', 'AWG', 1.79, 'ƒ', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(9, 'Australian Dollar', 'Australia', 'AUD', 1.54, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(10, 'Euro', 'Austria', 'EUR', 0.95, '€', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(11, 'Azerbaijan Manat', 'Azerbaijan', 'AZN', 1.70, '₼', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(12, 'Bahamian Dollar', 'Bahamas', 'BSD', 1.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(13, 'Bahraini Dinar', 'Bahrain', 'BHD', 0.38, '.د.ب', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(14, 'Bangladesh Taka', 'Bangladesh', 'BDT', 1.00, '৳', 'left', 1, 1, NULL, '2026-03-15 07:36:36'),
(15, 'Barbados Dollar', 'Barbados', 'BBD', 2.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(16, 'Belarusian Ruble', 'Belarus', 'BYN', 3.43, 'Br', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(17, 'Belize Dollar', 'Belize', 'BZD', 2.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(18, 'Bermuda Dollar', 'Bermuda', 'BMD', 1.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(19, 'Bhutan Ngultrum', 'Bhutan', 'BTN', 84.45, 'Nu.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(20, 'Bolivia Boliviano', 'Bolivia', 'BOB', 6.86, 'Bs.', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(21, 'Bosnia and Herzegovina Convertible Mark', 'Bosnia and Herzegovina', 'BAM', 1.85, 'KM', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(22, 'Botswana Pula', 'Botswana', 'BWP', 13.55, 'P', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(23, 'Brazilian Real', 'Brazil', 'BRL', 5.82, 'R$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(24, 'Brunei Dollar', 'Brunei', 'BND', 1.34, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(25, 'Bulgarian Lev', 'Bulgaria', 'BGN', 1.85, 'лв', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(26, 'Burundi Franc', 'Burundi', 'BIF', 2885.73, 'FBu', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(27, 'Cambodian Riel', 'Cambodia', 'KHR', 4017.00, '៛', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(28, 'Canadian Dollar', 'Canada', 'CAD', 1.40, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(29, 'Cape Verde Escudo', 'Cape Verde', 'CVE', 104.50, '$', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(30, 'Cayman Is. Dollar', 'Cayman Islands', 'KYD', 0.82, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(31, 'Chilean Peso', 'Chile', 'CLP', 973.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(32, 'Chinese Renminbi', 'China', 'CNY', 7.25, '¥', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(33, 'Colombian Peso', 'Colombia', 'COP', 4413.00, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(34, 'Comoros Franc', 'Comoros', 'KMF', 466.23, 'CF', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(35, 'Congo Franc, Dem. Rep.of', 'Congo, Dem. Rep.', 'CDF', 2843.07, 'FC', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(36, 'Costa Rica Colon', 'Costa Rica', 'CRC', 509.02, '₡', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(37, 'Cuban Peso', 'Cuba', 'CUP', 24.00, '₱', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(38, 'Czech Koruna', 'Czech Republic', 'CZK', 23.97, 'Kč', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(39, 'Danish Krone', 'Denmark', 'DKK', 7.07, 'kr', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(40, 'Djibouti Francs', 'Djibouti', 'DJF', 177.00, 'Fdj', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(41, 'E.C. Dollar', 'Anguilla', 'XCD', 2.70, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(42, 'Dominican Peso', 'Dominican Republic', 'DOP', 60.17, 'RD$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(43, 'Egyptian Pound', 'Egypt', 'EGP', 49.61, '£', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(44, 'Eritrea Nakfa', 'Eritrea', 'ERN', 15.00, 'Nfk', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(45, 'Lilangeni', 'Eswatini, Kingdom of', 'SZL', 18.16, 'E', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(46, 'Ethiopian Birr', 'Ethiopia', 'ETB', 121.81, 'Br', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(47, 'Fiji Dollar', 'Fiji', 'FJD', 2.25, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(48, 'Gambian Dalasi', 'Gambia', 'GMD', 70.41, 'D', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(49, 'Georgian Lari', 'Georgia', 'GEL', 2.74, '₾', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(50, 'Ghana Cedi', 'Ghana', 'GHS', 15.50, '₵', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(51, 'Gibraltar Pound', 'Gibraltar', 'GIP', 0.79, '£', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(52, 'Guatemala Quetzal(es)', 'Guatemala', 'GTQ', 7.71, 'Q', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(53, 'Guinean Franc', 'Guinea', 'GNF', 8552.17, 'FG', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(54, 'Guyana Dollar', 'Guyana', 'GYD', 207.90, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(55, 'Haiti Gourde', 'Haiti', 'HTG', 130.93, 'G', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(56, 'Honduras Lempira', 'Honduras', 'HNL', 24.96, 'L', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(57, 'HongKong Dollar', 'Hong Kong', 'HKD', 7.78, 'HK$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(58, 'Hungary Forint', 'Hungary', 'HUF', 391.50, 'Ft', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(59, 'Iceland Krona', 'Iceland', 'ISK', 137.04, 'kr', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(60, 'Indian Rupee', 'India', 'INR', 84.45, '₹', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(61, 'Indonesia Rupiah', 'Indonesia', 'IDR', 15930.00, 'Rp', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(62, 'Iranian Rial', 'Iran', 'IRR', 512897.00, '﷼', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(63, 'Iraqi Dinar', 'Iraq', 'IQD', 1310.00, 'ع.د', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(64, 'Israel Shekel', 'Israel', 'ILS', 3.65, '₪', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(65, 'Jamaican Dollar', 'Jamaica', 'JMD', 157.35, 'J$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(66, 'Japanese Yen', 'Japan', 'JPY', 151.42, '¥', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(67, 'Jordanian Dinar', 'Jordan', 'JOD', 0.71, 'د.ا', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(68, 'Kazakhstan Tenge', 'Kazakhstan', 'KZT', 502.23, '₸', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(69, 'Kenyan Shilling', 'Kenya', 'KES', 129.00, 'KSh', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(70, 'Korean Won, North Korea', 'Korea, D.P.R. of', 'KPW', 110.00, '₩', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(71, 'Korean Won, South Korea', 'Korea, Republic of', 'KRW', 1392.51, '₩', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(72, 'Kuwaiti Dinar', 'Kuwait', 'KWD', 0.31, 'د.ك', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(73, 'Kyrgyzstan Som', 'Kyrgyzstan', 'KGS', 86.25, 'с', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(74, 'Laos Kip', 'Lao, People\'s Dem. Rep.', 'LAK', 22020.00, '₭', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(75, 'Lebanese Pound', 'Lebanon', 'LBP', 89500.00, 'ل.ل', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(76, 'Lesotho Loti', 'Lesotho', 'LSL', 18.16, 'M', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(77, 'Liberian Dollar', 'Liberia', 'LRD', 179.39, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(78, 'Libyan Dinar', 'Libyan Arab Jamahiriya', 'LYD', 4.89, 'د.ل', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(79, 'Macao Pataca', 'Macao', 'MOP', 8.02, 'P', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(80, 'Malagasy Ariary', 'Madagascar', 'MGA', 4667.74, 'Ar', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(81, 'Malawi Kwacha', 'Malawi', 'MWK', 1751.00, 'MK', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(82, 'Malaysia Ringgit', 'Malaysia', 'MYR', 4.44, 'RM', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(83, 'Maldives Rufiyaa', 'Maldives', 'MVR', 15.00, 'Rf', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(84, 'Mauritania Ouguiya', 'Mauritania', 'MRU', 39.77, 'UM', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(85, 'Mauritius Rupee', 'Mauritius', 'MUR', 46.64, '₨', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(86, 'Mexican Peso', 'Mexico', 'MXN', 20.68, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(87, 'Moldovan Leu', 'Moldova, Republic of', 'MDL', 18.23, 'L', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(88, 'Mongolia Tugrik', 'Mongolia', 'MNT', 3406.00, '₮', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(89, 'Morocco Dirham', 'Morocco', 'MAD', 10.00, 'د.م.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(90, 'Mozambique Metical', 'Mozambique', 'MZN', 63.25, 'MT', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(91, 'Myanmar Kyat', 'Myanmar', 'MMK', 4100.00, 'K', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(92, 'Namibia Dollar', 'Namibia', 'NAD', 18.16, 'N$', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(93, 'Nepalese Rupee', 'Nepal', 'NPR', 135.11, '₨', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(94, 'Netherlands Antilles Guilder', 'Netherlands Antilles', 'ANG', 1.79, 'ƒ', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(95, 'CFP Franc', 'New Caledonia', 'XPF', 113.09, '₣', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(96, 'New Zealand Dollar', 'New Zealand', 'NZD', 1.69, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(97, 'Nicaragua Cordoba Oro', 'Nicaragua', 'NIO', 36.55, 'C$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(98, 'Nigeria Naira', 'Nigeria', 'NGN', 1680.29, '₦', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(99, 'Denar', 'North Macedonia, Rep. of', 'MKD', 58.11, 'ден', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(100, 'Norwegian Krone', 'Norway', 'NOK', 11.07, 'kr', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(101, 'Oman Rial', 'Oman', 'OMR', 0.38, 'ر.ع.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(102, 'Pakistani Rupee', 'Pakistan', 'PKR', 277.77, '₨', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(103, 'Panama Balboa', 'Panama', 'PAB', 1.00, 'B/.', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(104, 'Kina', 'Papua New Guinea', 'PGK', 3.95, 'K', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(105, 'Paraguay Guarani', 'Paraguay', 'PYG', 7804.00, '₲', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(106, 'Sol', 'Peru', 'PEN', 3.76, 'S/', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(107, 'Philippine Peso', 'Philippines', 'PHP', 58.70, '₱', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(108, 'Poland Zloty', 'Poland', 'PLN', 4.08, 'zł', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(109, 'Qatari Rial', 'Qatar', 'QAR', 3.65, 'ر.ق.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(110, 'Romanian Leu', 'Romania', 'RON', 4.71, 'lei', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(111, 'Russian Rouble', 'Russian Federation', 'RUB', 111.60, '₽', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(112, 'Rwanda Franc', 'Rwanda', 'RWF', 1360.48, 'FRw', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(113, 'St. Helena Pound', 'Saint Helena', 'SHP', 0.79, '£', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(114, 'Samoa Tala', 'Samoa', 'WST', 2.75, 'T', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(115, 'Sao Tome Principe Dobra', 'Sao Tome and Principe', 'STN', 23.28, 'Db', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(116, 'Saudi Riyal', 'Saudi Arabia', 'SAR', 3.76, 'ر.س.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(117, 'CFA Franc', 'Senegal', 'XOF', 621.64, 'Fr', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(118, 'Serbian Dinar', 'Serbia', 'RSD', 110.80, 'дин.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(119, 'Seychelles Rupee', 'Seychelles', 'SCR', 13.65, '₨', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(120, 'Sierra Leone Leone', 'Sierra Leone', 'SLE', 23.39, 'Le', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(121, 'Singapore Dollar', 'Singapore', 'SGD', 1.34, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(122, 'Solomon Is. Dollar', 'Solomon Islands', 'SBD', 8.29, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(123, 'Somali Shilling', 'Somalia', 'SOS', 24300.00, 'S', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(124, 'South Africa Rand', 'South Africa', 'ZAR', 18.16, 'R', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(125, 'South Sudanese Pound', 'South Sudan', 'SSP', 3613.14, 'SSP', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(126, 'Sri Lanka Rupee', 'Sri Lanka', 'LKR', 290.57, 'Rs', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(127, 'Sudanese Pound', 'Sudan', 'SDG', 1987.00, 'ج.س.', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(128, 'Surinamese Dollar', 'Suriname', 'SRD', 35.52, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(129, 'Swedish Krona', 'Sweden', 'SEK', 10.92, 'kr', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(130, 'Swiss Franc', 'Switzerland', 'CHF', 0.88, 'CHF', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(131, 'Syrian Pound', 'Syrian Arab Republic', 'SYP', 13600.00, '£S', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(132, 'Tajikistan Somoni', 'Tajikistan', 'TJS', 10.67, 'SM', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(133, 'Tanzania Shilling', 'Tanzania, United Rep. of', 'TZS', 2640.00, 'TSh', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(134, 'Thai Baht', 'Thailand', 'THB', 34.43, '฿', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(135, 'Tonga Pa\'anga', 'Tonga', 'TOP', 2.35, 'T$', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(136, 'Trinidad and Tobago Dollar', 'Trinidad and Tobago', 'TTD', 6.75, 'TT$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(137, 'Tunisian Dinar', 'Tunisia', 'TND', 3.15, 'د.ت', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(138, 'Turkish Lira', 'Turkey', 'TRY', 34.66, '₺', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(139, 'Turkmenistan Manat', 'Turkmenistan', 'TMT', 3.50, 'm', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(140, 'Uganda Shilling', 'Uganda', 'UGX', 3682.00, 'Sh', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(141, 'Ukraine Hryvnia', 'Ukraine', 'UAH', 41.50, '₴', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(142, 'United Arab Emirates Dirham', 'United Arab Emirates', 'AED', 3.67, 'د.إ', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(143, 'U.K. Pound', 'United Kingdom', 'GBP', 0.79, '£', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(144, 'Uruguay Peso', 'Uruguay', 'UYU', 42.87, '$', 'left', 1, 0, NULL, '2026-03-15 07:36:36'),
(145, 'Uzbekistan Sum', 'Uzbekistan', 'UZS', 12830.00, 'сўм', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(146, 'Vanuatu Vatu', 'Vanuatu', 'VUV', 117.74, 'Vt', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(147, 'Bolivar Digital', 'Venezuela', 'VES', 46.33, 'Bs.S', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(148, 'Viet Nam Dong', 'Viet Nam', 'VND', 25384.00, '₫', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(149, 'Yemeni Rial', 'Yemen, Republic of', 'YER', 528.74, '﷼', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(150, 'Zambia Kwacha', 'Zambia', 'ZMW', 27.32, 'ZK', 'right', 1, 0, NULL, '2026-03-15 07:36:36'),
(151, 'Zimbabwe Gold', 'Zimbabwe', 'ZWG', 25.33, 'ZWL', 'right', 1, 0, NULL, '2026-03-15 07:36:36');

-- --------------------------------------------------------

--
-- Table structure for table `due_collects`
--

CREATE TABLE `due_collects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoiceNumber` varchar(191) DEFAULT NULL,
  `totalDue` double(10,2) NOT NULL DEFAULT 0.00,
  `dueAmountAfterPay` double(10,2) NOT NULL DEFAULT 0.00,
  `payDueAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `paymentType` varchar(191) NOT NULL DEFAULT 'Cash',
  `paymentDate` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` double(10,2) NOT NULL,
  `expense_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `expanseFor` varchar(191) DEFAULT NULL,
  `paymentType` varchar(191) NOT NULL DEFAULT 'Cash',
  `referenceNo` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `expenseDate` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_categories`
--

CREATE TABLE `expense_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `categoryName` varchar(191) NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `categoryDescription` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `bg_color` varchar(191) DEFAULT NULL,
  `image` varchar(191) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `title`, `bg_color`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'More Features...', '#F0E8FF', 'uploads/25/02/1738834287-44.svg', 1, '2024-01-12 11:19:15', '2025-02-06 15:31:27'),
(2, 'Multi Currency', '#FFF2E0', 'uploads/25/02/1738834263-945.svg', 1, '2024-01-13 16:47:17', '2025-02-06 15:31:03'),
(3, '100+ Languages', '#DCF3E7', 'uploads/25/02/1739761116-24.svg', 1, '2024-01-14 16:47:42', '2025-02-06 15:30:12'),
(4, 'Inventory Sales', '#DFF4FE', 'uploads/25/02/1738834176-353.svg', 1, '2024-01-15 16:48:00', '2025-02-06 15:29:36'),
(5, 'Reports', '#DFF4FE', 'uploads/25/02/1738834145-561.svg', 1, '2024-01-16 16:48:20', '2025-02-06 15:29:05'),
(6, 'Expiring', '#FFE7E2', 'uploads/25/02/1738834120-507.svg', 1, '2024-01-17 16:48:57', '2025-02-06 15:28:40'),
(7, 'Loss/Profit', '#F3E6FF', 'uploads/25/02/1738834088-894.svg', 1, '2024-01-18 16:49:22', '2025-02-06 15:28:08'),
(8, 'Stock', '#FBECE0', 'uploads/25/02/1738834065-575.svg', 1, '2024-01-19 16:49:53', '2025-02-06 15:27:45'),
(9, 'Ledger', '#E4FFEB', 'uploads/25/02/1738834034-594.svg', 1, '2024-01-20 16:50:15', '2025-02-06 15:27:14'),
(10, 'Sales List', '#FFF8D6', 'uploads/25/02/1738834012-316.svg', 1, '2024-01-21 16:50:37', '2025-02-06 15:26:52'),
(11, 'Purchase List', '#E1FFFD', 'uploads/25/02/1738833988-693.svg', 1, '2024-01-22 16:51:05', '2025-02-06 15:26:28'),
(12, 'Due List', '#F7ECFF', 'uploads/25/02/1738833961-395.svg', 1, '2024-01-23 16:51:36', '2025-02-06 15:26:01'),
(13, 'Products', '#FFF1E6', 'uploads/25/02/1738984859-376.svg', 1, '2025-02-08 09:17:20', '2025-02-08 09:20:59'),
(14, 'Purchase', '#E8F7EF', 'uploads/25/02/1739444031-316.svg', 1, '2025-02-08 09:21:20', '2025-02-08 09:21:20'),
(15, 'Parties', '#FFF0F4', 'uploads/25/02/1739444014-290.svg', 1, '2025-02-08 09:21:44', '2025-02-08 09:21:44'),
(16, 'Sales', '#ECEFFF', 'uploads/25/02/1738984931-145.svg', 1, '2025-02-08 09:22:11', '2025-02-08 09:22:11');

-- --------------------------------------------------------

--
-- Table structure for table `gateways`
--

CREATE TABLE `gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `mode` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL,
  `charge` tinyint(1) NOT NULL DEFAULT 0,
  `image` varchar(191) DEFAULT NULL,
  `data` text DEFAULT NULL,
  `manual_data` text DEFAULT NULL,
  `is_manual` tinyint(1) NOT NULL DEFAULT 0,
  `accept_img` tinyint(1) NOT NULL DEFAULT 0,
  `namespace` varchar(191) DEFAULT NULL,
  `phone_required` int(11) NOT NULL DEFAULT 0,
  `instructions` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gateways`
--

INSERT INTO `gateways` (`id`, `name`, `currency_id`, `mode`, `status`, `charge`, `image`, `data`, `manual_data`, `is_manual`, `accept_img`, `namespace`, `phone_required`, `instructions`, `created_at`, `updated_at`) VALUES
(1, 'Stripe', 4, '1', '1', 2, NULL, '{\"stripe_key\":\"\",\"stripe_secret\":\"\"}', NULL, 0, 0, 'App\\Library\\StripeGateway', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(2, 'Mollie', 4, '1', '1', 2, NULL, '{\"api_key\":\"test_WqUGsP9qywy3eRVvWMRayxmVB5dx2r\"}', NULL, 0, 0, 'App\\Library\\Mollie', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(3, 'Paypal', 4, '1', '1', 2, NULL, '{\"client_id\":\"ARKsbdD1qRpl3WEV6XCLuTUsvE1_5NnQuazG2Rvw1NkMG3owPjCeAaia0SXSvoKPYNTrh55jZieVW7xv\",\"client_secret\":\"EJed2cGACzB2SJFQwSannKAA1gyBjKkwlKh1o8G75zQHYzAgLQ3n7f9EfeNCZgtfPDMxyFzfp6oQWPia\"}', NULL, 0, 0, 'App\\Library\\Paypal', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(4, 'Paystack', 98, '1', '1', 2, NULL, '{\"public_key\":\"\",\"secret_key\":\"\"}', NULL, 0, 0, 'App\\Library\\Paystack', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(5, 'Razorpay', 60, '1', '1', 2, NULL, '{\"key_id\":\"rzp_test_siWkeZjPLsYGSi\",\"key_secret\":\"jmIzYyrRVMLkC9BwqCJ0wbmt\"}', NULL, 0, 0, 'App\\Library\\Razorpay', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(6, 'Instamojo', 60, '1', '1', 2, NULL, '{\"x_api_key\":\"test_0027bc9da0a955f6d33a33d4a5d\",\"x_auth_token\":\"test_211beaba149075c9268a47f26c6\"}', NULL, 0, 0, 'App\\Library\\Instamojo', 1, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(7, 'Toyyibpay', 82, '1', '1', 2, NULL, '{\"user_secret_key\":\"v4nm8x50-bfb4-7f8y-evrs-85flcysx5b9p\",\"cateogry_code\":\"5cc45t69\"}', NULL, 0, 0, 'App\\Library\\Toyyibpay', 1, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(8, 'Flutterwave', 98, '1', '1', 2, NULL, '{\"public_key\":\"\",\"secret_key\":\"\",\"encryption_key\":\"\",\"payment_options\":\"card\"}', NULL, 0, 0, 'App\\Library\\Flutterwave', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(9, 'Thawani', 101, '1', '1', 2, NULL, '{\"secret_key\":\"rRQ26GcsZzoEhbrP2HZvLYDbn9C9et\",\"publishable_key\":\"HGvTMLDssJghr9tlN9gr4DVYt0qyBy\"}', NULL, 0, 0, 'App\\Library\\Thawani', 1, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(10, 'Mercadopago', 4, '1', '1', 2, NULL, '{\"secret_key\":\"TEST-1884511374835248-071019-698f8465954d5983722e8b4d7a05f1ca-370993848\",\"public_key\":\"TEST-7d239fd1-3c41-4dc0-96eb-f759b7d2adab\"}', NULL, 0, 0, 'App\\Library\\Mercado', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(11, 'Paytm', 60, '1', '1', 2, NULL, '{\"merchant_id\":\"MhjqFc42556626519745\",\"merchant_key\":\"0dC_Dq!nif6e1Kie\",\"channel\":\"WEB\",\"industry_type\":\"Retail\",\"website\":\"WEBSTAGING\"}', NULL, 0, 0, 'App\\Library\\Paytm', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(12, 'Tap Payment', 116, '1', '1', 2, NULL, '{\"secret_key\":\"\",\"currency\":\"SAR\"}', NULL, 0, 0, 'App\\Library\\TapPayment', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:54:44'),
(13, 'Sslcommerz', 14, '1', '1', 1, NULL, '{\"store_id\":\"maant62a8633caf4a3\",\"store_password\":\"maant62a8633caf4a3@ssl\"}', NULL, 0, 0, 'App\\Library\\SslCommerz', 0, NULL, '2024-02-18 17:45:52', '2024-02-18 17:45:52'),
(14, 'Manual', 14, '1', '1', 0, NULL, '', '{\"label\":[\"Bank Name\",\"Transaction ID\"],\"is_required\":[\"1\",\"1\"]}', 1, 1, 'App\\Library\\StripeGateway', 0, NULL, '2024-02-18 17:45:52', '2026-03-15 07:35:18');

-- --------------------------------------------------------

--
-- Table structure for table `incomes`
--

CREATE TABLE `incomes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` double(10,2) NOT NULL,
  `income_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `incomeFor` varchar(191) DEFAULT NULL,
  `paymentType` varchar(191) NOT NULL DEFAULT 'Cash',
  `referenceNo` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `incomeDate` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `income_categories`
--

CREATE TABLE `income_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `categoryName` varchar(191) NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `categoryDescription` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `icon` varchar(191) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `icon`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Comming Soon', 'uploads/24/04/1713263132-74.png', 1, '2024-04-16 16:25:32', '2024-04-16 16:25:32'),
(2, 'Portuguese (BR)', 'uploads/24/04/1713263352-609.png', 1, '2024-04-16 16:29:12', '2024-04-16 16:29:12'),
(3, 'Chinese (TW)', 'uploads/24/04/1713263390-316.png', 1, '2024-04-16 16:29:50', '2024-04-16 16:29:50'),
(4, 'Chinese (CN)', 'uploads/24/04/1713263431-511.png', 1, '2024-04-16 16:30:31', '2024-04-16 16:30:31'),
(5, 'Azerbaijani', 'uploads/24/04/1713263469-306.png', 1, '2024-04-16 16:31:09', '2024-04-16 16:31:09'),
(6, 'Kazakhastan', 'uploads/24/04/1713263502-600.png', 1, '2024-04-16 16:31:42', '2024-04-16 16:31:42'),
(7, 'Tigrinya', 'uploads/24/04/1713263543-203.png', 1, '2024-04-16 16:32:23', '2024-04-16 16:32:23'),
(8, 'Burmuse', 'uploads/24/04/1713263573-197.png', 1, '2024-04-16 16:32:53', '2024-04-16 16:32:53'),
(9, 'Swahili', 'uploads/24/04/1713263661-746.png', 1, '2024-04-16 16:33:31', '2024-04-16 16:34:21'),
(10, 'Slovak', 'uploads/24/04/1713263705-676.png', 1, '2024-04-16 16:35:05', '2024-04-16 16:35:05'),
(11, 'Albanian', 'uploads/24/04/1713263748-483.png', 1, '2024-04-16 16:35:48', '2024-04-16 16:35:48'),
(12, 'Urdu', 'uploads/24/04/1713263785-829.png', 1, '2024-04-16 16:36:25', '2024-04-16 16:36:25'),
(13, 'Danish', 'uploads/24/04/1713263817-546.png', 1, '2024-04-16 16:36:57', '2024-04-16 16:36:57'),
(14, 'Swedish', 'uploads/24/04/1713263851-61.png', 1, '2024-04-16 16:37:31', '2024-04-16 16:37:31'),
(15, 'Marathi', 'uploads/24/04/1713263883-87.png', 1, '2024-04-16 16:38:03', '2024-04-16 16:38:03'),
(16, 'Kannada', 'uploads/24/04/1713263922-810.png', 1, '2024-04-16 16:38:42', '2024-04-16 16:38:42'),
(17, 'Czech', 'uploads/24/04/1713263954-737.png', 1, '2024-04-16 16:39:14', '2024-04-16 16:39:14'),
(18, 'Русский', 'uploads/24/04/1713263985-750.png', 1, '2024-04-16 16:39:45', '2024-04-16 16:39:45'),
(19, 'Lao', 'uploads/24/04/1713264024-299.png', 1, '2024-04-16 16:40:24', '2024-04-16 16:40:24'),
(20, 'Ukrainian', 'uploads/24/04/1713264051-664.png', 1, '2024-04-16 16:40:51', '2024-04-16 16:40:51'),
(21, 'Khmer', 'uploads/24/04/1713264076-901.png', 1, '2024-04-16 16:41:16', '2024-04-16 16:41:16'),
(22, 'Serbian', 'uploads/24/04/1713264104-342.png', 1, '2024-04-16 16:41:44', '2024-04-16 16:41:44'),
(23, 'Turkish', 'uploads/24/04/1713264131-167.png', 1, '2024-04-16 16:42:11', '2024-04-16 16:42:11'),
(24, 'Persian', 'uploads/24/04/1713264160-560.png', 1, '2024-04-16 16:42:40', '2024-04-16 16:42:40'),
(25, 'Indonesian', 'uploads/24/04/1713264189-370.png', 1, '2024-04-16 16:43:09', '2024-04-16 16:43:09'),
(26, 'Malay', 'uploads/24/04/1713264218-608.png', 1, '2024-04-16 16:43:38', '2024-04-16 16:43:38'),
(27, 'Korean', 'uploads/24/04/1713264250-943.png', 1, '2024-04-16 16:44:10', '2024-04-16 16:44:10'),
(28, 'Greek', 'uploads/24/04/1713264276-755.png', 1, '2024-04-16 16:44:37', '2024-04-16 16:44:37'),
(29, 'Finland', 'uploads/24/04/1713264306-829.png', 1, '2024-04-16 16:45:06', '2024-04-16 16:45:06'),
(30, 'Hungarian', 'uploads/24/04/1713264331-326.png', 1, '2024-04-16 16:45:31', '2024-04-16 16:45:31'),
(31, 'Polish', 'uploads/24/04/1713264358-886.png', 1, '2024-04-16 16:45:58', '2024-04-16 16:45:58'),
(32, 'Bengali', 'uploads/24/04/1713264388-157.png', 1, '2024-04-16 16:46:28', '2024-04-16 16:46:28'),
(33, 'Portuguese', 'uploads/24/04/1713264423-206.png', 1, '2024-04-16 16:47:03', '2024-04-16 16:47:03'),
(34, 'Hebrew', 'uploads/24/04/1713264450-677.png', 1, '2024-04-16 16:47:30', '2024-04-16 16:47:30'),
(35, 'Dutch', 'uploads/24/04/1713264476-832.png', 1, '2024-04-16 16:47:56', '2024-04-16 16:47:56'),
(36, 'Bosnian', 'uploads/24/04/1713264505-83.png', 1, '2024-04-16 16:48:25', '2024-04-16 16:48:25'),
(37, 'Thai', 'uploads/24/04/1713264534-163.png', 1, '2024-04-16 16:48:54', '2024-04-16 16:48:54'),
(38, 'Italian', 'uploads/24/04/1713264559-834.png', 1, '2024-04-16 16:49:19', '2024-04-16 16:49:19'),
(39, 'Vietnamese', 'uploads/24/04/1713264586-161.png', 1, '2024-04-16 16:49:46', '2024-04-16 16:49:46'),
(40, 'German', 'uploads/24/04/1713264610-223.png', 1, '2024-04-16 16:50:10', '2024-04-16 16:50:10'),
(41, 'Romanian', 'uploads/24/04/1713264637-599.png', 1, '2024-04-16 16:50:37', '2024-04-16 16:50:37'),
(42, 'Arabic', 'uploads/24/04/1713264667-831.png', 1, '2024-04-16 16:51:07', '2024-04-16 16:51:07'),
(43, 'Japanese', 'uploads/24/04/1713264693-992.png', 1, '2024-04-16 16:51:33', '2024-04-16 16:51:33'),
(44, 'Spanish', 'uploads/24/04/1713264720-829.png', 1, '2024-04-16 16:52:00', '2024-04-16 16:52:00'),
(45, 'French', 'uploads/24/04/1713264745-349.png', 1, '2024-04-16 16:52:25', '2024-04-16 16:52:25'),
(46, 'Hindi', 'uploads/24/04/1713264770-181.png', 1, '2024-04-16 16:52:50', '2024-04-16 16:52:50'),
(47, 'Chinese', 'uploads/24/04/1713264810-300.png', 1, '2024-04-16 16:53:30', '2024-04-16 16:53:30'),
(48, 'English', 'uploads/24/04/1713264836-549.png', 1, '2024-04-16 16:53:56', '2024-04-16 16:53:56');

-- --------------------------------------------------------

--
-- Table structure for table `manufacturers`
--

CREATE TABLE `manufacturers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` varchar(191) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medicine_types`
--

CREATE TABLE `medicine_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `company_name` varchar(191) DEFAULT NULL,
  `message` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_10_000001_create_plans_table', 1),
(2, '2014_10_11_000001_create_business_categories_table', 1),
(3, '2014_10_11_000001_create_businesses_table', 1),
(4, '2014_10_11_000001_create_currencies_table', 1),
(5, '2014_10_11_000001_create_gateways_table', 1),
(6, '2014_10_11_000002_create_plan_subscribes_table', 1),
(7, '2014_10_12_000003_create_users_table', 1),
(8, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(9, '2014_10_12_100000_create_password_resets_table', 1),
(10, '2019_08_19_000000_create_failed_jobs_table', 1),
(11, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(12, '2023_05_20_040815_create_notifications_table', 1),
(13, '2023_07_10_104133_create_options_table', 1),
(14, '2023_12_24_162456_create_categories_table', 1),
(15, '2023_12_24_162619_create_parties_table', 1),
(16, '2023_12_24_164558_create_expense_categories_table', 1),
(17, '2023_12_24_164659_create_expenses_table', 1),
(18, '2023_12_24_170916_create_units_table', 1),
(19, '2023_12_24_170917_create_manufacturers_table', 1),
(20, '2023_12_24_171613_create_taxes_table', 1),
(21, '2023_12_24_171614_create_box_sizes_table', 1),
(22, '2023_12_24_171614_create_medicine_types_table', 1),
(23, '2023_12_24_171614_create_products_table', 1),
(24, '2023_12_26_161841_create_purchases_table', 1),
(25, '2023_12_26_163232_create_purchase_details_table', 1),
(26, '2023_12_26_170106_create_sales_table', 1),
(27, '2023_12_26_170111_create_sale_details_table', 1),
(28, '2023_12_27_114439_create_banners_table', 1),
(29, '2023_12_27_131216_create_due_collects_table', 1),
(30, '2023_12_28_160816_create_permission_tables', 1),
(31, '2024_04_15_110711_create_languages_table', 1),
(32, '2024_08_06_174713_create_jobs_table', 1),
(33, '2024_09_26_104816_create_income_categories_table', 1),
(34, '2024_09_26_110707_create_incomes_table', 1),
(35, '2024_10_21_105615_create_sale_returns_table', 1),
(36, '2024_10_21_105624_create_sale_return_details_table', 1),
(37, '2024_11_03_090747_create_purchase_returns_table', 1),
(38, '2024_11_03_090801_create_purchase_return_details_table', 1),
(39, '2024_12_05_115812_create_stocks_table', 1),
(40, '2025_01_13_092753_create_features_table', 1),
(41, '2025_01_13_092800_create_blogs_table', 1),
(42, '2025_01_13_092835_create_comments_table', 1),
(43, '2025_01_13_092905_create_testimonials_table', 1),
(44, '2025_01_13_092913_create_messages_table', 1),
(45, '2025_01_13_092921_create_pos_app_interfaces_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(191) NOT NULL,
  `notifiable_type` varchar(191) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(191) NOT NULL,
  `value` longtext NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `key`, `value`, `status`, `created_at`, `updated_at`) VALUES
(1, 'general', '{\"title\":\"Pharmacy Store\",\"copy_right\":\"\\u00a9 2025 Acnoo, all rights reserved.\",\"admin_footer_text\":\"Development By\",\"admin_footer_link_text\":\"acnoo\",\"admin_footer_link\":\"https:\\/\\/acnoo.com\\/\",\"favicon\":\"uploads\\/25\\/02\\/1738492477-204.png\",\"admin_logo\":\"uploads\\/25\\/02\\/1739264470-923.svg\",\"frontend_logo\":\"uploads\\/25\\/02\\/1739264471-519.svg\"}', 1, '2024-04-15 12:55:07', '2025-02-11 15:01:11'),
(3, 'manage-pages', '{\"headings\":{\"slider_title\":\"Modern Online software for\",\"slider_btn1\":\"Buy Now\",\"slider_btn2\":\"Watch Video\",\"slider_btn2_link\":\"https:\\/\\/www.youtube.com\\/embed\\/EEryt_-M-6Q?si=8iBjlbj8ip6BrqPm\",\"slider_description\":\"Acnoo is a fully featured dashboard and admin template comes with tones of well designed Awesome elements, components, widgets and applications and secondary pages.\",\"silder_shop_text\":[\"Retail medicine store\",\"Wholesale medicine store\",\"Dealer medicine store\"],\"header_btn_text\":\"Login\",\"header_btn_link\":\"login\",\"feature_title_start\":\"Our Amazing\",\"feature_title_end\":\"Features\",\"interface_title_start\":\"Beautiful Interface Of Our\",\"interface_title_end\":\"Pharmacy App\",\"interface_description\":\"The world\'s largest creative network for showcasing and discovering creative work. Our best search experience is on our mobile app.\",\"get_app_title_start\":\"Get The\",\"get_app_title_middle\":\"Acnoo Pharmacy\",\"get_app_title_end\":\"Mobile App\",\"get_apple_app_link\":null,\"get_google_play_app_link\":null,\"get_app_description\":\"This platform you can access your account anywhere, anytime for manage your business with Acnoo Pharmacy app\",\"pricing_short_title_start\":\"Our\",\"pricing_short_title_middle\":\"Pricing\",\"pricing_short_title_end\":\"Plans\",\"pricing_title\":\"We Offer flexible pricing plans to suit the diverse needs of our clients\",\"pricing_btn_link\":\"https:\\/\\/possaasweb.acnoo.com\\/\",\"watch_title_start\":\"How to Use\",\"watch_title_middle\":\"Pharmacy App\",\"watch_title_end\":\"With Flutter app, Admin Panel.\",\"download_watch_btn_text\":\"Download APK\",\"download_watch_btn_link\":null,\"watch_btn_link\":\"https:\\/\\/www.youtube.com\\/embed\\/EEryt_-M-6Q?si=8iBjlbj8ip6BrqPm\",\"watch_description\":\"Can help viewers understand the functionality and features of your app. Here\\u2019s a general script outline that you can see video\",\"payment_title_start\":\"14+ Multiple\",\"payment_title_middle\":\"Payment\",\"payment_title_end\":\"Methods\",\"payment_desc\":\"This platform you can access your account anywhere, anytime for manage your business with Acnoo Pharmacy app\",\"blog_title_start\":\"Our Latest\",\"blog_title_end\":\"Blog Posts\",\"blog_btn_text\":\"Read More\",\"blog_view_all_btn_text\":\"View All\",\"blog_view_all_btn_link\":\"\\/blogs\",\"testimonial_title_start\":\"What our\",\"testimonial_title_end\":\"Customer Say\",\"about_short_title\":\"About us\",\"about_title\":\"Work with us to play the game & Earning.\",\"about_desc_one\":\"Lorem Ipsum\\u00a0is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum ived not only five centuries\",\"about_desc_two\":\"Lorem Ipsum\\u00a0is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled\",\"about_us_options_text\":[\"Qhen an unknown printer took a galley of type.\",\"It was popularised in the 1960s with the release.\",\"Aldus PageMaker including versions.\"],\"term_of_service_title\":\"Terms And Conditions\",\"privacy_title\":\"Privacy Policy\",\"contact_us_title\":\"Lets connect with us\",\"contact_us_btn_text\":\"Continue\",\"contact_us_description\":\"We will help a client\'s problmes to develop the products they have with high quality change the appearance.\",\"footer_short_title\":\"Maan theme- We Are Theme, Web, Plugin and App Development Agency\",\"right_footer_one\":\"Sales\",\"right_footer_link_one\":null,\"right_footer_two\":\"Parties\",\"right_footer_link_two\":null,\"right_footer_three\":\"Purchase\",\"right_footer_link_three\":null,\"right_footer_four\":\"Products\",\"right_footer_link_four\":null,\"right_footer_five\":\"Due List\",\"right_footer_link_five\":null,\"right_footer_six\":\"Income\",\"right_footer_link_six\":null,\"middle_footer_one\":\"Expense\",\"middle_footer_link_one\":null,\"middle_footer_two\":\"Stock\",\"middle_footer_link_two\":null,\"middle_footer_three\":\"Loss\\/Profit\",\"middle_footer_link_three\":null,\"middle_footer_four\":\"Report\",\"middle_footer_link_four\":null,\"middle_footer_five\":\"47+ Languages\",\"middle_footer_link_five\":null,\"middle_footer_six\":\"Dashboard\",\"middle_footer_link_six\":null,\"left_footer_one\":\"About us\",\"left_footer_link_one\":\"\\/about-us\",\"left_footer_two\":\"Contact Us\",\"left_footer_link_two\":\"\\/contact-us\",\"left_footer_three\":\"Terms And Conditions\",\"left_footer_link_three\":\"\\/terms-conditions\",\"left_footer_four\":\"Privacy Policy\",\"left_footer_link_four\":\"\\/privacy-policy\",\"footer_socials_links\":[\"https:\\/\\/twitter.com\\/\",\"https:\\/\\/www.instagram.com\\/acnooteam\\/\",\"https:\\/\\/www.facebook.com\\/acnooteam\",\"https:\\/\\/www.youtube.com\\/\"]},\"watch_image\":\"uploads\\/25\\/02\\/1738840341-711.svg\",\"slider_image\":\"uploads\\/25\\/02\\/1739761543-376.svg\",\"contact_us_icon\":\"uploads\\/25\\/02\\/1738828709-254.svg\",\"about_image\":\"uploads\\/25\\/02\\/1738828709-721.svg\",\"footer_image\":\"uploads\\/25\\/02\\/1738828709-349.svg\",\"payment_image\":\"uploads\\/25\\/02\\/1738828709-854.svg\",\"get_app_icon\":\"uploads\\/25\\/02\\/1738828709-124.svg\",\"get_apple_app_image\":\"uploads\\/25\\/02\\/1738828709-381.svg\",\"get_google_app_image\":\"uploads\\/25\\/02\\/1738828709-332.svg\",\"footer_socials_icons\":[\"uploads\\/25\\/02\\/1740035756_67b6d6ac1e907.svg\",\"uploads\\/25\\/02\\/1738983843_67a6c9a308c7d.svg\",\"uploads\\/25\\/02\\/1738983843_67a6c9a309871.svg\",\"uploads\\/25\\/02\\/1738983843_67a6c9a30a609.svg\"]}', 1, '2024-04-15 13:39:56', '2025-02-09 13:54:25'),
(4, 'term-condition', '{\"description\":\"<p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">QUIZYS.IN built the Quizys app as a Commercial app. This SERVICE is provided by QUIZYS.IN and is intended for use as is.. This page is used to inform visitors regarding my policies with the collection, use, and disclosure of Personal Information if anyone decided to use my Service.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">If you choose to use my Service, then you agree to the collection and use of information in relation to this policy. The Personal Information that I collect is used for providing and improving the Service. I will not use or share your information with anyone except as described in this Privacy Policy.<\\/p><h5 style=\\\"margin-bottom: 15px; font-weight: 600; line-height: 34px; color: rgb(3, 3, 3); font-size: 24px; font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Information Collection and Use<\\/h5><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">For a better experience, while using our Service, I may require you to provide us with certain personally identifiable information, including but not limited to location,number,email. The information that I request will be retained on your device and is not collected by me in any way.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">The app does use third party services that may collect information used to identify you.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Link to privacy policy of third party service providers used by the app<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Google Play Services<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Google Analytics for Firebase<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Firebase Crashlytics<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">I want to inform you that whenever you use my Service, in a case of an error in the app I collect data and information (through third party products) on your phone called Log Data. This Log Data may include information such as your device Internet Protocol (\\u201cIP\\u201d) address, device name, operating system version, the configuration of the app when utilizing my Service, the time and date of your use of the Service, and other statistics.<\\/p><h5 style=\\\"margin-bottom: 15px; font-weight: 600; line-height: 34px; color: rgb(3, 3, 3); font-size: 24px; font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Why is this user data collected?<\\/h5><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">This collected data is processed ephemerally<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">App functionality:&nbsp;Used for features in your app, for example, to enable functionality or authenticate users.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Analytics:&nbsp;Used to collect data about how users use the app, or how the app performs. For example, to see how many users are using a particular feature, to monitor app health, to diagnose and fix bugs or crashes, or to make future performance improvements.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Developer communications:&nbsp;Used to send news or notifications about tthe Quizys app. For example, sending a push notification to inform users about an important security update or informing users about new features in the Quizys app.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Fraud prevention, security, and compliance:&nbsp;Used for fraud prevention, security, or compliance with laws. For example, monitoring failed login attempts to identify possible fraudulent activity.<\\/p><p class=\\\"mb-0\\\" style=\\\"font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Account management:&nbsp;Used for the setup or management of user accounts. For example, to enable users to create accounts, add information to accounts that you provide for use across our services, log in to the Quizys app, or verify their credentials.<\\/p>\"}', 1, '2025-01-08 12:57:27', '2025-01-08 12:57:27'),
(5, 'privacy-policy', '{\"description\":\"<p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">QUIZYS.IN built the Quizys app as a Commercial app. This SERVICE is provided by QUIZYS.IN and is intended for use as is.. This page is used to inform visitors regarding my policies with the collection, use, and disclosure of Personal Information if anyone decided to use my Service.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">If you choose to use my Service, then you agree to the collection and use of information in relation to this policy. The Personal Information that I collect is used for providing and improving the Service. I will not use or share your information with anyone except as described in this Privacy Policy.<\\/p><h5 style=\\\"margin-bottom: 15px; font-weight: 600; line-height: 34px; color: rgb(3, 3, 3); font-size: 24px; font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Information Collection and Use<\\/h5><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">For a better experience, while using our Service, I may require you to provide us with certain personally identifiable information, including but not limited to location,number,email. The information that I request will be retained on your device and is not collected by me in any way.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">The app does use third party services that may collect information used to identify you.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Link to privacy policy of third party service providers used by the app<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Google Play Services<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Google Analytics for Firebase<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Firebase Crashlytics<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">I want to inform you that whenever you use my Service, in a case of an error in the app I collect data and information (through third party products) on your phone called Log Data. This Log Data may include information such as your device Internet Protocol (\\u201cIP\\u201d) address, device name, operating system version, the configuration of the app when utilizing my Service, the time and date of your use of the Service, and other statistics.<\\/p><h5 style=\\\"margin-bottom: 15px; font-weight: 600; line-height: 34px; color: rgb(3, 3, 3); font-size: 24px; font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Why is this user data collected?<\\/h5><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">This collected data is processed ephemerally<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">App functionality:&nbsp;Used for features in your app, for example, to enable functionality or authenticate users.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Analytics:&nbsp;Used to collect data about how users use the app, or how the app performs. For example, to see how many users are using a particular feature, to monitor app health, to diagnose and fix bugs or crashes, or to make future performance improvements.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Developer communications:&nbsp;Used to send news or notifications about tthe Quizys app. For example, sending a push notification to inform users about an important security update or informing users about new features in the Quizys app.<\\/p><p style=\\\"margin-bottom: 1rem; font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Fraud prevention, security, and compliance:&nbsp;Used for fraud prevention, security, or compliance with laws. For example, monitoring failed login attempts to identify possible fraudulent activity.<\\/p><p class=\\\"mb-0\\\" style=\\\"font-size: 16px; color: rgb(77, 77, 77); font-family: Inter, sans-serif; scrollbar-width: thin !important;\\\">Account management:&nbsp;Used for the setup or management of user accounts. For example, to enable users to create accounts, add information to accounts that you provide for use across our services, log in to the Quizys app, or verify their credentials.<\\/p>\"}', 1, '2025-01-08 12:57:49', '2025-01-08 12:57:49');

-- --------------------------------------------------------

--
-- Table structure for table `parties`
--

CREATE TABLE `parties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `type` varchar(191) NOT NULL DEFAULT 'Retailer',
  `phone` varchar(191) DEFAULT NULL,
  `due` double(10,2) NOT NULL DEFAULT 0.00,
  `opening_balance` double(10,2) NOT NULL DEFAULT 0.00,
  `address` varchar(191) DEFAULT NULL,
  `image` varchar(191) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `guard_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'dashboard-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(2, 'users-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(3, 'users-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(4, 'users-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(5, 'users-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(6, 'banners-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(7, 'banners-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(8, 'banners-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(9, 'banners-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(10, 'business-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(11, 'business-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(12, 'business-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(13, 'business-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(14, 'business-categories-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(15, 'business-categories-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(16, 'business-categories-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(17, 'business-categories-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(18, 'plans-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(19, 'plans-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(20, 'plans-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(21, 'plans-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(22, 'subscription-reports-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(23, 'blogs-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(24, 'blogs-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(25, 'blogs-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(26, 'blogs-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(27, 'testimonials-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(28, 'testimonials-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(29, 'testimonials-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(30, 'testimonials-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(31, 'interfaces-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(32, 'interfaces-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(33, 'interfaces-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(34, 'interfaces-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(35, 'features-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(36, 'features-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(37, 'features-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(38, 'features-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(39, 'term-condition-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(40, 'term-condition-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(41, 'privacy-policy-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(42, 'privacy-policy-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(43, 'messages-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(44, 'messages-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(45, 'messages-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(46, 'messages-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(47, 'manual-payment-reports-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(48, 'active-store-reports-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(49, 'expired-store-reports-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(50, 'sms-settings-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(51, 'sms-settings-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(52, 'gateways-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(53, 'gateways-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(54, 'currencies-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(55, 'currencies-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(56, 'currencies-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(57, 'currencies-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(58, 'settings-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(59, 'settings-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(60, 'web-settings-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(61, 'web-settings-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(62, 'roles-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(63, 'roles-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(64, 'roles-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(65, 'roles-delete', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(66, 'permissions-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(67, 'permissions-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(68, 'notifications-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(69, 'notifications-update', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(70, 'addons-read', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(71, 'addons-create', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(191) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscriptionName` varchar(191) NOT NULL,
  `duration` int(11) NOT NULL DEFAULT 0,
  `offerPrice` double(10,2) DEFAULT NULL,
  `subscriptionPrice` double(10,2) NOT NULL DEFAULT 0.00,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `features` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `subscriptionName`, `duration`, `offerPrice`, `subscriptionPrice`, `status`, `features`, `created_at`, `updated_at`) VALUES
(1, 'Free', 7, NULL, 0.00, 1, '{\"features_features_features_features_0\":[\"Lifetime Free  Update\",\"1\"],\"features_features_features_features_1\":[\"Permitted for 1 domain\",\"1\"],\"features_features_features_features_2\":[\"6 months technical support\",\"1\"],\"features_features_features_features_3\":[\"WhatsApp & Skype support\",\"1\"],\"features_features_features_features_4\":[\"Live support\",\"1\"],\"features_features_features_features_5\":[\"Free installation\"],\"features_features_features_features_6\":[\"Free installation Cpanel\"],\"features_features_features_features_7\":[\"Advance Remote Support\"]}', '2024-06-04 18:08:12', '2024-06-05 09:58:15'),
(2, 'Standard', 30, NULL, 10.00, 1, '{\"features_features_features_0\":[\"Lifetime Free  Update\",\"1\"],\"features_features_features_1\":[\"Permitted for 1 domain\",\"1\"],\"features_features_features_2\":[\"6 months technical support\",\"1\"],\"features_features_features_3\":[\"WhatsApp & Skype support\",\"1\"],\"features_features_features_4\":[\"Live support\",\"1\"],\"features_features_features_5\":[\"Free installation\",\"1\"],\"features_features_features_6\":[\"Free installation Cpanel\"],\"features_features_features_7\":[\"Advance Remote Support\"]}', '2024-06-04 18:08:12', '2024-06-05 09:58:24'),
(3, 'Premium', 180, 50.00, 60.00, 1, '{\"features_features_0\":[\"Lifetime Free  Update\",\"1\"],\"features_features_1\":[\"Permitted for 1 domain\",\"1\"],\"features_features_2\":[\"6 months technical support\",\"1\"],\"features_features_3\":[\"WhatsApp & Skype support\",\"1\"],\"features_features_4\":[\"Live support\",\"1\"],\"features_features_5\":[\"Free installation\",\"1\"],\"features_features_6\":[\"Free installation Cpanel\",\"1\"],\"features_features_7\":[\"Advance Remote Support\",\"1\"]}', '2024-06-04 18:08:12', '2024-06-05 09:58:32');

-- --------------------------------------------------------

--
-- Table structure for table `plan_subscribes`
--

CREATE TABLE `plan_subscribes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `gateway_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` double(10,2) NOT NULL DEFAULT 0.00,
  `payment_status` varchar(191) NOT NULL DEFAULT 'unpaid',
  `duration` int(11) NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pos_app_interfaces`
--

CREATE TABLE `pos_app_interfaces` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(191) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_app_interfaces`
--

INSERT INTO `pos_app_interfaces` (`id`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'uploads/25/02/1738837202-296.svg', 1, '2024-04-16 16:18:51', '2025-02-06 16:20:02'),
(2, 'uploads/25/02/1738837191-92.svg', 1, '2024-04-16 16:19:43', '2025-02-06 16:19:51'),
(3, 'uploads/25/02/1738837179-166.svg', 1, '2024-04-18 14:56:07', '2025-02-06 16:19:39'),
(4, 'uploads/25/02/1738837165-952.svg', 1, '2024-04-18 14:56:17', '2025-02-06 16:19:25'),
(5, 'uploads/25/02/1739075653-36.svg', 1, '2025-02-09 10:34:14', '2025-02-09 10:34:14'),
(6, 'uploads/25/02/1739075666-116.svg', 1, '2025-02-09 10:34:26', '2025-02-09 10:34:26'),
(7, 'uploads/25/02/1739075674-934.svg', 1, '2025-02-09 10:34:34', '2025-02-09 10:34:34'),
(8, 'uploads/25/02/1739075683-891.svg', 1, '2025-02-09 10:34:43', '2025-02-09 10:34:43');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `productName` varchar(191) NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `manufacturer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `box_size_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_without_tax` double NOT NULL DEFAULT 0,
  `purchase_with_tax` double NOT NULL DEFAULT 0,
  `profit_percent` double NOT NULL DEFAULT 0,
  `sales_price` double NOT NULL DEFAULT 0,
  `alert_qty` int(11) NOT NULL DEFAULT 0,
  `wholesale_price` double NOT NULL DEFAULT 0,
  `productCode` varchar(191) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `tax_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tax_type` varchar(191) NOT NULL DEFAULT 'exclusive',
  `meta` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tax_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discountAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `tax_amount` double(10,2) NOT NULL DEFAULT 0.00,
  `dueAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `paidAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `totalAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `invoiceNumber` varchar(191) DEFAULT NULL,
  `isPaid` tinyint(1) NOT NULL DEFAULT 0,
  `paymentType` varchar(191) NOT NULL DEFAULT 'Cash',
  `purchaseDate` timestamp NULL DEFAULT NULL,
  `purchase_data` longtext DEFAULT NULL,
  `note` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_details`
--

CREATE TABLE `purchase_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_without_tax` double NOT NULL DEFAULT 0,
  `purchase_with_tax` double NOT NULL DEFAULT 0,
  `profit_percent` double NOT NULL DEFAULT 0,
  `sales_price` double NOT NULL DEFAULT 0,
  `wholesale_price` double NOT NULL DEFAULT 0,
  `quantities` int(11) NOT NULL DEFAULT 0,
  `batch_no` varchar(191) DEFAULT NULL,
  `expire_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(191) DEFAULT NULL,
  `return_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_return_details`
--

CREATE TABLE `purchase_return_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_detail_id` bigint(20) UNSIGNED NOT NULL,
  `return_amount` double(10,2) NOT NULL DEFAULT 0.00,
  `return_qty` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `guard_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(2, 'admin', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(3, 'manager', 'web', '2026-03-15 07:08:21', '2026-03-15 07:08:21');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 3),
(3, 1),
(3, 2),
(3, 3),
(4, 1),
(4, 2),
(4, 3),
(5, 1),
(5, 2),
(5, 3),
(6, 1),
(6, 2),
(6, 3),
(7, 1),
(7, 2),
(7, 3),
(8, 1),
(8, 2),
(8, 3),
(9, 1),
(9, 2),
(9, 3),
(10, 1),
(10, 2),
(10, 3),
(11, 1),
(11, 2),
(11, 3),
(12, 1),
(12, 2),
(12, 3),
(13, 1),
(13, 2),
(13, 3),
(14, 1),
(14, 2),
(14, 3),
(15, 1),
(15, 2),
(15, 3),
(16, 1),
(16, 2),
(16, 3),
(17, 1),
(17, 2),
(17, 3),
(18, 1),
(18, 2),
(18, 3),
(19, 1),
(19, 2),
(19, 3),
(20, 1),
(20, 2),
(20, 3),
(21, 1),
(21, 2),
(21, 3),
(22, 1),
(22, 2),
(22, 3),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(50, 2),
(51, 1),
(51, 2),
(52, 1),
(52, 2),
(53, 1),
(53, 2),
(54, 1),
(54, 2),
(55, 1),
(55, 2),
(56, 1),
(56, 2),
(57, 1),
(57, 2),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(68, 2),
(69, 1),
(69, 2),
(70, 2),
(71, 2);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tax_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discountAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `dueAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `isPaid` tinyint(1) NOT NULL DEFAULT 0,
  `tax_amount` double(10,2) NOT NULL DEFAULT 0.00,
  `paidAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `totalAmount` double(10,2) NOT NULL DEFAULT 0.00,
  `lossProfit` double(10,2) NOT NULL DEFAULT 0.00,
  `paymentType` varchar(191) DEFAULT NULL,
  `invoiceNumber` varchar(191) DEFAULT NULL,
  `saleDate` timestamp NULL DEFAULT NULL,
  `sale_data` longtext DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_details`
--

CREATE TABLE `sale_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `price` double(10,2) NOT NULL DEFAULT 0.00,
  `purchase_price` double(10,2) NOT NULL DEFAULT 0.00,
  `lossProfit` double(10,2) NOT NULL DEFAULT 0.00,
  `batch_no` varchar(191) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `quantities` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_returns`
--

CREATE TABLE `sale_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(191) DEFAULT NULL,
  `return_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_return_details`
--

CREATE TABLE `sale_return_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `sale_return_id` bigint(20) UNSIGNED NOT NULL,
  `sale_detail_id` bigint(20) UNSIGNED NOT NULL,
  `return_amount` double(10,2) NOT NULL DEFAULT 0.00,
  `return_qty` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stocks`
--

CREATE TABLE `stocks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `productStock` int(11) NOT NULL DEFAULT 0,
  `batch_no` varchar(191) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `taxes`
--

CREATE TABLE `taxes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `rate` double NOT NULL DEFAULT 0,
  `sub_tax` longtext DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text` text DEFAULT NULL,
  `star` int(11) NOT NULL,
  `client_name` varchar(191) NOT NULL,
  `client_image` varchar(191) DEFAULT NULL,
  `work_at` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `text`, `star`, `client_name`, `client_image`, `work_at`, `created_at`, `updated_at`) VALUES
(1, 'Although this is well intentioned and the goal certainly is to reduce the quantity of these bothersome thoughts, the technique is', 5, 'Ronald Richards', 'uploads/25/02/1738837827-35.svg', 'Manager', '2025-02-06 16:22:16', '2025-02-06 16:30:27'),
(2, 'Although this is well intentioned and the goal certainly is to reduce the quantity of these bothersome thoughts, the technique is', 5, 'Savannah Nguyen', 'uploads/25/02/1738837872-159.svg', 'Quick Seba (CEO)', '2025-02-06 16:22:16', '2025-02-06 16:31:12'),
(3, 'Although this is well intentioned and the goal certainly is to reduce the quantity of these bothersome thoughts, the technique is', 5, 'Devon Lane', 'uploads/25/02/1738837919-749.svg', 'Manager', '2025-02-06 16:22:16', '2025-02-06 16:31:59'),
(4, 'Although this is well intentioned and the goal certainly is to reduce the quantity of these bothersome thoughts, the technique is', 5, 'Cody Fisher', 'uploads/25/02/1738838108-917.svg', 'Ceo Google.inc', '2025-02-06 16:22:16', '2025-02-06 16:35:08');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `unitName` varchar(191) NOT NULL,
  `business_id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` bigint(20) UNSIGNED DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `role` varchar(191) NOT NULL DEFAULT 'shop-owner',
  `phone` varchar(191) DEFAULT NULL,
  `image` varchar(191) DEFAULT NULL,
  `lang` varchar(191) DEFAULT NULL,
  `visibility` longtext DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `status` varchar(191) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `business_id`, `email`, `name`, `role`, `phone`, `image`, `lang`, `visibility`, `password`, `status`, `email_verified_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, NULL, 'superadmin@superadmin.com', 'Super Admin', 'superadmin', NULL, 'assets/images/profile/superadmin.svg', NULL, NULL, '$2y$12$o/Cccl3T8Tl39zd.t50xS.4u95/QC28QZkT7rEbCc6HvJvLIsHUWK', NULL, NULL, NULL, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(2, NULL, 'admin@admin.com', 'Admin', 'admin', NULL, 'assets/images/profile/admin.svg', NULL, NULL, '$2y$12$5dmvU7emjLKQt4YmVv2mnO2SWpdQ7lVi6isre1JU/CvwUgfNZ.NRa', NULL, NULL, NULL, '2026-03-15 07:08:21', '2026-03-15 07:08:21'),
(3, NULL, 'manager@manager.com', 'Manager', 'manager', NULL, 'assets/images/profile/manager.svg', NULL, NULL, '$2y$12$eNca30QvVWEyDC9pRMdc1uEh2hE/7EX5.xXpxVfPVjMxWQYtcx67m', NULL, NULL, NULL, '2026-03-15 07:08:21', '2026-03-15 07:08:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_title_unique` (`title`),
  ADD UNIQUE KEY `blogs_slug_unique` (`slug`),
  ADD KEY `blogs_user_id_foreign` (`user_id`);

--
-- Indexes for table `box_sizes`
--
ALTER TABLE `box_sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `box_sizes_business_id_foreign` (`business_id`);

--
-- Indexes for table `businesses`
--
ALTER TABLE `businesses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `businesses_business_category_id_foreign` (`business_category_id`);

--
-- Indexes for table `business_categories`
--
ALTER TABLE `business_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `business_categories_name_unique` (`name`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_business_id_foreign` (`business_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_blog_id_foreign` (`blog_id`),
  ADD KEY `comments_comment_id_foreign` (`comment_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currencies_name_unique` (`name`),
  ADD UNIQUE KEY `currencies_code_unique` (`code`);

--
-- Indexes for table `due_collects`
--
ALTER TABLE `due_collects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `due_collects_business_id_foreign` (`business_id`),
  ADD KEY `due_collects_party_id_foreign` (`party_id`),
  ADD KEY `due_collects_user_id_foreign` (`user_id`),
  ADD KEY `due_collects_sale_id_foreign` (`sale_id`),
  ADD KEY `due_collects_purchase_id_foreign` (`purchase_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_expense_category_id_foreign` (`expense_category_id`),
  ADD KEY `expenses_user_id_foreign` (`user_id`),
  ADD KEY `expenses_business_id_foreign` (`business_id`);

--
-- Indexes for table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_categories_business_id_foreign` (`business_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gateways`
--
ALTER TABLE `gateways`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gateways_currency_id_foreign` (`currency_id`);

--
-- Indexes for table `incomes`
--
ALTER TABLE `incomes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incomes_income_category_id_foreign` (`income_category_id`),
  ADD KEY `incomes_user_id_foreign` (`user_id`),
  ADD KEY `incomes_business_id_foreign` (`business_id`);

--
-- Indexes for table `income_categories`
--
ALTER TABLE `income_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_categories_business_id_foreign` (`business_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `manufacturers_business_id_foreign` (`business_id`);

--
-- Indexes for table `medicine_types`
--
ALTER TABLE `medicine_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicine_types_business_id_foreign` (`business_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parties`
--
ALTER TABLE `parties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `parties_phone_unique` (`phone`),
  ADD KEY `parties_business_id_foreign` (`business_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plan_subscribes`
--
ALTER TABLE `plan_subscribes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_subscribes_plan_id_foreign` (`plan_id`),
  ADD KEY `plan_subscribes_business_id_foreign` (`business_id`),
  ADD KEY `plan_subscribes_gateway_id_foreign` (`gateway_id`);

--
-- Indexes for table `pos_app_interfaces`
--
ALTER TABLE `pos_app_interfaces`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_business_id_foreign` (`business_id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_unit_id_foreign` (`unit_id`),
  ADD KEY `products_type_id_foreign` (`type_id`),
  ADD KEY `products_manufacturer_id_foreign` (`manufacturer_id`),
  ADD KEY `products_box_size_id_foreign` (`box_size_id`),
  ADD KEY `products_tax_id_foreign` (`tax_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_party_id_foreign` (`party_id`),
  ADD KEY `purchases_business_id_foreign` (`business_id`),
  ADD KEY `purchases_user_id_foreign` (`user_id`),
  ADD KEY `purchases_tax_id_foreign` (`tax_id`);

--
-- Indexes for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_details_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_returns_business_id_foreign` (`business_id`),
  ADD KEY `purchase_returns_purchase_id_foreign` (`purchase_id`);

--
-- Indexes for table `purchase_return_details`
--
ALTER TABLE `purchase_return_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_return_details_business_id_foreign` (`business_id`),
  ADD KEY `purchase_return_details_purchase_return_id_foreign` (`purchase_return_id`),
  ADD KEY `purchase_return_details_purchase_detail_id_foreign` (`purchase_detail_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_business_id_foreign` (`business_id`),
  ADD KEY `sales_party_id_foreign` (`party_id`),
  ADD KEY `sales_user_id_foreign` (`user_id`),
  ADD KEY `sales_tax_id_foreign` (`tax_id`);

--
-- Indexes for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_details_sale_id_foreign` (`sale_id`),
  ADD KEY `sale_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_returns_business_id_foreign` (`business_id`),
  ADD KEY `sale_returns_sale_id_foreign` (`sale_id`);

--
-- Indexes for table `sale_return_details`
--
ALTER TABLE `sale_return_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_return_details_business_id_foreign` (`business_id`),
  ADD KEY `sale_return_details_sale_return_id_foreign` (`sale_return_id`),
  ADD KEY `sale_return_details_sale_detail_id_foreign` (`sale_detail_id`);

--
-- Indexes for table `stocks`
--
ALTER TABLE `stocks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stocks_business_id_foreign` (`business_id`),
  ADD KEY `stocks_product_id_foreign` (`product_id`);

--
-- Indexes for table `taxes`
--
ALTER TABLE `taxes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `taxes_business_id_foreign` (`business_id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `units_business_id_foreign` (`business_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_business_id_foreign` (`business_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `box_sizes`
--
ALTER TABLE `box_sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `business_categories`
--
ALTER TABLE `business_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `due_collects`
--
ALTER TABLE `due_collects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_categories`
--
ALTER TABLE `expense_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `gateways`
--
ALTER TABLE `gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `incomes`
--
ALTER TABLE `incomes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `income_categories`
--
ALTER TABLE `income_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `manufacturers`
--
ALTER TABLE `manufacturers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medicine_types`
--
ALTER TABLE `medicine_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `parties`
--
ALTER TABLE `parties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `plan_subscribes`
--
ALTER TABLE `plan_subscribes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pos_app_interfaces`
--
ALTER TABLE `pos_app_interfaces`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_details`
--
ALTER TABLE `purchase_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_return_details`
--
ALTER TABLE `purchase_return_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_details`
--
ALTER TABLE `sale_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_returns`
--
ALTER TABLE `sale_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_return_details`
--
ALTER TABLE `sale_return_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stocks`
--
ALTER TABLE `stocks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `taxes`
--
ALTER TABLE `taxes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `box_sizes`
--
ALTER TABLE `box_sizes`
  ADD CONSTRAINT `box_sizes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `businesses`
--
ALTER TABLE `businesses`
  ADD CONSTRAINT `businesses_business_category_id_foreign` FOREIGN KEY (`business_category_id`) REFERENCES `business_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_comment_id_foreign` FOREIGN KEY (`comment_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `due_collects`
--
ALTER TABLE `due_collects`
  ADD CONSTRAINT `due_collects_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `due_collects_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `due_collects_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `due_collects_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `due_collects_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_expense_category_id_foreign` FOREIGN KEY (`expense_category_id`) REFERENCES `expense_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD CONSTRAINT `expense_categories_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `gateways`
--
ALTER TABLE `gateways`
  ADD CONSTRAINT `gateways_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `incomes`
--
ALTER TABLE `incomes`
  ADD CONSTRAINT `incomes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_income_category_id_foreign` FOREIGN KEY (`income_category_id`) REFERENCES `income_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `incomes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `income_categories`
--
ALTER TABLE `income_categories`
  ADD CONSTRAINT `income_categories_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD CONSTRAINT `manufacturers_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `medicine_types`
--
ALTER TABLE `medicine_types`
  ADD CONSTRAINT `medicine_types_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parties`
--
ALTER TABLE `parties`
  ADD CONSTRAINT `parties_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plan_subscribes`
--
ALTER TABLE `plan_subscribes`
  ADD CONSTRAINT `plan_subscribes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `plan_subscribes_gateway_id_foreign` FOREIGN KEY (`gateway_id`) REFERENCES `gateways` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `plan_subscribes_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_box_size_id_foreign` FOREIGN KEY (`box_size_id`) REFERENCES `box_sizes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_manufacturer_id_foreign` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_type_id_foreign` FOREIGN KEY (`type_id`) REFERENCES `medicine_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD CONSTRAINT `purchase_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_details_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_return_details`
--
ALTER TABLE `purchase_return_details`
  ADD CONSTRAINT `purchase_return_details_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_details_purchase_detail_id_foreign` FOREIGN KEY (`purchase_detail_id`) REFERENCES `purchase_details` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_details_purchase_return_id_foreign` FOREIGN KEY (`purchase_return_id`) REFERENCES `purchase_returns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `taxes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD CONSTRAINT `sale_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_details_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD CONSTRAINT `sale_returns_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_return_details`
--
ALTER TABLE `sale_return_details`
  ADD CONSTRAINT `sale_return_details_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_return_details_sale_detail_id_foreign` FOREIGN KEY (`sale_detail_id`) REFERENCES `sale_details` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_return_details_sale_return_id_foreign` FOREIGN KEY (`sale_return_id`) REFERENCES `sale_returns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stocks`
--
ALTER TABLE `stocks`
  ADD CONSTRAINT `stocks_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stocks_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `taxes`
--
ALTER TABLE `taxes`
  ADD CONSTRAINT `taxes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `units_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `businesses` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
