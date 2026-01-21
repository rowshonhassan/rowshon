-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 20, 2026 at 07:56 PM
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
-- Database: `pet_rescue`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointment_history`
--

CREATE TABLE `appointment_history` (
  `id` int(11) NOT NULL,
  `vet_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `slot_datetime` datetime NOT NULL,
  `pet_type` varchar(100) DEFAULT NULL,
  `pet_age` varchar(50) DEFAULT NULL,
  `detail1` text DEFAULT NULL,
  `detail2` text DEFAULT NULL,
  `detail3` text DEFAULT NULL,
  `detail4` text DEFAULT NULL,
  `detail5` text DEFAULT NULL,
  `detail6` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_history`
--

INSERT INTO `appointment_history` (`id`, `vet_id`, `member_id`, `slot_datetime`, `pet_type`, `pet_age`, `detail1`, `detail2`, `detail3`, `detail4`, `detail5`, `detail6`, `created_at`) VALUES
(1, 6, 1, '2025-06-22 04:41:00', 'cat', '2', 'a', 'a', 'a', 'a', 'a', 'a', '2025-06-21 22:42:57'),
(2, 6, 1, '2025-06-22 04:45:00', 'cat', '2', 'a', 'a', 'a', 'a', 'a', 'a', '2025-06-21 22:45:12'),
(3, 6, 1, '2025-06-22 05:13:00', 'cat', '2', 'as', 'a', 'a', 'a', 'a', 'a', '2025-06-21 23:13:07'),
(4, 6, 1, '2025-06-22 05:16:00', 'cat', '2', 'a', 'a', 'a', 'a', 'a', 'a', '2025-06-21 23:16:06'),
(5, 6, 1, '2025-06-22 05:22:00', 'cat', '2', 'a', 'a', 'a', 'a', 'a', 'a', '2025-06-21 23:26:22'),
(6, 5, 1, '2025-06-28 15:02:00', 'cat', '1', 'aaaa', 'aa', 'aa', 'aa', 'aa', 'aaa', '2025-06-28 09:07:47'),
(7, 5, 1, '2025-06-28 19:04:00', 'cat', '2', 'aa', 'aa', 'aa', 'aaa', 'aa', 'aa', '2025-06-28 13:04:34'),
(8, 5, 1, '2025-06-28 18:48:00', 'cat', '1', '2', 'aa', 'aa', 'aa', 'aa', 'aa', '2025-06-29 06:30:12'),
(9, 5, 1, '2025-06-29 12:32:00', 'cat', '2', 'aa', 'aa', 'aaa', 'aa', 'aaa', 'aaa', '2025-06-29 07:04:31'),
(10, 5, 1, '2025-06-29 13:06:00', 'cat', '2', 'aa', 'aa', 'aaa', 'aa', 'aaa', 'aaa', '2025-06-29 12:06:16');

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `id` int(11) NOT NULL,
  `report_id` int(11) DEFAULT NULL,
  `volunteer_id` int(11) DEFAULT NULL,
  `action_taken` text DEFAULT NULL,
  `suggestion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `slot_id` int(11) DEFAULT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pet_profiles`
--

CREATE TABLE `pet_profiles` (
  `id` int(11) NOT NULL,
  `pet_name` varchar(50) DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `breed` varchar(50) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `image_path` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pet_profiles`
--

INSERT INTO `pet_profiles` (`id`, `pet_name`, `color`, `gender`, `breed`, `weight`, `image_path`, `email`, `created_at`, `updated_at`) VALUES
(1, 'Kiko', 'Brown', 'Male', 'American ', 22, 'uploads/closeup-shot-beautiful-ginger-domestic-kitten-sitting-white-surface_copy_500x400_1-Photoroom', 'bb@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(2, 'Kiko', 'Brown', 'Male', 'American ', 44, 'uploads/closeup-shot-beautiful-ginger-domestic-kitten-sitting-white-surface_copy_500x400_1.jpg', 'mehrabmahmoodrishad0744@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(3, 'sabir', 'Brown', 'Male', 'American ', 99, 'uploads/closeup-shot-beautiful-ginger-domestic-kitten-sitting-white-surface_copy_500x400_1.jpg', 'najmus.sabir@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(4, 'sabir', 'Brown', 'Male', 'American ', 99, 'uploads/closeup-shot-beautiful-ginger-domestic-kitten-sitting-white-surface_copy_500x400_1.jpg', 'najmus.sabir@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(5, 'Kiko', 'Brown', 'Male', 'American ', 23, 'uploads/closeup-shot-beautiful-ginger-domestic-kitten-sitting-white-surface_copy_500x400_1-Photoroom', 'mmr1@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(6, 'Kiko', 'Brown', 'Female', 'American ', 22, 'uploads/cat-1_900x660 1.png', 'rifatahmed@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(7, 'Rifat', 'Brown', 'Female', 'American ', 2222, 'uploads/cat-1_900x660 1.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(8, 'Rifat', 'Brown', 'Female', 'American ', 2222, 'uploads/cat-1_900x660 1.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(9, 'sabir', 'Brown', 'Male', 'American ', 22, 'uploads/Group 96689.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(10, 'sabir', 'Brown', 'Male', 'American ', 22, 'uploads/Group 96689.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(11, 'Kiko', 'Brown', 'Male', 'American', 22, 'uploads/images.jpeg', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(12, 'cat', 'gold', 'Male', 'gold', 22, 'uploads/cat-1_900x660 1.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(13, 'cat', 'gold', 'Male', 'gold', 22, 'uploads/cat-1_900x660 1.png', NULL, '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(14, 'cat', 'gold', 'Male', 'gold', 11, 'uploads/Group 96689.png', 'rifat@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(15, 'cat', 'gold', 'Male', 'gold', 11, 'uploads/Group 96689.png', 'rifat@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(16, 'cat', 'gold', 'Male', 'gold', 111, 'uploads/golden-retriever-puppy-sitting-british-shorthair_191971-15189 1.png', 'rifatahmed11@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(17, 'cat', 'gold', 'Male', 'gold', 111, 'uploads/golden-retriever-puppy-sitting-british-shorthair_191971-15189 1.png', 'rifatahmed11@gmail.com', '2025-09-21 14:38:34', '2025-09-21 14:38:34'),
(18, 'cat', 'gold', 'Female', 'gold', 12, 'uploads/golden-retriever-puppy-sitting-british-shorthair_191971-15189 1.png', 'sifat@gmail.com', '2025-09-21 14:41:24', '2025-09-21 14:41:24'),
(19, 'cat', 'gold', 'Female', 'gold', 9, 'uploads/golden-retriever-puppy-sitting-british-shorthair_191971-15189 1.png', 'MdEunus@gmail.com', '2025-09-21 14:58:01', '2025-09-21 14:58:01'),
(20, 'mini(cat)', 'gold', 'Male', 'gold', 11, 'uploads/cat-1_900x660 1.png', 'sabir@gmail.com', '2025-09-21 15:01:23', '2025-09-21 15:11:01'),
(21, 'cat', 'write', 'Male', 'gold', 9, 'uploads/golden-retriever-puppy-sitting-british-shorthair_191971-15189 1.png', 'rr@gmail.com', '2025-09-30 13:19:27', '2025-09-30 13:19:27');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','on_the_way','saved') DEFAULT 'pending',
  `volunteer_id` int(11) DEFAULT NULL,
  `saved_by` int(11) DEFAULT NULL,
  `feedback` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `user_id`, `description`, `latitude`, `longitude`, `photo_path`, `created_at`, `status`, `volunteer_id`, `saved_by`, `feedback`) VALUES
(24, 1, 'sasda', 23.798872333803832, 90.44956316026568, 'uploads/1749843905_684c7fc180407.png', '2025-06-13 19:45:05', 'saved', 2, 2, NULL),
(25, 4, 'adssdzfd', 23.779689768750284, 90.38074493408203, 'uploads/1749844123_684c809b65693.png', '2025-06-13 19:48:43', 'saved', 2, 2, NULL),
(26, 1, 'hgffhdx', 23.792769464446415, 90.35456447290042, 'uploads/1749845019_684c841b29e64.png', '2025-06-13 20:03:39', 'saved', NULL, 14, NULL),
(27, 1, 'a bird is in danger', 23.779689768750284, 90.38074493408203, 'uploads/1749898771_684d5613429ec.png', '2025-06-14 10:59:31', 'saved', 2, 2, NULL),
(28, 1, 'afcsafa', 23.797910674481976, 90.44970989227295, 'uploads/1749901546_684d60ea9f9f9.png', '2025-06-14 11:45:46', 'saved', NULL, 3, NULL),
(29, 1, 'as,nsajfnb', 23.82292378358851, 90.33636836694339, 'uploads/1749901562_684d60faa993f.png', '2025-06-14 11:46:02', 'saved', 2, 2, NULL),
(30, 1, 'dsfsfsagfa', 23.836229065751827, 90.54553985595703, 'uploads/1749901572_684d6104a4aa0.png', '2025-06-14 11:46:12', 'saved', 2, 2, NULL),
(31, 1, 'a dog is in denger', 23.794396280517784, 90.44964551925659, 'uploads/1749966778_684e5fba72b45.png', '2025-06-15 05:52:58', 'saved', 2, 2, NULL),
(32, 1, 'sadsa', 23.725118506539854, 90.49192611694339, 'uploads/1750540665_68572179209f6.png', '2025-06-21 21:17:45', 'saved', NULL, 14, NULL),
(33, 1, 'a wonded animal', 23.806581093285274, 90.59441538391847, 'uploads/1751116028_685fe8fc9ccd8.png', '2025-06-28 13:07:08', 'saved', 12, 12, NULL),
(34, 1, 'an wonded animal', 23.84515899907152, 90.4887584104004, 'uploads/1751178283_6860dc2bcccad.jpeg', '2025-06-29 06:24:43', 'saved', 3, 3, NULL),
(35, 13, 'At United International University area, there is a dog is infected with disease called \"X\";', 23.79705817521699, 90.44961557777354, 'uploads/1751197016_6861255845921.jpeg', '2025-06-29 11:36:56', 'saved', NULL, 14, NULL),
(36, 34, 'sa', 23.80024836103833, 90.39344558715823, 'uploads/1768899067_696f41fb7cf7a.jpg', '2026-01-20 08:51:07', 'saved', 2, 2, NULL),
(37, 34, '1st', 23.8128471423654, 90.43258438110354, 'uploads/1768900284_696f46bc0ebcb.jpg', '2026-01-20 09:11:24', 'saved', 37, 37, NULL),
(38, 34, '2nd', 23.792709121357824, 90.4250312805176, 'uploads/1768901052_696f49bcbe32d.jpeg', '2026-01-20 09:24:12', 'saved', 2, 2, NULL),
(39, 34, '3rd', 23.804646048807314, 90.42056808471682, 'uploads/1768901642_696f4c0a66d32.jpeg', '2026-01-20 09:34:02', 'saved', 2, 2, NULL),
(40, 34, '2142', 23.813755071204675, 90.41061172485354, 'uploads/1768901729_696f4c617078b.jpg', '2026-01-20 09:35:29', 'saved', 2, 2, NULL),
(41, 34, 'dsfa', 23.81301891317335, 90.41576156616213, 'uploads/1768903540_696f5374bb1db.jpeg', '2026-01-20 10:05:40', 'saved', 2, 2, NULL),
(42, 34, 'asdf', 23.8107171654662, 90.39516220092776, 'uploads/1768931698_696fc17219bac.png', '2026-01-20 17:54:58', 'saved', 37, 37, NULL),
(43, 34, 'koi tui', 23.815693600717253, 90.39928207397463, 'uploads/1768935259_696fcf5b1edba.png', '2026-01-20 18:54:19', 'pending', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `report_feedback`
--

CREATE TABLE `report_feedback` (
  `id` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `volunteer_id` int(11) NOT NULL,
  `feedback` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `report_feedback`
--

INSERT INTO `report_feedback` (`id`, `report_id`, `volunteer_id`, `feedback`, `created_at`) VALUES
(1, 41, 2, 'Zzx', '2026-01-20 16:17:38'),
(2, 41, 2, 'asdf', '2026-01-20 16:23:45'),
(3, 41, 2, 'Akhon dilam', '2026-01-20 16:24:16'),
(4, 42, 37, 'dsaf', '2026-01-20 23:55:22'),
(5, 42, 37, 'dilam feedback', '2026-01-21 00:13:11'),
(6, 42, 37, 'tui mor', '2026-01-21 00:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `report_reads`
--

CREATE TABLE `report_reads` (
  `id` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `volunteer_id` int(11) NOT NULL,
  `read_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slot_requests`
--

CREATE TABLE `slot_requests` (
  `id` int(11) NOT NULL,
  `member_id` int(11) DEFAULT NULL,
  `slot_id` int(11) DEFAULT NULL,
  `pet_type` varchar(50) DEFAULT NULL,
  `pet_age` int(11) DEFAULT NULL,
  `detail1` text DEFAULT NULL,
  `detail2` text DEFAULT NULL,
  `detail3` text DEFAULT NULL,
  `detail4` text DEFAULT NULL,
  `detail5` text DEFAULT NULL,
  `detail6` text DEFAULT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `slot_requests`
--

INSERT INTO `slot_requests` (`id`, `member_id`, `slot_id`, `pet_type`, `pet_age`, `detail1`, `detail2`, `detail3`, `detail4`, `detail5`, `detail6`, `status`, `created_at`) VALUES
(2, 1, 1, 'cat', 2, '123', 'wsafa', 'aaw', 'awerw', 'awew', 'ater', 'accepted', '2025-06-21 20:14:33'),
(17, 1, 20, 'cat', 2, '1', 'a', 'a', 'a', 'a', 'a', 'accepted', '2025-06-21 23:26:47'),
(22, 4, 25, 'cat', 2, 'aaa', 'aaaaa', 'aaa', 'aaa', 'aaa', 'aa', 'accepted', '2025-06-28 10:53:22'),
(28, 13, 20, 'Dog', 2, 'Leg Injury', 'Bleeding', NULL, NULL, NULL, NULL, 'pending', '2025-06-29 11:58:00'),
(29, 13, 20, 'Dog', 2, 'Leg Injury', 'Bleeding', 'Red', 'Skin ', 'Bone', 'Disgusting', 'pending', '2025-06-29 11:59:02'),
(30, 13, 30, 'Rebbit', 1, 'X', 'Y', 'Z', 'A', 'B', 'C', 'accepted', '2025-06-29 12:08:30'),
(31, 13, 31, 'Dog', 1, 'ew', 'ewqe', 'wqewq', 'wqe', 'qweqw', 'qwewq', 'pending', '2025-06-29 12:11:19'),
(32, 13, 33, 'Dog', 0, 'f', 'f', 'f', 'f', 'f', 'f', 'accepted', '2025-06-29 12:18:41'),
(33, 13, 33, 'f', 6, '1', 'd', 'f', 'd', 'f', 't', 'rejected', '2025-06-29 12:19:28');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('member','volunteer','vet') NOT NULL,
  `profile_pic` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `profile_pic`, `created_at`, `updated_at`) VALUES
(1, 'sajjad', 'sajju123@gmil.com', '$2y$10$426LxyOkYtNTGGKFy.VMOOCmmuOom011KXckmwANu2JEOm4QeAr6C', 'member', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(2, 'alamin', 'alamin@gmail.com', '$2y$10$ZjOa1qrs0uA4eiLVbkXIse.PtclettTDWjpFZplL1YJFFMvJgpzHq', 'volunteer', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(3, 'arman', 'arman@gmail.com', '$2y$10$oR6pkMZSEw3QgmS9RXAHTOvhHDXO4Dlw4if0xgMvT/wlcTY20OWvy', 'volunteer', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(4, 'sajjad', 'sazzu787898@gmail.com', '$2y$10$ISlQXCichmabsNq2w/o72uRhEk0o0.KF7B8mAZSNhAaJBkQhAdq02', 'member', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(5, 'najmus', 'najmus@gmail.com', '$2y$10$PubG7JHuAqusoNHMnbkvIeb279eZFZEUo0O1E4srFPRyeCuM4CglO', 'vet', 'uploads/1750526068_portrait-3d-male-doctor.jpg', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(6, 'rifat', 'rifat@gmail.com', '$2y$10$E1f/ww08ki8CDxxISFwYZOhDOAbIC9rM0o7DWEfGkvA6wC1S8ATU.', 'vet', 'uploads/1750537976_portrait-3d-male-doctor.jpg', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(7, 'rudro', 'rudro@gmail.com', '$2y$10$YcMMwmIKIIvrdAqOBzB.uea9wai8.NbUseAzX1Eod7VY.RyfZghSG', 'vet', 'uploads/1751105077_Ellipse 1.png', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(8, 'rifat', 'rifatahmed@gmail.com', '$2y$10$907qXCTkheGU2K/GnuEC4e/aQbWWeEODf8lI9q/wduIlNMSXwWJrC', 'vet', 'uploads/1751110543_Rectangle 2.png', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(9, 'rifat', 'mr@gmail.com', '$2y$10$XMLeDcthIPdXDbaDkL3i/O13Z6iay3VjjBA9T2q9HussabumsTYEu', 'member', 'uploads/1751110609_Mask Group.png', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(11, 'rifat', 'mr2@gmail.com', '$2y$10$BVZ6QY/0O86eOMoMKBQ/HuSbpqalZL7zmgKojCpRvvbDZz4R2DL8S', 'member', 'uploads/1751111172_Rectangle 2.png', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(12, 'alamin', 'alu@gmail.com', '$2y$10$TvLQuahCrsW3ZK4WloY32u5TCB8/TgGWQsvtF2sCm/hUAhl/1imI6', 'volunteer', 'uploads/1751115946_Ellipse 1.png', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(13, 'Sabir', 's@gmail.com', '$2y$10$9GEY28Dl7TV/u1Rm28w2lOiQZLjaMtV8nzzjUTocuKixWa1N4JiHC', 'member', 'uploads/1751194671_images.jpeg', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(14, 'Najmus', 'n@gmail.com', '$2y$10$.hYvSk/AWIhy3A/JKeXvgemuS4yifs8K3y/COsHeIWnXlfI.OEoH.', 'volunteer', 'uploads/1751197271_images.jpeg', '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(15, 'Rifat ahmed', 'rifatahmed1@gmail.com', '$2y$10$ywgkEjLaZXlpa2MyKOh1AeGBmkcCRDL5RSncfjy6Y5pG843/cSaOq', 'member', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(18, 'ff', 'rifatahmed19@gmail.com', '$2y$10$qNQ/AWNNFyWwym2aSUrEieGcSu/Km/dB9.2f6cPZP4AI8KnJ6bFGK', 'member', NULL, '2025-09-20 14:19:24', '2025-09-21 14:40:27'),
(22, 'Md. Eunus', 'rifatahmed1911@gmail.com', '$2y$10$NUJFnP4csdimF3S68H/LBeP7.YYx3SlqaizK/JNu6SoSIzoEmAWM.', 'member', 'uploads/1758378418_Ellipse 1.png', '2025-09-20 14:26:58', '2025-09-21 14:40:27'),
(23, 'new', 'rifatahmed1933@gmail.com', '$2y$10$AqWHj8/gzYbcDFgHI03/LezJY6r9ig0hQKaMiSLkYgtm8U5CQXJsK', 'member', 'uploads/1758379414_Ellipse 1.png', '2025-09-20 14:43:34', '2025-09-21 14:40:27'),
(24, 'news', 'rifatahmed19331@gmail.com', '$2y$10$0Kpm7lcOUWQgt0fLRPZ9o.taKspy54lYZ37CCZa0Gm.HakngvZljW', 'member', 'uploads/1758379609_Ellipse 1.png', '2025-09-20 14:46:49', '2025-09-21 14:40:27'),
(25, 'newss', 'rifatahmed193311@gmail.com', '$2y$10$T5rlrji4InRcH0OyFfQNU.ypf0lqnIQO08E.KrJDZ.tcy77dz/8mG', 'member', 'uploads/1758379678_Ellipse 1.png', '2025-09-20 14:47:58', '2025-09-21 14:40:27'),
(26, 'Md. Eunus', 'rifatahmed194@gmail.com', '$2y$10$VLFXuhksZ2R4L.zc4U.U7Ozt2ClAILo3S9yLEiR6bjIAapKW6yaCu', 'member', 'uploads/1758464340_Ellipse 1.png', '2025-09-21 14:19:00', '2025-09-21 14:40:27'),
(27, 'Rifat ahmed', 'sifat@gmail.com', '$2y$10$5Uizd.m11B82jpxsvtl6zukbF1coYZTNQ9lgQ9RqdCgoIfhitiQ86', 'member', 'uploads/1758464917_Ellipse 1.png', '2025-09-21 14:28:37', '2025-09-21 14:40:27'),
(28, 'test', 'test@gmail.com', '$2y$10$wzREYfGnza4yEIrN8mPNLuBaaX8EvX9UYWABVaIU8cud9oUXMujvu', 'member', 'uploads/1758465118_Ellipse 1.png', '2025-09-21 14:31:58', '2025-09-21 14:40:27'),
(29, 'Md. Eunus', 'MdEunus@gmail.com', '$2y$10$gaq7chT5AJas8aIndcrdmOpU25QsHRUyKSiiU9AAoSKhpwRPGEKri', 'member', 'uploads/1758466503_animal-shelter 3.png', '2025-09-21 14:55:03', '2025-09-21 14:55:03'),
(30, 'sabir', 'sabir@gmail.com', '$2y$10$XJLCDwAvWXj8z5Q7BuMQWe7ZNtTS2KpFtlkxxjOacxhczr2CJYz9.', 'member', 'uploads/1758466830_facebook.png', '2025-09-21 15:00:30', '2025-09-21 15:00:30'),
(31, 'Md. Eunus', 'MdEunus11@gmail.com', '$2y$10$sFC/D2cD1oVUoQnR292IRe.eYmRALH.wW7.wNiB7tTyzVLh4bycS6', 'volunteer', 'uploads/1758466976_Ellipse 1.png', '2025-09-21 15:02:56', '2025-09-21 15:02:56'),
(32, 'rr', 'rr@gmail.com', '$2y$10$kVo4fS4y4cCP8zzcaU1.U.on82abog2uJWfMvOZShZ6sU/HbA0xBu', 'member', 'uploads/1759238301_1st.png', '2025-09-30 13:18:21', '2025-09-30 13:18:21'),
(33, 'rrr', 'rifatr@gmail.com', '$2y$10$2yAgwp8mynCu1pvjQ6/CYOFDFdW7cJaV1L0.jxEv3mn61ZN/h4ngy', 'member', 'uploads/1759238661_Ellipse 1.png', '2025-09-30 13:24:21', '2025-09-30 13:24:21'),
(34, 'rudro', 'misu02@gmail.com', '$2y$10$zRTf86kjnWcS58jc3Sy.H..SZyu7SERovg6VfaYLZVz8mUJPgeNTa', 'member', NULL, '2026-01-11 06:00:54', '2026-01-11 06:00:54'),
(35, 'rowshonhassan', 'v1@gmail.com', '$2y$10$W2wu9.Gc6R3I.RA97aGLP.rUA13n6RSL/dsgpffzM7fYFoEoh7HSq', 'volunteer', NULL, '2026-01-11 06:03:42', '2026-01-11 06:03:42'),
(36, 'rowshonhassan', 'misu01@gmail.com', '$2y$10$SCKJtA5QkCsMBNPpHFZ3LuOezHR4.O9uHfQBDJ10YBuZKXdtOE/h2', 'member', NULL, '2026-01-20 08:03:07', '2026-01-20 08:03:07'),
(37, 'v5', 'v5@gmail.com', '$2y$10$EBpMKVlCvfGL7BI7uswApeqVv6qzQm/cdTWkUcnwHtnCoM4rUmAHC', 'volunteer', NULL, '2026-01-20 09:18:39', '2026-01-20 09:18:39');

-- --------------------------------------------------------

--
-- Table structure for table `vet_slots`
--

CREATE TABLE `vet_slots` (
  `id` int(11) NOT NULL,
  `vet_id` int(11) DEFAULT NULL,
  `slot_datetime` datetime DEFAULT NULL,
  `status` enum('available','booked') DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `call_status` varchar(20) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vet_slots`
--

INSERT INTO `vet_slots` (`id`, `vet_id`, `slot_datetime`, `status`, `created_at`, `call_status`) VALUES
(20, 6, '2025-06-22 05:27:00', 'available', '2025-06-21 23:26:32', 'pending'),
(24, 7, '2025-06-29 16:11:00', 'available', '2025-06-28 10:06:08', 'pending'),
(25, 7, '2025-06-28 16:55:00', 'available', '2025-06-28 10:53:02', 'pending'),
(30, 5, '2025-06-30 18:07:00', 'booked', '2025-06-29 12:06:44', 'pending'),
(31, 5, '2025-06-29 18:12:00', 'available', '2025-06-29 12:10:46', 'started'),
(32, 5, '2025-06-29 18:15:00', 'available', '2025-06-29 12:10:46', 'pending'),
(33, 5, '2025-06-29 17:20:00', 'available', '2025-06-29 12:17:43', 'started');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment_history`
--
ALTER TABLE `appointment_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pet_profiles`
--
ALTER TABLE `pet_profiles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `volunteer_id` (`volunteer_id`);

--
-- Indexes for table `report_feedback`
--
ALTER TABLE `report_feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `report_reads`
--
ALTER TABLE `report_reads`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `report_id` (`report_id`,`volunteer_id`),
  ADD KEY `volunteer_id` (`volunteer_id`);

--
-- Indexes for table `slot_requests`
--
ALTER TABLE `slot_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `vet_slots`
--
ALTER TABLE `vet_slots`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment_history`
--
ALTER TABLE `appointment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pet_profiles`
--
ALTER TABLE `pet_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `report_feedback`
--
ALTER TABLE `report_feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `report_reads`
--
ALTER TABLE `report_reads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slot_requests`
--
ALTER TABLE `slot_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `vet_slots`
--
ALTER TABLE `vet_slots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`volunteer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `report_reads`
--
ALTER TABLE `report_reads`
  ADD CONSTRAINT `report_reads_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `report_reads_ibfk_2` FOREIGN KEY (`volunteer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
