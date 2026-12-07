-- ============================================================================
-- Database Export: Cafetaria De Barrio (Ready for InfinityFree / MariaDB)
-- ============================================================================
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;
SET time_zone = "+07:00";

-- 1. Struktur Seluruh Tabel (20 Tabel)
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `peran` enum('admin','kasir','pelanggan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pelanggan',
  `status_aktif` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengguna_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `menus`;
CREATE TABLE `menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` int unsigned NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'minuman',
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'coffee',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menus_category_id_foreign` (`category_id`),
  CONSTRAINT `menus_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cafe_tables`;
CREATE TABLE `cafe_tables` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `table_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cafe_tables_table_number_unique` (`table_number`),
  UNIQUE KEY `cafe_tables_token_unique` (`token`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `guest_sessions`;
CREATE TABLE `guest_sessions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_id` bigint unsigned DEFAULT NULL,
  `last_activity_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `guest_sessions_table_id_foreign` (`table_id`),
  KEY `guest_sessions_last_activity_at_index` (`last_activity_at`),
  CONSTRAINT `guest_sessions_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `guest_session_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `table_id` bigint unsigned DEFAULT NULL,
  `table_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `subtotal` int unsigned NOT NULL DEFAULT '0',
  `total_price` int unsigned NOT NULL DEFAULT '0',
  `source` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'QR Meja',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `customer_notes` text COLLATE utf8mb4_unicode_ci,
  `total_amount` int unsigned NOT NULL DEFAULT '0',
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_order_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snap_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snap_redirect_url` text COLLATE utf8mb4_unicode_ci,
  `midtrans_transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_transaction_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount_paid` int unsigned DEFAULT NULL,
  `change_amount` int unsigned DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_code_unique` (`order_code`),
  KEY `orders_midtrans_order_id_index` (`midtrans_order_id`),
  KEY `orders_guest_session_created_index` (`guest_session_id`,`created_at`),
  KEY `orders_table_id_index` (`table_id`),
  KEY `orders_user_created_index` (`user_id`,`created_at`),
  CONSTRAINT `orders_guest_session_id_foreign` FOREIGN KEY (`guest_session_id`) REFERENCES `guest_sessions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `pengguna` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `menu_id` bigint unsigned DEFAULT NULL,
  `menu_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int unsigned NOT NULL,
  `quantity` int unsigned NOT NULL,
  `subtotal` int unsigned NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_menu_id_foreign` (`menu_id`),
  CONSTRAINT `order_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE SET NULL,
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `bahan`;
CREATE TABLE `bahan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stok` decimal(12,2) NOT NULL DEFAULT '0.00',
  `stok_minimum` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `resep_menu`;
CREATE TABLE `resep_menu` (
  `menu_id` bigint unsigned NOT NULL,
  `bahan_id` bigint unsigned NOT NULL,
  `jumlah_pakai` decimal(10,2) NOT NULL,
  PRIMARY KEY (`menu_id`,`bahan_id`),
  KEY `resep_menu_bahan_id_foreign` (`bahan_id`),
  CONSTRAINT `resep_menu_bahan_id_foreign` FOREIGN KEY (`bahan_id`) REFERENCES `bahan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `resep_menu_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `mutasi_stok`;
CREATE TABLE `mutasi_stok` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bahan_id` bigint unsigned NOT NULL,
  `pengguna_id` bigint unsigned NOT NULL,
  `jenis` enum('masuk','keluar','penyesuaian') COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  `catatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `mutasi_stok_bahan_id_foreign` (`bahan_id`),
  KEY `mutasi_stok_pengguna_id_foreign` (`pengguna_id`),
  CONSTRAINT `mutasi_stok_bahan_id_foreign` FOREIGN KEY (`bahan_id`) REFERENCES `bahan` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `mutasi_stok_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `pengeluaran`;
CREATE TABLE `pengeluaran` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pengguna_id` bigint unsigned NOT NULL,
  `deskripsi` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  `kategori` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Operasional',
  `tanggal_pengeluaran` date NOT NULL,
  `catatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengeluaran_pengguna_id_foreign` (`pengguna_id`),
  KEY `pengeluaran_tanggal_pengeluaran_index` (`tanggal_pengeluaran`),
  CONSTRAINT `pengeluaran_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `sync_queues`;
CREATE TABLE `sync_queues` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `local_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `order_payload` json DEFAULT NULL,
  `total_amount` int unsigned NOT NULL DEFAULT '0',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Menunggu koneksi',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `attempts` int unsigned NOT NULL DEFAULT '0',
  `last_attempt_at` timestamp NULL DEFAULT NULL,
  `synced_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sync_queues_local_id_unique` (`local_id`),
  KEY `sync_queues_order_id_foreign` (`order_id`),
  CONSTRAINT `sync_queues_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pengguna_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_pengguna_id_index` (`pengguna_id`),
  KEY `sessions_last_activity_index` (`last_activity`),
  KEY `sessions_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Data Migrasi, Kategori, 29 Menu (+ Foto), 32 Bahan, & 77 Resep Menu
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_18_000001_create_kategori_table', 1),
(5, '2026_11_18_000002_create_menu_table', 1),
(6, '2026_11_18_000003_create_meja_table', 1),
(7, '2026_11_18_000004_create_pesanan_table', 1),
(8, '2026_11_18_000005_create_detail_pesanan_table', 1),
(9, '2026_11_18_000006_create_pembayaran_table', 1),
(10, '2026_11_18_000007_create_bahan_table', 1),
(11, '2026_11_18_000008_create_resep_menu_table', 1),
(12, '2026_11_18_000009_create_mutasi_stok_table', 1),
(13, '2026_11_18_000010_create_pengeluaran_table', 1),
(14, '2026_11_23_000001_create_categories_and_menus_tables', 1),
(15, '2026_11_23_055605_create_categories_table', 1),
(16, '2026_11_23_055606_create_menu_items_table', 1),
(17, '2026_11_23_055607_create_restaurant_tables_table', 1),
(18, '2026_11_23_055608_create_orders_table', 1),
(19, '2026_11_23_055609_create_order_items_table', 1),
(20, '2026_11_23_063900_create_menus_table', 1),
(21, '2026_11_23_063901_create_orders_table', 1),
(22, '2026_11_23_063902_create_order_items_table', 1),
(23, '2026_11_23_070326_create_cafe_tables_table', 1),
(24, '2026_11_23_071037_add_pelanggan_to_peran_enum_in_pengguna_table', 1),
(25, '2026_11_26_000001_add_kategori_to_pengeluaran_table', 1),
(26, '2026_11_26_103232_create_sync_queues_table', 1),
(27, '2026_11_27_000001_add_user_id_to_sessions_table', 1),
(28, '2026_11_27_120259_add_midtrans_columns_to_orders_table', 1),
(29, '2026_11_27_153826_create_guest_sessions_table', 1),
(30, '2026_11_27_153827_add_guest_session_and_table_id_to_orders_table', 1),
(31, '2026_11_27_154903_add_user_id_to_orders_table', 1),
(32, '2026_11_28_055629_drop_duplicate_tables', 2);

INSERT INTO `categories` (`id`, `name`, `slug`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Minuman', 'minuman', 'coffee', '2026-11-28 07:07:54', '2026-11-28 07:07:54'),
(2, 'Snack', 'snack', 'food', '2026-11-28 07:07:54', '2026-11-28 07:07:54'),
(3, 'Mie', 'mie', 'food', '2026-11-28 07:07:54', '2026-11-28 07:07:54'),
(4, 'Add On', 'add-on', 'food', '2026-11-28 07:07:54', '2026-11-28 07:07:54');

INSERT INTO `menus` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `category`, `icon`, `image`, `is_available`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nescafe', 'nescafe', 'Kopi instan Nescafe klasik dengan aroma mantap, disajikan hangat atau dingin.', 7000, 'minuman', 'coffee', 'menus/s3nWAT7bKgCCtBHO2ET1diOcZ9w62VJC2w9tcxHS.webp', 1, '2026-11-28 07:07:54', '2026-11-28 08:20:17'),
(2, 1, 'Josu', 'josu', 'Perpaduan segar Extra Joss dengan susu kental manis yang creamy.', 10000, 'minuman', 'coffee', 'menus/OMyc7wI8ZVA3TbZh7ooO18busWCqtXYbQeF7VqpV.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:27:15'),
(3, 1, 'Nutrisari', 'nutrisari', 'Minuman buah segar rasa jeruk pilihan pelepas dahaga.', 7000, 'minuman', 'coffee', 'menus/0NVQL1TKfhb8Eek4BBiP0N1pNPozoJ9nathRvUEE.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:28:58'),
(4, 1, 'Lemon Tea', 'lemon-tea', 'Teh pilihan berpadu dengan kesegaran rasa lemon yang menyegarkan.', 8000, 'minuman', 'coffee', 'menus/eyv15Z3NFv7IeULcGYhoUaSpcjZP6dBIvDI1ePnA.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:30:16'),
(5, 1, 'Teh Tarik', 'teh-tarik', 'Teh susu khas ala warkop dengan tekstur lembut dan rasa manis pas.', 8000, 'minuman', 'coffee', 'menus/IVpqk1HTJRMqdrqB5pn7SKCPmvdHYHv7RgVi5z2K.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:30:52'),
(6, 1, 'Matcha', 'matcha', 'Minuman green tea matcha creamy yang lembut dan menenangkan.', 8000, 'minuman', 'coffee', 'menus/10fC2i3PkaDS8PbKj2ARsqYKcxWyusD3r1mBrXOc.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:32:27'),
(7, 1, 'Drink Beng Beng', 'drink-beng-beng', 'Minuman cokelat karamel malt nikmat ala Beng-Beng favorit anak kos.', 9000, 'minuman', 'coffee', 'menus/86DZNDfo3V0C1UeFmZL5DrCd2zGiYz9QzaakExmy.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 08:34:09'),
(8, 1, 'Kukubima Susu', 'kukubima-susu', 'Minuman energi Kukubima berpadu dengan susu kental manis penyegar stamina.', 10000, 'minuman', 'coffee', 'menus/kukubima-susu.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(9, 1, 'Goodday Freeze', 'goodday-freeze', 'Kopi dingin Good Day Freeze yang menyegarkan untuk teman nongkrong.', 9000, 'minuman', 'coffee', 'menus/goodday-freeze.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(10, 1, 'Goodday Cappucino', 'goodday-cappucino', 'Kopi cappuccino nikmat dengan taburan choco granule di atasnya.', 9000, 'minuman', 'coffee', 'menus/goodday-cappucino.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(11, 1, 'ABC Klepon', 'abc-klepon', 'Minuman kopi susu unik dengan cita rasa pandan gula aren khas klepon.', 9000, 'minuman', 'coffee', 'menus/abc-klepon.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(12, 1, 'Teajus', 'teajus', 'Es teh manis hemat dan menyegarkan untuk menemani makanan.', 6000, 'minuman', 'coffee', 'menus/teajus.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(13, 1, 'Dancow Putih', 'dancow-putih', 'Susu Dancow putih gurih dan bergizi, nikmat diminum hangat atau es.', 10000, 'minuman', 'coffee', 'menus/dancow-putih.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(14, 1, 'Dancow Coklat', 'dancow-coklat', 'Susu cokelat Dancow manis creamy favorit semua kalangan.', 10000, 'minuman', 'coffee', 'menus/dancow-coklat.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(15, 2, 'French Fries', 'french-fries', 'Kentang goreng renyah di luar, lembut di dalam, lengkap dengan saus sambal.', 12000, 'snack', 'food', 'menus/french-fries.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(16, 2, 'Nugget', 'nugget', 'Nugget ayam goreng krispi gurih untuk teman ngobrol.', 12000, 'snack', 'food', 'menus/nugget.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(17, 2, 'Sosis', 'sosis', 'Sosis goreng gurih siap santap lengkap dengan cocolan saus.', 12000, 'snack', 'food', 'menus/sosis.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(18, 2, 'Mix Platter', 'mix-platter', 'Paket lengkap berisi kentang goreng, sosis, dan nugget dalam satu porsi.', 15000, 'snack', 'food', 'menus/mix-platter.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(19, 3, 'Indomie Goreng', 'indomie-goreng', 'Indomie goreng legendaris dengan bawang goreng renyah dan bumbu autentik.', 10000, 'mie', 'food', 'menus/indomie-goreng.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(20, 3, 'Indomie Ayam Bawang', 'indomie-ayam-bawang', 'Indomie kuah hangat rasa ayam bawang yang gurih menenangkan.', 10000, 'mie', 'food', 'menus/indomie-ayam-bawang.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(21, 3, 'Indomie Aceh', 'indomie-aceh', 'Indomie goreng mie tebal berbumbu rempah khas Aceh yang kaya rasa.', 10000, 'mie', 'food', 'menus/indomie-aceh.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(22, 3, 'Indomie Rendang', 'indomie-rendang', 'Indomie goreng dengan bumbu rendang padang yang gurih dan sedap.', 10000, 'mie', 'food', 'menus/indomie-rendang.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(23, 3, 'Mie Sedap Goreng', 'mie-sedap-goreng', 'Mie Sedaap goreng klasik dengan taburan kriuk bawang goreng spesial.', 10000, 'mie', 'food', 'menus/mie-sedap-goreng.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(24, 3, 'Mie Sedap Ayam Bawang', 'mie-sedap-ayam-bawang', 'Mie Sedaap kuah kaldu ayam bawang hangat yang nikmat disantap kapan saja.', 10000, 'mie', 'food', 'menus/mie-sedap-ayam-bawang.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(25, 3, 'Mie Sedap Kari Ayam', 'mie-sedap-kari-ayam', 'Mie Sedaap kuah kental rasa kari ayam berempah yang menggugah selera.', 10000, 'mie', 'food', 'menus/mie-sedap-kari-ayam.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(26, 3, 'Mie Sedap Soto', 'mie-sedap-soto', 'Mie Sedaap kuah soto segar lengkap dengan serbuk koya gurih.', 10000, 'mie', 'food', 'menus/mie-sedap-soto.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(27, 4, 'Telor', 'add-on-telor', 'Tambahan telur ceplok atau rebus untuk melengkapi hidangan mie.', 5000, 'add-on', 'food', 'menus/add-on-telor.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(28, 4, 'Sosis', 'add-on-sosis', 'Tambahan topping sosis goreng gurih.', 5000, 'add-on', 'food', 'menus/add-on-sosis.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38'),
(29, 4, 'Nugget', 'add-on-nugget', 'Tambahan topping nugget ayam krispi.', 5000, 'add-on', 'food', 'menus/add-on-nugget.jpg', 1, '2026-11-28 07:07:54', '2026-11-28 10:18:38');

INSERT INTO `bahan` (`id`, `nama`, `satuan`, `stok`, `stok_minimum`, `created_at`, `updated_at`) VALUES
(1, 'Indomie Goreng', 'bungkus', '100.00', '20.00', '2026-11-28 09:01:54', '2026-11-28 10:25:13'),
(2, 'Nescafe Sachet', 'sachet', '18.00', '25.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(3, 'Susu Kental Manis', 'ml', '1800.00', '2500.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(4, 'Kentang Beku (French Fries)', 'gram', '1200.00', '2000.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(5, 'Extra Joss Sachet', 'sachet', '40.00', '20.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(6, 'Kukubima Sachet', 'sachet', '35.00', '20.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(7, 'Nutrisari Sachet', 'sachet', '45.00', '20.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(8, 'Lemon Tea Bubuk', 'sachet', '30.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(9, 'Teh Tarik Sachet', 'sachet', '36.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(10, 'Bubuk Matcha', 'gram', '600.00', '300.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(11, 'Drink Beng Beng Sachet', 'sachet', '32.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(12, 'Good Day Freeze Sachet', 'sachet', '38.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(13, 'Good Day Cappuccino Sachet', 'sachet', '34.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(14, 'Kopi ABC Klepon Sachet', 'sachet', '28.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(15, 'Teajus Sachet', 'sachet', '60.00', '25.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(16, 'Dancow Putih Sachet', 'sachet', '30.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(17, 'Dancow Coklat Sachet', 'sachet', '30.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(18, 'Nugget Ayam', 'pcs', '90.00', '40.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(19, 'Sosis Ayam/Sapi', 'pcs', '75.00', '30.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(20, 'Telur Ayam', 'butir', '48.00', '24.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(21, 'Minyak Goreng', 'ml', '4000.00', '2000.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(22, 'Saus Sambal & Tomat', 'ml', '1500.00', '500.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(23, 'Indomie Ayam Bawang', 'bungkus', '32.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(24, 'Indomie Aceh', 'bungkus', '26.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(25, 'Indomie Rendang', 'bungkus', '28.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(26, 'Mie Sedap Goreng', 'bungkus', '35.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(27, 'Mie Sedap Ayam Bawang', 'bungkus', '30.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(28, 'Mie Sedap Kari Ayam', 'bungkus', '24.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(29, 'Mie Sedap Soto', 'bungkus', '25.00', '15.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(30, 'Gula Pasir', 'gram', '3000.00', '1000.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(31, 'Es Batu Kristal', 'gram', '8000.00', '3000.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29'),
(32, 'Cup & Sedotan 16oz', 'pcs', '250.00', '100.00', '2026-11-28 10:02:29', '2026-11-28 10:02:29');

INSERT INTO `resep_menu` (`menu_id`, `bahan_id`, `jumlah_pakai`) VALUES
(1, 2, '1.00'),
(1, 30, '15.00'),
(1, 31, '100.00'),
(1, 32, '1.00'),
(2, 3, '40.00'),
(2, 5, '1.00'),
(2, 31, '100.00'),
(2, 32, '1.00'),
(3, 7, '1.00'),
(3, 31, '100.00'),
(3, 32, '1.00'),
(4, 8, '1.00'),
(4, 30, '10.00'),
(4, 31, '100.00'),
(4, 32, '1.00'),
(5, 3, '35.00'),
(5, 9, '1.00'),
(5, 31, '100.00'),
(5, 32, '1.00'),
(6, 10, '20.00'),
(6, 30, '15.00'),
(6, 31, '100.00'),
(6, 32, '1.00'),
(7, 11, '1.00'),
(7, 31, '100.00'),
(7, 32, '1.00'),
(8, 3, '40.00'),
(8, 6, '1.00'),
(8, 31, '100.00'),
(8, 32, '1.00'),
(9, 12, '1.00'),
(9, 31, '100.00'),
(9, 32, '1.00'),
(10, 13, '1.00'),
(10, 31, '100.00'),
(10, 32, '1.00'),
(11, 14, '1.00'),
(11, 31, '100.00'),
(11, 32, '1.00'),
(12, 15, '1.00'),
(12, 30, '15.00'),
(12, 31, '100.00'),
(12, 32, '1.00'),
(13, 16, '1.00'),
(13, 31, '100.00'),
(13, 32, '1.00'),
(14, 17, '1.00'),
(14, 31, '100.00'),
(14, 32, '1.00'),
(15, 4, '150.00'),
(15, 21, '30.00'),
(15, 22, '20.00'),
(16, 18, '6.00'),
(16, 21, '30.00'),
(16, 22, '20.00'),
(17, 19, '4.00'),
(17, 21, '25.00'),
(17, 22, '20.00'),
(18, 4, '100.00'),
(18, 18, '3.00'),
(18, 19, '2.00'),
(18, 21, '40.00'),
(18, 22, '30.00'),
(19, 1, '1.00'),
(20, 23, '1.00'),
(21, 24, '1.00'),
(22, 25, '1.00'),
(23, 26, '1.00'),
(24, 27, '1.00'),
(25, 28, '1.00'),
(26, 29, '1.00'),
(27, 20, '1.00'),
(27, 21, '15.00'),
(28, 19, '2.00'),
(28, 21, '15.00'),
(29, 18, '3.00'),
(29, 21, '15.00');

-- 3. Akun Pengguna Awal Valid (Bcrypt — password default: password)
INSERT INTO `pengguna` (`id`, `nama`, `email`, `email_verified_at`, `password`, `peran`, `status_aktif`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'Muhammad Fikri Firdaus', 'admin@debarrio.id', NULL, '$2y$12$MurwJhuOYYoAvtlUCWqpLedFjBlqjqGZZd2Hb8QL7gT2QF.HsiPFW', 'admin', 1, NULL, '2026-11-28 07:03:45', '2026-11-28 07:03:45'),
(3, 'Ayu Lestari', 'kasir@debarrio.id', NULL, '$2y$12$uMGSZxP5IbkQHsmXboiz.uJ8iLi5Siismlnxmaka9qX7nRl6Tgg62', 'kasir', 1, NULL, '2026-11-28 07:03:46', '2026-11-28 07:03:46'),
(4, 'Rina Anggraini', 'pelanggan@debarrio.id', NULL, '$2y$12$2QqUPBh9ZrnfFX/jl9veaezD7z/eYo6caWiR67U50DRTUxhA83EiW', 'pelanggan', 1, NULL, '2026-11-28 07:03:47', '2026-11-28 07:03:47');

-- 4. Data Meja & QR Code (Meja 01 s/d Meja 08)
INSERT INTO `cafe_tables` (`id`, `table_number`, `name`, `token`, `status`, `created_at`, `updated_at`) VALUES
(3, '01', 'Meja 01', 'HMGwsj1JLu', 'aktif', '2026-11-28 08:13:42', '2026-11-28 08:13:42'),
(4, '02', 'Meja 02', 'ACxVXkM34c', 'aktif', '2026-11-28 08:13:55', '2026-11-28 08:13:55'),
(5, '03', 'Meja 03', 'IPoXSOI37o', 'aktif', '2026-11-28 08:14:07', '2026-11-28 08:14:07'),
(6, '04', 'Meja 04', 'EzrG4hK9RN', 'aktif', '2026-11-28 08:14:24', '2026-11-28 08:14:24'),
(7, '05', 'Meja 05', '0H6soJ5IVa', 'aktif', '2026-11-28 08:14:35', '2026-11-28 08:14:35'),
(8, '06', 'Meja 06', 'r0ydRA5TSO', 'aktif', '2026-11-28 08:14:54', '2026-11-28 08:14:54'),
(9, '07', 'Meja 07', 'r3jAnwk9r8', 'aktif', '2026-11-28 08:15:17', '2026-11-28 08:15:17'),
(10, '08', 'Meja 08', 'nu0yuIO2h5', 'aktif', '2026-11-28 08:15:51', '2026-11-28 08:15:51'),
(11, '09', 'Meja 09', 'xjjcMhegtQ', 'aktif', '2026-11-28 08:16:10', '2026-11-28 08:16:10'),
(12, '10', 'Meja 10', 'VCQKJxUBn7', 'aktif', '2026-11-28 08:16:22', '2026-11-28 08:16:22');

SET FOREIGN_KEY_CHECKS = 1;
