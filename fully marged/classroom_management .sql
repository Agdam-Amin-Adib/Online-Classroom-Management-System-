-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 18, 2025 at 06:46 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `classroom_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` int(10) UNSIGNED NOT NULL,
  `teacher_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `max_marks` int(11) DEFAULT 100,
  `attachment` varchar(255) DEFAULT NULL,
  `grading_criteria` text DEFAULT NULL,
  `visibility` enum('visible','hidden') DEFAULT 'visible',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`id`, `teacher_id`, `class_id`, `title`, `description`, `due_date`, `max_marks`, `attachment`, `grading_criteria`, `visibility`, `created_at`, `updated_at`) VALUES
(2, 16, NULL, 'New Project Data', '2de2e2', '2025-09-19 00:00:00', 100, NULL, 'No visible ', 'visible', '2025-09-12 15:59:26', '2025-09-12 17:08:31'),
(3, 16, NULL, 'Mid Term Project', 'Submit the project on time', '2025-09-26 00:00:00', 100, NULL, '', 'visible', '2025-09-13 18:41:27', '2025-09-13 18:42:06'),
(4, 9, NULL, 'Project', 'DO it', '2025-09-18 00:00:00', 20, NULL, '', 'visible', '2025-09-13 21:10:12', '2025-09-13 21:17:15'),
(5, 9, 4, 'CSSSSSSSSSSSSSSSS', 'hdbjjjjjjjjjjj', '2025-09-19 16:18:00', 10, 'menu.png', '', 'visible', '2025-09-13 21:18:07', '2025-09-13 21:18:07');

-- --------------------------------------------------------

--
-- Table structure for table `assignment_submissions`
--

CREATE TABLE `assignment_submissions` (
  `id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('submitted','graded') DEFAULT 'submitted',
  `grade` int(11) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `submission_text` longtext DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignment_submissions`
--

INSERT INTO `assignment_submissions` (`id`, `assignment_id`, `student_id`, `file_path`, `submission_date`, `status`, `grade`, `feedback`, `submission_text`, `submitted_at`) VALUES
(1, 5, 15, '', '2025-09-13 21:27:35', 'submitted', NULL, NULL, 'Dobe', '2025-09-13 21:27:35'),
(2, 5, 7, '', '2025-09-13 21:39:49', 'submitted', NULL, NULL, 'Student submited', '2025-09-13 21:39:49');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent','late','excused') NOT NULL DEFAULT 'absent',
  `notes` text DEFAULT NULL,
  `marked_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `class_id`, `student_id`, `date`, `status`, `notes`, `marked_by`, `created_at`, `updated_at`) VALUES
(4, 2, 5, '2025-09-11', 'present', '', 2, '2025-09-10 19:54:32', '2025-09-10 19:54:32'),
(5, 1, 7, '2025-09-11', 'present', 'On time', 8, '2025-09-10 19:57:53', '2025-09-10 19:57:53'),
(7, 1, 7, '2025-09-10', 'absent', 'Sick leave', 8, '2025-09-10 19:57:53', '2025-09-10 19:57:53'),
(10, 1, 7, '2025-09-09', 'absent', 'Sick leave', 8, '2025-09-10 19:58:19', '2025-09-10 19:58:19'),
(12, 1, 10, '2025-09-10', 'present', 'Good engagement', 8, '2025-09-10 19:58:19', '2025-09-10 19:58:19'),
(14, 2, 7, '2025-09-11', 'present', 'Early arrival', 9, '2025-09-10 19:58:19', '2025-09-10 19:58:19'),
(15, 2, 10, '2025-09-11', 'absent', 'Family emergency', 9, '2025-09-10 19:58:19', '2025-09-10 19:58:19'),
(25, 1, 2, '2025-09-03', 'present', NULL, NULL, '2025-09-11 21:44:30', '2025-09-11 21:44:30'),
(28, 1, 2, '2025-09-10', 'present', NULL, NULL, '2025-09-11 21:44:30', '2025-09-11 21:44:30'),
(29, 1, 7, '2025-09-12', 'present', 'On time', 8, '2025-09-11 21:48:44', '2025-09-11 21:48:44'),
(37, 5, 7, '2025-09-13', 'absent', '', 16, '2025-09-13 16:36:11', '2025-09-13 17:01:59'),
(38, 5, 14, '2025-09-13', 'present', NULL, 16, '2025-09-13 16:36:11', '2025-09-13 16:36:11'),
(41, 5, 17, '2025-09-13', 'late', '', 16, '2025-09-13 18:45:37', '2025-09-13 18:45:52'),
(42, 4, 7, '2025-09-13', 'present', NULL, 9, '2025-09-13 20:59:30', '2025-09-13 20:59:30'),
(43, 4, 10, '2025-09-13', 'present', NULL, 9, '2025-09-13 20:59:30', '2025-09-13 20:59:30'),
(44, 1, 7, '2025-09-13', 'present', 'Now', 16, '2025-09-13 21:00:11', '2025-09-14 06:04:33'),
(45, 1, 10, '2025-09-13', 'present', NULL, 9, '2025-09-13 21:00:11', '2025-09-13 21:00:11');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_policies`
--

CREATE TABLE `attendance_policies` (
  `id` int(11) NOT NULL,
  `policy_name` varchar(100) NOT NULL,
  `min_attendance_percentage` decimal(5,2) DEFAULT 75.00,
  `late_threshold_minutes` int(11) DEFAULT 15,
  `excused_limit` int(11) DEFAULT 3,
  `policy_description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_policies`
--

INSERT INTO `attendance_policies` (`id`, `policy_name`, `min_attendance_percentage`, `late_threshold_minutes`, `excused_limit`, `policy_description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Default Policy', 75.00, 15, 3, 'Standard attendance policy requiring 75% attendance with maximum 3 excused absences', 1, '2025-09-10 19:54:32', '2025-09-10 19:54:32');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_settings`
--

CREATE TABLE `attendance_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_settings`
--

INSERT INTO `attendance_settings` (`id`, `setting_key`, `setting_value`, `description`, `updated_at`) VALUES
(1, 'auto_mark_absent', '1', 'Automatically mark students as absent if not marked within 24 hours', '2025-09-10 19:54:32'),
(2, 'late_grace_period', '15', 'Grace period in minutes before marking as late', '2025-09-10 19:54:32'),
(3, 'allow_retroactive_marking', '1', 'Allow teachers to mark attendance for past dates', '2025-09-10 19:54:32'),
(4, 'require_notes_for_override', '1', 'Require notes when admin overrides attendance', '2025-09-10 19:54:32');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` int(11) NOT NULL,
  `class_name` varchar(100) NOT NULL,
  `class_code` varchar(20) NOT NULL,
  `description` text DEFAULT NULL,
  `teacher_id` int(11) NOT NULL,
  `course_id` int(11) DEFAULT NULL,
  `semester` varchar(20) NOT NULL,
  `academic_year` year(4) NOT NULL,
  `schedule` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`schedule`)),
  `max_students` int(11) DEFAULT 30,
  `status` enum('active','inactive','completed') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `class_name`, `class_code`, `description`, `teacher_id`, `course_id`, `semester`, `academic_year`, `schedule`, `max_students`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Web Tech', 'CSE111', 'Taken By Our Respected Hamim Sir', 9, NULL, 'Summer', '2026', '{\"days\":[],\"start_time\":\"22:39\",\"end_time\":\"23:41\",\"room\":\"DS202\"}', 100, 'inactive', '2025-09-10 16:42:30', '2025-09-12 21:46:26'),
(3, 'Web Tech', 'CSE011', 'huu', 9, 1, 'Spring', '2026', '{\"days\":[],\"start_time\":\"\",\"end_time\":\"\",\"room\":\"\"}', 30, 'inactive', '2025-09-10 16:44:17', '2025-09-14 06:04:56'),
(4, 'Web Tech', 'WWWW', '222', 9, 4, 'Summer', '2026', '{\"days\":[\"Friday\"],\"start_time\":\"\",\"end_time\":\"\",\"room\":\"\"}', 30, 'active', '2025-09-10 16:48:20', '2025-09-13 21:02:53');

-- --------------------------------------------------------

--
-- Table structure for table `class_activities`
--

CREATE TABLE `class_activities` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity_type` enum('discussion','assignment','attendance','grade','announcement','admin_action') NOT NULL,
  `activity_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class_activities`
--

INSERT INTO `class_activities` (`id`, `class_id`, `user_id`, `activity_type`, `activity_description`, `created_at`) VALUES
(1, 1, 1, 'admin_action', 'Admin reviewed class settings', '2025-09-10 19:45:59'),
(2, 1, 2, 'discussion', 'Teacher posted new announcement', '2025-09-10 19:45:59'),
(3, 2, 3, 'assignment', 'Student submitted homework', '2025-09-10 19:45:59'),
(4, 4, 5, 'admin_action', 'Admin updated class settings: Status=inactive, Max Students=30', '2025-09-10 19:47:01'),
(5, 1, 5, 'admin_action', 'Admin suspended class', '2025-09-10 19:47:09'),
(6, 4, 5, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-10 19:47:23'),
(7, 3, 5, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-10 19:48:11'),
(8, 1, 5, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-10 19:48:32'),
(9, 4, 16, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-12 21:36:13'),
(10, 4, 16, 'admin_action', 'Admin updated class settings: Status=inactive, Max Students=30', '2025-09-12 21:36:33'),
(11, 3, 16, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-12 21:37:48'),
(12, 3, 16, 'admin_action', 'Admin updated class settings: Status=suspended, Max Students=30', '2025-09-12 21:42:13'),
(13, 3, 16, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-12 21:46:07'),
(14, 4, 16, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-12 21:46:21'),
(15, 1, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:46:26'),
(16, 3, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:46:29'),
(17, 4, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:46:32'),
(18, 4, 16, 'admin_action', 'Admin updated class settings: Status=inactive, Max Students=30', '2025-09-12 21:47:40'),
(19, 4, 16, 'admin_action', 'Admin activated class', '2025-09-12 21:47:45'),
(20, 4, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:52:35'),
(21, 4, 16, 'admin_action', 'Admin activated class', '2025-09-12 21:52:38'),
(22, 4, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:53:43'),
(23, 4, 16, 'admin_action', 'Admin activated class', '2025-09-12 21:54:10'),
(24, 4, 16, 'admin_action', 'Admin suspended class', '2025-09-12 21:54:20'),
(25, 4, 16, 'admin_action', 'Admin activated class', '2025-09-12 22:01:18'),
(26, 4, 16, 'admin_action', 'Admin updated class settings: Status=active, Max Students=30', '2025-09-13 20:53:22'),
(27, 4, 16, 'admin_action', 'Admin suspended class', '2025-09-13 20:53:30'),
(28, 3, 16, 'admin_action', 'Admin suspended class', '2025-09-14 06:04:56');

-- --------------------------------------------------------

--
-- Table structure for table `class_discussions`
--

CREATE TABLE `class_discussions` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `class_discussions`
--

INSERT INTO `class_discussions` (`id`, `class_id`, `user_id`, `message`, `created_at`) VALUES
(1, 1, 2, 'Welcome to our class! Please check the syllabus.', '2025-09-10 19:45:59'),
(2, 1, 3, 'Thank you for the warm welcome!', '2025-09-10 19:45:59'),
(3, 2, 2, 'Don\'t forget about tomorrow\'s quiz.', '2025-09-10 19:45:59');

-- --------------------------------------------------------

--
-- Table structure for table `content_materials`
--

CREATE TABLE `content_materials` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `class_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_size` int(11) DEFAULT NULL,
  `topic` varchar(255) DEFAULT NULL,
  `visibility` enum('public','private','scheduled') DEFAULT 'public',
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `content_materials`
--

INSERT INTO `content_materials` (`id`, `teacher_id`, `class_id`, `title`, `description`, `file_name`, `file_path`, `file_type`, `file_size`, `topic`, `visibility`, `available_from`, `available_until`, `created_at`, `updated_at`) VALUES
(1, 8, 1, 'Course Syllabus', 'Complete course outline and requirements', NULL, NULL, 'document', NULL, 'Week 1 - Introduction', 'public', NULL, NULL, '2025-09-11 17:49:47', '2025-09-11 17:49:47'),
(2, 8, 1, 'Lecture Notes Chapter 1', 'Introduction to the subject matter', NULL, NULL, 'document', NULL, 'Week 1 - Introduction', 'public', NULL, NULL, '2025-09-11 17:49:47', '2025-09-11 17:49:47'),
(3, 8, 1, 'Assignment 1', 'First homework assignment', NULL, NULL, 'document', NULL, 'Assignments', 'scheduled', NULL, NULL, '2025-09-11 17:49:47', '2025-09-11 17:49:47'),
(4, 8, 1, 'Course Syllabus', 'Complete course outline and requirements', NULL, NULL, 'document', NULL, 'Week 1 - Introduction', 'public', NULL, NULL, '2025-09-11 17:52:14', '2025-09-11 17:52:14'),
(5, 8, 1, 'Lecture Notes Chapter 1', 'Introduction to the subject matter', NULL, NULL, 'document', NULL, 'Week 1 - Introduction', 'public', NULL, NULL, '2025-09-11 17:52:14', '2025-09-11 17:52:14'),
(6, 8, 1, 'Assignment 1', 'First homework assignment', NULL, NULL, 'document', NULL, 'Assignments', 'scheduled', NULL, NULL, '2025-09-11 17:52:14', '2025-09-11 17:52:14'),
(7, 9, 0, 'HI', '', '', '', 'document', 0, '', 'public', NULL, NULL, '2025-09-11 22:42:12', '2025-09-11 22:42:12'),
(8, 9, 0, '', '', 'LAB 11.pptx', '../../../uploads/content/1757630662_LAB 11.pptx', 'pptx', 197501, '', 'public', NULL, NULL, '2025-09-11 22:44:22', '2025-09-11 22:44:22'),
(9, 9, 0, 'Book', '', '', '', 'document', 0, '', 'public', NULL, NULL, '2025-09-11 22:58:10', '2025-09-11 22:58:10');

-- --------------------------------------------------------

--
-- Table structure for table `content_topics`
--

CREATE TABLE `content_topics` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `class_id` int(11) DEFAULT NULL,
  `topic_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `content_topics`
--

INSERT INTO `content_topics` (`id`, `teacher_id`, `class_id`, `topic_name`, `description`, `sort_order`, `created_at`) VALUES
(1, 8, 1, 'Week 1 - Introduction', 'Course introduction and basics', 1, '2025-09-11 17:49:47'),
(2, 8, 1, 'Week 2 - Fundamentals', 'Core concepts and principles', 2, '2025-09-11 17:49:47'),
(3, 8, 1, 'Assignments', 'Homework and projects', 3, '2025-09-11 17:49:47'),
(4, 8, 1, 'Week 1 - Introduction', 'Course introduction and basics', 1, '2025-09-11 17:52:14'),
(5, 8, 1, 'Week 2 - Fundamentals', 'Core concepts and principles', 2, '2025-09-11 17:52:14'),
(6, 8, 1, 'Assignments', 'Homework and projects', 3, '2025-09-11 17:52:14');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(100) NOT NULL,
  `course_description` text DEFAULT NULL,
  `credits` int(11) DEFAULT 3,
  `department` varchar(50) DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `academic_year` varchar(10) DEFAULT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `status` enum('active','inactive','archived') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `course_code`, `course_name`, `course_description`, `credits`, `department`, `semester`, `academic_year`, `teacher_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'CSE101', 'Introduction to Computer Science', 'Basic concepts of programming and computer science fundamentals', 3, 'Computer Science', 'Fall', '2025', NULL, 'active', '2025-09-10 15:54:36', '2025-09-10 15:54:36'),
(2, 'CSE001', 'Math', 'sdhudhrsu', 3, 'Computer Science', 'Summer', '2026', NULL, 'active', '2025-09-10 15:56:49', '2025-09-10 15:56:49'),
(3, 'WW', 'rrrrrrr', 'rrrrrrrrr', 3, 'Computer Science', 'Spring', '2026', 11, 'active', '2025-09-10 16:07:56', '2025-09-10 16:07:56'),
(4, 'CSC101', 'Operating System', 'Kali Linux', 3, 'Computer Science', 'Summer', '2026', 9, 'active', '2025-09-10 20:07:47', '2025-09-10 20:07:47'),
(5, 'MATH001', 'Integral Calculus', 'mathematics', 3, 'Computer Science', 'Summer', '2025', 11, 'active', '2025-09-11 17:04:06', '2025-09-11 17:04:06');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `enrollment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('enrolled','dropped','completed') DEFAULT 'enrolled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `class_id`, `student_id`, `enrollment_date`, `status`) VALUES
(1, 4, 7, '2025-09-10 17:08:00', 'enrolled'),
(2, 4, 10, '2025-09-11 16:54:01', 'enrolled'),
(3, 1, 7, '2025-09-11 22:56:45', 'enrolled'),
(4, 1, 10, '2025-09-11 22:56:45', 'enrolled'),
(5, 4, 14, '2025-09-11 23:03:15', 'enrolled'),
(6, 4, 13, '2025-09-11 23:03:19', 'enrolled'),
(7, 4, 15, '2025-09-13 21:03:09', 'enrolled'),
(8, 3, 7, '2025-09-13 21:59:47', 'enrolled'),
(9, 3, 10, '2025-09-13 21:59:48', 'enrolled'),
(10, 3, 15, '2025-09-13 21:59:51', 'enrolled');

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `class_id` int(11) NOT NULL,
  `assignment_id` int(10) UNSIGNED DEFAULT NULL,
  `marks` decimal(5,2) NOT NULL,
  `grade` varchar(5) NOT NULL,
  `assessment_type` enum('assignment','quiz','exam','project','midterm','final','other') NOT NULL,
  `feedback` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grades`
--

INSERT INTO `grades` (`id`, `student_id`, `class_id`, `assignment_id`, `marks`, `grade`, `assessment_type`, `feedback`, `created_at`, `updated_at`) VALUES
(9, 7, 5, NULL, 85.00, 'A', 'assignment', NULL, '2025-09-13 14:00:10', '2025-09-13 18:44:36'),
(10, 14, 5, NULL, 87.00, 'A', '', NULL, '2025-09-13 14:00:10', '2025-09-13 14:00:10'),
(11, 7, 5, NULL, 83.00, 'B+', 'midterm', NULL, '2025-09-13 14:09:02', '2025-09-13 15:41:49'),
(12, 14, 5, NULL, 86.00, 'A', 'final', NULL, '2025-09-13 14:09:02', '2025-09-13 14:09:02'),
(13, 7, 5, NULL, 80.00, 'B+', 'midterm', NULL, '2025-09-13 18:43:11', '2025-09-13 18:43:11'),
(14, 14, 5, NULL, 70.00, 'C+', 'midterm', NULL, '2025-09-13 18:43:11', '2025-09-13 18:43:11'),
(15, 17, 5, NULL, 90.00, 'A+', 'midterm', NULL, '2025-09-13 18:43:11', '2025-09-13 18:43:11'),
(16, 7, 4, NULL, 100.00, 'A+', 'assignment', NULL, '2025-09-13 21:11:28', '2025-09-13 21:51:12'),
(17, 10, 4, NULL, 100.00, 'A+', 'assignment', NULL, '2025-09-13 21:11:28', '2025-09-13 21:11:28'),
(18, 15, 4, NULL, 50.00, 'D', 'midterm', NULL, '2025-09-13 21:11:28', '2025-09-13 21:11:28');

-- --------------------------------------------------------

--
-- Table structure for table `student_details`
--

CREATE TABLE `student_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `student_id` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teacher_details`
--

CREATE TABLE `teacher_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `subjects` text DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` enum('student','teacher','admin') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `password`, `user_type`, `created_at`, `updated_at`, `status`) VALUES
(7, 'Nur', 'Alam', '22-47888-2@aiub.edu', '$2y$10$3hJTTeB8lIy1a5gp1XHD8eF.EwivVDI7NmvVDSSln/O3rjtpZDUwy', 'student', '2025-09-07 19:41:51', '2025-09-07 19:41:51', 'active'),
(8, 'Sadat', 'Tahmid', 'sadat.tahmid@aiub.edu', '$2y$10$sePb6LkVABmFbTt8adspmut/pqQ1mKimt3Nf/GtlrL6niHCSd3I6m', 'teacher', '2025-09-07 19:43:04', '2025-09-07 19:43:04', 'active'),
(9, 'Tahmid', 'Sadat', 'tahmid.sadat@aiub.edu', '$2y$10$uvyNj627qeTLk3VnFppIkuNGIkMvPoCazrUJ2/WG4gTCYpLjI./m6', 'teacher', '2025-09-07 19:44:49', '2025-09-07 19:44:49', 'active'),
(10, 'Nur', 'Alam', '22-47391-2@aiub.edu', '$2y$10$yuVoN/E0Phelnw.tIYeDfufbhM48d37AOLzLmmKPb7AM7o0Ui3S6u', 'student', '2025-09-08 18:21:22', '2025-09-08 18:21:22', 'active'),
(11, 'Naved', 'a', 'naved.a@aiub.edu', '$2y$10$fgSAJApIKw6hyHs//rVXquWZJ9F1sNuylv4eToJ5ckedaymrdrrqq', 'teacher', '2025-09-10 15:36:46', '2025-09-10 15:36:46', 'active'),
(15, 'Naved', 'Akhter', '25-0001-2@aiub.edu', '$2y$10$5rIRejsT/ZF9w/XcNWO0F.zRa79D.Ri3aZW4/xo3wPlGMGKWlhId2', 'student', '2025-09-12 20:54:46', '2025-09-12 20:54:46', 'active'),
(16, 'Admin', 'User', 'admin@aiub.edu', '$2y$10$QThAmZmnmQnNlhSimx10UekTxXMMPWRWu0y6GZuLKIAOcBwkhb3/K', 'admin', '2025-09-12 21:28:26', '2025-09-12 21:28:26', 'active'),
(17, 'John', 'doe', 'john.doe@aiub.edu', '$2y$10$md46hc1h9fhnLlpNyCncUeknhDN5sDU.SUndf/nRRW3Zqtur4C6yO', 'teacher', '2025-09-14 06:02:48', '2025-09-14 06:02:48', 'active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_assignment_teacher` (`teacher_id`),
  ADD KEY `fk_assignment_class` (`class_id`);

--
-- Indexes for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_assignment` (`assignment_id`),
  ADD KEY `idx_student` (`student_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_attendance` (`class_id`,`student_id`,`date`);

--
-- Indexes for table `attendance_policies`
--
ALTER TABLE `attendance_policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance_settings`
--
ALTER TABLE `attendance_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `class_code` (`class_code`);

--
-- Indexes for table `class_activities`
--
ALTER TABLE `class_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `class_discussions`
--
ALTER TABLE `class_discussions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_materials`
--
ALTER TABLE `content_materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_topics`
--
ALTER TABLE `content_topics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `course_code` (`course_code`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_enrollment` (`class_id`,`student_id`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_grade_student` (`student_id`),
  ADD KEY `fk_grade_class` (`class_id`),
  ADD KEY `fk_grade_assignment` (`assignment_id`);

--
-- Indexes for table `student_details`
--
ALTER TABLE `student_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `teacher_details`
--
ALTER TABLE `teacher_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `attendance_policies`
--
ALTER TABLE `attendance_policies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attendance_settings`
--
ALTER TABLE `attendance_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `class_activities`
--
ALTER TABLE `class_activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `class_discussions`
--
ALTER TABLE `class_discussions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `content_materials`
--
ALTER TABLE `content_materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `content_topics`
--
ALTER TABLE `content_topics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `student_details`
--
ALTER TABLE `student_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `teacher_details`
--
ALTER TABLE `teacher_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `fk_assignment_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_assignment_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_details`
--
ALTER TABLE `student_details`
  ADD CONSTRAINT `student_details_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teacher_details`
--
ALTER TABLE `teacher_details`
  ADD CONSTRAINT `teacher_details_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
