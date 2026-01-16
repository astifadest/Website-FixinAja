-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 29, 2025 at 06:25 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_fixinaja`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(150) NOT NULL,
  `poto_profile` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'default.jpg',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`, `nama_lengkap`, `poto_profile`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', '', '2025-06-10 22:36:14', '2025-06-10 22:36:14'),
(2, 'rf10', '$2y$10$zfXiQmRB6x2eMRGAJQKIh.y5ikMGyI1hI/u/cF6Q2kdluqugjKNOi', 'Rifqi', 'uploads/admin/69e4cee3f36dd9d88e6aeafb67867c37.jpg', '2025-06-16 01:54:41', '2025-06-16 23:50:49'),
(3, 'fau10', '$2y$10$3DHeKJ/icDuaBFO8.wPWEu6LA.71aLsqyUrfHkdSZj6WAxv8GTqEu', 'Rifqi Fauzan', '', '2025-06-16 02:02:15', '2025-06-16 02:02:15'),
(4, 'mantap', '$2y$10$QuPTd7nWLSCaZuOCueXsGOmE1mXcH8.pyNgTPyysskmuARvodl46u', 'Fauzan', 'default.jpg', '2025-08-26 22:26:46', '2025-08-26 22:26:46'),
(5, 'Astifa', '$2y$10$K1WDhlypT.eg0L3x75dR8uB/C34FFv4pfPm77Hezhj33k27HEPWoW', 'Astifa', 'default.jpg', '2025-11-04 08:31:23', '2025-11-04 08:31:23');

-- --------------------------------------------------------

--
-- Table structure for table `katalog`
--

CREATE TABLE `katalog` (
  `id_katalog` int NOT NULL,
  `nama_layanan` varchar(200) NOT NULL,
  `deskripsi` text NOT NULL,
  `harga` int NOT NULL,
  `gambar` varchar(100) NOT NULL DEFAULT 'default.jpg',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `katalog`
--

INSERT INTO `katalog` (`id_katalog`, `nama_layanan`, `deskripsi`, `harga`, `gambar`, `created_at`, `updated_at`) VALUES
(2, 'Service AC', 'Memberikan layanan service ac, yang aman, cepat, dan terjangkau', 500000, 'eb8c7a0180af840d00cf4d7cf9a76f6d.jpeg', '2025-06-10 23:01:09', '2025-09-03 04:19:20'),
(3, 'Service Mesin Cuci', 'Memberikan layanan service mesin cuci yang aman dan terpercaya', 400000, '72de63595f6c41ae6097678b9af8f7ee.png', '2025-06-11 04:19:25', '2025-09-03 04:20:11');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int NOT NULL,
  `id_katalog` int NOT NULL,
  `nama_pelanggan` varchar(30) NOT NULL,
  `kontak_pelanggan` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status_pesanan` enum('Baru','Diproses','Selesai','Dibatalkan') NOT NULL DEFAULT 'Baru',
  `catatan` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `id_katalog`, `nama_pelanggan`, `kontak_pelanggan`, `status_pesanan`, `catatan`, `created_at`, `updated_at`) VALUES
(2, 2, '', '081289643811', 'Selesai', 'halo\r\n', '2025-06-10 23:24:41', '2025-06-10 23:27:45'),
(5, 3, '', '08152918991', 'Diproses', 'kerja yg bnr', '2025-06-11 06:08:22', '2025-06-11 08:03:52'),
(7, 3, '', '0821921721', 'Baru', 'mantap', '2025-06-11 12:57:04', '2025-06-11 12:57:04'),
(8, 3, 'Rifqi', '0812191281', 'Selesai', 'mantap kerja', '2025-06-11 13:05:36', '2025-06-11 13:07:57'),
(9, 2, 'Rifqi', '081929381182', 'Diproses', 'khhgj', '2025-06-11 16:23:23', '2025-06-11 16:24:37'),
(11, 3, 'fauzan', '08757465', 'Diproses', 'gjfjfj', '2025-06-11 22:47:46', '2025-06-11 22:48:49'),
(12, 3, 'Rifqi', '108217621', 'Diproses', 'bakjgkad', '2025-11-04 08:28:36', '2025-11-04 08:32:47'),
(13, 2, 'Rifqi', 'rifqi101003@gmail.com', 'Baru', 'asukagsgks', '2025-11-04 08:43:46', '2025-11-04 08:43:46');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id_setting` int NOT NULL DEFAULT '1',
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `facebook` varchar(100) DEFAULT NULL,
  `linkedin` varchar(100) DEFAULT NULL,
  `alamat` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id_setting`, `no_telp`, `email`, `instagram`, `facebook`, `linkedin`, `alamat`, `created_at`, `updated_at`) VALUES
(1, '081281321678', 'fixinaja1@gmail.com', 'https://instagram.com/rifqi_fauzan10', 'https://facebook.com', 'https://linkedin.com', 'Jl Margonda Depok 2 Tengah', '2025-06-10 22:41:57', '2025-06-16 23:47:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `katalog`
--
ALTER TABLE `katalog`
  ADD PRIMARY KEY (`id_katalog`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_katalog` (`id_katalog`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id_setting`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `katalog`
--
ALTER TABLE `katalog`
  MODIFY `id_katalog` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_katalog`) REFERENCES `katalog` (`id_katalog`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
