-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 01, 2025 at 02:52 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `justice`
--

-- --------------------------------------------------------

--
-- Table structure for table `affidavitappointments`
--

DROP TABLE IF EXISTS `affidavitappointments`;
CREATE TABLE IF NOT EXISTS `affidavitappointments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `lawyer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `timing` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `affidavitappointments`
--

INSERT INTO `affidavitappointments` (`id`, `lawyer_id`, `lawyer_name`, `price`, `client_name`, `client_email`, `day`, `date`, `timing`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mir Khalid', 6000.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 06:04:58', '2025-10-01 06:04:58'),
(2, 1, 'Mir Khalid', 6000.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 08:55:45', '2025-10-01 08:55:45');

-- --------------------------------------------------------

--
-- Table structure for table `affidavitlaw`
--

DROP TABLE IF EXISTS `affidavitlaw`;
CREATE TABLE IF NOT EXISTS `affidavitlaw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `place` text,
  `description` text,
  `days` text,
  `timing` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `affidavitlaw`
--

INSERT INTO `affidavitlaw` (`id`, `name`, `image`, `price`, `place`, `description`, `days`, `timing`) VALUES
(1, 'Mir Khalid', 'khalid.png', 6000.00, 'Gulistan-e-Johar, Karachi', 'Provides affidavit drafting, attestation, and verification services.', 'mon-sat', '10:00am-7:00pm'),
(2, 'Erum Fatima', 'fatima.png', 5000.00, 'Bahadurabad, Karachi', 'Provides affidavit preparation, attestation, and legal documentation services.', 'mon-sat', '11:00am-7:00pm'),
(3, 'Hira Shamim', 'shamim.png', 5200.00, 'Clifton Block-2, Karachi', 'Offers affidavit services including drafting, attestation, and notarization.', 'mon-sat', '10:00am-6:00pm'),
(4, 'Sania Zubair', 'zubair.png', 5000.00, 'Gulshan-e-Maymar, Karachi', 'Specializes in affidavit drafting and attestation for court and official requirements.', 'mon-sat', '11:00am-7:00pm'),
(5, 'Muhammad Faisal Javed', 'javed.png', 6000.00, 'Nazimabad, Karachi', 'Provides affidavit drafting and attestation services for personal and business matters.', 'mon-fri', '9:00am-7:00pm'),
(6, 'Iffat Hasan', 'hasan.png', 4800.00, 'Defence Phase 5, Karachi', 'Provide services include affidavit preparation, attestation, and related documentation services.', 'mon-sat', '10:00am-8:00pm'),
(7, 'Fida Hussain Khokhar', 'khokhar.png', 6500.00, 'Clifton Block-5, Karachi', 'Specializes in preparation and attestation of affidavits for legal and official purposes.', 'mon-fri', '9:00am-6:00pm'),
(8, 'Wajid Siddique Mughal', 'mughal.png', 5500.00, 'North Nazimabad, Karachi', 'Offers affidavit services including drafting, notarization, and verification.', 'mon-sat', '10:00am-8:00pm');

-- --------------------------------------------------------

--
-- Table structure for table `affidavituser`
--

DROP TABLE IF EXISTS `affidavituser`;
CREATE TABLE IF NOT EXISTS `affidavituser` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `affidavituser_email_unique` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `affidavituser`
--

INSERT INTO `affidavituser` (`id`, `name`, `email`, `password`, `lawyer_id`, `created_at`, `updated_at`) VALUES
(1, 'sharoon', 'sharoon2409f@aptechgdn.net', '$2y$10$r7/wmFF4dodEZaPnmAigRuWSIzjNXhMtbfgVFzj/6LiXffb/212va', 1, '2025-10-01 08:55:32', '2025-10-01 08:55:32');

-- --------------------------------------------------------

--
-- Table structure for table `civilappointments`
--

DROP TABLE IF EXISTS `civilappointments`;
CREATE TABLE IF NOT EXISTS `civilappointments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `lawyer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `timing` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `civilappointments`
--

INSERT INTO `civilappointments` (`id`, `lawyer_id`, `lawyer_name`, `price`, `client_name`, `client_email`, `day`, `date`, `timing`, `created_at`, `updated_at`) VALUES
(1, 1, 'Syed Haider Imam Rizvi', 5500.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 08:55:08', '2025-10-01 08:55:08');

-- --------------------------------------------------------

--
-- Table structure for table `civillaw`
--

DROP TABLE IF EXISTS `civillaw`;
CREATE TABLE IF NOT EXISTS `civillaw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `place` text,
  `description` text,
  `days` text,
  `timing` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `civillaw`
--

INSERT INTO `civillaw` (`id`, `name`, `image`, `price`, `place`, `description`, `days`, `timing`) VALUES
(1, 'Syed Haider Imam Rizvi', 'haider.png', 5500.00, 'Clifton, Karachi', 'Provides civil case services including property disputes, contracts, and legal documentation.', 'mon-sat', '10:00am-7:00pm'),
(2, 'Jamal Bukhari', 'jamal.png', 5000.00, 'Saddar, Karachi', 'Specializes in handling civil matters such as property division, contracts, and recovery suits.', 'mon-sat', '11:00am-7:00pm'),
(3, 'Syed Ahsan Imam Rizvi', 'ahsan.png', 5300.00, 'Gulshan-e-Iqbal, Karachi', 'Offers professional civil law services including dispute resolution, agreements, and legal notices.', 'mon-fri', '9:00am-6:00pm'),
(4, 'Muhammad Ghazali Sheikh', 'ghazali.png', 5200.00, 'Defence Phase 5, Karachi', 'Provides representation in civil cases involving contracts, recovery matters, and property issues.', 'mon-sat', '10:00am-7:00pm'),
(5, 'Zulfiqar Ali Langah', 'zulfiqar.png', 5400.00, 'PECHS, Karachi', 'Specializes in civil litigation including injunctions, property cases, and contract enforcement.', 'mon-sat', '11:00am-7:00pm'),
(6, 'Sadia Khan', 'sadia.png', 5000.00, 'Bahadurabad, Karachi', 'Handles civil services such as property disputes, contracts, and settlement agreements.', 'mon-sat', '10:00am-6:00pm'),
(7, 'Usman Ahmed', 'usman.png', 5100.00, 'Nazimabad, Karachi', 'Provides civil case services including drafting legal notices, property litigation, and documentation.', 'mon-sat', '10:00am-8:00pm'),
(8, 'Ayesha Jamal', 'ayesha.png', 4800.00, 'Gulshan-e-Maymar, Karachi', 'Provides specializing in civil law matters including contracts, property claims, and injunctions.', 'mon-sat', '11:00am-7:00pm'),
(9, 'Eijaz Ahmed Memon', 'eijaz.png', 5500.00, 'Shahrah-e-Faisal, Karachi', 'Offers civil case representation including agreements, recovery matters, and legal notices.', 'mon-fri', '9:00am-6:00pm');

-- --------------------------------------------------------

--
-- Table structure for table `civiluser`
--

DROP TABLE IF EXISTS `civiluser`;
CREATE TABLE IF NOT EXISTS `civiluser` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `civiluser_email_unique` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `civiluser`
--

INSERT INTO `civiluser` (`id`, `name`, `email`, `password`, `lawyer_id`, `created_at`, `updated_at`) VALUES
(1, 'sharoon', 'sharoon2409f@aptechgdn.net', '$2y$10$i3yRnfBHOylYBcs23THWPeotQllO5VvJLRdjz1LRbKHaokcRqM76.', 1, '2025-10-01 08:54:49', '2025-10-01 08:54:49');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
CREATE TABLE IF NOT EXISTS `contacts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `criminalappointments`
--

DROP TABLE IF EXISTS `criminalappointments`;
CREATE TABLE IF NOT EXISTS `criminalappointments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `lawyer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `timing` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `criminalappointments`
--

INSERT INTO `criminalappointments` (`id`, `lawyer_id`, `lawyer_name`, `price`, `client_name`, `client_email`, `day`, `date`, `timing`, `created_at`, `updated_at`) VALUES
(1, 31, 'Ma Bhatti', 5500.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 06:04:29', '2025-10-01 06:04:29'),
(2, 31, 'Ma Bhatti', 5500.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 08:56:59', '2025-10-01 08:56:59');

-- --------------------------------------------------------

--
-- Table structure for table `criminallaw`
--

DROP TABLE IF EXISTS `criminallaw`;
CREATE TABLE IF NOT EXISTS `criminallaw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `place` text,
  `description` text,
  `days` text,
  `timing` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `criminallaw`
--

INSERT INTO `criminallaw` (`id`, `name`, `image`, `price`, `place`, `description`, `days`, `timing`) VALUES
(31, 'Ma Bhatti', 'm.a bhatti.png', 5500.00, 'PECHS, Karachi', 'Provides criminal defense services including bail, trial litigation, appeals, and advisory for serious criminal charges.', 'mon-sat', '10:00am-8:00pm'),
(25, 'Barrister Iftikhar Ahmed Shah', 'barister.png', 5000.00, 'Defence Phase 2, Karachi', 'Specializes in criminal litigation including murder cases, criminal appeals, and bail applications.', 'mon-sat', '9:00am-7:00pm'),
(26, 'Abdul Karim Khan', 'karim.png', 6000.00, 'Shahrah-e-Faisal, Karachi', 'He provides general criminal litigation including trial defense, appeals, and bail applications.', 'mon-sat', '9:00am-8:00pm'),
(22, 'Inamullah', 'inamullah.png', 6000.00, 'Main Tariq Road, Karachi', 'Criminal defense services including bail (pre-arrest and post-arrest), trials, appeals, and representation in serious charges like murder, assault, kidnapping, and fraud.', 'mon-sat', '9:00am-9:00pm'),
(30, 'Muzzamil Hassan', 'muzamil.png', 5000.00, 'Saddar, Karachi', 'Handles general criminal defense, police/FIR matters, kidnapping, bail petitions, and representation in sessions court trials.', 'mon-sat', '10:00am-7:00pm'),
(29, 'Nehal Hashmi', 'nehal.png', 6000.00, 'Gulshan-e-Iqbal, Karachi', 'Experienced criminal lawyer providing services in trial defense, bail applications, NAB cases, financial crimes, and political criminal litigation.', 'mon-sat', '9:00am-8:00pm'),
(28, 'Salahuddin Ahmed', 'salauddin.png', 8000.00, 'Clifton, Karachi', 'Senior advocate specializing in high-profile criminal litigation, constitutional criminal matters, white-collar crime, bail petitions, and Supreme Court appeals.', 'mon-fri', '10:00am-6:00pm'),
(27, 'Khawaja Shams-ul-Islam', 'khawaja.png', 6000.00, 'Defence Housing Authority (DHA), Karachi', 'Senior advocate specializes in criminal litigation including criminal complains, kidnapping, murder, criminal appeals, and bail applications.', 'mon-sat', '9:00am-7:00pm'),
(23, 'A. Nawaz Osmani', 'a.nawaz.png', 5000.00, 'M.A. Jinnah Road, Karachi', 'Broad criminal litigation services including criminal complaints, kidnapping, domestic violence, financial and banking fraud, and forgery.', 'mon-sat', '9:00am-7:00pm'),
(24, 'Latif Khosa', 'latif.png', 7000.00, 'DHA Phase-2, Karachi', 'Deals with ancillary criminal-case issues such as bail, FIR challenges, ensuring non-arrest orders, removal from exit control list (ECL) when cases are pending, and related litigation.', 'mon-sat', '9:00am-8:00pm');

-- --------------------------------------------------------

--
-- Table structure for table `criminal_user`
--

DROP TABLE IF EXISTS `criminal_user`;
CREATE TABLE IF NOT EXISTS `criminal_user` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `criminal_user_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `divorceappointments`
--

DROP TABLE IF EXISTS `divorceappointments`;
CREATE TABLE IF NOT EXISTS `divorceappointments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `lawyer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `timing` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `divorceappointments`
--

INSERT INTO `divorceappointments` (`id`, `lawyer_id`, `lawyer_name`, `price`, `client_name`, `client_email`, `day`, `date`, `timing`, `created_at`, `updated_at`) VALUES
(1, 1, 'Zahid Akhtar', 5000.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 06:05:23', '2025-10-01 06:05:23'),
(2, 1, 'Zahid Akhtar', 5000.00, 'sharoon', 'sharoon2409f@aptechgdn.net', 'monday', '2025-09-24', '5:00', '2025-10-01 08:56:13', '2025-10-01 08:56:13');

-- --------------------------------------------------------

--
-- Table structure for table `divorcelaw`
--

DROP TABLE IF EXISTS `divorcelaw`;
CREATE TABLE IF NOT EXISTS `divorcelaw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `place` text,
  `description` text,
  `days` text,
  `timing` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `divorcelaw`
--

INSERT INTO `divorcelaw` (`id`, `name`, `image`, `price`, `place`, `description`, `days`, `timing`) VALUES
(1, 'Zahid Akhtar', 'zahid.png', 5000.00, 'Saddar, Karachi', 'Provides legal services for divorce cases including filing, documentation, and court representation.', 'mon-sat', '10:00am-7:00pm'),
(2, 'Sobia Mohsin Shah', 'sobia.png', 4800.00, 'Gulshan-e-Iqbal, Karachi', 'Specializes in handling divorce matters, legal separation, and related documentation.', 'mon-sat', '11:00am-7:00pm'),
(3, 'Muzamil Hasan', 'muzamil.png', 5200.00, 'Clifton, Karachi', 'Offers professional divorce case services including petition drafting, mediation, and court proceedings.', 'mon-fri', '9:00am-6:00pm'),
(4, 'Arslan Abid Naich', 'arslan.png', 5000.00, 'Defence Phase 4, Karachi', 'Provides consultation and representation for divorce cases, settlements, and related legal issues.', 'mon-sat', '10:00am-7:00pm'),
(5, 'Ahsan Abid Naich', 'ahsan.png', 4800.00, 'Clifton Block-6, Karachi', 'Specializes in divorce proceedings including mutual separation, documentation, and legal support.', 'mon-sat', '11:00am-7:00pm'),
(6, 'Mahboob Rizvi', 'mahboob.png', 5200.00, 'Shahrah-e-Faisal, Karachi', 'Handles divorce petitions, settlement agreements, and provides representation in family courts.', 'mon-fri', '9:00am-6:00pm'),
(7, 'Muhammad Nawaz Chandio', 'nawaz.png', 5000.00, 'Gulshan-e-Iqbal, Karachi', 'Provides services for divorce cases, custody arrangements, and related family law matters.', 'mon-sat', '10:00am-7:00pm'),
(8, 'Muhammad Arshad Shar', 'arshad.png', 4900.00, 'Saddar, Karachi', 'Specializes in divorce litigation, settlement negotiations, and family court representation.', 'mon-sat', '11:00am-7:00pm'),
(9, 'Nusrat Irfan', 'nusrat.png', 4700.00, 'Bahadurabad, Karachi', 'Offers divorce case services including legal advice, petition drafting, and court appearances.', 'mon-sat', '10:00am-6:00pm'),
(10, 'Syed Mohsin Ali Shah', 'mohsin.png', 5300.00, 'PECHS, Karachi', 'Provides legal services for divorce, separation, and related family disputes.', 'mon-sat', '10:00am-8:00pm');

-- --------------------------------------------------------

--
-- Table structure for table `divorceuser`
--

DROP TABLE IF EXISTS `divorceuser`;
CREATE TABLE IF NOT EXISTS `divorceuser` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lawyer_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `divorceuser_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

DROP TABLE IF EXISTS `feedbacks`;
CREATE TABLE IF NOT EXISTS `feedbacks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `feedback` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_200000_add_two_factor_columns_to_users_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2025_09_23_082338_create_sessions_table', 1),
(7, '2025_09_29_110241_create_criminaluser_table', 1),
(8, '2025_09_29_152502_create_affidavitusers_table', 1),
(9, '2025_09_29_152511_create_civilusers_table', 1),
(10, '2025_09_29_152524_create_divorceusers_table', 1),
(11, '2025_09_29_192156_create_criminalappointments_table', 1),
(12, '2025_09_30_065420_create_contacts_table', 1),
(13, '2025_09_30_071246_create_feedbacks_table', 1),
(14, '2025_09_30_170847_create_criminalappointments_table', 2),
(15, '2025_09_30_212214_create_affidavitappointments_table', 3),
(16, '2025_09_30_212241_create_divorceappointments_table', 3),
(17, '2025_09_30_223424_create_civilappointments_table', 3),
(18, '2025_10_01_014902_create_civilappointments_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('yEwyxEhxkMW9cZXXfXF25sR9xnouuSqZzT6y2Z5x', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieXRFWFdsNWdBVWwxUmVDS09OenZPc2YxWThlaVF0NTdvdjN6clhvNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759284643);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_role` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_team_id` bigint UNSIGNED DEFAULT NULL,
  `profile_photo_path` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
