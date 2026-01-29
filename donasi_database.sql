-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2024 at 02:04 PM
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
-- Database: `donasi_database`
--

-- --------------------------------------------------------

--
-- Table structure for table `donasi`
--

CREATE TABLE `donasi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `target_amount` decimal(15,2) NOT NULL,
  `amount_collected` decimal(15,2) NOT NULL DEFAULT 0.00,
  `category` enum('Banjir','Gempa','Lainnya') NOT NULL DEFAULT 'Lainnya',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donasi`
--

INSERT INTO `donasi` (`id`, `title`, `description`, `target_amount`, `amount_collected`, `category`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Korban Tsunami', 'Ayo berbagi', 2000000.00, 2300000.00, 'Banjir', 'images/donasi/1.png', NULL, '2024-12-22 04:04:34'),
(2, 'Korban Gempa', 'Ayo donasi', 5000000.00, 300000.00, 'Gempa', 'images/donasi/2.jpeg\r\n', NULL, '2024-12-22 03:45:21'),
(3, 'Sedekah Berbagi Makanan Masyarakat Papua', 'Sedekah Berbagi Makanan Masyarakat Papua', 20000000.00, 2000000.00, 'Lainnya', 'assets/images/1734794341.jpg', '2024-12-21 08:19:01', '2024-12-22 05:08:25'),
(4, 'Berbagi ke Panti Asuhan', 'Berbagi ke Panti Asuhan Membantu Anak-Anak Panti', 10000000.00, 0.00, 'Lainnya', 'assets/images/1734865032.jpg', '2024-12-22 03:57:12', '2024-12-22 03:57:12');

-- --------------------------------------------------------

--
-- Table structure for table `donaturs`
--

CREATE TABLE `donaturs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `donasi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `pesan` text NOT NULL,
  `total_donasi` bigint(20) NOT NULL,
  `tipe_bayar` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donaturs`
--

INSERT INTO `donaturs` (`id`, `donasi_id`, `nama`, `pesan`, `total_donasi`, `tipe_bayar`, `created_at`, `updated_at`) VALUES
(1, NULL, 'apil', 'semangat', 100000, 'Dana', '2024-12-02 00:38:57', '2024-12-02 01:06:00'),
(2, NULL, 'Anonim', 'Ini adalah contoh pesan!', 500000, 'BCA Virtual Account', '2024-12-02 00:38:57', '2024-12-02 00:38:57'),
(4, NULL, 'pyo', 'semoga bermanfaat', 1000000, 'BCA Virtual Account', '2024-12-02 01:03:00', '2024-12-02 01:05:28'),
(5, 1, 'Ola', 'Semoga dapat membantu', 200000, 'Dana', '2024-12-21 03:44:17', '2024-12-21 03:44:17'),
(6, 2, 'opan', 'amin', 300000, 'BCA Virtual Account', '2024-12-21 03:48:47', '2024-12-21 03:48:47'),
(7, 1, 'opin', 'Selamat', 500000, 'Gopay', '2024-12-21 05:17:25', '2024-12-21 05:17:25'),
(8, 1, 'Ops', 'Selamat', 300000, 'BCA Virtual Account', '2024-12-21 05:24:48', '2024-12-21 05:24:48'),
(9, 1, 'Ops', 'Selamat', 300000, 'BCA Virtual Account', '2024-12-21 05:25:56', '2024-12-21 05:25:56'),
(11, 1, 'Opin', 's', 1000000, 'Gopay', '2024-12-22 03:59:12', '2024-12-22 04:04:34'),
(12, 3, 'hao', 'semangat', 2000000, 'BCA Virtual Account', '2024-12-22 05:08:25', '2024-12-22 05:08:25');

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
(2, '2024_05_29_160306_create_donaturs_table', 1),
(3, '2024_12_21_073550_create_donasis_table', 2),
(4, '2024_12_21_073550_create_donasi_table', 3),
(5, '2024_12_21_083924_add_image_to_donasi_table', 4),
(6, '2024_12_21_095554_add_columns_to_donaturs_table', 5);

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
('ieQ9dnLEzSqkXsQf17olN2QYwPQNHd1Lz13wPvch', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnUyOUtHSWd6UFdMbVFqbnNlMDV3V082UDg5TFpOaXNHSXZQbmlLMyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly91YXNfcGVtd2ViX2RvbmF0aW9uLnRlc3QvZG9uYXNpIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1734869604),
('q5ixjL0NdKJGJrHkq2L5dX4eoinYY6gy2dnx4Ti7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHJ3TkZUMVZLQTlXczMxTFhpU2NLdUVmNlBYWlNqZ2I4bzU5SHQ3QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly91YXNfcGVtd2ViX2RvbmF0aW9uLnRlc3Qvc2Vzc2lvbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1734860944),
('rnv38oxv7iHu9ST24ThpLIpch7A8rpNwxnXIYxhN', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.10.0 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHBydXRUUGU3TVFjUjUzeEdwRVV4dnBESXdYMDVEd3dKazVNd09leiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly91YXNfcGVtd2ViX2RvbmF0aW9uLnRlc3QvP2hlcmQ9cHJldmlldyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1734860520),
('vUQwgJfcYXirgRtzta1ZocwVEdK1Yh9w0QvS6HSf', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmh4U1haSjRlOTdKVUVPbE1SbmtPRDkwYXc1M2tFdUh0U3lZYkc2ZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly91YXNfcGVtd2ViX2RvbmF0aW9uLnRlc3Qvc2Vzc2lvbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1734866499),
('wuUJXRYSfyL9i73ekWOEgwO9z3kSwJVWAebjh21M', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.10.0 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclgzMVJjTnNKOVhZcU8zYTlHSHV4TkJyYlBqQk9uWGJHNEdyN2JzcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly91YXNfcGVtd2ViX2RvbmF0aW9uLnRlc3QvbmV3cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1734860521);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `jenisAkun` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `jenisAkun`, `username`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin', NULL, '$2y$12$SB7TbdArJRWGuvIqK89Q4uvP.mrO/buyfOEleQ7JmAZ0g3yIKjXgO', NULL, NULL, NULL),
(2, 'guest', 'akuntamu', NULL, '$2y$12$MIA27mCoaWk.jLMQXhvSYewcyWlHGla6ywhCoc/JwL0mHygzTOq.a', NULL, NULL, NULL),
(3, 'guest', 'hao', NULL, '$2y$12$rTutAX.zfOdnxBFQOg8IMerhYiEcpR/7mEh9uwVp.KM3Rupv7ireO', NULL, '2024-12-02 00:42:27', '2024-12-02 00:42:27'),
(4, 'admin', 'user', NULL, '$2a$04$2W1WE96t1QbAD5e0Gbz.mejBP32ivUyecNkKHUIZgEfri4zroyN8O', '1234', NULL, NULL),
(5, 'guest', 'pyo', NULL, '$2y$12$NFNstJ.wnjHg16fB0DGAJewKQQ/hTo8Mew0ehz.7vB8ryf7AWHJiK', NULL, '2024-12-02 01:02:17', '2024-12-02 01:02:17'),
(6, 'guest', 'ella', NULL, '$2y$12$bUFkH8RBSs.ttftzLdu3B.p0cRUomRLf5atvXzO7jSxX4DTBHqsOy', NULL, '2024-12-22 04:18:51', '2024-12-22 04:18:51'),
(7, 'guest', 'ela', NULL, '$2y$12$f0SBVa7rV3yfgqT6KXYr3uYnulKSTsDOiOJ/R0GNnH38QF/iaR8hK', NULL, '2024-12-22 04:21:10', '2024-12-22 04:21:10'),
(8, 'guest', 'riul', NULL, '$2y$12$ROHO/v/krJ/bQ3LexUYeMe0aPGrSNVjfWz2tbtN7w0CEJtkKfkgVS', NULL, '2024-12-22 04:24:33', '2024-12-22 04:24:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `donasi`
--
ALTER TABLE `donasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `donaturs`
--
ALTER TABLE `donaturs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `donaturs_donasi_id_foreign` (`donasi_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `donasi`
--
ALTER TABLE `donasi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `donaturs`
--
ALTER TABLE `donaturs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `donaturs`
--
ALTER TABLE `donaturs`
  ADD CONSTRAINT `donaturs_donasi_id_foreign` FOREIGN KEY (`donasi_id`) REFERENCES `donasi` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
