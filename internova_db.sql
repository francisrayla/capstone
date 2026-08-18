-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 18, 2026 at 08:32 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `internova_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `school_id`, `user_id`, `action`, `module`, `description`, `ip_address`, `created_at`, `updated_at`) VALUES
(4, 20, 21, 'Paid via maya', 'Payment', 'Sti\'s subscription is now active.', '127.0.0.1', '2026-08-13 02:46:35', '2026-08-13 02:46:35'),
(7, NULL, 25, 'Updated Maintenance Mode', 'Settings', 'Maintenance Mode turned on.', '127.0.0.1', '2026-08-13 02:57:56', '2026-08-13 02:57:56'),
(8, NULL, 25, 'Updated Maintenance Mode', 'Settings', 'Maintenance Mode turned off.', '127.0.0.1', '2026-08-13 02:58:00', '2026-08-13 02:58:00'),
(9, NULL, 25, 'Updated System Name', 'Settings', 'System Name set to \"Internova\".', '127.0.0.1', '2026-08-13 02:58:05', '2026-08-13 02:58:05'),
(10, NULL, 25, 'Updated Support Email', 'Settings', 'Support Email set to \"francisrayla12345@gmail.com\".', '127.0.0.1', '2026-08-13 02:58:12', '2026-08-13 02:58:12'),
(21, 20, 21, 'Added partner company', 'Companies', 'ABSCBN added as a partner company.', '127.0.0.1', '2026-08-13 05:03:11', '2026-08-13 05:03:11'),
(22, 20, 21, 'Added intern', 'Interns', 'FRANCIS SORIANO RAYLA added and deployed to ABSCBN.', '127.0.0.1', '2026-08-13 05:25:09', '2026-08-13 05:25:09'),
(24, 20, 21, 'Added supervisor', 'Companies', 'jane pia added as a supervisor at ABSCBN.', '127.0.0.1', '2026-08-13 06:08:28', '2026-08-13 06:08:28'),
(39, 1, 2, 'Added supervisor', 'Companies', 'Test Supervisor added as a supervisor at ABC Technologies.', '127.0.0.1', '2026-08-13 07:44:09', '2026-08-13 07:44:09'),
(44, 1, 2, 'Requested plan change', 'Subscription', 'ABC Technical College requested Premium (yearly) at a custom rate.', '127.0.0.1', '2026-08-13 18:56:04', '2026-08-13 18:56:04'),
(45, 1, 3, 'Assigned task', 'Tasks', '\"Test individual task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 01:45:11', '2026-08-14 01:45:11'),
(46, 1, 3, 'Assigned task', 'Tasks', '\"Group onboarding task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 01:51:48', '2026-08-14 01:51:48'),
(47, 1, 3, 'Assigned task', 'Tasks', '\"Far off task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 02:43:33', '2026-08-14 02:43:33'),
(48, 1, 3, 'Assigned task', 'Tasks', '\"Getting close task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 02:43:34', '2026-08-14 02:43:34'),
(49, 1, 3, 'Assigned task', 'Tasks', '\"Overdue task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 02:43:34', '2026-08-14 02:43:34'),
(50, 1, 3, 'Submitted evaluation', 'Evaluations', 'Midterm evaluation for Rina Santos — score 93.', '127.0.0.1', '2026-08-14 04:12:37', '2026-08-14 04:12:37'),
(51, 1, 3, 'Submitted evaluation', 'Evaluations', 'Midterm evaluation for Rina Santos — score 80.', '127.0.0.1', '2026-08-14 04:22:55', '2026-08-14 04:22:55'),
(52, 1, 3, 'Assigned task', 'Tasks', '\"Rating test task\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 04:31:23', '2026-08-14 04:31:23'),
(53, 1, 3, 'Assigned task', 'Tasks', '\"system design\" assigned to 1 intern.', '127.0.0.1', '2026-08-14 05:28:38', '2026-08-14 05:28:38'),
(54, 1, 3, 'Assigned task', 'Tasks', '\"[E2E] Group task with leader\" assigned to 2 interns.', '127.0.0.1', '2026-08-14 05:42:51', '2026-08-14 05:42:51'),
(55, 1, 3, 'Assigned task', 'Tasks', '\"[E2E] Group task with leader\" assigned to 2 interns.', '127.0.0.1', '2026-08-14 05:44:18', '2026-08-14 05:44:18'),
(56, 1, 3, 'Assigned task', 'Tasks', '\"[E2E] Group task with leader\" assigned to 2 interns.', '127.0.0.1', '2026-08-14 05:44:55', '2026-08-14 05:44:55'),
(57, 1, 3, 'Assigned task', 'Tasks', '\"webapp ecomerce\" assigned to 6 interns.', '127.0.0.1', '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(58, 1, 3, 'Assigned task', 'Tasks', '\"kyo\" assigned to 4 interns.', '127.0.0.1', '2026-08-14 19:55:40', '2026-08-14 19:55:40'),
(59, 1, 3, 'Approved attendance', 'Attendance', 'Attendance #4 on Aug 15, 2026.', '127.0.0.1', '2026-08-15 07:16:11', '2026-08-15 07:16:11'),
(60, 1, 3, 'Approved activity entry', 'Activities', '\"[E2E] Realtime activity entry\" for Rina Santos.', '127.0.0.1', '2026-08-15 07:16:18', '2026-08-15 07:16:18'),
(61, 1, 2, 'Uploaded document', 'Documents', 'Endorsement Letter uploaded for Rina Santos.', '127.0.0.1', '2026-08-15 07:18:14', '2026-08-15 07:18:14'),
(62, 1, 2, 'Uploaded document', 'Documents', 'Endorsement Letter uploaded for Rina Santos.', '127.0.0.1', '2026-08-15 07:18:44', '2026-08-15 07:18:44'),
(63, 1, 2, 'Approved document', 'Documents', 'Endorsement Letter for Rina Santos.', '127.0.0.1', '2026-08-15 07:18:47', '2026-08-15 07:18:47'),
(64, 1, 4, 'Clocked in', 'Attendance', 'Rina Santos clocked in on Aug 17, 2026.', '127.0.0.1', '2026-08-17 02:56:24', '2026-08-17 02:56:24'),
(65, 1, 4, 'Clocked out', 'Attendance', 'Rina Santos clocked out on Aug 17, 2026.', '127.0.0.1', '2026-08-17 02:56:27', '2026-08-17 02:56:27'),
(66, 1, 3, 'Approved attendance', 'Attendance', 'Attendance #5 on Aug 17, 2026.', '127.0.0.1', '2026-08-17 02:56:29', '2026-08-17 02:56:29'),
(67, 1, 4, 'Clocked in', 'Attendance', 'Rina Santos clocked in on Aug 17, 2026.', '127.0.0.1', '2026-08-17 03:44:07', '2026-08-17 03:44:07'),
(68, 1, 4, 'Clocked out', 'Attendance', 'Rina Santos clocked out on Aug 17, 2026.', '127.0.0.1', '2026-08-17 03:44:08', '2026-08-17 03:44:08'),
(69, 1, 4, 'Clocked in', 'Attendance', 'Rina Santos clocked in on Aug 17, 2026.', '127.0.0.1', '2026-08-17 03:45:41', '2026-08-17 03:45:41'),
(70, 1, 4, 'Clocked out', 'Attendance', 'Rina Santos clocked out on Aug 17, 2026.', '127.0.0.1', '2026-08-17 04:05:04', '2026-08-17 04:05:04'),
(71, 1, 4, 'Clocked in', 'Attendance', 'Rina Santos clocked in on Aug 18, 2026.', '127.0.0.1', '2026-08-17 20:14:03', '2026-08-17 20:14:03'),
(72, 1, 3, 'Approved attendance', 'Attendance', 'Attendance #8 on Aug 18, 2026.', '127.0.0.1', '2026-08-17 20:14:30', '2026-08-17 20:14:30'),
(73, 1, 3, 'Approved attendance', 'Attendance', 'Attendance #7 on Aug 17, 2026.', '127.0.0.1', '2026-08-17 20:14:32', '2026-08-17 20:14:32'),
(74, 1, 4, 'Clocked out', 'Attendance', 'Rina Santos clocked out on Aug 18, 2026.', '127.0.0.1', '2026-08-17 22:02:05', '2026-08-17 22:02:05');

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deployment_id` bigint(20) UNSIGNED NOT NULL,
  `attendance_date` date NOT NULL,
  `clock_in` datetime DEFAULT NULL,
  `clock_in_selfie_path` varchar(255) DEFAULT NULL,
  `clock_in_latitude` decimal(10,7) DEFAULT NULL,
  `clock_in_longitude` decimal(10,7) DEFAULT NULL,
  `clock_out` datetime DEFAULT NULL,
  `clock_out_selfie_path` varchar(255) DEFAULT NULL,
  `clock_out_latitude` decimal(10,7) DEFAULT NULL,
  `clock_out_longitude` decimal(10,7) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `deployment_id`, `attendance_date`, `clock_in`, `clock_in_selfie_path`, `clock_in_latitude`, `clock_in_longitude`, `clock_out`, `clock_out_selfie_path`, `clock_out_latitude`, `clock_out_longitude`, `status`, `created_at`, `updated_at`) VALUES
(7, 1, '2026-08-17', '2026-08-17 11:45:41', 'attendance-selfies/deployment-1/sJYomDozlS2fMmK5BnsIqVeZFnmYmaIc70apc6bu.jpg', 13.1145770, 121.4256321, '2026-08-17 12:05:04', 'attendance-selfies/deployment-1/WI6TDOOiKpmaXDRTq5ivrxp0tscWCI3SPEQLCRjO.jpg', 13.1145770, 121.4256321, 'approved', '2026-08-17 03:45:41', '2026-08-17 20:14:31'),
(8, 1, '2026-08-18', '2026-08-18 04:13:59', 'attendance-selfies/deployment-1/rgx71u9D2rPObS9Lp6SLXPaq8fnB9MnW3RwpNKSv.jpg', 14.1000000, 120.9200000, '2026-08-18 06:02:05', 'attendance-selfies/deployment-1/18eXhr9g0dlFguQCBp7w3VhrFphoVMmoWVpVEHEB.jpg', 13.4100000, 121.1400000, 'pending', '2026-08-17 20:13:59', '2026-08-17 22:02:05');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_captures`
--

CREATE TABLE `attendance_captures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `capture_type` varchar(255) NOT NULL,
  `selfie_path` varchar(255) DEFAULT NULL,
  `proof_image_path` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `gps_accuracy` decimal(8,2) DEFAULT NULL,
  `location_address` text DEFAULT NULL,
  `distance_from_company` decimal(10,2) DEFAULT NULL,
  `within_allowed_area` tinyint(1) NOT NULL DEFAULT 0,
  `verified` tinyint(1) NOT NULL DEFAULT 0,
  `verification_note` text DEFAULT NULL,
  `captured_at` datetime NOT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `company_code` varchar(255) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_number` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `allowed_radius_meters` int(11) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `school_id`, `company_code`, `company_name`, `address`, `contact_email`, `contact_number`, `latitude`, `longitude`, `allowed_radius_meters`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'CMP-1001', 'ABC Technologies', 'Makati City', 'hr@abctechnologies.com', '09170000002', 14.5547000, 121.0244000, 200, 'active', '2026-08-11 03:44:42', '2026-08-13 06:16:36'),
(3, 20, 'CMP-SXA4FU', 'ABSCBN', 'rambnutanan', 'jiyo@gmail.com', '09560048277', NULL, NULL, NULL, 'active', '2026-08-13 05:03:11', '2026-08-13 06:22:22');

-- --------------------------------------------------------

--
-- Table structure for table `coordinator_profiles`
--

CREATE TABLE `coordinator_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `position` varchar(255) DEFAULT NULL,
  `is_primary_coordinator` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coordinator_profiles`
--

INSERT INTO `coordinator_profiles` (`id`, `user_id`, `school_id`, `position`, `is_primary_coordinator`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'Program Coordinator', 1, '2026-08-11 03:44:42', '2026-08-12 18:52:45'),
(8, 11, 9, NULL, 0, '2026-08-11 05:16:42', '2026-08-11 05:16:42'),
(9, 14, 13, 'Primary Coordinator', 1, '2026-08-12 04:08:22', '2026-08-12 04:08:22'),
(12, 21, 20, 'Coordiantor', 1, '2026-08-12 05:42:02', '2026-08-12 05:42:02');

-- --------------------------------------------------------

--
-- Table structure for table `daily_activities`
--

CREATE TABLE `daily_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deployment_id` bigint(20) UNSIGNED NOT NULL,
  `activity_date` date NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `hours_rendered` decimal(5,2) NOT NULL DEFAULT 0.00,
  `photo_path` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `review_remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deployment_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `document_type` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `evaluations`
--

CREATE TABLE `evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deployment_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` bigint(20) UNSIGNED NOT NULL,
  `evaluation_type` varchar(255) NOT NULL,
  `evaluation_date` date NOT NULL,
  `overall_score` decimal(5,2) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `category_comments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`category_comments`)),
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `evaluation_criteria`
--

CREATE TABLE `evaluation_criteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `max_score` decimal(5,2) NOT NULL DEFAULT 5.00,
  `weight` decimal(5,2) NOT NULL DEFAULT 1.00,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `evaluation_criteria`
--

INSERT INTO `evaluation_criteria` (`id`, `school_id`, `category`, `name`, `description`, `max_score`, `weight`, `status`, `created_at`, `updated_at`) VALUES
(2, 20, NULL, 'rr', NULL, 100.00, 1.00, 'active', '2026-08-13 05:04:19', '2026-08-13 05:04:19'),
(3, 1, 'A. Technical Ability', 'Skills Possessed/Operations Performed', NULL, 15.00, 15.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:37:02'),
(4, 1, 'A. Technical Ability', 'Quality of Work', 'Thoroughness, accuracy, neatness and effectiveness', 15.00, 15.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(5, 1, 'A. Technical Ability', 'Quantity of Work', 'Ability to complete work on allotted time', 15.00, 15.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(6, 1, 'B. Interpersonal Skills', 'Dependability, Reliability, Resourcefulness', 'Ability to work with minimum supervision', 10.00, 10.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(7, 1, 'B. Interpersonal Skills', 'Cooperation', 'Works well with everyone, good team worker', 10.00, 10.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(8, 1, 'B. Interpersonal Skills', 'Judgment', 'Initiative, sound decisions, ability to identify factors/problems and act accordingly', 10.00, 10.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(9, 1, 'B. Interpersonal Skills', 'Attitude', 'The mental position taken about the job the individual is undertaking', 5.00, 5.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(10, 1, 'C. Time Management', 'Attendance', 'The individual is faithful in coming to work daily and adhering to work hours', 5.00, 5.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(11, 1, 'C. Time Management', 'Punctuality', 'The individual often reports to work on time', 5.00, 5.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(12, 1, 'C. Time Management', 'Proper Observance/Use of Break Time Periods', NULL, 5.00, 5.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05'),
(13, 1, 'D. Decorum and Personality', 'Decorum and Personality', 'Personal Grooming & Sound Disposition', 5.00, 5.00, 'active', '2026-08-14 04:09:05', '2026-08-14 04:09:05');

-- --------------------------------------------------------

--
-- Table structure for table `evaluation_scores`
--

CREATE TABLE `evaluation_scores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `evaluation_id` bigint(20) UNSIGNED NOT NULL,
  `criteria_id` bigint(20) UNSIGNED NOT NULL,
  `score` decimal(5,2) NOT NULL DEFAULT 0.00,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_conversations`
--

CREATE TABLE `group_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_conversations`
--

INSERT INTO `group_conversations` (`id`, `name`, `created_by`, `school_id`, `created_at`, `updated_at`) VALUES
(2, 'ANOUNCMENT!!!', 3, 1, '2026-08-15 04:42:14', '2026-08-15 05:10:33');

-- --------------------------------------------------------

--
-- Table structure for table `group_conversation_members`
--

CREATE TABLE `group_conversation_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_conversation_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `last_read_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_conversation_members`
--

INSERT INTO `group_conversation_members` (`id`, `group_conversation_id`, `user_id`, `last_read_at`, `created_at`, `updated_at`) VALUES
(4, 2, 48, NULL, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(5, 2, 49, NULL, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(6, 2, 2, '2026-08-15 13:10:51', '2026-08-15 04:42:14', '2026-08-15 05:10:51'),
(7, 2, 47, NULL, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(8, 2, 50, NULL, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(9, 2, 4, '2026-08-18 04:17:03', '2026-08-15 04:42:14', '2026-08-17 20:17:03'),
(10, 2, 51, NULL, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(11, 2, 3, '2026-08-18 06:02:26', '2026-08-15 04:42:14', '2026-08-17 22:02:26');

-- --------------------------------------------------------

--
-- Table structure for table `group_messages`
--

CREATE TABLE `group_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_conversation_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_messages`
--

INSERT INTO `group_messages` (`id`, `group_conversation_id`, `sender_id`, `message`, `is_system`, `created_at`, `updated_at`) VALUES
(4, 2, 3, 'Jose Dela Cruz created the group.', 1, '2026-08-15 04:42:14', '2026-08-15 04:42:14'),
(5, 2, 3, 'hahaha', 0, '2026-08-15 04:42:27', '2026-08-15 04:42:27'),
(6, 2, 3, 'cheee', 0, '2026-08-15 05:10:33', '2026-08-15 05:10:33');

-- --------------------------------------------------------

--
-- Table structure for table `internship_deployments`
--

CREATE TABLE `internship_deployments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `intern_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `supervisor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `coordinator_id` bigint(20) UNSIGNED DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `required_hours` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `internship_deployments`
--

INSERT INTO `internship_deployments` (`id`, `school_id`, `intern_id`, `company_id`, `supervisor_id`, `coordinator_id`, `start_date`, `end_date`, `required_hours`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 1, 3, 2, '2026-07-11', '2026-10-11', 480, 'active', '2026-08-11 03:44:42', '2026-08-13 07:44:35'),
(4, 20, 35, 3, NULL, 21, '2026-08-13', NULL, 500, 'active', '2026-08-13 05:25:09', '2026-08-13 05:25:09'),
(10, 1, 47, 1, 3, 2, '2026-07-31', '2026-11-14', 500, 'active', '2026-08-14 05:51:06', '2026-08-14 05:51:06'),
(11, 1, 48, 1, 3, 2, '2026-07-31', '2026-11-14', 250, 'active', '2026-08-14 05:51:06', '2026-08-14 05:51:06'),
(12, 1, 49, 1, 3, 2, '2026-07-31', '2026-11-14', 500, 'active', '2026-08-14 05:51:07', '2026-08-14 05:51:07'),
(13, 1, 50, 1, 3, 2, '2026-07-31', '2026-11-14', 500, 'active', '2026-08-14 05:51:08', '2026-08-14 05:51:08'),
(14, 1, 51, 1, 3, 2, '2026-07-31', '2026-11-14', 500, 'active', '2026-08-14 05:51:08', '2026-08-14 05:51:08');

-- --------------------------------------------------------

--
-- Table structure for table `intern_profiles`
--

CREATE TABLE `intern_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `student_number` varchar(255) DEFAULT NULL,
  `course` varchar(255) DEFAULT NULL,
  `year_level` varchar(255) DEFAULT NULL,
  `required_hours` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `intern_profiles`
--

INSERT INTO `intern_profiles` (`id`, `user_id`, `school_id`, `student_number`, `course`, `year_level`, `required_hours`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '20240001', 'BS Information Technology', '4th Year', 480, '2026-08-11 03:44:42', '2026-08-11 03:44:42'),
(4, 35, 20, '001', 'BSIT', '4th Year', 500, '2026-08-13 05:25:09', '2026-08-13 05:25:09'),
(9, 47, 1, '20240010', 'BSIT', '4th Year', 500, '2026-08-14 05:51:06', '2026-08-14 05:51:06'),
(10, 48, 1, '20240011', 'BSCRIM', '4th Year', 250, '2026-08-14 05:51:06', '2026-08-14 05:51:06'),
(11, 49, 1, '20240012', 'BSTM', '3rd Year', 500, '2026-08-14 05:51:07', '2026-08-14 05:51:07'),
(12, 50, 1, '20240013', 'BSBA', '3rd Year', 500, '2026-08-14 05:51:08', '2026-08-14 05:51:08'),
(13, 51, 1, '20240014', 'BSIT', '4th Year', 500, '2026-08-14 05:51:08', '2026-08-14 05:51:08');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `receiver_id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `message` text NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `school_id`, `message`, `read_at`, `created_at`, `updated_at`) VALUES
(7, 2, 50, 1, 'adada', NULL, '2026-08-14 22:44:41', '2026-08-14 22:44:41'),
(9, 4, 3, 1, 'sjkjakbja', '2026-08-17 10:44:22', '2026-08-15 05:41:10', '2026-08-17 02:44:22'),
(10, 4, 3, 1, 'ada;dm;', '2026-08-17 10:44:22', '2026-08-15 05:41:17', '2026-08-17 02:44:22');

-- --------------------------------------------------------

--
-- Table structure for table `message_thread_settings`
--

CREATE TABLE `message_thread_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `peer_type` enum('dm','group') NOT NULL,
  `peer_id` bigint(20) UNSIGNED NOT NULL,
  `muted` tinyint(1) NOT NULL DEFAULT 0,
  `color` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `message_thread_settings`
--

INSERT INTO `message_thread_settings` (`id`, `user_id`, `peer_type`, `peer_id`, `muted`, `color`, `created_at`, `updated_at`) VALUES
(6, 4, 'dm', 3, 0, '#db2777', '2026-08-15 06:41:02', '2026-08-15 06:41:02'),
(7, 4, 'dm', 2, 0, '#9333ea', '2026-08-15 06:41:28', '2026-08-15 06:41:28');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_10_000001_add_superadmin_fields_to_users_table', 1),
(5, '2026_08_11_000001_create_internova_schema', 1),
(6, '2026_08_11_000002_create_plan_inquiries_table', 1),
(7, '2026_08_11_122951_add_onboarding_fields_for_school_invitations', 2),
(8, '2026_08_11_130223_add_payment_fields_to_school_subscriptions', 3),
(9, '2026_08_11_133056_add_user_id_to_plan_inquiries', 4),
(10, '2026_08_11_135747_add_discount_fields_to_school_subscriptions', 5),
(11, '2026_08_11_141012_add_offer_and_payment_fields_to_school_subscriptions', 6),
(12, '2026_08_12_112953_add_offer_expiry_to_school_subscriptions', 7),
(13, '2026_08_12_120000_merge_school_admin_into_coordinator', 8),
(14, '2026_08_12_143829_create_plan_change_requests_table', 9),
(15, '2026_08_13_063408_create_payment_transactions_table', 10),
(16, '2026_08_13_072549_add_is_suspended_to_schools_table', 11),
(17, '2026_08_13_073813_create_notifications_table', 12),
(18, '2026_08_13_082328_add_pricing_and_features_to_subscription_plans_table', 13),
(19, '2026_08_13_083534_add_important_to_notifications_table', 14),
(20, '2026_08_13_094850_create_personal_access_tokens_table', 15),
(21, '2026_08_13_105128_create_settings_table', 16),
(22, '2026_08_13_160508_drop_legacy_role_column_from_users_table', 17),
(23, '2026_08_14_015403_drop_legacy_team_column_from_users_table', 18),
(24, '2026_08_14_032115_add_subtask_id_to_task_comments_table', 19),
(25, '2026_08_14_093928_create_task_assignees_table', 20),
(26, '2026_08_14_093929_restructure_tasks_for_group_assignment', 20),
(27, '2026_08_14_120710_add_category_to_evaluation_criteria_table', 21),
(28, '2026_08_14_120711_add_category_comments_to_evaluations_table', 21),
(29, '2026_08_14_122848_add_derived_from_task_ratings_to_evaluation_criteria_table', 22),
(30, '2026_08_14_124654_drop_derived_from_task_ratings_from_evaluation_criteria_table', 23),
(31, '2026_08_14_140000_create_task_proofs_table', 24),
(32, '2026_08_14_150000_add_leader_id_to_tasks_table', 25),
(33, '2026_08_14_160000_add_multi_assignee_support_to_subtasks_table', 26),
(34, '2026_08_15_000000_widen_task_evaluations_rating_column', 27),
(35, '2026_08_15_010000_create_support_tickets_table', 28),
(36, '2026_08_15_020000_create_group_conversations_table', 29),
(37, '2026_08_15_020100_add_is_system_to_group_messages_table', 30),
(38, '2026_08_15_030000_create_message_thread_settings_table', 31),
(39, '2026_08_17_000000_add_photo_to_daily_activities_table', 32),
(40, '2026_08_17_010000_add_selfie_gps_to_attendances_table', 33);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `audience_role` varchar(255) NOT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `important` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `audience_role`, `school_id`, `user_id`, `type`, `title`, `body`, `link`, `read_at`, `important`, `created_at`, `updated_at`) VALUES
(9, 'superadmin', NULL, NULL, 'plan_updated', 'Basic plan updated', 'Pricing or features for the Basic plan were changed.', '/superadmin/plans', '2026-08-13 08:31:57', 1, '2026-08-13 00:31:24', '2026-08-13 00:31:57'),
(22, 'superadmin', NULL, NULL, 'payment_confirmed', 'Payment confirmed', 'Sti paid via maya and is now active.', '/superadmin/schools?highlight=20', '2026-08-13 10:46:59', 1, '2026-08-13 02:46:35', '2026-08-13 02:46:59'),
(23, 'superadmin', NULL, NULL, 'plan_change_request', 'Plan change requested', 'ABC Technical College wants to switch to Premium (monthly) at a custom rate.', '/superadmin/billing', '2026-08-14 02:40:01', 1, '2026-08-13 18:37:27', '2026-08-13 18:40:01'),
(24, 'superadmin', NULL, NULL, 'plan_change_request', 'Plan change requested', 'ABC Technical College wants to switch to Premium (monthly) at a custom rate.', '/superadmin/billing', '2026-08-14 02:39:44', 1, '2026-08-13 18:37:44', '2026-08-13 18:39:44'),
(25, 'coordinator', 1, NULL, 'plan_change_approved', 'Plan change approved', 'You\'re now on Premium (monthly).', '/coordinator/subscription', '2026-08-14 02:39:20', 1, '2026-08-13 18:38:27', '2026-08-13 18:39:20'),
(26, 'coordinator', 1, NULL, 'plan_change_rejected', 'Plan change declined', 'Your request to switch to Premium was declined. Contact the Super Admin for details.', '/coordinator/subscription', '2026-08-14 03:00:04', 1, '2026-08-13 18:41:49', '2026-08-13 19:00:04'),
(27, 'superadmin', NULL, NULL, 'plan_change_request', 'Plan change requested', 'ABC Technical College wants to switch to Premium (yearly) at a custom rate.', '/superadmin/billing', '2026-08-14 03:11:27', 1, '2026-08-13 18:49:51', '2026-08-13 19:11:27'),
(28, 'superadmin', NULL, NULL, 'plan_change_request', 'Plan change requested', 'ABC Technical College wants to switch to Premium (yearly) at a custom rate.', '/superadmin/billing', '2026-08-14 03:10:50', 1, '2026-08-13 18:55:57', '2026-08-13 19:10:50'),
(31, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"Prepare onboarding checklist\" is done. Rate it to close it out.', '/supervisor/tasks/1', '2026-08-14 11:13:37', 1, '2026-08-14 03:12:55', '2026-08-14 03:13:37'),
(32, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"Rating test task\" is done. Rate it to close it out.', '/supervisor/tasks/10', '2026-08-14 12:52:57', 1, '2026-08-14 04:31:25', '2026-08-14 04:52:57'),
(36, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"webapp ecomerce\" is done. Rate it to close it out.', '/supervisor/tasks/19', '2026-08-15 02:51:14', 1, '2026-08-14 18:36:15', '2026-08-14 18:51:14'),
(38, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"kyo\" is done. Rate it to close it out.', '/supervisor/tasks/27', '2026-08-15 05:57:31', 1, '2026-08-14 20:01:38', '2026-08-14 21:57:31'),
(39, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"[E2E-DIAG] parent complete UI test\" is done. Rate it to close it out.', '/supervisor/tasks/28', '2026-08-15 04:09:08', 1, '2026-08-14 20:02:43', '2026-08-14 20:09:08'),
(40, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"kyo\" is done. Rate it to close it out.', '/supervisor/tasks/27', '2026-08-15 04:08:49', 1, '2026-08-14 20:08:31', '2026-08-14 20:08:49'),
(41, 'supervisor', 1, 3, 'task_completed', 'Task completed — ready to rate', '\"system design\" is done. Rate it to close it out.', '/supervisor/tasks/15', '2026-08-15 05:59:09', 1, '2026-08-14 21:58:48', '2026-08-14 21:59:09'),
(55, 'supervisor', 1, 3, 'attendance_logged', 'New attendance to review', 'Rina Santos clocked in for Aug 17, 2026.', '/supervisor/attendance', '2026-08-18 04:14:51', 1, '2026-08-17 03:45:41', '2026-08-17 20:14:51'),
(56, 'supervisor', 1, 3, 'attendance_logged', 'Attendance ready for review', 'Rina Santos clocked out for Aug 17, 2026.', '/supervisor/attendance', '2026-08-18 04:14:51', 1, '2026-08-17 04:05:04', '2026-08-17 20:14:51'),
(57, 'supervisor', 1, 3, 'attendance_logged', 'New attendance to review', 'Rina Santos clocked in for Aug 18, 2026.', '/supervisor/attendance', '2026-08-18 04:14:47', 1, '2026-08-17 20:13:59', '2026-08-17 20:14:47'),
(58, 'intern', 1, 4, 'attendance_reviewed', 'Attendance approved', 'Aug 18, 2026 attendance was approved.', '/intern/attendance', '2026-08-18 04:16:56', 1, '2026-08-17 20:14:30', '2026-08-17 20:16:56'),
(59, 'intern', 1, 4, 'attendance_reviewed', 'Attendance approved', 'Aug 17, 2026 attendance was approved.', '/intern/attendance', '2026-08-18 04:16:56', 1, '2026-08-17 20:14:31', '2026-08-17 20:16:56'),
(60, 'supervisor', 1, 3, 'attendance_logged', 'Attendance ready for review', 'Rina Santos clocked out for Aug 18, 2026.', '/supervisor/attendance', '2026-08-18 06:02:46', 1, '2026-08-17 22:02:05', '2026-08-17 22:02:46');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `subscription_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_type` varchar(255) NOT NULL,
  `previous_plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `new_plan_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `gateway_reference` varchar(255) DEFAULT NULL,
  `proof_path` varchar(255) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_transactions`
--

INSERT INTO `payment_transactions` (`id`, `school_id`, `subscription_id`, `payment_type`, `previous_plan_id`, `new_plan_id`, `payment_method`, `amount`, `status`, `gateway_reference`, `proof_path`, `paid_at`, `created_at`, `updated_at`) VALUES
(5, 20, 40, 'upgrade', 2, 1, 'gcash', 3500.00, 'paid', 'cs_094f6fe3a5d2126175dbd6c0', NULL, '2026-08-13 06:45:47', '2026-08-12 22:45:10', '2026-08-12 22:45:47'),
(10, 13, 48, 'upgrade', 2, 1, 'bank_transfer', 2000.00, 'pending_verification', 'INTERNOVA-ARK9PYDN', 'payment_proofs/13/aCwldHAA3ScgxRZO2Jx3WiE4qoo7Y3s8EjQuHXIo.jpg', NULL, '2026-08-12 23:28:08', '2026-08-12 23:28:40'),
(11, 20, 51, 'upgrade', 2, 1, 'maya', 2000.00, 'paid', 'cs_f17eeed2ab9c064ffd72deb1', NULL, '2026-08-13 10:46:35', '2026-08-13 02:46:11', '2026-08-13 02:46:35'),
(12, 1, 57, 'upgrade', 2, 1, 'card', 2000.00, 'pending', 'cs_072a94ac5d95b4b80027de93', NULL, NULL, '2026-08-13 19:08:31', '2026-08-13 19:08:31');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(36, 'App\\Models\\User', 25, 'internova-session', '0b31d61321ecb297d2524ca4bca22159bf81d7882faa28f5abd03a0557ee339b', '[\"*\"]', '2026-08-13 04:47:14', NULL, '2026-08-13 04:47:12', '2026-08-13 04:47:14'),
(108, 'App\\Models\\User', 37, 'internova-session', 'c8c9bf88c1d68e6e335181aa425c647c2ca7de7897b1f205b80854fdea8bf912', '[\"*\"]', '2026-08-13 07:57:27', NULL, '2026-08-13 07:57:13', '2026-08-13 07:57:27'),
(114, 'App\\Models\\User', 21, 'internova-session', 'ad1f5680da613f6c05cff5f0a475d514b875f642cbc422fdf7457a65166b70f4', '[\"*\"]', '2026-08-13 17:55:49', NULL, '2026-08-13 17:40:29', '2026-08-13 17:55:49'),
(335, 'App\\Models\\User', 47, 'internova-session', 'ccbb3639dc4cda8975afc888484c74f8c4ffb90179bc3f5910d9e67093ac6094', '[\"*\"]', '2026-08-15 03:50:05', NULL, '2026-08-15 03:50:01', '2026-08-15 03:50:05'),
(336, 'App\\Models\\User', 48, 'internova-session', 'e350a2b298a6f7716df4c25432e158e1938419f9fdd014403d2811199ff52c7b', '[\"*\"]', '2026-08-15 03:50:07', NULL, '2026-08-15 03:50:06', '2026-08-15 03:50:07'),
(436, 'App\\Models\\User', 2, 'internova-session', '2390c9169f3ea577efbef53173bb1102ea9028aa6f53d4a103c40ed87bdb62f7', '[\"*\"]', '2026-08-17 19:29:23', NULL, '2026-08-17 19:29:19', '2026-08-17 19:29:23'),
(444, 'App\\Models\\User', 3, 'internova-session', '71809551c819bfb2a4789387a433d69943232cf0ab187fdd9cead0c47933aec5', '[\"*\"]', '2026-08-17 22:03:44', NULL, '2026-08-17 22:02:15', '2026-08-17 22:03:44');

-- --------------------------------------------------------

--
-- Table structure for table `plan_change_requests`
--

CREATE TABLE `plan_change_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `requested_plan` varchar(255) NOT NULL,
  `requested_billing_period` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_change_requests`
--

INSERT INTO `plan_change_requests` (`id`, `school_id`, `requested_plan`, `requested_billing_period`, `note`, `status`, `discount_amount`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(6, 1, 'Premium', 'monthly', 'gege', 'rejected', NULL, '2026-08-14 02:41:49', '2026-08-13 18:37:27', '2026-08-13 18:41:49'),
(7, 1, 'Premium', 'monthly', 'gege', 'approved', 0.00, '2026-08-14 02:38:27', '2026-08-13 18:37:44', '2026-08-13 18:38:27');

-- --------------------------------------------------------

--
-- Table structure for table `plan_inquiries`
--

CREATE TABLE `plan_inquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `school_name` varchar(255) NOT NULL,
  `school_type` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `contact_person` varchar(255) NOT NULL,
  `position` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `intern_range` varchar(255) DEFAULT NULL,
  `expected_coordinators` varchar(255) DEFAULT NULL,
  `interested_plan` varchar(255) DEFAULT NULL,
  `heard_from` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'new',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_inquiries`
--

INSERT INTO `plan_inquiries` (`id`, `school_id`, `user_id`, `school_name`, `school_type`, `address`, `website`, `contact_person`, `position`, `email`, `phone`, `intern_range`, `expected_coordinators`, `interested_plan`, `heard_from`, `message`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'PMFTCI', 'Technical/Vocational', 'Poblacion, Maasin City, Southern Leyte', NULL, 'Juan Dela Cruz', 'OJT Program Coordinator', 'ojt@pmftci.edu.ph', '09171234567', '101 – 200', '4', 'Premium', 'Social Media', 'Good day! We are interested in your platform for our OJT management. We handle around 150 interns per semester. We would like to request a demo and a formal quotation.', 'rejected', NULL, '2026-08-11 03:44:42', '2026-08-13 01:59:50'),
(2, NULL, NULL, 'ABC College of Technology', 'Private College', 'Brgy. Poblacion, Cebu City', NULL, 'Maria Santos', 'Dean of Students', 'dean@abcollege.edu.ph', '09281234567', '50 – 100', '2', 'Not sure — I need more info', 'Referral from another school', 'We saw your platform mentioned by another school. We want to understand the pricing and features better before committing.', 'rejected', 'Called on Aug 9. Scheduled follow-up call on Aug 15.', '2026-08-11 03:44:42', '2026-08-11 06:04:50'),
(3, NULL, NULL, 'XYZ State University', 'State University/College', 'University Drive, Davao City', NULL, 'Dr. Roberto Lim', 'VP for Academic Affairs', 'vpaa@xyzsu.edu.ph', '09391234567', 'More than 500', '10', 'Premium Plan', 'Conference / CHED Event', 'We met your team at the CHED conference. We are interested in a large-scale deployment. Please prepare a proposal.', 'under_discussion', 'Proposal draft sent on Aug 8. Awaiting approval from their administration.', '2026-08-11 03:44:42', '2026-08-11 03:44:42'),
(4, 9, NULL, 'abada', 'Private College/University', 'oriental mindoro', NULL, 'francis rayla', 'owner', 'kikorayla@gmail.com', '09560048277', 'More than 500', NULL, 'Not sure — I need more info', 'Colleague / Friend', 'hahaaha', 'converted', 'hahaha', '2026-08-11 03:58:34', '2026-08-11 05:16:42'),
(7, 13, 14, 'Sti', 'Private College/University', 'calapan city', NULL, 'James Bond', 'Coordiantor', 'jamesbond@gmail.com', '09560048277', 'More than 500', '4', 'Not sure — I need more info', 'Colleague / Friend', 'wala lang trip ko lang', 'converted', NULL, '2026-08-11 05:51:08', '2026-08-11 06:02:36'),
(14, 20, 21, 'Sti', 'Private College/University', 'calapan city', NULL, 'kiks RAY', 'Coordiantor', 'aeri@gmail.com', '09560048277', 'More than 500', '4', 'Not sure — I need more info', 'Social Media (Facebook, LinkedIn)', 'haahahaha', 'converted', NULL, '2026-08-12 04:16:19', '2026-08-12 05:42:02');

-- --------------------------------------------------------

--
-- Table structure for table `portfolios`
--

CREATE TABLE `portfolios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `intern_id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `bio` text DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolios`
--

INSERT INTO `portfolios` (`id`, `intern_id`, `school_id`, `title`, `bio`, `is_public`, `created_at`, `updated_at`) VALUES
(1, 4, 1, 'Rina Santos', NULL, 0, '2026-08-15 07:18:50', '2026-08-17 02:32:45');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_items`
--

CREATE TABLE `portfolio_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `portfolio_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `project_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'System super administrator', '2026-08-11 03:44:41', '2026-08-11 03:44:41'),
(2, 'coordinator', 'School coordinator', '2026-08-11 03:44:41', '2026-08-11 03:44:41'),
(3, 'supervisor', 'Company supervisor', '2026-08-11 03:44:41', '2026-08-11 03:44:41'),
(4, 'intern', 'Student intern', '2026-08-11 03:44:41', '2026-08-11 03:44:41');

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_code` varchar(255) NOT NULL,
  `school_name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_number` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `is_suspended` tinyint(1) NOT NULL DEFAULT 0,
  `suspended_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schools`
--

INSERT INTO `schools` (`id`, `school_code`, `school_name`, `address`, `contact_email`, `contact_number`, `status`, `is_suspended`, `suspended_at`, `created_at`, `updated_at`) VALUES
(1, 'SCHOOL-001', 'ABC Technical College', 'Quezon City', 'admin@abctech.edu', '09170000001', 'active', 0, NULL, '2026-08-11 03:44:41', '2026-08-13 03:30:15'),
(9, 'ABADA-904', 'abada', 'oriental mindoro', 'kikorayla@gmail.com', '09560048277', 'active', 0, NULL, '2026-08-11 05:16:42', '2026-08-11 06:20:55'),
(13, 'STI-875', 'Sti', 'calapan city', 'jamesbond@gmail.com', '09560048277', 'active', 0, NULL, '2026-08-11 06:02:36', '2026-08-13 00:05:03'),
(20, 'STI-866', 'Sti', 'calapan city', 'aeri@gmail.com', '09560048277', 'active', 0, NULL, '2026-08-12 05:42:02', '2026-08-12 23:31:23');

-- --------------------------------------------------------

--
-- Table structure for table `school_subscriptions`
--

CREATE TABLE `school_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `list_price` decimal(10,2) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `agreement_note` text DEFAULT NULL,
  `billing_period` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `offer_sent_at` timestamp NULL DEFAULT NULL,
  `offer_expires_at` timestamp NULL DEFAULT NULL,
  `accepted_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `payment_reference` varchar(255) DEFAULT NULL,
  `proof_of_payment_path` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `school_subscriptions`
--

INSERT INTO `school_subscriptions` (`id`, `school_id`, `plan_id`, `list_price`, `amount`, `discount_amount`, `agreement_note`, `billing_period`, `start_date`, `end_date`, `status`, `offer_sent_at`, `offer_expires_at`, `accepted_at`, `payment_method`, `payment_status`, `payment_reference`, `proof_of_payment_path`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL, 0.00, NULL, NULL, '2026-08-11', '2027-08-11', 'superseded', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-11 03:44:41', '2026-08-13 18:38:27'),
(9, 9, 2, NULL, 333.00, 0.00, NULL, 'yearly', '2026-08-11', '2027-08-11', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-11 05:47:34', '2026-08-11 05:16:42', '2026-08-11 05:47:34'),
(13, 13, 2, 15000.00, 15000.00, 0.00, NULL, 'yearly', '2026-08-11', '2027-08-11', 'superseded', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-11 06:03:00', '2026-08-11 06:02:36', '2026-08-12 23:27:48'),
(20, 20, 2, 15000.00, 15000.00, 0.00, NULL, 'yearly', '2026-08-12', '2027-08-12', 'superseded', '2026-08-12 05:42:02', '2026-08-26 05:42:02', '2026-08-12 06:26:41', 'gcash', 'paid', NULL, NULL, '2026-08-12 06:26:46', '2026-08-12 05:42:02', '2026-08-12 22:56:16'),
(29, 20, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 21:51:55', NULL, '2026-08-12 21:51:55', 'gcash', 'paid', NULL, NULL, '2026-08-12 21:51:55', '2026-08-12 21:51:55', '2026-08-12 22:56:16'),
(30, 20, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 21:52:03', NULL, '2026-08-12 21:52:03', 'gcash', 'paid', NULL, NULL, '2026-08-12 21:52:03', '2026-08-12 21:52:03', '2026-08-12 22:56:16'),
(31, 20, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 21:52:07', NULL, '2026-08-12 21:52:07', 'gcash', 'paid', NULL, NULL, '2026-08-12 21:52:07', '2026-08-12 21:52:07', '2026-08-12 22:56:16'),
(32, 20, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 21:52:10', NULL, '2026-08-12 21:52:10', 'gcash', 'paid', NULL, NULL, '2026-08-12 21:52:10', '2026-08-12 21:52:10', '2026-08-12 22:56:16'),
(33, 20, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 21:52:12', NULL, '2026-08-12 21:52:12', 'gcash', 'paid', NULL, NULL, '2026-08-12 21:52:12', '2026-08-12 21:52:12', '2026-08-12 22:56:16'),
(40, 20, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', NULL, NULL, NULL, 'gcash', 'paid', 'cs_094f6fe3a5d2126175dbd6c0', NULL, '2026-08-12 22:45:47', '2026-08-12 22:45:09', '2026-08-12 22:56:16'),
(45, 20, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'superseded', '2026-08-12 22:56:16', NULL, '2026-08-12 22:56:16', 'gcash', 'paid', NULL, NULL, '2026-08-12 22:56:16', '2026-08-12 22:56:16', '2026-08-13 02:46:35'),
(47, 13, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'active', '2026-08-12 23:27:48', NULL, '2026-08-12 23:27:48', NULL, 'paid', NULL, NULL, '2026-08-12 23:27:48', '2026-08-12 23:27:48', '2026-08-12 23:27:48'),
(48, 13, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'pending_payment', NULL, NULL, NULL, 'bank_transfer', 'pending_verification', 'INTERNOVA-ARK9PYDN', 'payment_proofs/13/aCwldHAA3ScgxRZO2Jx3WiE4qoo7Y3s8EjQuHXIo.jpg', NULL, '2026-08-12 23:28:08', '2026-08-12 23:28:40'),
(51, 20, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-13', '2026-09-13', 'active', NULL, NULL, NULL, 'maya', 'paid', 'cs_f17eeed2ab9c064ffd72deb1', NULL, '2026-08-13 02:46:35', '2026-08-13 02:46:09', '2026-08-13 02:46:35'),
(52, 1, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-14', '2026-09-14', 'superseded', '2026-08-13 18:38:27', NULL, '2026-08-13 18:38:27', NULL, 'paid', NULL, NULL, '2026-08-13 18:38:27', '2026-08-13 18:38:27', '2026-08-13 19:06:34'),
(54, 1, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-14', '2026-09-14', 'superseded', '2026-08-13 19:06:34', NULL, '2026-08-13 19:06:34', NULL, 'paid', NULL, NULL, '2026-08-13 19:06:34', '2026-08-13 19:06:34', '2026-08-13 19:06:59'),
(55, 1, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-14', '2026-09-14', 'superseded', NULL, NULL, NULL, NULL, 'paid', NULL, NULL, '2026-08-13 19:06:59', '2026-08-13 19:06:59', '2026-08-13 19:07:38'),
(56, 1, 2, 1500.00, 1500.00, 0.00, NULL, 'monthly', '2026-08-14', '2026-09-14', 'active', '2026-08-13 19:07:38', NULL, '2026-08-13 19:07:38', NULL, 'paid', NULL, NULL, '2026-08-13 19:07:38', '2026-08-13 19:07:38', '2026-08-13 19:07:38'),
(57, 1, 1, 3500.00, 3500.00, 0.00, NULL, 'monthly', '2026-08-14', '2026-09-14', 'pending_payment', NULL, NULL, NULL, 'card', 'pending', 'cs_072a94ac5d95b4b80027de93', NULL, NULL, '2026-08-13 19:08:28', '2026-08-13 19:08:31');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0hR6f2egu2oVZo8UwISlAL6CaHjDR2o9gZPzPabk', NULL, '127.0.0.1', 'curl/8.18.0', 'eyJfdG9rZW4iOiJuTzRXRFA3bkRrUVZCQWtHMGJmZ3JwdkQ3Qk5rU3BMMmVsSE5TbVJiIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1786961174),
('LY4ZQOTJ5qu1RqBCUIpzFn9GiAxyGvYAa5tfXBsc', NULL, '127.0.0.1', 'curl/8.18.0', 'eyJfdG9rZW4iOiJ6eGdFQTZib1JOWVhFbTBNM1UwQkFlVklDbXEwWldwYURTNVRvUzB4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1786961162),
('WVRB9OCZAiiCsMuflpHXFahIIEOoFYaGaRpy7tY2', NULL, '127.0.0.1', 'curl/8.18.0', 'eyJfdG9rZW4iOiI5cHJXMGNPYUM5eU10RjZpUUpwMXNGdjlaNm1VZm8zd0dNa0tYMnFPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1786796932);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'text',
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `type`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'system_name', 'Internova', 'text', 'System Name', 'Platform name shown to users.', '2026-08-13 02:51:44', '2026-08-13 02:58:05'),
(2, 'support_email', 'francisrayla12345@gmail.com', 'text', 'Support Email', 'Contact address shown to schools that need help.', '2026-08-13 02:51:44', '2026-08-13 02:58:12'),
(3, 'maintenance_mode', '0', 'toggle', 'Maintenance Mode', 'Takes the entire platform offline for every user except this session while you make changes.', '2026-08-13 02:51:44', '2026-08-13 02:58:00');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `monthly_price` decimal(10,2) DEFAULT NULL,
  `yearly_price` decimal(10,2) DEFAULT NULL,
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `name`, `description`, `monthly_price`, `yearly_price`, `features`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Premium', 'Full intern monitoring suite for growing programs.', 3500.00, 35000.00, '[\"GPS + Selfie Attendance\",\"Parent Task Management\",\"Pending \\/ Ongoing \\/ Done tracking\",\"Basic Monitoring\",\"Subtasks\",\"Attachments\",\"Task Comments\",\"Real-time Chat\",\"Per-task Rating + Comments\",\"Formal Evaluations\",\"AI Portfolio \\/ Reports\"]', 1, '2026-08-13 00:23:49', '2026-08-13 00:29:42'),
(2, 'Basic', 'Core internship tracking for smaller programs.', 1500.00, 15000.00, '[\"GPS + Selfie Attendance\",\"Parent Task Management\",\"Pending \\/ Ongoing \\/ Done tracking\",\"Basic Monitoring\",\"Real-time Chat\",\"Task Comments\"]', 1, '2026-08-13 00:23:49', '2026-08-13 02:10:00');

-- --------------------------------------------------------

--
-- Table structure for table `subtasks`
--

CREATE TABLE `subtasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `due_date` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subtasks`
--

INSERT INTO `subtasks` (`id`, `task_id`, `title`, `description`, `status`, `due_date`, `completed_at`, `created_at`, `updated_at`) VALUES
(9, 15, 'walalang', 'ggs', 'completed', '2026-08-15 00:00:00', '2026-08-15 05:58:39', '2026-08-14 05:48:52', '2026-08-14 21:58:39'),
(10, 19, 'front end', 'build ui', 'completed', '2026-08-18 00:00:00', '2026-08-15 02:36:05', '2026-08-14 05:58:24', '2026-08-14 18:36:05'),
(11, 19, 'system flow', NULL, 'completed', '2026-08-16 00:00:00', '2026-08-15 02:36:15', '2026-08-14 05:58:42', '2026-08-14 18:36:15'),
(16, 27, 'asdad', 'adad', 'completed', '2026-08-15 00:00:00', '2026-08-15 04:00:21', '2026-08-14 19:56:15', '2026-08-14 20:00:21');

-- --------------------------------------------------------

--
-- Table structure for table `subtask_assignees`
--

CREATE TABLE `subtask_assignees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subtask_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subtask_assignees`
--

INSERT INTO `subtask_assignees` (`id`, `subtask_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 9, 4, '2026-08-14 06:02:36', '2026-08-14 06:02:36'),
(2, 10, 48, '2026-08-14 06:02:36', '2026-08-14 06:02:36'),
(3, 11, 4, '2026-08-14 06:02:36', '2026-08-14 06:02:36');

-- --------------------------------------------------------

--
-- Table structure for table `supervisor_profiles`
--

CREATE TABLE `supervisor_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `position` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `supervisor_profiles`
--

INSERT INTO `supervisor_profiles` (`id`, `user_id`, `school_id`, `company_id`, `position`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 1, 'Operations Supervisor', '2026-08-11 03:44:42', '2026-08-13 06:32:18'),
(3, 37, 20, 3, 'Staff', '2026-08-13 06:08:28', '2026-08-13 06:08:28');

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_id` bigint(20) UNSIGNED NOT NULL,
  `coordinator_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'General',
  `status` varchar(255) NOT NULL DEFAULT 'Open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_messages`
--

CREATE TABLE `support_ticket_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assigned_by` bigint(20) UNSIGNED NOT NULL,
  `leader_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `priority` varchar(255) NOT NULL DEFAULT 'medium',
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `due_date` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `company_id`, `assigned_by`, `leader_id`, `title`, `description`, `priority`, `status`, `due_date`, `completed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 3, NULL, 'Prepare onboarding checklist', 'Complete the onboarding checklist for the trainee.', 'high', 'completed', NULL, '2026-08-14 11:12:55', '2026-08-11 03:44:42', '2026-08-14 03:12:55'),
(15, 1, 3, NULL, 'system design', 'build system', 'medium', 'completed', '2026-08-15 00:00:00', '2026-08-15 05:58:48', '2026-08-14 05:28:38', '2026-08-14 21:58:48'),
(19, 1, 3, 47, 'webapp ecomerce', 'build a system', 'high', 'completed', '2026-08-22 00:00:00', '2026-08-15 02:36:15', '2026-08-14 05:55:36', '2026-08-14 18:36:15'),
(27, 1, 3, 4, 'kyo', 'hahah', 'medium', 'completed', '2026-08-16 00:00:00', '2026-08-15 04:08:31', '2026-08-14 19:55:40', '2026-08-14 20:08:31');

-- --------------------------------------------------------

--
-- Table structure for table `task_assignees`
--

CREATE TABLE `task_assignees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `deployment_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_assignees`
--

INSERT INTO `task_assignees` (`id`, `task_id`, `deployment_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 4, '2026-08-14 01:40:05', '2026-08-14 01:40:05'),
(12, 15, 1, 4, '2026-08-14 05:28:38', '2026-08-14 05:28:38'),
(19, 19, 1, 4, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(20, 19, 10, 47, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(21, 19, 11, 48, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(22, 19, 12, 49, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(23, 19, 13, 50, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(24, 19, 14, 51, '2026-08-14 05:55:36', '2026-08-14 05:55:36'),
(36, 27, 1, 4, '2026-08-14 19:55:40', '2026-08-14 19:55:40'),
(37, 27, 11, 48, '2026-08-14 19:55:40', '2026-08-14 19:55:40'),
(38, 27, 13, 50, '2026-08-14 19:55:40', '2026-08-14 19:55:40'),
(39, 27, 14, 51, '2026-08-14 19:55:40', '2026-08-14 19:55:40');

-- --------------------------------------------------------

--
-- Table structure for table `task_attachments`
--

CREATE TABLE `task_attachments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_comments`
--

CREATE TABLE `task_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `subtask_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_evaluations`
--

CREATE TABLE `task_evaluations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `evaluator_id` bigint(20) UNSIGNED NOT NULL,
  `rating` decimal(5,2) DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `evaluated_at` datetime NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_evaluations`
--

INSERT INTO `task_evaluations` (`id`, `task_id`, `evaluator_id`, `rating`, `comments`, `evaluated_at`, `status`, `created_at`, `updated_at`) VALUES
(3, 1, 3, 7.00, 'ok naman', '2026-08-14 11:13:33', 'submitted', '2026-08-14 03:13:33', '2026-08-14 03:13:33'),
(6, 19, 3, 10.00, NULL, '2026-08-15 03:55:01', 'submitted', '2026-08-14 19:55:01', '2026-08-14 19:55:01'),
(7, 27, 3, 10.00, NULL, '2026-08-15 05:57:45', 'submitted', '2026-08-14 21:57:45', '2026-08-14 21:57:45'),
(8, 15, 3, 7.00, NULL, '2026-08-15 05:59:17', 'submitted', '2026-08-14 21:59:17', '2026-08-14 21:59:17');

-- --------------------------------------------------------

--
-- Table structure for table `task_proofs`
--

CREATE TABLE `task_proofs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subtask_id` bigint(20) UNSIGNED DEFAULT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `size` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_proofs`
--

INSERT INTO `task_proofs` (`id`, `task_id`, `subtask_id`, `uploaded_by`, `file_path`, `file_name`, `mime_type`, `size`, `created_at`, `updated_at`) VALUES
(13, NULL, 16, 4, 'task-proofs/subtask-16/vs5ndrm4BarIFCX2P6k3eLAetoObBifqFdKMFyIN.png', 'ORGANIZATIONAL STRUCTURE new.png', 'image/png', 503834, '2026-08-14 20:00:21', '2026-08-14 20:00:21'),
(17, 27, NULL, 4, 'task-proofs/task-27/DcteVQljzPRWdoBPN4fmtQSkKvCNvxxdCkA2WgSO.png', 'vmg.png', 'image/png', 1439793, '2026-08-14 20:08:31', '2026-08-14 20:08:31'),
(18, NULL, 9, 4, 'task-proofs/subtask-9/ScBszijWnAFsQgggdoiqoPjcluW9rrjfSEkQuzko.png', 'pldeg.png', 'image/png', 932486, '2026-08-14 21:58:39', '2026-08-14 21:58:39'),
(19, 15, NULL, 4, 'task-proofs/task-15/6dbt9u86gyaxFpYO6K1byKP4bqjXASkQ80lEfFJd.docx', 'ORGNIZATIONAL STRUCTURE of MALAGRICO APRIL 2026.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 108139, '2026-08-14 21:58:48', '2026-08-14 21:58:48');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Active',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `invitation_token` varchar(255) DEFAULT NULL,
  `invitation_expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `school_id` bigint(20) UNSIGNED DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `status`, `email_verified_at`, `password`, `remember_token`, `invitation_token`, `invitation_expires_at`, `created_at`, `updated_at`, `role_id`, `school_id`, `first_name`, `last_name`, `profile_photo`, `phone`) VALUES
(2, 'Maria Lopez', 'coordinator@internova.test', 'active', NULL, '$2y$12$91tAU0bYQH/XGef485B0K.up.UKA2vqWqEVd2zd6wnmp3L6nUH.Qy', NULL, NULL, NULL, '2026-08-11 03:44:42', '2026-08-11 03:44:42', 2, 1, 'Maria', 'Lopez', NULL, NULL),
(3, 'Jose Dela Cruz', 'supervisor@internova.test', 'active', NULL, '$2y$12$TA.Cx0xNaswVQmBTzsteeuNFTJCGjM7Ebe5t/sM.NEvGyzMW4USkS', NULL, NULL, NULL, '2026-08-11 03:44:42', '2026-08-15 05:37:53', 3, 1, 'Jose', 'Dela Cruz', NULL, NULL),
(4, 'Rina Santos', 'intern@internova.test', 'active', NULL, '$2y$12$cMaIyfkNZN2M78392T1mE.MwBdY4vdVurmycsOQG7oRzKAsYGVjB6', NULL, NULL, NULL, '2026-08-11 03:44:42', '2026-08-11 03:44:42', 4, 1, 'Rina', 'Santos', NULL, NULL),
(11, 'francis rayla', 'kikorayla@gmail.com', 'pending', NULL, '120904', NULL, 'bdb1f6d60403f5fc710eacc6462fa76b0db186fd34d92a90d7cc98a57ee9c90a', '2026-08-18 05:16:42', '2026-08-11 05:16:42', '2026-08-11 05:16:42', 2, 9, 'francis', 'rayla', NULL, '09560048277'),
(14, 'James Bond', 'jamesbond@gmail.com', 'active', NULL, '$2y$12$UcawYfm3.on04nST/ChUueA8MmzTl0EV4ZAnal7.tQcrlvBvtKLgW', NULL, NULL, NULL, '2026-08-11 05:51:08', '2026-08-11 06:02:36', 2, 13, 'James', 'Bond', NULL, '09560048277'),
(21, 'kiks RAY', 'aeri@gmail.com', 'active', NULL, '$2y$12$yiVPLrljtlrtxWpGhZnso.w.qtfNMBJYnYOdYEUGQ5SPWTHcmB/La', NULL, NULL, NULL, '2026-08-12 04:16:19', '2026-08-12 05:42:02', 2, 20, 'kiks', 'RAY', NULL, '09560048277'),
(25, 'Francis Rayla', 'francisrayla12345@gmail.com', 'active', NULL, '$2y$12$jDdXFRcRbHwyHYoMrPkxgeRM1aEYhhyVTbzdLPt/2dySS/zZALlTe', NULL, NULL, NULL, '2026-08-12 06:28:26', '2026-08-12 06:28:26', 1, NULL, 'Francis', 'Rayla', NULL, NULL),
(35, 'FRANCIS SORIANO RAYLA', 'okiks@gmail.com', 'active', NULL, '$2y$12$ZsoWtRvPEu2L5lTXhnnZT.ffpvt5PxW83EXjgwCkwZLmvtY6u08Tq', NULL, NULL, NULL, '2026-08-13 05:25:09', '2026-08-13 05:25:09', 4, 20, 'FRANCIS SORIANO', 'RAYLA', NULL, NULL),
(37, 'jane pia', 'jane@gmail.com', 'active', NULL, '$2y$12$4OjLz9TL4peHoGKT.pqjvuPU2jCcf..gpJALoqOdS66wf/rRi.6JS', NULL, NULL, NULL, '2026-08-13 06:08:28', '2026-08-13 06:08:28', 3, 20, 'jane', 'pia', NULL, NULL),
(45, 'Super Admin', 'superadmin@internova.test', 'active', NULL, '$2y$12$3ntoNeaabVteNO/LXma7H.PjLfQN6jRriOfIJWK2pzKn/qQ8L1lPW', NULL, NULL, NULL, '2026-08-13 18:30:04', '2026-08-13 18:30:04', 1, 1, 'Super', 'Admin', NULL, NULL),
(47, 'Mark Villanueva', 'mark.villanueva@internova.test', 'active', NULL, '$2y$12$ZSosA7w8pG80zgJCxhfehu6lfXv0I3trdffH7UJEZr22lmdwvbt0m', NULL, NULL, NULL, '2026-08-14 05:51:06', '2026-08-14 05:51:06', 4, 1, 'Mark', 'Villanueva', NULL, NULL),
(48, 'Angela Reyes', 'angela.reyes@internova.test', 'active', NULL, '$2y$12$yjg/maEG/mMFa7pYysz.SeFr4iCYx4x3mK78DicLbwD08VZUMMQ5G', NULL, NULL, NULL, '2026-08-14 05:51:06', '2026-08-14 05:51:06', 4, 1, 'Angela', 'Reyes', NULL, NULL),
(49, 'Carlo Mendoza', 'carlo.mendoza@internova.test', 'active', NULL, '$2y$12$U/tUJzAkA.WEUtsHVxZ3DOP7FXlxQcR6LglMwqMztIpjCzjUSMNw.', NULL, NULL, NULL, '2026-08-14 05:51:07', '2026-08-14 05:51:07', 4, 1, 'Carlo', 'Mendoza', NULL, NULL),
(50, 'Dianne Cruz', 'dianne.cruz@internova.test', 'active', NULL, '$2y$12$0soQu3hITvXQzG8vD7FohewHcHJAv19NaXOYcCv1bp5SAwWUiRh6K', NULL, NULL, NULL, '2026-08-14 05:51:08', '2026-08-14 05:51:08', 4, 1, 'Dianne', 'Cruz', NULL, NULL),
(51, 'Paolo Ramos', 'paolo.ramos@internova.test', 'active', NULL, '$2y$12$vF0BAPuMmFKffh9RW3KM7uoJW/mex6wJxo6rmUoPhEj9C3oylS5.6', NULL, NULL, NULL, '2026-08-14 05:51:08', '2026-08-14 05:51:08', 4, 1, 'Paolo', 'Ramos', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_school_id_foreign` (`school_id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendances_deployment_id_foreign` (`deployment_id`);

--
-- Indexes for table `attendance_captures`
--
ALTER TABLE `attendance_captures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_captures_attendance_id_foreign` (`attendance_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `companies_company_code_unique` (`company_code`),
  ADD KEY `companies_school_id_foreign` (`school_id`);

--
-- Indexes for table `coordinator_profiles`
--
ALTER TABLE `coordinator_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coordinator_profiles_user_id_foreign` (`user_id`),
  ADD KEY `coordinator_profiles_school_id_foreign` (`school_id`);

--
-- Indexes for table `daily_activities`
--
ALTER TABLE `daily_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `daily_activities_deployment_id_foreign` (`deployment_id`),
  ADD KEY `daily_activities_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documents_deployment_id_foreign` (`deployment_id`),
  ADD KEY `documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluations_deployment_id_foreign` (`deployment_id`),
  ADD KEY `evaluations_evaluator_id_foreign` (`evaluator_id`);

--
-- Indexes for table `evaluation_criteria`
--
ALTER TABLE `evaluation_criteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluation_criteria_school_id_foreign` (`school_id`);

--
-- Indexes for table `evaluation_scores`
--
ALTER TABLE `evaluation_scores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluation_scores_evaluation_id_foreign` (`evaluation_id`),
  ADD KEY `evaluation_scores_criteria_id_foreign` (`criteria_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `group_conversations`
--
ALTER TABLE `group_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `group_conversations_created_by_foreign` (`created_by`),
  ADD KEY `group_conversations_school_id_foreign` (`school_id`);

--
-- Indexes for table `group_conversation_members`
--
ALTER TABLE `group_conversation_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `group_conversation_members_group_conversation_id_user_id_unique` (`group_conversation_id`,`user_id`),
  ADD KEY `group_conversation_members_user_id_foreign` (`user_id`);

--
-- Indexes for table `group_messages`
--
ALTER TABLE `group_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `group_messages_group_conversation_id_foreign` (`group_conversation_id`),
  ADD KEY `group_messages_sender_id_foreign` (`sender_id`);

--
-- Indexes for table `internship_deployments`
--
ALTER TABLE `internship_deployments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `internship_deployments_school_id_foreign` (`school_id`),
  ADD KEY `internship_deployments_intern_id_foreign` (`intern_id`),
  ADD KEY `internship_deployments_company_id_foreign` (`company_id`),
  ADD KEY `internship_deployments_supervisor_id_foreign` (`supervisor_id`),
  ADD KEY `internship_deployments_coordinator_id_foreign` (`coordinator_id`);

--
-- Indexes for table `intern_profiles`
--
ALTER TABLE `intern_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `intern_profiles_user_id_foreign` (`user_id`),
  ADD KEY `intern_profiles_school_id_foreign` (`school_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_sender_id_foreign` (`sender_id`),
  ADD KEY `messages_receiver_id_foreign` (`receiver_id`),
  ADD KEY `messages_school_id_foreign` (`school_id`);

--
-- Indexes for table `message_thread_settings`
--
ALTER TABLE `message_thread_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `message_thread_settings_user_id_peer_type_peer_id_unique` (`user_id`,`peer_type`,`peer_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_school_id_foreign` (`school_id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_audience_role_school_id_index` (`audience_role`,`school_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_transactions_school_id_foreign` (`school_id`),
  ADD KEY `payment_transactions_subscription_id_foreign` (`subscription_id`),
  ADD KEY `payment_transactions_previous_plan_id_foreign` (`previous_plan_id`),
  ADD KEY `payment_transactions_new_plan_id_foreign` (`new_plan_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `plan_change_requests`
--
ALTER TABLE `plan_change_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_change_requests_school_id_foreign` (`school_id`);

--
-- Indexes for table `plan_inquiries`
--
ALTER TABLE `plan_inquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_inquiries_school_id_foreign` (`school_id`),
  ADD KEY `plan_inquiries_user_id_foreign` (`user_id`);

--
-- Indexes for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `portfolios_intern_id_foreign` (`intern_id`),
  ADD KEY `portfolios_school_id_foreign` (`school_id`);

--
-- Indexes for table `portfolio_items`
--
ALTER TABLE `portfolio_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `portfolio_items_portfolio_id_foreign` (`portfolio_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `schools_school_code_unique` (`school_code`);

--
-- Indexes for table `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `school_subscriptions_school_id_foreign` (`school_id`),
  ADD KEY `school_subscriptions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subtasks`
--
ALTER TABLE `subtasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subtasks_task_id_foreign` (`task_id`);

--
-- Indexes for table `subtask_assignees`
--
ALTER TABLE `subtask_assignees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subtask_assignees_subtask_id_user_id_unique` (`subtask_id`,`user_id`),
  ADD KEY `subtask_assignees_user_id_foreign` (`user_id`);

--
-- Indexes for table `supervisor_profiles`
--
ALTER TABLE `supervisor_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supervisor_profiles_user_id_foreign` (`user_id`),
  ADD KEY `supervisor_profiles_school_id_foreign` (`school_id`),
  ADD KEY `supervisor_profiles_company_id_foreign` (`company_id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_tickets_school_id_foreign` (`school_id`),
  ADD KEY `support_tickets_coordinator_id_foreign` (`coordinator_id`);

--
-- Indexes for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_ticket_messages_ticket_id_foreign` (`ticket_id`),
  ADD KEY `support_ticket_messages_sender_id_foreign` (`sender_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_assigned_by_foreign` (`assigned_by`),
  ADD KEY `tasks_company_id_foreign` (`company_id`),
  ADD KEY `tasks_leader_id_foreign` (`leader_id`);

--
-- Indexes for table `task_assignees`
--
ALTER TABLE `task_assignees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_assignees_task_id_deployment_id_unique` (`task_id`,`deployment_id`),
  ADD KEY `task_assignees_deployment_id_foreign` (`deployment_id`),
  ADD KEY `task_assignees_user_id_foreign` (`user_id`);

--
-- Indexes for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_attachments_task_id_foreign` (`task_id`),
  ADD KEY `task_attachments_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_comments_task_id_foreign` (`task_id`),
  ADD KEY `task_comments_user_id_foreign` (`user_id`),
  ADD KEY `task_comments_subtask_id_foreign` (`subtask_id`);

--
-- Indexes for table `task_evaluations`
--
ALTER TABLE `task_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_evaluations_task_id_unique` (`task_id`),
  ADD KEY `task_evaluations_evaluator_id_foreign` (`evaluator_id`);

--
-- Indexes for table `task_proofs`
--
ALTER TABLE `task_proofs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_proofs_task_id_foreign` (`task_id`),
  ADD KEY `task_proofs_subtask_id_foreign` (`subtask_id`),
  ADD KEY `task_proofs_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_invitation_token_unique` (`invitation_token`),
  ADD KEY `users_role_id_foreign` (`role_id`),
  ADD KEY `users_school_id_foreign` (`school_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `attendance_captures`
--
ALTER TABLE `attendance_captures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `coordinator_profiles`
--
ALTER TABLE `coordinator_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `daily_activities`
--
ALTER TABLE `daily_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `evaluations`
--
ALTER TABLE `evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `evaluation_criteria`
--
ALTER TABLE `evaluation_criteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `evaluation_scores`
--
ALTER TABLE `evaluation_scores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_conversations`
--
ALTER TABLE `group_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `group_conversation_members`
--
ALTER TABLE `group_conversation_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `group_messages`
--
ALTER TABLE `group_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `internship_deployments`
--
ALTER TABLE `internship_deployments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `intern_profiles`
--
ALTER TABLE `intern_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `message_thread_settings`
--
ALTER TABLE `message_thread_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=445;

--
-- AUTO_INCREMENT for table `plan_change_requests`
--
ALTER TABLE `plan_change_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `plan_inquiries`
--
ALTER TABLE `plan_inquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `portfolios`
--
ALTER TABLE `portfolios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio_items`
--
ALTER TABLE `portfolio_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subtasks`
--
ALTER TABLE `subtasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `subtask_assignees`
--
ALTER TABLE `subtask_assignees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `supervisor_profiles`
--
ALTER TABLE `supervisor_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `task_assignees`
--
ALTER TABLE `task_assignees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `task_attachments`
--
ALTER TABLE `task_attachments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_comments`
--
ALTER TABLE `task_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `task_evaluations`
--
ALTER TABLE `task_evaluations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `task_proofs`
--
ALTER TABLE `task_proofs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_deployment_id_foreign` FOREIGN KEY (`deployment_id`) REFERENCES `internship_deployments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance_captures`
--
ALTER TABLE `attendance_captures`
  ADD CONSTRAINT `attendance_captures_attendance_id_foreign` FOREIGN KEY (`attendance_id`) REFERENCES `attendances` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `companies_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coordinator_profiles`
--
ALTER TABLE `coordinator_profiles`
  ADD CONSTRAINT `coordinator_profiles_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coordinator_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daily_activities`
--
ALTER TABLE `daily_activities`
  ADD CONSTRAINT `daily_activities_deployment_id_foreign` FOREIGN KEY (`deployment_id`) REFERENCES `internship_deployments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_activities_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_deployment_id_foreign` FOREIGN KEY (`deployment_id`) REFERENCES `internship_deployments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD CONSTRAINT `evaluations_deployment_id_foreign` FOREIGN KEY (`deployment_id`) REFERENCES `internship_deployments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `evaluations_evaluator_id_foreign` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `evaluation_criteria`
--
ALTER TABLE `evaluation_criteria`
  ADD CONSTRAINT `evaluation_criteria_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `evaluation_scores`
--
ALTER TABLE `evaluation_scores`
  ADD CONSTRAINT `evaluation_scores_criteria_id_foreign` FOREIGN KEY (`criteria_id`) REFERENCES `evaluation_criteria` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `evaluation_scores_evaluation_id_foreign` FOREIGN KEY (`evaluation_id`) REFERENCES `evaluations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `group_conversations`
--
ALTER TABLE `group_conversations`
  ADD CONSTRAINT `group_conversations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `group_conversations_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `group_conversation_members`
--
ALTER TABLE `group_conversation_members`
  ADD CONSTRAINT `group_conversation_members_group_conversation_id_foreign` FOREIGN KEY (`group_conversation_id`) REFERENCES `group_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `group_conversation_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `group_messages`
--
ALTER TABLE `group_messages`
  ADD CONSTRAINT `group_messages_group_conversation_id_foreign` FOREIGN KEY (`group_conversation_id`) REFERENCES `group_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `group_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `internship_deployments`
--
ALTER TABLE `internship_deployments`
  ADD CONSTRAINT `internship_deployments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `internship_deployments_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `internship_deployments_intern_id_foreign` FOREIGN KEY (`intern_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `internship_deployments_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `internship_deployments_supervisor_id_foreign` FOREIGN KEY (`supervisor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `intern_profiles`
--
ALTER TABLE `intern_profiles`
  ADD CONSTRAINT `intern_profiles_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `intern_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_receiver_id_foreign` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `message_thread_settings`
--
ALTER TABLE `message_thread_settings`
  ADD CONSTRAINT `message_thread_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD CONSTRAINT `payment_transactions_new_plan_id_foreign` FOREIGN KEY (`new_plan_id`) REFERENCES `subscription_plans` (`id`),
  ADD CONSTRAINT `payment_transactions_previous_plan_id_foreign` FOREIGN KEY (`previous_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payment_transactions_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payment_transactions_subscription_id_foreign` FOREIGN KEY (`subscription_id`) REFERENCES `school_subscriptions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `plan_change_requests`
--
ALTER TABLE `plan_change_requests`
  ADD CONSTRAINT `plan_change_requests_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plan_inquiries`
--
ALTER TABLE `plan_inquiries`
  ADD CONSTRAINT `plan_inquiries_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `plan_inquiries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD CONSTRAINT `portfolios_intern_id_foreign` FOREIGN KEY (`intern_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `portfolios_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `portfolio_items`
--
ALTER TABLE `portfolio_items`
  ADD CONSTRAINT `portfolio_items_portfolio_id_foreign` FOREIGN KEY (`portfolio_id`) REFERENCES `portfolios` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  ADD CONSTRAINT `school_subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `school_subscriptions_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subtasks`
--
ALTER TABLE `subtasks`
  ADD CONSTRAINT `subtasks_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subtask_assignees`
--
ALTER TABLE `subtask_assignees`
  ADD CONSTRAINT `subtask_assignees_subtask_id_foreign` FOREIGN KEY (`subtask_id`) REFERENCES `subtasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subtask_assignees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `supervisor_profiles`
--
ALTER TABLE `supervisor_profiles`
  ADD CONSTRAINT `supervisor_profiles_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `supervisor_profiles_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `supervisor_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_coordinator_id_foreign` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_tickets_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_ticket_messages`
--
ALTER TABLE `support_ticket_messages`
  ADD CONSTRAINT `support_ticket_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_ticket_messages_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_assigned_by_foreign` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_leader_id_foreign` FOREIGN KEY (`leader_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `task_assignees`
--
ALTER TABLE `task_assignees`
  ADD CONSTRAINT `task_assignees_deployment_id_foreign` FOREIGN KEY (`deployment_id`) REFERENCES `internship_deployments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_assignees_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_assignees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD CONSTRAINT `task_attachments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_attachments_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_subtask_id_foreign` FOREIGN KEY (`subtask_id`) REFERENCES `subtasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_evaluations`
--
ALTER TABLE `task_evaluations`
  ADD CONSTRAINT `task_evaluations_evaluator_id_foreign` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_evaluations_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_proofs`
--
ALTER TABLE `task_proofs`
  ADD CONSTRAINT `task_proofs_subtask_id_foreign` FOREIGN KEY (`subtask_id`) REFERENCES `subtasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_proofs_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_proofs_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `users_school_id_foreign` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
