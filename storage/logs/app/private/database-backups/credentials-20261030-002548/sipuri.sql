-- Restore ONLY into a NEW EMPTY database. No DROP statements.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `address_write_locks` (
  `id` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `address_write_locks` (`id`) VALUES ('1');
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897','i:1;','1793292246');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897:timer','i:1793292246;','1793292246');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-17ba0791499db908433b80f37c5fbc89b870084b','i:1;','1793293465');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-17ba0791499db908433b80f37c5fbc89b870084b:timer','i:1793293465;','1793293465');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a','i:1;','1793293497');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a:timer','i:1793293497;','1793293497');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:2;','1793293113');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1793293113;','1793293113');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1793082137;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda','i:1;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda:timer','i:1793292949;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0','i:1;','1793275241');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0:timer','i:1793275241;','1793275241');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:687f5a2001b8f740204a779ea753209f60d8d1fdeafddb74c4b8ad5125d8a9c5','i:1;','1793276279');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:687f5a2001b8f740204a779ea753209f60d8d1fdeafddb74c4b8ad5125d8a9c5:timer','i:1793276279;','1793276279');
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `dues_income_entries` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint(20) unsigned NOT NULL,
  `payment_submission_id` bigint(20) unsigned NOT NULL,
  `amount` bigint(20) unsigned NOT NULL,
  `transaction_date` date NOT NULL,
  `recorded_by` bigint(20) unsigned NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dues_income_entries_invoice_id_unique` (`invoice_id`),
  UNIQUE KEY `dues_income_entries_payment_submission_id_unique` (`payment_submission_id`),
  KEY `dues_income_entries_recorded_by_foreign` (`recorded_by`),
  CONSTRAINT `dues_income_entries_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`),
  CONSTRAINT `dues_income_entries_payment_submission_id_foreign` FOREIGN KEY (`payment_submission_id`) REFERENCES `payment_submissions` (`id`),
  CONSTRAINT `dues_income_entries_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('1','7','1','120000','2026-10-20','4','2026-10-29 23:56:07','2026-10-29 23:56:07','2026-10-29 23:56:07');
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('2','12','3','120000','2026-09-08','4','2026-10-30 00:03:57','2026-10-30 00:03:57','2026-10-30 00:03:57');
CREATE TABLE `dues_periods` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `year` smallint(5) unsigned NOT NULL,
  `month` tinyint(3) unsigned NOT NULL,
  `amount` bigint(20) unsigned NOT NULL,
  `due_date` date NOT NULL,
  `target_count` int(10) unsigned NOT NULL,
  `issued_by` bigint(20) unsigned NOT NULL,
  `issued_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dues_periods_year_month_unique` (`year`,`month`),
  KEY `dues_periods_issued_by_foreign` (`issued_by`),
  CONSTRAINT `dues_periods_issued_by_foreign` FOREIGN KEY (`issued_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('1','2026','10','125000','2026-10-31','6','4','2026-10-29 23:51:10','2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('2','2026','9','120000','2026-10-22','6','4','2026-10-29 23:51:42','2026-10-29 23:51:42','2026-10-29 23:51:42');
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `house_residencies` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `house_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `resident_name` varchar(150) NOT NULL,
  `block` varchar(100) NOT NULL,
  `house_number` varchar(30) NOT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `moved_at` date DEFAULT NULL,
  `move_note` text DEFAULT NULL,
  `recorded_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `house_residencies_user_id_foreign` (`user_id`),
  KEY `house_residencies_recorded_by_foreign` (`recorded_by`),
  KEY `house_residencies_house_id_moved_at_index` (`house_id`,`moved_at`),
  KEY `house_residencies_moved_at_index` (`moved_at`),
  CONSTRAINT `house_residencies_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`),
  CONSTRAINT `house_residencies_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`),
  CONSTRAINT `house_residencies_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('1','2','7','Risydha Lyna Dewi Azizah','E3','9','2026-10-27 13:21:35',NULL,NULL,NULL,'2026-10-27 13:21:35','2026-10-29 23:25:23');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('2','3','8','Budi Arif Ariestiady','D4','2','2026-10-29 19:04:03',NULL,NULL,NULL,'2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('3','4','10','Ena Dewi','B5','18','2026-10-29 23:35:02',NULL,NULL,NULL,'2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('4','5','9','lyna dewi','D2','3','2026-10-29 23:41:07',NULL,NULL,NULL,'2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('5','6','12','Inces Imut','B2','2','2026-10-29 23:47:01',NULL,NULL,NULL,'2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('6','7','11','Irfan Hakim','C3','4','2026-10-29 23:47:10',NULL,NULL,NULL,'2026-10-29 23:47:10','2026-10-29 23:47:10');
CREATE TABLE `houses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rt_id` bigint(20) unsigned NOT NULL,
  `block` varchar(100) NOT NULL,
  `house_number` varchar(30) NOT NULL,
  `current_user_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `houses_address_unique` (`rt_id`,`block`,`house_number`),
  UNIQUE KEY `houses_current_user_id_unique` (`current_user_id`),
  CONSTRAINT `houses_current_user_id_foreign` FOREIGN KEY (`current_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `houses_rt_id_foreign` FOREIGN KEY (`rt_id`) REFERENCES `rts` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('2','2','E3','9','7','2026-10-27 13:21:35','2026-10-29 23:25:23');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('3','1','D4','2','8','2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('4','1','B5','18','10','2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('5','1','D2','3','9','2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('6','2','B2','2','12','2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('7','2','C3','4','11','2026-10-29 23:47:10','2026-10-29 23:47:10');
CREATE TABLE `invoices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `dues_period_id` bigint(20) unsigned NOT NULL,
  `house_id` bigint(20) unsigned NOT NULL,
  `house_residency_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `resident_name` varchar(150) NOT NULL,
  `block` varchar(100) NOT NULL,
  `house_number` varchar(30) NOT NULL,
  `rt_number` smallint(5) unsigned NOT NULL,
  `amount` bigint(20) unsigned NOT NULL,
  `due_date` date NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'unpaid',
  `settled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoices_dues_period_id_house_id_unique` (`dues_period_id`,`house_id`),
  UNIQUE KEY `invoices_period_address_unique` (`dues_period_id`,`block`,`house_number`),
  KEY `invoices_house_id_foreign` (`house_id`),
  KEY `invoices_house_residency_id_foreign` (`house_residency_id`),
  KEY `invoices_user_id_status_index` (`user_id`,`status`),
  KEY `invoices_status_index` (`status`),
  CONSTRAINT `invoices_dues_period_id_foreign` FOREIGN KEY (`dues_period_id`) REFERENCES `dues_periods` (`id`),
  CONSTRAINT `invoices_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`),
  CONSTRAINT `invoices_house_residency_id_foreign` FOREIGN KEY (`house_residency_id`) REFERENCES `house_residencies` (`id`),
  CONSTRAINT `invoices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('1','1','2','1','7','Risydha Lyna Dewi Azizah','E3','9','2','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('2','1','3','2','8','Budi Arif Ariestiady','D4','2','1','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('3','1','4','3','10','Ena Dewi','B5','18','1','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('4','1','5','4','9','lyna dewi','D2','3','1','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('5','1','6','5','12','Inces Imut','B2','2','2','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('6','1','7','6','11','Irfan Hakim','C3','4','2','125000','2026-10-31','unpaid',NULL,'2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('7','2','2','1','7','Risydha Lyna Dewi Azizah','E3','9','2','120000','2026-10-22','paid','2026-10-29 23:56:07','2026-10-29 23:51:42','2026-10-29 23:56:07');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('8','2','3','2','8','Budi Arif Ariestiady','D4','2','1','120000','2026-10-22','unpaid',NULL,'2026-10-29 23:51:42','2026-10-29 23:51:42');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('9','2','4','3','10','Ena Dewi','B5','18','1','120000','2026-10-22','unpaid',NULL,'2026-10-29 23:51:42','2026-10-29 23:51:42');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('10','2','5','4','9','lyna dewi','D2','3','1','120000','2026-10-22','unpaid',NULL,'2026-10-29 23:51:42','2026-10-29 23:51:42');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('11','2','6','5','12','Inces Imut','B2','2','2','120000','2026-10-22','unpaid',NULL,'2026-10-29 23:51:42','2026-10-29 23:51:42');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('12','2','7','6','11','Irfan Hakim','C3','4','2','120000','2026-10-22','paid','2026-10-30 00:03:57','2026-10-29 23:51:42','2026-10-30 00:03:57');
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
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('4','2026_10_29_000003_create_house_residencies','2');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('5','2026_10_29_000004_normalize_addresses_and_add_write_lock','3');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('6','2026_10_29_000005_create_dues_and_payments','4');
CREATE TABLE `payment_accounts` (
  `id` tinyint(3) unsigned NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `account_holder` varchar(150) NOT NULL,
  `updated_by` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payment_accounts_updated_by_foreign` (`updated_by`),
  CONSTRAINT `payment_accounts_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `payment_accounts` (`id`,`bank_name`,`account_number`,`account_holder`,`updated_by`,`created_at`,`updated_at`) VALUES ('1','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','4','2026-10-29 23:50:33','2026-10-29 23:50:33');
CREATE TABLE `payment_submissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `paid_on` date NOT NULL,
  `amount` bigint(20) unsigned NOT NULL,
  `proof_path` varchar(255) NOT NULL,
  `mime` varchar(50) NOT NULL,
  `file_size` int(10) unsigned NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `account_holder` varchar(150) NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'pending',
  `pending_invoice_id` bigint(20) unsigned DEFAULT NULL,
  `accepted_invoice_id` bigint(20) unsigned DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_submissions_pending_invoice_id_unique` (`pending_invoice_id`),
  UNIQUE KEY `payment_submissions_accepted_invoice_id_unique` (`accepted_invoice_id`),
  KEY `payment_submissions_invoice_id_foreign` (`invoice_id`),
  KEY `payment_submissions_user_id_foreign` (`user_id`),
  KEY `payment_submissions_reviewed_by_foreign` (`reviewed_by`),
  KEY `payment_submissions_status_index` (`status`),
  CONSTRAINT `payment_submissions_accepted_invoice_id_foreign` FOREIGN KEY (`accepted_invoice_id`) REFERENCES `invoices` (`id`),
  CONSTRAINT `payment_submissions_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`),
  CONSTRAINT `payment_submissions_pending_invoice_id_foreign` FOREIGN KEY (`pending_invoice_id`) REFERENCES `invoices` (`id`),
  CONSTRAINT `payment_submissions_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`),
  CONSTRAINT `payment_submissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('1','7','7','2026-10-20','120000','proofs/kXt1JnLz0vVwOzYJnBwIC2gQX2fStFjqol11VcvB.png','image/png','2460060','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'7',NULL,'4','2026-10-29 23:56:07','2026-10-29 23:54:49','2026-10-29 23:56:07');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('2','12','11','2026-09-08','120000','proofs/j30tPTU7ZEj2APEtC6DcIOuEohQak9FT6ooNcWFM.jpg','image/jpeg','530103','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','rejected',NULL,NULL,'ga sesuai','4','2026-10-30 00:02:53','2026-10-29 23:59:16','2026-10-30 00:02:53');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('3','12','11','2026-09-08','120000','proofs/XxtfsIotxodJ751HAPbTv9hugrp13jwpyiiZ6Y9X.jpg','image/jpeg','530103','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'12',NULL,'4','2026-10-30 00:03:57','2026-10-30 00:03:25','2026-10-30 00:03:57');
CREATE TABLE `registration_reviews` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `reviewer_id` bigint(20) unsigned NOT NULL,
  `decision` varchar(20) NOT NULL,
  `reason` text DEFAULT NULL,
  `submitted_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`submitted_data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `registration_reviews_user_id_foreign` (`user_id`),
  KEY `registration_reviews_reviewer_id_foreign` (`reviewer_id`),
  CONSTRAINT `registration_reviews_reviewer_id_foreign` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`),
  CONSTRAINT `registration_reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('2','7','3','approved',NULL,'{\"name\":\"Risydha Lyna Dewi Azizah\",\"username\":\"risydha_lyna\",\"rt_id\":2,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-27 13:21:35','2026-10-27 13:21:35');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('3','8','2','approved',NULL,'{\"name\":\"Budi Arif Ariestiady\",\"username\":\"budi.arif14\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('4','9','2','rejected','udah ada yg daftar di situ','{\"name\":\"lyna dewi\",\"username\":\"lyna.dewi24\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:07:35','2026-10-29 19:07:35');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('5','10','2','approved',NULL,'{\"name\":\"Ena Dewi\",\"username\":\"fajrina02\",\"rt_id\":1,\"block\":\"B5\",\"house_number\":\"18\"}','2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('6','9','2','approved',NULL,'{\"name\":\"lyna dewi\",\"username\":\"lyna.dewi24\",\"rt_id\":1,\"block\":\"D2\",\"house_number\":\"3\"}','2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('7','12','3','approved',NULL,'{\"name\":\"Inces Imut\",\"username\":\"incescentil2020\",\"rt_id\":2,\"block\":\"B2\",\"house_number\":\"2\"}','2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('8','11','3','approved',NULL,'{\"name\":\"Irfan Hakim\",\"username\":\"hakimirfan77\",\"rt_id\":2,\"block\":\"C3\",\"house_number\":\"4\"}','2026-10-29 23:47:10','2026-10-29 23:47:10');
CREATE TABLE `residency_changes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `house_residency_id` bigint(20) unsigned NOT NULL,
  `actor_id` bigint(20) unsigned NOT NULL,
  `reason` text NOT NULL,
  `before_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`before_data`)),
  `after_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`after_data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `residency_changes_house_residency_id_foreign` (`house_residency_id`),
  KEY `residency_changes_actor_id_foreign` (`actor_id`),
  CONSTRAINT `residency_changes_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`),
  CONSTRAINT `residency_changes_house_residency_id_foreign` FOREIGN KEY (`house_residency_id`) REFERENCES `house_residencies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `rts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `number` smallint(5) unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rts_number_unique` (`number`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `rts` (`id`,`number`,`is_active`,`created_at`,`updated_at`) VALUES ('1','1','1','2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `rts` (`id`,`number`,`is_active`,`created_at`,`updated_at`) VALUES ('2','2','1','2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `rts` (`id`,`number`,`is_active`,`created_at`,`updated_at`) VALUES ('3','3','1','2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `rts` (`id`,`number`,`is_active`,`created_at`,`updated_at`) VALUES ('4','4','1','2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `rts` (`id`,`number`,`is_active`,`created_at`,`updated_at`) VALUES ('5','5','1','2026-10-27 12:55:00','2026-10-27 12:55:00');
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('5k5If3Yj0UrIjAvgHG4NWXZiDzsJl0mo8buD11v5','7','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbEYwTjBoc1UxaFJOMmw0Y0hnMU1ETjFaMkZ1YlZFOVBTSXNJblpoYkhWbElqb2lSbUZ1VUd4cmMxVmhZakJhTTNOUVFUZE9VRGhSZVV4aVRrbEdTV3N6VXpRdksyOWlRamg1U0VkeE1VRkdlVWR4ZGtsNVFqQlRPVVEzZG5OV01rb3JkbEE1VG5saGNVTlljMjVrVlhZMk5qVXJXbTlJUldaVVVYVXhhVTlzTTNSM2JUUXpNR3RLUlM5b1VHNVVaMFYwY0ZoWFJsQmtPVWR0ZEM5UFdpc3hUV2w1UzJ4ME5XZ3daMkl5SzAxR1UwazJVa0U0ZVd4dUwyOVdWakUyTUROMFJETTVRVlJSVTNwQmNFRkJUbEpTSzBOWFExTnlSRnBQZWxOb05ESmtiQzk0TW05VFlYaHZlR2xCUW1SNWVqQm5SM2RPUVUxRVNXdG9aVEU1YTFCMmQzTmhNWE5TWTNkT1pscEtVVzFSWjB0WVEyZDNNRFZFYUhjMVQzTmpWME41YVUxd0sydFlVamcwYkhGQlIxcDBXWHB0YVdKVE0wOXdSRWQxTjFnMWVsQlNNbVpNU25CUWNFRkhabkZITldKek9Ea3lZalEwUkVWVWEzRXdaV2gxWlVGeGRDOVNVV2htWW01V1RFNUJjVkZ5VjAxeldEZDBRekUxZW1GSGFIUlhjMmxZTURCWFJVUlBaV1JJVW13M2VGQklhMVp2UmpCR1FraEVXR1J6TVRKbWNITTNkRmRMZGtwQmRUUk5UWEp3VFN0R2EySTVka1pNU1hoalFVWmlTbU40YnpneWVuSjJUbEJ1ZG1KaVl6a3lXVkJ0ZUdFMFNUTm9jRGxUVDFselRISjZUblk0Y0UxU1oydGliMDlMTVRjd2RWTm5WVVEwVTJWaUszbENRa0l4Y1ZSemRGZHNaMUJ2YVdaM1EwaDVXalprU3pKSE1VWmpNbkJ3ZDJGMVNYazBOekZtVmtsQ2FIbFhkMFpaV2xGaFlUZHlRMmRSUFQwaUxDSnRZV01pT2lJM1pUWTJZVGxqTURKbE9HTXlOelkxT0RVMFlXWXdOVEppTmpOak9XRXdZV1V5WmpBek1tRTJPVEE0TjJFNFpURm1PRFpqTURsaVpHUXhOV0l5WWpGbElpd2lkR0ZuSWpvaUluMD0=','1793292501');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('CDimt5oc7QxeryNZm7FqKY9oMfP7nW2UHxZl1Dhi','9','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJaXREU3pWbVpFSTBkWGRzTVhSeWVXcFhjMWxaWWtFOVBTSXNJblpoYkhWbElqb2lSUzk0TDAxaVdqZElNMlk0VW5Cc2JYUk5XbFUzUjJaM2RXWmFMMWg1WlVGSVpFSmFOVUZaWVRaQlltRjZTa05SY0RSMWIydENhelZSVW1waFkyMXJSMjV3YzJsNVNtTjFVVlZYTTB4RFJEUlBNMUJsTnpNeVdHdDZVMmxpUnk5dmNrUjRURkFyYW5OT05rMXVWMnRVVEN0aGNISTFOR3B6YzA4M2EwVXZRWEoyZG5aeldHMHJiM0EwTVRONlkyVlNiR0ZSVWxwYWVYUkpVWEl4WjJGYVkweFVaakVyWWt3eGEzVkVTMU5NY1dkc1pUSTRNa2N3YkVoWWVWcGxRM3AwZFVGYWJrSnNWVFU0VmpaSFpHWnhXa3hwUVdGck1VaGhaRkpLZVdrNU5VNUhNMmw2V0VNMFEyMDBkRWxqZGxoWWFHbFNWaTlwTTFSM05IbDFURk5QWTFVNFJ6bDZTak5zY0dOcFpWazNTVXBSTm5aa01IQjNZVmxLYVRWaFZ5dHlTalpZY1U5TVZrbFJlRUZwVGxsa1YyUmpiR05STmtwWmNYWm5lblpuTlhkVmF6ZHBNbVpoVFdwaVMyeHlha05pUjNBd1QwcGtlWGdyYlVoREwyTktaRmxPZEVkUVptdDJRMHgyVG5WSlJsRnVkRWhvUkRGMWJ6aG1XbXgxUW5rNU9GWnFTazR3ZUdobU16UnZSa2hZUkdaWVJ6UkZXVFJxT1RKMWNIQTRXRFozZUdoYU9HbG5VakpMVkVWdFptVlVPRFZEYVRNeWEwZE9hbk55Y0RCeGFYbHdTM1JsSzNSUWRtRldTMUpxWW1GWldsbExhRVJPUmtsTlVHUmxlRXc1U0hnclVuazFRbTkyVW5abGRTdFhNV05uUm1OS1ZIaHdRalpJVDFWa1pHdHROSEpOUWt4UFVtNXJkV2hMVFZwRVNVZFRUakZ6VlhKM1VuSTJMM2RRYW1zcldYTkRjRU5GVXpkck1WUmFRVmhWZDNKUFoyVlFSV3hUWWxGS1ZqRlpOR3BTZG5NcmRYWm5lV1l6UzJaNWIzaFBSMHBRZWxkbVdteHRTV3QxWm05Wk5uTkJaeXN5YmtaU2FVNTZXRmhSU3pSM1pUWllXRkJaYjNsU2RVbEtiaUlzSW0xaFl5STZJamN4TVRVMFpqRXhNREZpTXpJMk9XTmpNelkxTkdNeU5HWXpZalpqTW1GbFpUSXlaV1l4TkRneFpXSXpZemd3TXpOa1lqWTRNV0k0TW1GbFlUVTBORGdpTENKMFlXY2lPaUlpZlE9PQ==','1793292163');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('hi7Y399BbdAhN36AapqIajKoLPmzdb5eTdbUxX1T','4','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbkZpTkhGVU0yeElTM2RhTDJKbWJpc3pNRkZUVkdjOVBTSXNJblpoYkhWbElqb2lNbkpXVm5OeVNYRmxZbE5XZW1Wa2NVZDVRVlpZUjBSMFZDOWpZMVkyYW5vMVRHNTBUWHAxSzJsdFRXUTNOblZCZFcxUmNHWTFha2RSVTFaaVRrdFRXSEl2Ym5GMU1HdHFWQzlZUVhRd1JFb3pTRTFoUlZGUFkzWlVXbUp4WnpSaFZuSXhaRlpRVkhsTllVNUhjMWRrUkdWMWMyc3pRWGcyUTFwSFNsZG5TamhXWW1ONFVtSmFSVWM0ZDJjM2MycG1aWEpuTjFSaWFITk5USFJTSzNoamJHUk9RMWhMY0VOUVZqaHVlbHBKUVZkSFVHeERPWGRMYkZSME5WQm1aSEI0Y2xoRFJHWllXakZYWWpOUFJHSmlkM1kxVkd4ME9FVkNWbTFRWjNWU1EwZFlhV3c0YzBGemIzcEJWa1JuWmpWQlRITkRZMFp4U0hOWk5tWjRVRWx5ZFRocE1HOUlhVEF3VlhCWVRVVnljR05aUWsxTk1rNHJVSFZRYW00dlJWTnBhMkU1U0RCSk1XMHlSR1ZpTDAwd2FYZElRMmN3WkhKWk1YaG1kVXBRUVRFNFZ6STNaVmM1ZGtSM1ZFSnFhbmxHUlN0VmRURTRjblpGVTI5T2FrNDROMDlhZGpKcE9IWklUMHhvVGt4YU1GSmhWRXBTTWxBd1JtOWpaa2hMWlRkMVoydEpOMWRxWWtkclRYRkhPRFF2Tm01Nk9XNVBha0ZzY1ZKdGEySXZlamw1VjFWaU1WSklRV2g0WTBkMmIydGFUMVF5U1daQkszcE9lSGh0TW5CbVEweEZhMU5ZVm14Rk9XdGpRVTV5VlU1dlZsY3JTVkE1U0dWWU1HUTRVREpCTkVsUmVrdDRSVVZFU0V3elpXSlNVRkZJY3poWFVXaGhlak5sV2lzelVFVnhiVEZPVW1aRGJFNVpla2x2U1Zwak4zZHZiems0Y1dsR2EwOUljVlpPUldzM2MxVjZRbEZqU1U5dU9GWlBWbHBOTDAxbFFrdHJZVVJwWVZkd01DdFdjbXRHWW5ZeU5YUkpOM1JVVW14UmNUSkpZVEZRTWtFelRscFpVSEk1S3k5aVQySmxkMWt2VkcxeWIwMUdTVlJFYzBjNGFtczFaeXRET0RGS2VrdE1TMGRMVTBNM2MyNUNZMW9yVGt3MVEyMDVWbUV3TTJOUk1YaHRORlJUVHpKMlp6SlhhbGM1WW1rMFYxRnZZa1oyTjNaSWNVMVNNVUp1VTJaTU1rVXZibGRoUzI5b04xQnlTekJPZUZacmExaHZUelZEVldzelRYTkpPV2g1T1hKd2NYcFBVVXc0TUZNdlZFTnNVVTVDUlhoSlpWaFpaRWcwZEhsUUx6Sk5ZVmhYYlRSemIzWldUbFZ0WkRFeFEzbDRaWEJoTkhsTFlUZFVUMUpVTTJoVWQyUnpXR3hFWTFKUkwxSXJlWFJWTDFkb2NsaFBMMmhGU25sdFV6RkxNSGh4WTFwRlZVdG1jSEJtVVd0WmRFcEhkRlIxVTNReVlqVk5jazAzY0ZnNFVIRlJNWE0zY1haQ1pVSlZjVEppUVM5YWNWRkJaVWRXTW1kS05tVkZZeTg0YkZnMU1HSTBOR041UTIxQ1lsUlpWMEZpV1hNd2RVNHhWbXhOZGpKMFZHa3ZTamRyVm5SdVZXRnpiR1FyUWtWT1NWZENWMVptT0U5RlJqSmtaa2xSUWsxdFdUTlhZbVJXUmxJeFYyUm5TVVZIYzJjeE1FZGlaejA5SWl3aWJXRmpJam9pTjJNM1pUY3pZekZrTmpaaFpqazRaalV5Tm1FeFlUVXdabUprWkRsbFptUmlNbVJqWTJSbVkyRmpObUU0TkdNNE16Sm1OV1UyT1dOaVl6WmtZMkUzWlNJc0luUmhaeUk2SWlKOQ==','1793293460');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('lvnS2rX2IKHO2tuicl768EXnrxS6NzM8ki2L0h5l','11','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJa3RsZUc5NlRVSXpOVXBOVEhad1NUbE5lblZXYkdjOVBTSXNJblpoYkhWbElqb2lLMlpVWjFCMU0xZERjSEl4UTFoWFFXTldaM05aZHpRMVQxQldjVFJETjBORE4xZzRMMnczUVVKYVZWVXljMFJJUTFWaFp6aDJRbWhRUjNveVZtSlVNRTluUjJOVVJtNVdXVGd3WlhBMWFGUkZXV0pQWmtJNFFUZEJPRll5U0ZWaVVVVk1lbUUzTkdwNFNreFpVVXh5UkhGV1MzQklSMDl5Y2tSMVRHNXVRV2xZZEV3cmJUSlJMMWRRZUhwc2NVWmlSVWszVm5vNFNWSjJlRFZVUW5BdmNFVjRNamxrUjBKb1dtTnJXV3g1ZW1waFJFaE1ia3d3UnpoVGJqZFZTbVYwU1dscmVIQndlRmhVTUUwNFluY3ZWVElyTmtaUlVETTFOblUyTXpkeE5VaDRhbE5RY3pWclVFSjZVSG96VDFaRlQxbFFiWEpwZG1kUk9VZDVZV3RRZFU5aFVHWllUaTlHUmpoNU5GcGlSR05PTTBkbWNubGlVSEl4V0d4c1JrVkdXV0p5YzFvcmMzSkdOMm96VVRkakt6TlpaMnREVW5KS2VVdHJha2RTTjNGaFpuVnhTbGs0ZEdJd1RHZFBOVlZPWjFockwxZ3pPVE54VUhReWRqaDRiblptT0dRMlNucE9TMDVSVjJoblpURTJkblpaUjFsRGJYRlZOa1pvTWt4V2FEbFJZbkprTm1Vek9ERjJiRlJaTnpJMkt6RjBOMnh4T0UwME5URlJVRnAwTHpsNldVeG9WRU5WWlhWeVV6SnBXbkJxV2xJNVJXcGlWaTlGZFVKUVZuazVSbEJOZW1kUVVFRmhPVnBHVUcxbWJHbzRUbGhLYlhFM2VGZE5jMGd4TWpaMk4wcEZaekpHWlZSd1EwZDNjRTVNUlV0TmREQkpaWFJ6VUdoSWEzQTJVbGMyWVZGUEwwVmxUM1JHTUZjeGRXbEtia2RCUFQwaUxDSnRZV01pT2lJM1pqTmlNRGxpTVdZNFpEWTVNREppTnpWbVpETTNOV0kyWVRaaE9XTTNPRGM1WVRVeE5XVXdOalZpTVRObU5HVmlPV1F4WlRNNVpEazJOVFUxTW1KbUlpd2lkR0ZuSWpvaUluMD0=','1793293463');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('yJk5poeiei6oS2tpkqcJc1ojLWTnSeC6u42QoXB3','7','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbVpHUVdOc1ZqTlhNaTl0TmpKcmNVdHpTVUpXYUVFOVBTSXNJblpoYkhWbElqb2laVW93TmpFd2IyeEpXR05QZEhCSE0wVkljREpzVkVWRmFIcE5ha3RsTlRGYWVYZGFZMFZKYlhOUGNIRnROalJJYlhFdlMzWjRWemhSYzNvM2QxZEhiblJFTUZOaFJYaHFTR2RSZFZkUk4zaEhhWFYwVW5ScWREazBlblptVWtzeFFsTjNORlppS3pCblUxbFlURVYzV1hCV1JrcERiMVYxYVRGSWJHdFFVMkYxZUZWVWNtUkVRMlZrYmxwNU1qVjVNbTA0YlhSTmNFaElORXBDUVRoRFVUTkVMM1Z6WkcxWlNUTnlVa3hQZW5Oak9XVlNTbVJOVFd3elRETmxSM0ZEWldaNU1sVXhUM1Z2TkdsSGJrWmtkVUZOTm1GYVQyZGxVbXRhVUc1UEswVTBVMnhwVVVobGFFWnZVV3RST0VwT1JtSllhbWRyVjFoU05HUlBXbmRWY2pWT2FqWkhSbmt2WTJ0dFZESnpkR1pNWWxSd2IzaDRkbFJrT0hwWWJFTlBTRUp0YWxFMVREY3JjWGg1V0RkRFJqQkpiVGcyVkVOME5VRjVWRFpTWWxoS0x6aGlaMVp6T1RsVE9XSkxUaTl6VHlzclRXaE5NR3BHVG5wR1RsbHVaaXRZVldoa1RYSlNXRFoxV0VkSWNraHJLMDEzVDFGc1VFSlFNRFJJWWtaWGNEQkRNRzV6Y21wMlVqTlhXa3h1Ym5KaVIzVlZkemMzTm1GNVNYRXdaMmx3V1ZCSlZtMVdhRlV4ZDA5aGQwNXhVMGcxVVRKeFRrbE5OV0paV21reVp6ZE9kMnhqWjJvNWNUUlZZWGc1ZERGcFRVY3JTbkZqTUV4V1pYaEZiRk5qSzNSYVRHbGlOVVE0WjBORGRGTXJjRTF3WmxOQk1EVmFXbEUzUTBVNFMycEpVMVk1VmxneVRrcExPV2xtVUhCMFFYcHJOa0pCUFQwaUxDSnRZV01pT2lKaU56RTVZalExTkdNek4ySTVPVGd3TldGaVpHTXlPVEJoTjJZMU9ERXdOV0ZtWlRGa056TXdPVGRoTXpObVptRTVZbUkyT0RjMk5UTmxNV1k0WldFeUlpd2lkR0ZuSWpvaUluMD0=','1793293466');
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'warga',
  `rt_id` bigint(20) unsigned DEFAULT NULL,
  `block` varchar(100) DEFAULT NULL,
  `house_number` varchar(30) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `registration_status` varchar(20) NOT NULL DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  KEY `users_rt_id_registration_status_index` (`rt_id`,`registration_status`),
  KEY `users_registration_status_index` (`registration_status`),
  CONSTRAINT `users_rt_id_foreign` FOREIGN KEY (`rt_id`) REFERENCES `rts` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('1','Admin Demo','admin.demo','$2y$12$A78aeBZ1uRV1OgV.8D0n2ON.dgUee26jM1/v.RTSMkpwZl5TyuOOa','admin',NULL,NULL,NULL,'1','0','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('2','Pengurus RT 01 Demo','rt01.demo','$2y$12$SGq8itYcLODD4bC5dHSmV.LnY88TSuc8E58iXHT7Z2.yQit15RyBi','rt','1',NULL,NULL,'1','0','approved',NULL,NULL,'dd7MMGDFr48l9mOzsgL2OshbV69MyjFozXkJyIWZsyQVK2NViuEsxBrbzzp2','2026-10-27 12:55:00','2026-10-29 18:59:42');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('3','Pengurus RT 02 Demo','rt02.demo','$2y$12$tYw850ymmYhD0UCqge..7eypG.NURRsDj8aDSoxcClOT//sqN5j2W','rt','2',NULL,NULL,'1','0','approved',NULL,NULL,'txFp8lKrUAVshxW7Miej9RcFIb9SwlJTCyl6YDL9laVyjVs3nZv5qDCrszvh','2026-10-27 12:55:01','2026-10-27 13:21:18');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('4','Bendahara Demo','bendahara.demo','$2y$12$uFMAbJhTT2fxyDJ3B8/ZvedYBZrcDozUBi9L6k2Nv3.2Hag5e4SrO','bendahara',NULL,NULL,NULL,'1','0','approved',NULL,NULL,'6AXswiCowUZDcnrtzigtPToFYdBaNiDOViwHG3j2jIRj8ehrD3T2OEoj8Y1E','2026-10-27 12:55:01','2026-10-29 23:10:24');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('7','Risydha Lyna Dewi Azizah','risydha_lyna','$2y$12$Xl6Q8qCkm6S77pQ8jebm.e33SpDuN2xkY5KEkdeGzuyKfYaEIU28m','warga','2','E3','9','1','0','approved',NULL,'2026-10-27 13:21:35','0E8sHc8Xug9KQFUClJLgSpCsVvD4xfoEDiwkXBMI3ZiPfUU2RdY5lwvA1prv','2026-10-27 13:09:50','2026-10-29 23:48:34');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('8','Budi Arif Ariestiady','budi.arif14','$2y$12$v3Cn0T5ekj2LaAN0IDoImOjvehlMXi7OTiobwD4Q58r9SNJNUNxOK','warga','1','D4','2','1','0','approved',NULL,'2026-10-29 19:04:03',NULL,'2026-10-29 19:02:15','2026-10-29 19:04:03');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('9','lyna dewi','lyna.dewi24','$2y$12$gP1Zf4x3XZqkdduL3Ety3.zGzhNiIa3t64ULQLtJ6410lBfwmw2h.','warga','1','D2','3','1','0','approved',NULL,'2026-10-29 23:41:07','mCcHZdkUfDSUb4wjzYFu6eXLExoe39FgoAn1ZUoYivj2Wuc2aO4NYvZdHlYm','2026-10-29 19:07:07','2026-10-29 23:43:07');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('10','Ena Dewi','fajrina02','$2y$12$Tv9kn6iEGXD7FbOecBcCiugVggSII.CDuwtHtwp9mCwqII8kjz5Jq','warga','1','B5','18','1','0','approved',NULL,'2026-10-29 23:35:02',NULL,'2026-10-29 23:34:24','2026-10-29 23:35:02');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('11','Irfan Hakim','hakimirfan77','$2y$12$SL7V3HCv1sOUfuTkN4mcHesUIjFLxgdIU.kruc5hgiCKaPU.RQFHi','warga','2','C3','4','1','0','approved',NULL,'2026-10-29 23:47:10',NULL,'2026-10-29 23:44:48','2026-10-29 23:47:10');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('12','Inces Imut','incescentil2020','$2y$12$F2cr.AUJGUrlH2jm00is4OJ1WbGOr7l3pR50UhEx8/8SXxkyfYmva','warga','2','B2','2','1','0','approved',NULL,'2026-10-29 23:47:01',NULL,'2026-10-29 23:46:24','2026-10-29 23:47:01');
SET FOREIGN_KEY_CHECKS=1;
