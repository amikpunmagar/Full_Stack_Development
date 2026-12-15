-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 15, 2026 at 04:34 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cs4s260095`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `image_alt` varchar(150) DEFAULT NULL,
  `length_weeks` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `level_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `title`, `description`, `image_url`, `image_alt`, `length_weeks`, `subject_id`, `level_id`) VALUES
(1, 'Web Development', 'Learn the basics of HTML and CSS to create your own websites.', 'https://images.unsplash.com/photo-1763568258338-94886e7533ab?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Computer screen showing programming code', 6, 1, 1),
(2, 'Computer Science', 'Understand computer fundamentals, technology and programming concepts.', 'https://images.unsplash.com/photo-1740131618025-43c0ad919563?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Computer and keyboard on a study desk', 8, 2, 2),
(3, 'Academic Skills', 'Improve your research, reading, writing and study skills.', 'https://images.unsplash.com/photo-1762275193981-6fcbd5343c88?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', 'Books arranged on library shelves', 4, 3, 1),
(4, 'Database Design', 'Learn how to design tables and write SQL queries.', NULL, NULL, 5, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `course_resource`
--

CREATE TABLE `course_resource` (
  `course_id` int(11) NOT NULL,
  `resource_id` int(11) NOT NULL,
  `study_note` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `course_resource`
--

INSERT INTO `course_resource` (`course_id`, `resource_id`, `study_note`) VALUES
(1, 1, 'Start with the HTML and CSS tutorials'),
(1, 2, 'Use as a reference'),
(1, 4, 'Watch website-building tutorials'),
(2, 3, 'Try the computing lessons'),
(2, 4, 'Watch concept explanations'),
(3, 4, 'Watch study-skills videos');

-- --------------------------------------------------------

--
-- Table structure for table `levels`
--

CREATE TABLE `levels` (
  `level_id` int(11) NOT NULL,
  `level_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `levels`
--

INSERT INTO `levels` (`level_id`, `level_name`) VALUES
(3, 'Advanced'),
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `resource_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`resource_id`, `title`, `description`, `url`) VALUES
(1, 'W3Schools', 'Beginner-friendly website for HTML, CSS and programming.', 'https://www.w3schools.com/'),
(2, 'MDN Web Docs', 'Detailed web development guides and documentation.', 'https://developer.mozilla.org/'),
(3, 'Khan Academy', 'Free lessons in mathematics, science and more.', 'https://www.khanacademy.org/'),
(4, 'YouTube Learning', 'Educational videos and tutorials.', 'https://www.youtube.com/');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(11) NOT NULL,
  `subject_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `subject_name`) VALUES
(1, 'Programming'),
(3, 'Study Skills'),
(2, 'Technology');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_course_resources`
-- (See below for the actual view)
--
CREATE TABLE `vw_course_resources` (
`course` varchar(100)
,`level` varchar(30)
,`resource` varchar(100)
,`url` varchar(255)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `level_id` (`level_id`);

--
-- Indexes for table `course_resource`
--
ALTER TABLE `course_resource`
  ADD PRIMARY KEY (`course_id`,`resource_id`),
  ADD KEY `resource_id` (`resource_id`);

--
-- Indexes for table `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`level_id`),
  ADD UNIQUE KEY `level_name` (`level_name`);

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`resource_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `subject_name` (`subject_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `levels`
--
ALTER TABLE `levels`
  MODIFY `level_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------

--
-- Structure for view `vw_course_resources`
--
DROP TABLE IF EXISTS `vw_course_resources`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4s260095`@`localhost` SQL SECURITY DEFINER VIEW `vw_course_resources`  AS SELECT `c`.`title` AS `course`, `l`.`level_name` AS `level`, `r`.`title` AS `resource`, `r`.`url` AS `url` FROM (((`courses` `c` join `levels` `l` on(`c`.`level_id` = `l`.`level_id`)) join `course_resource` `cr` on(`c`.`course_id` = `cr`.`course_id`)) join `resources` `r` on(`cr`.`resource_id` = `r`.`resource_id`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `courses_ibfk_2` FOREIGN KEY (`level_id`) REFERENCES `levels` (`level_id`);

--
-- Constraints for table `course_resource`
--
ALTER TABLE `course_resource`
  ADD CONSTRAINT `course_resource_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  ADD CONSTRAINT `course_resource_ibfk_2` FOREIGN KEY (`resource_id`) REFERENCES `resources` (`resource_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
