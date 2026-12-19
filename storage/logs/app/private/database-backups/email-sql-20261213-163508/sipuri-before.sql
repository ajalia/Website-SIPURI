-- Restore only into a NEW EMPTY database. No DROP statements.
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
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1574bddb75c78a6fd2251d61e2993b5146201319','i:1;','1795502419');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1574bddb75c78a6fd2251d61e2993b5146201319:timer','i:1795502419;','1795502419');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-17ba0791499db908433b80f37c5fbc89b870084b','i:1;','1793293465');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-17ba0791499db908433b80f37c5fbc89b870084b:timer','i:1793293465;','1793293465');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a','i:1;','1795502685');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a:timer','i:1795502685;','1795502685');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab','i:3;','1797133396');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer','i:1797133396;','1797133396');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;','1797131737');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1797131737;','1797131737');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1793082137;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda','i:1;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda:timer','i:1793292949;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4','i:2;','1794157171');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4:timer','i:1794157171;','1794157171');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0','i:1;','1793275241');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0:timer','i:1793275241;','1793275241');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-f1abd670358e036c31296e66b3b66c382ac00812','i:1;','1794896463');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-f1abd670358e036c31296e66b3b66c382ac00812:timer','i:1794896463;','1794896463');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-fa35e192121eabf3dabf9f5ea6abdbcbc107ac3b','i:1;','1794157638');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-fa35e192121eabf3dabf9f5ea6abdbcbc107ac3b:timer','i:1794157638;','1794157638');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:687f5a2001b8f740204a779ea753209f60d8d1fdeafddb74c4b8ad5125d8a9c5','i:1;','1793276279');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:687f5a2001b8f740204a779ea753209f60d8d1fdeafddb74c4b8ad5125d8a9c5:timer','i:1793276279;','1793276279');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:860aa75c9f7757e444988babfa6af78d7046834c4b6a184838e8f01a7fa90fd1','i:2;','1794158341');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-login:860aa75c9f7757e444988babfa6af78d7046834c4b6a184838e8f01a7fa90fd1:timer','i:1794158341;','1794158341');
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `cash_books` (
  `id` tinyint(3) unsigned NOT NULL,
  `starts_on` date DEFAULT NULL,
  `opening_balance` bigint(20) DEFAULT NULL,
  `configured_by` bigint(20) unsigned DEFAULT NULL,
  `configured_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cash_books_configured_by_foreign` (`configured_by`),
  CONSTRAINT `cash_books_configured_by_foreign` FOREIGN KEY (`configured_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cash_books` (`id`,`starts_on`,`opening_balance`,`configured_by`,`configured_at`) VALUES ('1','2026-09-08','0','4','2026-11-08 22:57:05');
CREATE TABLE `cash_proofs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `source_kind` varchar(12) NOT NULL,
  `source_id` bigint(20) unsigned NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime` varchar(50) NOT NULL,
  `file_size` int(10) unsigned NOT NULL,
  `uploaded_by` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `cash_proofs_uploaded_by_foreign` (`uploaded_by`),
  KEY `cash_proofs_source_kind_source_id_index` (`source_kind`,`source_id`),
  CONSTRAINT `cash_proofs_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('1','manual','1','proofs/7XxU06CwCtE2xQA5WPf7JhWPqm2LHjjQyjFYS9MB.png','image/png','2460060','4','2026-11-08 22:58:09');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('2','manual','2','proofs/dSaKBnDeysWE8XqUY2VMsbIeXYYSsa3TXiOXpiZL.pdf','application/pdf','3339327','4','2026-11-08 22:59:24');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('3','manual','3','proofs/h07CaVis2CjH9BvrF1xXUmWOYmqoetc9ZaSr57Rd.jpg','image/jpeg','530103','4','2026-11-08 23:05:24');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('4','manual','4','proofs/NPYlcf09UmeZq1bVXi8oS7muAVDSDRRa313COL2M.png','image/png','2460060','4','2026-11-08 23:06:01');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('5','manual','5','proofs/Dy3Dq19rAEaD4Stlfj7orQMTXx0wzhKo3DcAN65b.jpg','image/jpeg','189343','4','2026-11-08 23:06:57');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('6','manual','6','proofs/2RScG1DKpd4Jyxhpw9t8mPujyob0tcrlYENWmxNP.pdf','application/pdf','3034890','4','2026-11-08 23:11:16');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('7','manual','7','proofs/1hfTSoTFWwSRqV766PfvecRS9z7dzC9B8psFBSn8.pdf','application/pdf','392147','4','2026-11-08 23:11:54');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('8','manual','8','proofs/IZRGeZAjAQQQcq02bjwLxqTZKVYY9wAdqN6veGo8.jpg','image/jpeg','17200','4','2026-11-24 13:43:45');
CREATE TABLE `cash_transactions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `request_key` char(36) NOT NULL,
  `kind` varchar(12) NOT NULL,
  `transaction_date` date NOT NULL,
  `description` varchar(1000) NOT NULL,
  `amount` bigint(20) unsigned NOT NULL,
  `recorded_by` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `cash_transactions_request_key_unique` (`request_key`),
  KEY `cash_transactions_recorded_by_foreign` (`recorded_by`),
  KEY `cash_transactions_transaction_date_index` (`transaction_date`),
  CONSTRAINT `cash_transactions_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('1','21f603c1-743d-4846-b3a2-729142cad2c2','income','2026-09-08','donasi karahutla','100000','4','2026-11-08 22:58:09');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('2','8bc8a35b-8d4e-415d-bd45-0d9a816cea7c','expense','2026-10-09','makan makan bos','80000','4','2026-11-08 22:59:24');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('3','9fe44c92-6894-4eb6-a9a3-95756ae5a0bb','income','2026-11-02','hasil malakin kosan','300000','4','2026-11-08 23:05:24');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('4','da59f8da-a48a-4c40-8e30-dd63a193533b','expense','2026-11-04','kasih makan kucing','20000','4','2026-11-08 23:06:01');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('5','ea955396-54be-4f7d-bae1-5e6c890f2ad7','expense','2026-11-07','beli jajanan','34000','4','2026-11-08 23:06:57');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('6','227f428d-ffdd-4996-be82-a962538afab0','income','2026-11-07','dari donatur dilarang ngatur','2300000','4','2026-11-08 23:11:16');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('7','0e88532a-9b04-4ac8-ba14-95e3591a15b3','expense','2026-11-08','botram satu komplek','800000','4','2026-11-08 23:11:54');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('8','c7c3a29a-229e-464e-bda8-2468c387312d','income','2026-11-24','iuran warga bulan januari','125000','4','2026-11-24 13:43:45');
CREATE TABLE `credential_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `actor_id` bigint(20) unsigned DEFAULT NULL,
  `target_id` bigint(20) unsigned NOT NULL,
  `actor_label` varchar(150) DEFAULT NULL,
  `kind` varchar(30) NOT NULL,
  `nonce_hash` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `credential_events_nonce_hash_unique` (`nonce_hash`),
  KEY `credential_events_actor_id_foreign` (`actor_id`),
  KEY `credential_events_target_id_foreign` (`target_id`),
  CONSTRAINT `credential_events_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`),
  CONSTRAINT `credential_events_target_id_foreign` FOREIGN KEY (`target_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('1','1','13',NULL,'officer_reset','5493bb03791c2d5b9b30ba8472847f18e77864dfdd6f9aa1a76de34364cf8f52','2026-11-08 23:56:40');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('2','13','13',NULL,'self_change','11a325cf36e190a857732e8c4cd499e574525d277776bc8bad05dd563553601a','2026-11-08 23:58:58');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('3','14','14',NULL,'self_change','66361109064d4ae337be3fca62ec06d2467d7f4bd33f54def99d6f33b46aca4c','2026-11-09 00:06:19');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('4','1','13',NULL,'officer_reset','f6b79f4ad5e5a4663973d24493643665d52f080ca52b720cc0710857b0099130','2026-11-09 00:07:46');
CREATE TABLE `culinary_menu_photos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `public_content_id` bigint(20) unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `request_key` varchar(80) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `culinary_menu_photos_request_key_unique` (`request_key`),
  KEY `culinary_menu_photos_public_content_id_foreign` (`public_content_id`),
  CONSTRAINT `culinary_menu_photos_public_content_id_foreign` FOREIGN KEY (`public_content_id`) REFERENCES `public_contents` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `culinary_menus` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `public_content_id` bigint(20) unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `price` bigint(20) unsigned NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `request_key` char(36) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `culinary_menus_request_key_unique` (`request_key`),
  KEY `culinary_menus_public_content_id_foreign` (`public_content_id`),
  CONSTRAINT `culinary_menus_public_content_id_foreign` FOREIGN KEY (`public_content_id`) REFERENCES `public_contents` (`id`)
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('1','7','1','120000','2026-10-20','4','2026-10-29 23:56:07','2026-10-29 23:56:07','2026-10-29 23:56:07');
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('2','12','3','120000','2026-09-08','4','2026-10-30 00:03:57','2026-10-30 00:03:57','2026-10-30 00:03:57');
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('3','26','4','125000','2026-11-12','4','2026-11-17 13:20:46','2026-11-17 13:20:46','2026-11-17 13:20:46');
INSERT INTO `dues_income_entries` (`id`,`invoice_id`,`payment_submission_id`,`amount`,`transaction_date`,`recorded_by`,`recorded_at`,`created_at`,`updated_at`) VALUES ('4','34','5','125000','2026-11-24','4','2026-11-24 13:40:46','2026-11-24 13:40:46','2026-11-24 13:40:46');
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('1','2026','10','125000','2026-10-31','6','4','2026-10-29 23:51:10','2026-10-29 23:51:10','2026-10-29 23:51:10');
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('2','2026','9','120000','2026-10-22','6','4','2026-10-29 23:51:42','2026-10-29 23:51:42','2026-10-29 23:51:42');
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('3','2027','12','5000000','2027-12-24','7','4','2026-11-17 13:09:36','2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('4','2026','12','125000','2026-11-30','7','4','2026-11-17 13:19:08','2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `dues_periods` (`id`,`year`,`month`,`amount`,`due_date`,`target_count`,`issued_by`,`issued_at`,`created_at`,`updated_at`) VALUES ('5','2027','1','125000','2027-01-31','8','4','2026-11-24 13:34:06','2026-11-24 13:34:06','2026-11-24 13:34:06');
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
CREATE TABLE `financial_reports` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `year` smallint(5) unsigned NOT NULL,
  `month` tinyint(3) unsigned NOT NULL,
  `version` int(10) unsigned NOT NULL,
  `source_fingerprint` varchar(64) NOT NULL,
  `request_hash` varchar(64) NOT NULL,
  `summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`summary`)),
  `public_rows` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`public_rows`)),
  `published_by` bigint(20) unsigned NOT NULL,
  `published_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `financial_reports_year_month_version_unique` (`year`,`month`,`version`),
  UNIQUE KEY `financial_reports_request_hash_unique` (`request_hash`),
  KEY `financial_reports_published_by_foreign` (`published_by`),
  CONSTRAINT `financial_reports_published_by_foreign` FOREIGN KEY (`published_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('1','2026','10','1','86a6f8a8587b102995505949ba980df7d8e2b43f705d45d8b723b9803bc35ca5','399969ce9f80107340171bc964697781992efddf862a3f4858d87592220e6788','{\"opening\":220000,\"income\":120000,\"expense\":80000,\"closing\":260000}','[{\"date\":\"2026-10-09\",\"description\":\"makan makan bos\",\"income\":0,\"expense\":80000},{\"date\":\"2026-10-20\",\"description\":\"Penerimaan iuran warga\",\"income\":120000,\"expense\":0}]','1','2026-11-08 23:01:40');
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('2','2026','11','1','8a9fd57a0a7b40ba50a2e9d6a552d91504768f5b69f45770c9e22a14e918208c','e806321b5ca003fcb971ff926210703dd662aefb47a320df7d897af52cd62c57','{\"opening\":260000,\"income\":300000,\"expense\":54000,\"closing\":506000}','[{\"date\":\"2026-11-02\",\"description\":\"hasil malakin kosan\",\"income\":300000,\"expense\":0},{\"date\":\"2026-11-04\",\"description\":\"kasih makan kucing\",\"income\":0,\"expense\":20000},{\"date\":\"2026-11-07\",\"description\":\"beli jajanan\",\"income\":0,\"expense\":34000}]','1','2026-11-08 23:07:35');
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('3','2026','11','2','96f7de9b830eac1e477acb57b2c6b2071a89437b79516ef6f5e5f64c0fc559d4','e557d4fd0762f94a98a58b6bed18c8f55d6d3cf451b096153cfda61674e96191','{\"opening\":260000,\"income\":2600000,\"expense\":854000,\"closing\":2006000}','[{\"date\":\"2026-11-02\",\"description\":\"hasil malakin kosan\",\"income\":300000,\"expense\":0},{\"date\":\"2026-11-04\",\"description\":\"kasih makan kucing\",\"income\":0,\"expense\":20000},{\"date\":\"2026-11-07\",\"description\":\"beli jajanan\",\"income\":0,\"expense\":34000},{\"date\":\"2026-11-07\",\"description\":\"dari donatur dilarang ngatur\",\"income\":2300000,\"expense\":0},{\"date\":\"2026-11-08\",\"description\":\"botram satu komplek\",\"income\":0,\"expense\":800000}]','1','2026-11-08 23:12:25');
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('4','2026','11','3','6d3942b256be063a5d887fd6380313b6d80182e27f4c798d9118ec03f6ee3f2d','234742777f46eddd54762d068a4289d273681e40a11c3799518dfc212afc4c72','{\"opening\":260000,\"income\":2975000,\"expense\":854000,\"closing\":2381000}','[{\"date\":\"2026-11-02\",\"description\":\"Iuran Kostan\",\"income\":300000,\"expense\":0},{\"date\":\"2026-11-04\",\"description\":\"kasih makan kucing\",\"income\":0,\"expense\":20000},{\"date\":\"2026-11-07\",\"description\":\"beli jajanan\",\"income\":0,\"expense\":34000},{\"date\":\"2026-11-07\",\"description\":\"dari donatur dilarang ngatur\",\"income\":2300000,\"expense\":0},{\"date\":\"2026-11-08\",\"description\":\"botram satu komplek\",\"income\":0,\"expense\":800000},{\"date\":\"2026-11-12\",\"description\":\"Penerimaan iuran warga\",\"income\":125000,\"expense\":0},{\"date\":\"2026-11-24\",\"description\":\"Penerimaan iuran warga\",\"income\":125000,\"expense\":0},{\"date\":\"2026-11-24\",\"description\":\"iuran warga bulan januari\",\"income\":125000,\"expense\":0}]','1','2026-11-24 13:47:27');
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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('1','2','7','Risydha Lyna Dewi Azizah','E3','9','2026-10-27 13:21:35',NULL,NULL,NULL,'2026-10-27 13:21:35','2026-10-29 23:25:23');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('2','3','8','Budi Arif Ariestiady','D4','2','2026-10-29 19:04:03',NULL,NULL,NULL,'2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('3','4','10','Ena Dewi','B5','18','2026-10-29 23:35:02',NULL,NULL,NULL,'2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('4','5','9','lyna dewi','D2','3','2026-10-29 23:41:07',NULL,NULL,NULL,'2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('5','6','12','Inces Imut','B2','2','2026-10-29 23:47:01',NULL,NULL,NULL,'2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('6','7','11','Irfan Hakim','C3','4','2026-10-29 23:47:10',NULL,NULL,NULL,'2026-10-29 23:47:10','2026-10-29 23:47:10');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('7','8','15','via','D3','19','2026-11-17 13:04:51',NULL,NULL,NULL,'2026-11-17 13:04:51','2026-11-17 13:04:51');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('8','9','16','rani','F6','16','2026-11-24 13:27:23',NULL,NULL,NULL,'2026-11-24 13:27:23','2026-11-24 13:27:23');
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('2','2','E3','9','7','2026-10-27 13:21:35','2026-10-29 23:25:23');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('3','1','D4','2','8','2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('4','1','B5','18','10','2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('5','1','D2','3','9','2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('6','2','B2','2','12','2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('7','2','C3','4','11','2026-10-29 23:47:10','2026-10-29 23:47:10');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('8','2','D3','19','15','2026-11-17 13:04:51','2026-11-17 13:04:51');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('9','2','F6','16','16','2026-11-24 13:27:23','2026-11-24 13:27:23');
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
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('13','3','2','1','7','Risydha Lyna Dewi Azizah','E3','9','2','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('14','3','3','2','8','Budi Arif Ariestiady','D4','2','1','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('15','3','4','3','10','Ena Dewi','B5','18','1','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('16','3','5','4','9','lyna dewi','D2','3','1','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('17','3','6','5','12','Inces Imut','B2','2','2','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('18','3','7','6','11','Irfan Hakim','C3','4','2','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('19','3','8','7','15','via','D3','19','2','5000000','2027-12-24','unpaid',NULL,'2026-11-17 13:09:36','2026-11-17 13:09:36');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('20','4','2','1','7','Risydha Lyna Dewi Azizah','E3','9','2','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('21','4','3','2','8','Budi Arif Ariestiady','D4','2','1','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('22','4','4','3','10','Ena Dewi','B5','18','1','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('23','4','5','4','9','lyna dewi','D2','3','1','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('24','4','6','5','12','Inces Imut','B2','2','2','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('25','4','7','6','11','Irfan Hakim','C3','4','2','125000','2026-11-30','unpaid',NULL,'2026-11-17 13:19:08','2026-11-17 13:19:08');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('26','4','8','7','15','via','D3','19','2','125000','2026-11-30','paid','2026-11-17 13:20:46','2026-11-17 13:19:08','2026-11-17 13:20:46');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('27','5','2','1','7','Risydha Lyna Dewi Azizah','E3','9','2','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('28','5','3','2','8','Budi Arif Ariestiady','D4','2','1','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('29','5','4','3','10','Ena Dewi','B5','18','1','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('30','5','5','4','9','lyna dewi','D2','3','1','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('31','5','6','5','12','Inces Imut','B2','2','2','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('32','5','7','6','11','Irfan Hakim','C3','4','2','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('33','5','8','7','15','via','D3','19','2','125000','2027-01-31','unpaid',NULL,'2026-11-24 13:34:06','2026-11-24 13:34:06');
INSERT INTO `invoices` (`id`,`dues_period_id`,`house_id`,`house_residency_id`,`user_id`,`resident_name`,`block`,`house_number`,`rt_number`,`amount`,`due_date`,`status`,`settled_at`,`created_at`,`updated_at`) VALUES ('34','5','9','8','16','rani','F6','16','2','125000','2027-01-31','paid','2026-11-24 13:40:46','2026-11-24 13:34:06','2026-11-24 13:40:46');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('4','2026_10_29_000003_create_house_residencies','2');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('5','2026_10_29_000004_normalize_addresses_and_add_write_lock','3');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('6','2026_10_29_000005_create_dues_and_payments','4');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('7','2026_10_30_000006_add_credential_security','5');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('8','2026_11_08_000007_create_cash_book_and_reports','6');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('9','2026_11_08_000008_create_staff_account_audit','7');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('10','2026_11_09_000009_create_public_contents','8');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('11','2026_12_12_000010_extend_public_content_and_menus','9');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('12','2026_12_13_000011_create_culinary_menu_photos','10');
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('1','7','7','2026-10-20','120000','proofs/kXt1JnLz0vVwOzYJnBwIC2gQX2fStFjqol11VcvB.png','image/png','2460060','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'7',NULL,'4','2026-10-29 23:56:07','2026-10-29 23:54:49','2026-10-29 23:56:07');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('2','12','11','2026-09-08','120000','proofs/j30tPTU7ZEj2APEtC6DcIOuEohQak9FT6ooNcWFM.jpg','image/jpeg','530103','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','rejected',NULL,NULL,'ga sesuai','4','2026-10-30 00:02:53','2026-10-29 23:59:16','2026-10-30 00:02:53');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('3','12','11','2026-09-08','120000','proofs/XxtfsIotxodJ751HAPbTv9hugrp13jwpyiiZ6Y9X.jpg','image/jpeg','530103','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'12',NULL,'4','2026-10-30 00:03:57','2026-10-30 00:03:25','2026-10-30 00:03:57');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('4','26','15','2026-11-12','125000','proofs/UcYOI2XHTZbHV7U67FIccAOo0trToEetdWl3acvx.jpg','image/jpeg','19563','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'26',NULL,'4','2026-11-17 13:20:46','2026-11-17 13:20:04','2026-11-17 13:20:46');
INSERT INTO `payment_submissions` (`id`,`invoice_id`,`user_id`,`paid_on`,`amount`,`proof_path`,`mime`,`file_size`,`bank_name`,`account_number`,`account_holder`,`status`,`pending_invoice_id`,`accepted_invoice_id`,`rejection_reason`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`) VALUES ('5','34','16','2026-11-24','125000','proofs/3DgC97M577QnskIWBqv8sA4hqf6g5VTQpKqk94Ou.jpg','image/jpeg','17200','Bank Jatinangor','098765432','a.n. Puri Indah Jatinangor','accepted',NULL,'34',NULL,'4','2026-11-24 13:40:46','2026-11-24 13:39:20','2026-11-24 13:40:46');
CREATE TABLE `public_content_locks` (
  `id` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `public_content_locks` (`id`) VALUES ('1');
CREATE TABLE `public_contents` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `section` varchar(20) NOT NULL,
  `singleton_key` varchar(20) DEFAULT NULL,
  `request_key` char(36) NOT NULL,
  `name` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_visible` tinyint(1) NOT NULL DEFAULT 0,
  `version` int(10) unsigned NOT NULL DEFAULT 1,
  `job_title` varchar(120) DEFAULT NULL,
  `area_level` varchar(2) DEFAULT NULL,
  `rt_id` bigint(20) unsigned DEFAULT NULL,
  `block` varchar(100) DEFAULT NULL,
  `house_number` varchar(30) DEFAULT NULL,
  `opens_at` varchar(5) DEFAULT NULL,
  `closes_at` varchar(5) DEFAULT NULL,
  `created_by` bigint(20) unsigned NOT NULL,
  `updated_by` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `schedule` text DEFAULT NULL,
  `maps_url` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `public_contents_request_key_unique` (`request_key`),
  UNIQUE KEY `public_contents_singleton_key_unique` (`singleton_key`),
  KEY `public_contents_rt_id_foreign` (`rt_id`),
  KEY `public_contents_created_by_foreign` (`created_by`),
  KEY `public_contents_updated_by_foreign` (`updated_by`),
  KEY `public_contents_section_is_visible_id_index` (`section`,`is_visible`,`id`),
  KEY `public_contents_section_index` (`section`),
  CONSTRAINT `public_contents_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `public_contents_rt_id_foreign` FOREIGN KEY (`rt_id`) REFERENCES `rts` (`id`),
  CONSTRAINT `public_contents_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('1','kuliner',NULL,'16f9ff8c-6abf-4833-8c84-6dedc147dcf2','Ayam Geprek Rara','Banyak pilihan ayam geprek yang enak','images/pdrT4ygyVC1AkIlMcsvgto3guYq1jihjG7f3X3N5.jpg','1','1',NULL,NULL,NULL,'D4','2','09:00','22:00','1','1','2026-11-09 00:43:31','2026-11-09 00:43:31',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('2','banner','banner','336dfc08-0432-4662-b1aa-1013686ec381','Lingkungan Asri.\r\nWarga Terhubung.','Kenali lingkungan Puri Indah dan akses layanan administrasi warga melalui SIPURI.','images/1NIly6SLeGW0D743Nl1tS3rUSv3icvNpWWEpm7BS.jpg','1','1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:53:35','2026-11-17 12:53:35',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('3','profil','profil','5ca594dd-f793-4479-9af8-b57b53d1e003','Mengenal Puri Indah','Puri Indah merupakan lingkungan perumahan di Cikeruh, Jatinangor. Di sini, warga berbagi ruang tinggal, menggunakan fasilitas bersama, dan berkoordinasi dengan pengurus lingkungan.','images/lughHk4ZNUHLNjrsgIrjhVLonyxTj59piRJdElTs.jpg','1','1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:53:45','2026-11-17 12:53:45',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('4','fasilitas',NULL,'7c8ea779-14f6-4aee-afd6-a04c48ec5e5a','Lapangan Tennis','Lapangan tennis untuk fasilitas waarga dalam melakukan aktivitas olahraga','images/ewo8B8guLfjWZg8cUstEcT0u44E8YUbxRpv1hI1I.jpg','1','3',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:54:28','2026-12-13 10:42:17','06.00 - 00.00','https://maps.app.goo.gl/ZT7FUFHzZpM2qhzh9?g_st=aw');
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('5','fasilitas',NULL,'4e379282-1109-458a-8965-596e358b8bd3','Masjid Al Jihad','Fasilitas untuk beribadah warga','images/kX2nFPct0j03JVk7MsNxGb9Jmfp27praitmJ0Uv4.jpg','1','3',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:55:10','2026-12-13 10:43:07','00.00 00.00','https://maps.app.goo.gl/L8gCQzScZ1v9j6da9?g_st=aw');
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('6','fasilitas',NULL,'5c46a6b1-ca2a-4d29-963f-8d55e0a570a6','Posyandu','sarana untuk imunisasi balita dan kesehatan ibu hamil','images/w371JpTrZ7ldwDVsgKAjodNi0Rn2LyDRF0GX2r4F.jpg','1','1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:55:45','2026-11-17 12:55:45',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('7','pengurus',NULL,'6a0838d7-317b-49a0-ad13-de875cb5327d','Yanto Supriyadi',NULL,'images/RKmHQpxsbiE8Rg8yGuTwTQhe6Tq5JmFBrg2iuQnh.jpg','1','2','Ketua RW','RW',NULL,NULL,NULL,NULL,NULL,'1','1','2026-11-17 12:57:56','2026-11-24 12:36:02',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('8','kuliner',NULL,'274f46b0-686e-4395-9a8c-62e13b6e9fde','Warung Nasi Lawang Sewu','Menyediakan berbagai makanan seperti ayam goreng, nasi goreng yang terjangkau','images/y0xoFpciOEjEs9cOwj8BMegi4YU9HUCTCBDjiasC.jpg','1','1',NULL,NULL,NULL,'C3','21','08:00','22:00','1','1','2026-11-17 12:59:00','2026-11-17 12:59:00',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('9','kuliner',NULL,'62fa7371-c38b-409c-bf5e-bfd3e874ed5a','Kanopee Cafe','Menyediakan tempat nugas dan berbagai kopi yang enak','images/kOQvIvzVd4fqsvLr2vdemZFlszKB9xqleLBEIveJ.jpg','1','1',NULL,NULL,NULL,'B1','10','11:00','23:00','1','1','2026-11-17 12:59:51','2026-11-17 12:59:51',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('10','pengurus',NULL,'1cb7049e-38d9-4732-a529-83e369ed5597','Mamat Bagas',NULL,'images/ePHEkjScKU59byPX18TqAKk4gS3D8GmFn9GdRYUp.jpg','1','1','Ketua','RT','1',NULL,NULL,NULL,NULL,'1','1','2026-11-24 12:35:31','2026-11-24 12:35:31',NULL,NULL);
INSERT INTO `public_contents` (`id`,`section`,`singleton_key`,`request_key`,`name`,`description`,`image_path`,`is_visible`,`version`,`job_title`,`area_level`,`rt_id`,`block`,`house_number`,`opens_at`,`closes_at`,`created_by`,`updated_by`,`created_at`,`updated_at`,`schedule`,`maps_url`) VALUES ('11','pengurus',NULL,'5e6c2d3e-6cd6-4799-a9de-dff868b78e21','Nur Hamidah',NULL,'images/PebhsXa44Vw4aO82E5Yqh0uNuubIx7WrH4Db8oK1.jpg','1','1','Ketua','RT','2',NULL,NULL,NULL,NULL,'1','1','2026-11-24 12:37:47','2026-11-24 12:37:47',NULL,NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('2','7','3','approved',NULL,'{\"name\":\"Risydha Lyna Dewi Azizah\",\"username\":\"risydha_lyna\",\"rt_id\":2,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-27 13:21:35','2026-10-27 13:21:35');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('3','8','2','approved',NULL,'{\"name\":\"Budi Arif Ariestiady\",\"username\":\"budi.arif14\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('4','9','2','rejected','udah ada yg daftar di situ','{\"name\":\"lyna dewi\",\"username\":\"lyna.dewi24\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:07:35','2026-10-29 19:07:35');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('5','10','2','approved',NULL,'{\"name\":\"Ena Dewi\",\"username\":\"fajrina02\",\"rt_id\":1,\"block\":\"B5\",\"house_number\":\"18\"}','2026-10-29 23:35:02','2026-10-29 23:35:02');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('6','9','2','approved',NULL,'{\"name\":\"lyna dewi\",\"username\":\"lyna.dewi24\",\"rt_id\":1,\"block\":\"D2\",\"house_number\":\"3\"}','2026-10-29 23:41:07','2026-10-29 23:41:07');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('7','12','3','approved',NULL,'{\"name\":\"Inces Imut\",\"username\":\"incescentil2020\",\"rt_id\":2,\"block\":\"B2\",\"house_number\":\"2\"}','2026-10-29 23:47:01','2026-10-29 23:47:01');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('8','11','3','approved',NULL,'{\"name\":\"Irfan Hakim\",\"username\":\"hakimirfan77\",\"rt_id\":2,\"block\":\"C3\",\"house_number\":\"4\"}','2026-10-29 23:47:10','2026-10-29 23:47:10');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('9','15','3','approved',NULL,'{\"name\":\"via\",\"username\":\"viarani\",\"rt_id\":2,\"block\":\"D3\",\"house_number\":\"19\"}','2026-11-17 13:04:51','2026-11-17 13:04:51');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('10','16','3','approved',NULL,'{\"name\":\"rani\",\"username\":\"viaranirwn\",\"rt_id\":2,\"block\":\"F6\",\"house_number\":\"16\"}','2026-11-24 13:27:23','2026-11-24 13:27:23');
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
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('DZZlV78E2S2RIkb66jvG3nZ2j9vaLSva1XgN0PsL',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','ZXlKcGRpSTZJbHBwSzJFMllXRTBWbFV6VFVNNFpGSlRSM1pXYkhjOVBTSXNJblpoYkhWbElqb2lXbkJLTTJaeWJIcGlhSFpLTkhSdVVWZ3pORGcyU1hwS1MzVnNkV3R1UjBSM2MyNVpaM0ZJSzBwUVVGVkxhbTFVTTBFck9IQmFUMlJEY1M5aGRTOTROVGRpTkdwTmRqRTFUVk55V21WV1RTdGlWbTVCV2tGVGRYSm9kakIxWTJGd1lXRjBhMVJJTWtsSVdtZG5lVzl5ZEZCRE56UXpVQzlRT1dKbGIwSlhNbTAwYWt4R1ZFRlVUM2xRUVZNclExWXpOak14ZVZWS1ZqUlJZbE5OS3pkaGNrZHFWM1EyYjJwemFXNXFNbFZSVUhZNVpVVkNRemxsTVZOMVdreDBhbUpqV1RCbFNYWnVRbkUxTVhjMk16QkdObGN4YkZCMlpraFphR2RIT0dKVlRFMHZSMloxTkRCTVFraE9OMVowVlVSYU5FODJVV0ZVWVhWaFFVRlJiamhqYmtaU1ZITnNRM1ZqWTI4emIxQjBZVTV1WlhGRFJqaG1XbVlyUml0WFNHMTNTaloyUW5aYVR6YzFRV1pzVkVkc056bERkMlZhYUU1S1pXazNOVkpIWW5kd2F6RkZWak5hTkhsdFVYaFdObU4xVEVwQ1VWSm1ZWFE1ZW1aTFIyaFVSbUk1Vm5wcFdsUjJMMkUwWTNKQ2JVVTJiemtyUjJ4V2JHTnBiMFJCUzBkSUlpd2liV0ZqSWpvaU5qQTJNemN6WmpNME1HRm1NR0ZtWTJNMFltWXdOVFF4TlRSbU1qVTVNR1ppTXpFMU1XSTFZakprTlRJM1lqTmxNVFpqTVRJeE1EazFNakUwTXpWaU9DSXNJblJoWnlJNklpSjk=','1797146334');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('ORI1mmXt2U0ASFRgEjBgySfmlEV5zKctOS4IuiBe',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','ZXlKcGRpSTZJamRUYmtaVGNrMXhhVGRGYTBzNVJXWTJNRzF4TTFFOVBTSXNJblpoYkhWbElqb2lkMjFsVlRSTGNtSlBjRmx1VEdVM1RqYzJNbVpvUVZack4xVlJkSEpuWnpScE0zcDRVM2xuWVZOb1JGcDNZbmRWVUZaNGRqbEdja3gzVlVRd2VEVlhTM3BQUVdVd1VDdEJXRkpqVDA5YU4yMXVVMGN6U1U0MWRXRmxWMHA1YlVscFVsSkxXV3hDVkVkQlNXRllNR3N2T0V0d1QzTk9WRFV6ZVhRMWExSjBPREpLVFhKRllUaE1PRWQyYUdSc2IwTnZSSE1yVEhOUFYzVllURk5MY1RkdGVGVnZUakV2UTJOc2JGSjRZMDk0VVZBMWNteEhLeXN4Vkc0eFYzbHZjamd3VVZCeVNHUXlhWE5PT1ZORU1VNUtTekEyVlROcFNHZG1USFZOU0ZacFEzbEhWRWRhUkZOSFdqQTRWRkpaTm1SRmNTdEhOWFYyT0dKTFNubDZTbWRFVTNOM1RtWlJLMmxsUTBGT1dXTlpiMUJST0hKcVFUSlBRVFZNTTFOVUwyc3dSM0pOTUZoT1pITk1lWEJxY3psbWJUVnBUemhyY0dRMFEwdDJPVmRCYm1Vck0xQTNORlZDVlZaV0wzcDRiMnBSUTBvelJIRjNTbUpNWlhSaWFVSnRNeTlRVVhKMVRqbFVRMUJyYUhvelZqYzBTMnBXY0d3MmMxZHpVRTFFY0ZKVUlpd2liV0ZqSWpvaVlUVTFZVFl6TjJNNVl6TTFOalpoWWpRNFptSTBZMlJoWTJVd1ltSmpNREZqTWpRME5tTXpPV05rWXpZMlptSTFaakU0TWpZNE5XUTJNMkppWVdRMFpTSXNJblJoWnlJNklpSjk=','1797146333');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('w760SDZO6kzlju81QtNl9UcZtGnUcsF9cPk4l7o7',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','ZXlKcGRpSTZJa2xxT1RVMlNVaFlhVkJYUzJkV01ESmpaV2RDTldjOVBTSXNJblpoYkhWbElqb2lablZYWkc1WU9GUXpNa1pIUWlzMVYxWTFiRWg0SzJoUVlsQlRLMWhRU1VweVIyRllUVEk1VUV0SmFIWnZSMkowVmpBMk9ESlNaSGR4ZDIxcldIZEZSa0ZYWTFSUFZtNVhRazVvYm1Kb2MzQmlTVUUzTVRGb1RIZFhUa3h3Vm1weFJWY3phVXRYVkZCcFNGUTNPRGh5VlZOUFEzaFliVXRIY213dlMxZFdPVXMxV0ZSdVZscEtiVWR5SzFoa1pVTnZVbTFaYkZWdFNuZzRTVlZXVmpCUGExb3lXV2xhUVZaVE1uRk9NRkJCYzA4ek1tbExTR1YxUTFkcWNHSXJaREJRZG5Sb2NXWk5kazU2TjNaTFlXcDVXRWh4VkM5aWJtVmlUa2g1UkRoWFVYTnNialJ1T1VKblpXRTJXVFpMVlhSYU1TczFjSFZZTmlzeVlVdzNRWGxXUjJkd1FXUnhSMEUyT1RsUU1YWkRVV2h5S3paS0wwMWlXVVJWWlVGV1dFSkRWVGx2TkhoNVFtOHlaR3BuU0M4NVZESmlTbTF1UTFsMWJuSTNSMUZIT1c5WlEwTnZWMUZ4Y25VMlNWTTJNa2RYWlV0dFdYRkxMMWxuZURrNVdHWlhkWHAzUWswMVQxUnRTbFZuY0hZeWRXOTFhbGN2WkdoSlpIaHFSRWhYTkVNMElpd2liV0ZqSWpvaVpUQXlNalU1WVRkbU1UZ3lNemxtTmpBNE9USXdPV1UwWVRCaU1ESTVOR0ZrTURnNFptRXhOV1V4WVRCallXRTJPRFEwTW1Nek56TmlOVFEwTXpBMk55SXNJblJoWnlJNklpSjk=','1797146406');
CREATE TABLE `staff_account_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `actor_id` bigint(20) unsigned NOT NULL,
  `target_id` bigint(20) unsigned NOT NULL,
  `kind` varchar(30) NOT NULL,
  `request_hash` varchar(64) NOT NULL,
  `before_state` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`before_state`)),
  `after_state` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`after_state`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `staff_account_events_request_hash_unique` (`request_hash`),
  KEY `staff_account_events_actor_id_foreign` (`actor_id`),
  KEY `staff_account_events_target_id_foreign` (`target_id`),
  CONSTRAINT `staff_account_events_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`),
  CONSTRAINT `staff_account_events_target_id_foreign` FOREIGN KEY (`target_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('1','1','13','created','40d5f2d8db7c1277ca496e6734d1c6ba033769ae243a2bc960cd081f56fdc5b7',NULL,'{\"name\":\"Pengurus RT 04\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-08 23:51:22');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('2','1','13','renamed','4061ca79dbf8254fc075e1f23808d1c9c022b023bc725d7d4ebd3a3a61762c2a','{\"name\":\"Pengurus RT 04\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-08 23:53:17');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('3','1','13','deactivated','d455ed4724519a16132553f3f785dc14aa0de5e133168779a3f1a15d9a9cf11e','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":false}','2026-11-09 00:00:56');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('4','1','13','activated','68b1cd5c9ba6dc853287ef890162b742f3779c6f6220c15deb6d2223697c2c27','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":false}','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-09 00:01:46');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('5','1','13','renamed','8cae21f7d15a546865ea8cd69c5f307141ecf3e1bdd94f6831e4a0d45724668a','{\"name\":\"Pengurus RT 04 baru\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','{\"name\":\"Pengurus RT 04\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-09 00:02:43');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('6','1','13','renamed','b368e661888a6ed254270e9eef3dedcf3446ac87e2ef5dbfabf59dbf358117f9','{\"name\":\"Pengurus RT 04\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','{\"name\":\"Pengurus RT 04 demo\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-09 00:03:31');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('7','1','13','deactivated','e855fcca9c561a0e09064579ce994db50b0dac547a59b17c1a69d0efad4627c5','{\"name\":\"Pengurus RT 04 demo\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','{\"name\":\"Pengurus RT 04 demo\",\"username\":\"rt04.demo\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":false}','2026-11-09 00:03:44');
INSERT INTO `staff_account_events` (`id`,`actor_id`,`target_id`,`kind`,`request_hash`,`before_state`,`after_state`,`created_at`) VALUES ('8','1','14','created','4e81907eb9c781258b4fa6ccfb592e354c237667585ecf911da25655b24044d7',NULL,'{\"name\":\"Pengurus RT 04 Baru\",\"username\":\"rt04.baru\",\"role\":\"rt\",\"rt_id\":4,\"is_active\":true}','2026-11-09 00:05:41');
CREATE TABLE `staff_account_locks` (
  `id` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `staff_account_locks` (`id`) VALUES ('1');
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
  `credentials_version` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  KEY `users_rt_id_registration_status_index` (`rt_id`,`registration_status`),
  KEY `users_registration_status_index` (`registration_status`),
  CONSTRAINT `users_rt_id_foreign` FOREIGN KEY (`rt_id`) REFERENCES `rts` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('1','Admin Demo','admin.demo','$2y$12$A78aeBZ1uRV1OgV.8D0n2ON.dgUee26jM1/v.RTSMkpwZl5TyuOOa','admin',NULL,NULL,NULL,'1','0','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('2','Pengurus RT 01 Demo','rt01.demo','$2y$12$SGq8itYcLODD4bC5dHSmV.LnY88TSuc8E58iXHT7Z2.yQit15RyBi','rt','1',NULL,NULL,'1','0','approved',NULL,NULL,'dd7MMGDFr48l9mOzsgL2OshbV69MyjFozXkJyIWZsyQVK2NViuEsxBrbzzp2','2026-10-27 12:55:00','2026-10-29 18:59:42','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('3','Pengurus RT 02 Demo','rt02.demo','$2y$12$tYw850ymmYhD0UCqge..7eypG.NURRsDj8aDSoxcClOT//sqN5j2W','rt','2',NULL,NULL,'1','0','approved',NULL,NULL,'DMQr6ilIbh7xmw1MKwXbPjkPwZCgh4FWQXhFkCtP94O2VRrjQaIElzV5dNrf','2026-10-27 12:55:01','2026-10-27 13:21:18','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('4','Bendahara Demo','bendahara.demo','$2y$12$uFMAbJhTT2fxyDJ3B8/ZvedYBZrcDozUBi9L6k2Nv3.2Hag5e4SrO','bendahara',NULL,NULL,NULL,'1','0','approved',NULL,NULL,'X1vf4JsH22YndmEopRjHNZNhC9JyZZvLZ0coj6lcAsOUodYKxu70cURUX9zd','2026-10-27 12:55:01','2026-10-29 23:10:24','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('7','Risydha Lyna Dewi Azizah','risydha_lyna','$2y$12$Xl6Q8qCkm6S77pQ8jebm.e33SpDuN2xkY5KEkdeGzuyKfYaEIU28m','warga','2','E3','9','1','0','approved',NULL,'2026-10-27 13:21:35','LFsbXde3Am8nERtKrtOGZlm50juhsVCIa5jMu8ns8gzHeOF6XRFUNu0DCSOR','2026-10-27 13:09:50','2026-10-29 23:48:34','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('8','Budi Arif Ariestiady','budi.arif14','$2y$12$v3Cn0T5ekj2LaAN0IDoImOjvehlMXi7OTiobwD4Q58r9SNJNUNxOK','warga','1','D4','2','1','0','approved',NULL,'2026-10-29 19:04:03',NULL,'2026-10-29 19:02:15','2026-10-29 19:04:03','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('9','lyna dewi','lyna.dewi24','$2y$12$gP1Zf4x3XZqkdduL3Ety3.zGzhNiIa3t64ULQLtJ6410lBfwmw2h.','warga','1','D2','3','1','0','approved',NULL,'2026-10-29 23:41:07','mCcHZdkUfDSUb4wjzYFu6eXLExoe39FgoAn1ZUoYivj2Wuc2aO4NYvZdHlYm','2026-10-29 19:07:07','2026-10-29 23:43:07','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('10','Ena Dewi','fajrina02','$2y$12$Tv9kn6iEGXD7FbOecBcCiugVggSII.CDuwtHtwp9mCwqII8kjz5Jq','warga','1','B5','18','1','0','approved',NULL,'2026-10-29 23:35:02',NULL,'2026-10-29 23:34:24','2026-10-29 23:35:02','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('11','Irfan Hakim','hakimirfan77','$2y$12$SL7V3HCv1sOUfuTkN4mcHesUIjFLxgdIU.kruc5hgiCKaPU.RQFHi','warga','2','C3','4','1','0','approved',NULL,'2026-10-29 23:47:10',NULL,'2026-10-29 23:44:48','2026-10-29 23:47:10','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('12','Inces Imut','incescentil2020','$2y$12$F2cr.AUJGUrlH2jm00is4OJ1WbGOr7l3pR50UhEx8/8SXxkyfYmva','warga','2','B2','2','1','0','approved',NULL,'2026-10-29 23:47:01',NULL,'2026-10-29 23:46:24','2026-10-29 23:47:01','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('13','Pengurus RT 04 demo','rt04.demo','$2y$12$xsLo69eX5EJ0D0ESm2i1c.1JwVU5c0NUUr.tuq1Uo.cdM2hi/cOIG','rt','4',NULL,NULL,'0','1','approved',NULL,NULL,'HaJGB2XUSSrcRXQzJACkhraRLfxZ4cm4QqzBsif7xKlB9fksQQkwv7JdGZaE','2026-11-08 23:51:22','2026-11-09 00:07:46','6');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('14','Pengurus RT 04 Baru','rt04.baru','$2y$12$qwa58AY11OXfAU/PtjCig.M1mGnvItaEVzV6IrTQWaW0JM3lbNFIW','rt','4',NULL,NULL,'1','0','approved',NULL,NULL,'dlWbzHNY1IkAk2pvh5DTM7Zemv1hwInmEr4OYPJT0NcQkGSgLo6JIJEB0PcA','2026-11-09 00:05:41','2026-11-09 00:06:19','1');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('15','via','viarani','$2y$12$A9Np2e.p2Ii8U4RE.p/94.k14JeFJeDS38.7Bmezg1UWdhtcPU1KS','warga','2','D3','19','1','0','approved',NULL,'2026-11-17 13:04:51',NULL,'2026-11-17 13:04:05','2026-11-17 13:04:51','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('16','rani','viaranirwn','$2y$12$.8DsUK5S/27gV75H6/mG/.VARrEf5BhrMjhWbU.1Hni8VUeDocbna','warga','2','F6','16','1','0','approved',NULL,'2026-11-24 13:27:23',NULL,'2026-11-24 13:26:00','2026-11-24 13:27:23','0');
SET FOREIGN_KEY_CHECKS=1;
