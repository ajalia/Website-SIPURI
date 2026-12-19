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
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a','i:2;','1794154336');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-1b6453892473a467d07372d45eb05abc2031647a:timer','i:1794154336;','1794154336');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab','i:1;','1794154405');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer','i:1794154405;','1794154405');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:2;','1794153819');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1794153819;','1794153819');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('1','manual','1','proofs/7XxU06CwCtE2xQA5WPf7JhWPqm2LHjjQyjFYS9MB.png','image/png','2460060','4','2026-11-08 22:58:09');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('2','manual','2','proofs/dSaKBnDeysWE8XqUY2VMsbIeXYYSsa3TXiOXpiZL.pdf','application/pdf','3339327','4','2026-11-08 22:59:24');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('3','manual','3','proofs/h07CaVis2CjH9BvrF1xXUmWOYmqoetc9ZaSr57Rd.jpg','image/jpeg','530103','4','2026-11-08 23:05:24');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('4','manual','4','proofs/NPYlcf09UmeZq1bVXi8oS7muAVDSDRRa313COL2M.png','image/png','2460060','4','2026-11-08 23:06:01');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('5','manual','5','proofs/Dy3Dq19rAEaD4Stlfj7orQMTXx0wzhKo3DcAN65b.jpg','image/jpeg','189343','4','2026-11-08 23:06:57');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('6','manual','6','proofs/2RScG1DKpd4Jyxhpw9t8mPujyob0tcrlYENWmxNP.pdf','application/pdf','3034890','4','2026-11-08 23:11:16');
INSERT INTO `cash_proofs` (`id`,`source_kind`,`source_id`,`path`,`mime`,`file_size`,`uploaded_by`,`created_at`) VALUES ('7','manual','7','proofs/1hfTSoTFWwSRqV766PfvecRS9z7dzC9B8psFBSn8.pdf','application/pdf','392147','4','2026-11-08 23:11:54');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('1','21f603c1-743d-4846-b3a2-729142cad2c2','income','2026-09-08','donasi karahutla','100000','4','2026-11-08 22:58:09');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('2','8bc8a35b-8d4e-415d-bd45-0d9a816cea7c','expense','2026-10-09','makan makan bos','80000','4','2026-11-08 22:59:24');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('3','9fe44c92-6894-4eb6-a9a3-95756ae5a0bb','income','2026-11-02','hasil malakin kosan','300000','4','2026-11-08 23:05:24');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('4','da59f8da-a48a-4c40-8e30-dd63a193533b','expense','2026-11-04','kasih makan kucing','20000','4','2026-11-08 23:06:01');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('5','ea955396-54be-4f7d-bae1-5e6c890f2ad7','expense','2026-11-07','beli jajanan','34000','4','2026-11-08 23:06:57');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('6','227f428d-ffdd-4996-be82-a962538afab0','income','2026-11-07','dari donatur dilarang ngatur','2300000','4','2026-11-08 23:11:16');
INSERT INTO `cash_transactions` (`id`,`request_key`,`kind`,`transaction_date`,`description`,`amount`,`recorded_by`,`created_at`) VALUES ('7','0e88532a-9b04-4ac8-ba14-95e3591a15b3','expense','2026-11-08','botram satu komplek','800000','4','2026-11-08 23:11:54');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('1','2026','10','1','86a6f8a8587b102995505949ba980df7d8e2b43f705d45d8b723b9803bc35ca5','399969ce9f80107340171bc964697781992efddf862a3f4858d87592220e6788','{\"opening\":220000,\"income\":120000,\"expense\":80000,\"closing\":260000}','[{\"date\":\"2026-10-09\",\"description\":\"makan makan bos\",\"income\":0,\"expense\":80000},{\"date\":\"2026-10-20\",\"description\":\"Penerimaan iuran warga\",\"income\":120000,\"expense\":0}]','1','2026-11-08 23:01:40');
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('2','2026','11','1','8a9fd57a0a7b40ba50a2e9d6a552d91504768f5b69f45770c9e22a14e918208c','e806321b5ca003fcb971ff926210703dd662aefb47a320df7d897af52cd62c57','{\"opening\":260000,\"income\":300000,\"expense\":54000,\"closing\":506000}','[{\"date\":\"2026-11-02\",\"description\":\"hasil malakin kosan\",\"income\":300000,\"expense\":0},{\"date\":\"2026-11-04\",\"description\":\"kasih makan kucing\",\"income\":0,\"expense\":20000},{\"date\":\"2026-11-07\",\"description\":\"beli jajanan\",\"income\":0,\"expense\":34000}]','1','2026-11-08 23:07:35');
INSERT INTO `financial_reports` (`id`,`year`,`month`,`version`,`source_fingerprint`,`request_hash`,`summary`,`public_rows`,`published_by`,`published_at`) VALUES ('3','2026','11','2','96f7de9b830eac1e477acb57b2c6b2071a89437b79516ef6f5e5f64c0fc559d4','e557d4fd0762f94a98a58b6bed18c8f55d6d3cf451b096153cfda61674e96191','{\"opening\":260000,\"income\":2600000,\"expense\":854000,\"closing\":2006000}','[{\"date\":\"2026-11-02\",\"description\":\"hasil malakin kosan\",\"income\":300000,\"expense\":0},{\"date\":\"2026-11-04\",\"description\":\"kasih makan kucing\",\"income\":0,\"expense\":20000},{\"date\":\"2026-11-07\",\"description\":\"beli jajanan\",\"income\":0,\"expense\":34000},{\"date\":\"2026-11-07\",\"description\":\"dari donatur dilarang ngatur\",\"income\":2300000,\"expense\":0},{\"date\":\"2026-11-08\",\"description\":\"botram satu komplek\",\"income\":0,\"expense\":800000}]','1','2026-11-08 23:12:25');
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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('4','2026_10_29_000003_create_house_residencies','2');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('5','2026_10_29_000004_normalize_addresses_and_add_write_lock','3');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('6','2026_10_29_000005_create_dues_and_payments','4');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('7','2026_10_30_000006_add_credential_security','5');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('8','2026_11_08_000007_create_cash_book_and_reports','6');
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
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('0jYuuiOWjdfbxxZnRzHDDvBMkXsnGAVzTlomHFCg',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818','ZXlKcGRpSTZJbmg1V1dRMVNtUllSRTB3Um5Od1VVWlVUa3h1WmtFOVBTSXNJblpoYkhWbElqb2lXV1IwZFRKRlRtVjJabFF5YzJzMk9DOWpUMUJaU0hwWFJETndORGRaU1hZcmRrVXdRelZoVFZsUVRqRk5PR1ZqU3pCblduTnFObkZRTUhoQ2JFaENPVVIxUTI0eFlrVk5jR0ZXVlVNeWVGRlRlVk01Y1VsRVJrZzFNRU5vY2pKbldFMU1VVGw0UlhKSVowMXhOVEl2YVVKV05pOXhRMk0yTW1KTWRUaDNRa1JYVkVsRmQyRjBiVmQ2WVZocVdqYzJaVTExVm1SQmFIQnBWRFEwY0dWTmVYRTVkRXM0UzFseFdtcElWVEEzWkdRNFRsUjVjRU5vVlVKeWNHSmpVMWh6YUhsRGNUTkNjMjV5WldWT1dWSkJjVzVDTVVFclNGcHFTV1o0VkVabVNWSnJOSE53UlhaaksxaFFhemt5ZEdONFdEYzFRVFJIUzB4dFJYWlFWMmxUWmtwQ1dubENTMVEzVTIxRFpFWjBlR2R2T0ZaSFRWa3hXRk5MVjFsclJsUmljbFppUTBSNVFWZFJSR005SWl3aWJXRmpJam9pWm1JNE9UUmxZVFJrT1RnMll6bG1aRFF3Tm1NMlltVXhNemd3T0RsaVpHUXpaVGN6T0RVMU5ERm1OemcxWmpnMU1tSmxZVFEyWW1NNE5tWXdOV1ZrTmlJc0luUmhaeUk2SWlKOQ==','1794152412');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('3gWEzMYcZg4KPFOFVsqKoFkj0Dx5AsICLLPmDesY','7','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbWx2VVcxU2VHOWpRMnBQZDJoRFJXMTJTRzFoYW5jOVBTSXNJblpoYkhWbElqb2lNMDFtWkV0elQxTnlOWEZ3TUVSWVZTczFlbEZxTW5CSVJHaENNR1YwT0RnNFlpdEpVVTVoYjNoMmFURkJTMDV0VGxsUmFHMHlUMkpIZUROdFMxRkJVREIxUjJ4dk1FSkxTRFpqU0U0MUwwOU9jMFZVZDIxelJXcEllVUpZUkd4NE9UbFRlV0pzWWtJeE5uQTFlRGxFUmt3M2VHcHBUakp0ZGxGWVV5dE1ia3BpYVhjNFlrOXNXRmt4UVVOTVRtWnFlRlY2UVZKaU1ESmpZelZoWmtKQlR6SjRXREp1ZW5OTFJHaGtla05KZFZaRlJtaDNWMWswTms5VmRsVXdOM1ZaTUc5MkwxVnJUR1pRZFVKaWIwOURZVk5rWkc5NGJIQmlNRWxxVVdSYVJYQnFhRE53YUdSYU5XbEJjekp6YUZaeWQxVndaRVZRZURNemNUUlNWM1ZpYm1SdlpYbFhlVlUyY1M5QlRXUnJPR05RZVRCdWFsaG1ZWGhaU1ZGV1JrcHBUVWhTVkhOaVZXTmpOVXBNYVZoM2NITlZRbFYxYUROd05DOW1TeTlYYjNkdWN6ZDFhRkJZYVhsNFR6VkNNRmRpZUZKSGVsRkJibEpFWm1WdWVWbGlaemg2YjFCamR6ZEZiRk16ZDFKUFlUaFlTa0lyYkVnMVJuWkdTRlpOUkM4eVpIaGpXazFUTVU1WVNWTmFOVWhaYWpGVFVEbEZUbEY1UzBsaWJVMUhSekJxY1dGc2JraEdVVkZ4TmtReWExTm9TREZOUTJOSldHWXJNbE5XU1VGTFlrODNhRWg0WlN0cFFVMUxNM0ZyWVRJMlUyUndUMHMxU2tsR1NGSk9ZbXQxTlcxQ1NERkZWVmhoU0hCbFpHc3dTMDEzTmtvdk1rdEJWVEpQZUhOSmQxaGpibkY0VW5RcmNqTk5OV0ozTDJNelZqQmtXV1EwVUZwTlNtWkpPVmxJTDBWUWNUVkRXRWRJWXpWek5rZHFlbUpRTldsYVZtcFlSMjFGUjJKNWQybDVlVzV3VFRkVlJrMHZNR1pNVFZaNWJEUkRTRFptWTNGbWQwRnlNbUZGY2tWWmEySmhUVlZRWTI0dlp6MGlMQ0p0WVdNaU9pSmhaREF5TWpZME1HSXlOakl3TXpNMU9UZzBORGcwTURBME5EZ3lPVEJsTUdSbU0yRXlaVE0wTjJNNE5tSXdaamhsTWpVMlpESm1ORFV6TVdSaU9HWmlJaXdpZEdGbklqb2lJbjA9','1794154355');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('Frdez1caCgK1CYoPZmMw7p7ZRSq0ST4Cn9SgE34v','4','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbEZTYjBwNVpWRm1UbFUzVkZNeVZXRkNLMGxGU1djOVBTSXNJblpoYkhWbElqb2lRa0paTlZVd2RHcFNPVXg2U2tSeFkxRkdPVVZ1WW5CQkwyZDJZbFZRUjIxNE1uTmlXRTVFWWxObFZ6TXhiMUp0WkRGSU5HSlhVMUJJVFUwd1FYY3hRMEZCZUZOS1J6QklaeXR4ZURWRGVEYzVRbFJXU0hkT1MwZHZLelV5VGxsWFZtMVFVbVJxYkVvMVdVWTBLMlkwWWxOeGFtZ3hXblpVVUhCRlJYcGxLMHd4WjFsaVV6aERXbk4wWkZWTVdsTnljRFk0UmxoSVJYSlBla2MzZUZaQk1uRlphWG8yT1VWMFVGcHNXRmw1V0ZCTGJqUkxabmRJTVZkUVpqZHhlRlpwVm5GSFNETk1NamR2WWxFeGJtdFNibmhJZVVVeFVta3JTWE5aVUVWdVoyNHdRelJQZVhwblMwUTBXREZsZFhseFdsazNjbFJpVFVaV1R6TnNlVEpKZEVoaVpVbFdkSGRoUkc5TFozWkZibE5MSzNKQ1FVaHlWV0Z3VUhWWFUwOUlhMjQ0VVhaeldWQktMemRsT0ZkamVqTmlSRGhMWWtWTVJuTnBSWGR0Wm1SdGFtTjBjSGxqVkdSTWJrZG5lazlFTkZwdGRscFdURnA2TUdGdmFERlphVmxPY1ZRM05XTldRVGRNYUcxQkwwMUZhSGwzY25sQ05IazVXR2Q0UW14bE9GVlljbXRZUmtwa1VtVkthMFI0Um5oVmJVVjFRVkpxTlZsdlpuaFFWa05YWWxKRVJuVXZVSGQ1Y0ZSdldYUlRjRUp2UjJaeVJsQnNUbXhpZUV3MU9HVXpka1JTV1VZMWRTdHVXRmwyVVhvM2VWZ3hkSGxQZUZwYU9EVlFOa1Z2YUdJd05EZG5VMEo0WVcxWlZEaE9iQ3N2Tlc5NVZISXlNa0pUUmxKSWNYSkZMM0ZWSzNGTlVuSmtZV3RTZVhOS01qTk1TbEUwZVdGSWJUZGthMWsxYTNsbFNraDJkMU5HT0VwWlRWTnZZbTFDYkdkb00wdDBibkJhTVVSMWNqazFSbnA1YTA1ellUazRTRlJWVG1RNWVGUkpWeXRLWTJ0VU1FWmlUbVJFUzB0Q1ZUQjJSbmQ0ZVdsSWEwbzBkbU13VUU1R1pWVkJTV2xOWTFFemJsbHFkRmhYVDNsV1VGUk1VQ3Q0TVRsd2JVMTViWFV2WW1OQk1FeE5OWGg2TjA5TFpFSnRLMlV5TTNBNU1XSnFLMWQ2WW5wWFprRlZWRTFPY1ZONGIzZDVSWGxDYmswMlV6YzVlbTFQT0U1cVEwOXZjblJJWVc5TU5WWlhhekpRZWtkRGJsUmhlVEV2YkVKb2QwVXlhVTh6YlRCelJFMU9ORk5pTUhOUFpsY3lOR1pPZVc5Vk5FeFdNUzl1TTBkTU55OXdURU42UkZGMFZVVkpPRU56VjBsMmREVkJLeXRLVDFSS2FGZDJiRTVZVjBGRVkxbHRTRGhaU0VGSGFsbHFVMncyZEZKNVJsTkJZMjVCY21KUGQxSlpZVVJ5ZFdKNGRVWjFjVWhOYWs5TlVHbzNka0UxWWl0RlYzcFFNRWN4ZWtWVE1qTkJXbUZWT0U5bVQxRTBjRWhrVW1aV2MyZFljM1ZXTlRWUlNETnVlV1JCVEVwNGIwVk1ObXBGTVc1RGRIa3JlVVJNTTNwa1RFdHpWa2tyTHpGc2FUQnlhSE5DWWtVMWFUSm9XbUV2UVRGWGQzVjRkRlJJWldWeVQwOWlkM0JOYjJoSWRHZDFSbFp0V25oaVVYZHZWRXRQYTFKQ2VIZE5ZMU42Y3owaUxDSnRZV01pT2lKaE9HUTRNelUyTmpVME56ZzNOMlJtWlRCaE5HTXpaVE00WlRBNVptUmpOems1TW1JelpEYzRObVV6WVdFNFlqSXpZakl4TURKaU1XUmhZemc0TUdRMklpd2lkR0ZuSWpvaUluMD0=','1794154547');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('TCCI6lGAHCZ29xMYj2McyD6b8jPhXrrG5MJbPEIG',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbTFOUzBGbk1rRm9SRkJ4WkhaNFZXcE5VVVZGVUZFOVBTSXNJblpoYkhWbElqb2llbEpVUm1jNWRFWXdkbTFtV1VrNVdrSm9TbFI1TVhFcmQxVlBOVTFaUTBSbFpsbExkSGMyWldSck1qUmpNa2xCWlhaQ1NGRmhkVGxRUnl0UFNFMVBNbVp0VTJkNGVWcGFjR3haVlU5TU4wbDViazlRTTNCb1YzSkROa1F4ZUdwb2MwcDZkVmgyTWxjNVUyRlpSRGhqVUVOYVYzWkdObmx5WVVKSGVrRXZWM1J6ZFU1V1oweFFOVUUyYzA1aVpuZFVhVTVPZGs5bFZFUTVTM0F2UWpCcWFsVjVXSGRRWnpreVVHcGpUazFKYkVOSWN6TlJSbEJSZWt0RlUzVm9RbGhsV0RkUlIwTkJNbkl3SzBkU1VtVldTVGhGY2xORWFDOTRSRUZxZVU4ME1VUnpWMFE1UWpCcFpXNTFZbFZOWlhCalJIbDRia2RxWmtSRE5tUm1Ta2RUYTJGTlZUaFZSVXhaVFZGUGFVazVjVGxMWjFJMldsWTVka3N4TW1jMVpGWkdXV3BYWVhwRVJDdEJWbEU5SWl3aWJXRmpJam9pTmpsa01ERTNPV0V6TldZeFptSXpZamcwWlRaaVpHTmpOV1l4TXpKbU1XVTJaRFZtTVRObE1UWmpaalV3TnpJeE1qWXlNMk0wWlRRNU9HSmxZMkZpWXlJc0luUmhaeUk2SWlKOQ==','1794153128');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('vdhfuRp9RYmAudezlhSK1XM5tzDqOHfrMzdvHaHg','1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJamxaVmtscU0zVTBVSFJVY0c1cFNtaFdlbTVLVldjOVBTSXNJblpoYkhWbElqb2lTVVJLVm5Vck4wWldPVkpqUzFKdlVYRXdSMjR4V1U4MWVWZFBZbXQyVmxNNFJsVkliR1J4YVc5U1lXSklNR3ROVW5KblppdFZRMkoxZEZwNkwwcGxabTUxWTNKeFRVeGFUelp5TnpkdVdqSmhibE5vWVRsVGVsZDVMM2d4UnpkVmFHVkJOM1JQVlVSQ0szZ3ZhMlpGZW1OeVRtaGFla0Y2TkdOb1N6SjJhR3BGTVhFNFkwRjJkMFJFWWxwV1VrZG9WbU01V0ZCclMzb3dUbEJvWlhOaGJqZ3lVVFk0YlhneVJETlRVV1JJYTJWUU9XTklLMmh3WmpsRFNFMXdiSEJFTVRWSmNHcHRTamxQWkZCalZFODVTVGd2WVZkMVZXaEhaV2hQV1U5Wk9WRjNZekZPZFZWMFQyaFRPVWQ0UnpCM2MzWjRNMXA2VDNoNlpHVkRjM2hrYzFkV1ZWQlZXakpZVW5nMldVOW1RVzgyYjFOR05UWTBNVUZqZW1acmFGUlZSVnBsYzNCd05VeFpPVlE1VDNsVWIwRjJNMkZvUTA5dVRYVkRWME0zYVhKdUx6a3lka040VEc1R2MwdGljR2RLTUhGcWFrSk1SUzk2ZVc4MWFHVnVWVzVqUlZoUE5rNXdaRU5LVld0SlNrTjVPQ3R6TVV0VFJVRlNNek5KUm5aTU1TOUlkVlF4YVdsWk9HaFZVVWdyTW1NM0wyWTBhWGRrWVdkS1NUSjJjbWMwYUZOa1JGUTRNMGhJWkZjdmJtZHVTMGxvWlhOaWFrSkVha1J4UlRVNWFXTlJPVWRqZFdGVFVtMXJMM3BZZFRobVpURm5OR0pHZEhrMWRIb3pkbXRNTDFSUVdpODVVa2RZVjFoQmNHVlpjMlI1VFVKWk4zcGpPVU5hVGpnd04zWXpZUzltVHpVNVRVSlBXbTFrVVdaT1REQmpNMHhGTmt4WU56RTJiRU5WTHpkdE16VmFhSFF3VTBsVVFVRXdibEl6VUVnclpsSmhjVzFqYVZVMlFVTXlOMUkzTkRKWlYyZzNMMkYzWTJ4T1VGUlNWR2RqTmtwSk5FZzRLMEZDV0ZCNFVXODVkbTlrT0VzNFVFSm9jV2hhUkVKMVJVMXpTMGhuVHl0SVRtdHZZVTQyU0drMWVVaERURWRzVTA5aE0ybHRWbmh1UkhOa1lXaDJWM2RHTUdKT1JIZDZTU3RDTUV4elowdFNXSGNyWW1kRlEwOU1MMHd6TlhKM0wzZHlkSGwyVTBSVWJtWTNlV0l6UTNwdFdXVTRSbmxqSzFGcVFVSjJNSFl2TldGemJEZ3dlVnBtTURaTmVTOUdNMlJqZWl0clRtVTJPWE5hVjNWTlIzRnZVbTR5TjNGbFdtcDFhVVJNUTNGck0wMWljamszTjBabmMyVlJhVWRNTDA4MGN6UkxiblkyZWxGMmQxbG9Ta2RDWkZodFZrMUNPVWhwWTJwT1F6WnZVVnB6Y0RVNVZHRXlOVU4zWTB0d01WbERWMmczYTBwa1FWUjZNbWxWZHpOdlUxTnBTRzA0Um5wek5rSnBjRmxuYzBOUFZWVjFVVWc0VGpaYWJteDZjazFGUWl0clJsWXhXbkZTWjFNMmFVcFpSbFI0WTFjcmRrZEJMM3BOUjJaSWFUSlljMmRsYjBoa1kweFRWbVJSUlZJNVdWcHNiamh2ZWpKUVF5OTJkVkp2SzBOeWNHczFWWE5HVUVObmVsa3dWWGN5TVhkSVNGazBWakppYVZCRk5ERXZkRWhMZWxOSVVUUXhObWRMUTB4WGRYbFJTREpSTmxvMWNsSlhUMjFTYVVSS1drNVNPV3B2VmtsNmIzbFRha2ROWkdWbWFtSlllbm8yUjNCcVVuQmFXazltV1ZCSlNYY3JUMnN5U1hWSVNsVmllVWt3TkdsWmREUkZSek15T0ZSbFlYVmtOWEpaVUZCTWVGSXdhVnBHVm1rck1USlRWMlo2V0RFeFMxWXpLM2h6VW5OdmMyZHNaVEIyTlZRd09ETjJSRkZ4VkRWb04wSTFZMnRJY0dJMU9ISTBNVFZDU0RZNGVHZHphWGxqTVcxaFEyOXJNazlQVGprMk1rUkxlWGxMY2xvclpteFZaVWcwTVdaM1FVcDVNMHhyUm5wb01FdFdLMUZDVVdsNE5tVXplaXRTWTJ4NFVDdHFlRXBNZUU5UWVuUlRXWFV2UXpCdlQxbEpNM1ZVY21GT01IRjBkMFZxUlZSM1VFeGhXWGRzVEZwd1preHJNbU5ETDJwV1VsSnRUM0pGVVZWQmNpOUhjVkZuTWxkMWRreFNWell3TDJWSlVWSkNjVWx0TldoRE9USnpXUzlyYms0clNETm1XalJhWlRkWVJtMXZSRFZYZFU1TlpEZG9jVGRJVFRoUFIwOUtTbXBJUzBRM1VVZ3dTREJTVlRaeVl6UnlSRU5pVVhoWU5ETTBUbE5IU0M5Q2NHdHNNWFZRZW5kR1NXVkpTamwzVHpSMlpVOVVVR3Q2ZDJ4SldXZHdZV1pHYXk4eFoxSTNOR3BHVm1oWU1XWnFVM1ZyYm5CWVduRkNaakZKUVhKWlZsWXZWREJsWkZKWFZXbHdWRVZ4ZUZBd2FWVkRTbkkxV1ZGQ1RFWTFlbkppVWswMU9WbE9WWFZwWlhWNGJEVldRa2RVVG5oRlJtUlphbWh6TDB0bVVESmhia0pOUkdKamNDOUViSFZEZERWelQyVjJRVFpuT1hFMlYwTlpVVWhIUkROdWVsSmxlWG94ZDFFNFdpOWFXSFJMZUhSNlJXVkZLMVpuUkVGNlF6WjZOaTlTUVZVdmFUWmlXbWRTUkhNeVZXTXZXR1pxYVU1dVprZFRhMkpHTUZOdWFXNDRMMDFhZEhScFZXMURTRlpNT1N0VlpYUmFlVE5QT0hkc1NtbG5VMUJSTkhKQk1IUkZhM1ZwYXpjM2RtRTNhMVphZWxsTFUxTTBkR3R2TTJ0VlYyeHFWVFZvT1hSTU9HSTFUblpVUTBoT1EyazJSVmd5YTNJNFNVUnVOelpsWVd0MlIzQTVkMDAwYm5GTFZYZGxkM0pqU3pZeFRubElSSFJxVjBaSVRWcGtOVGgwVG1Wd1QydHNWVTB5U0VFeVJrNTRSa1ZIVkVFM09FYzRlRmhuVWpWU2RHUTRkMVZMYXpCREszUXdia2xQWkZSRWVGQnZNVXRVV2t0RWRVUXJNa2M1TUV4WmVHUlFVMnhzUTNSUU5ubDVRVUpFVUZsRlJWZFJPVU5zYjNoeU5ITnlTMmxOWm5oNE1uVlZOSGd2TDBFdldERndjMU5UVEZWNGRrWTBjalozWjA4MllYQlVhVFpaWkVwQlVIUk5iVEY1TDFCUE5tZzVZMEZMV0ZOdWR6Qm5XbTUzYkd0SlMyTkRTelVyVVRWMlZWVkNORTlEY21sUFVsWkVlRk5NVVhkU1JHaGhObEZrWmxWdVdqTTBTazFtWlV4NFZHc3JlQ3RVTlVWdWRYbENjV3hDUzFCMU5EUnlla3BXUjBFMVRrTXhWazFUZDJWcVp5OVRSMVJ4TjNkVVEzTjZVbUp1TUZrelNFOVFNVzVYVUZaV1RXeGhVV0pEVlc1NVpqVlZOVzlTY0RoRlQzTldTMWRaZDNrMFF6UTJTRkpvUTB0SlZFNXpSWEU0WjNKMldrOUxNemxTWjFOb2VtaEJQVDBpTENKdFlXTWlPaUpqTmprMFl6VTVZak5rWTJWaVpHVmlNbVZsWlRSbU16RmhaRGRpTUdKalpqTTNOemN6TW1SbFpqTTBZemsxWXpKaE1EUTJZVEU1T0ROaE1qQmpObVZtSWl3aWRHRm5Jam9pSW4wPQ==','1794154573');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('1','Admin Demo','admin.demo','$2y$12$A78aeBZ1uRV1OgV.8D0n2ON.dgUee26jM1/v.RTSMkpwZl5TyuOOa','admin',NULL,NULL,NULL,'1','0','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('2','Pengurus RT 01 Demo','rt01.demo','$2y$12$SGq8itYcLODD4bC5dHSmV.LnY88TSuc8E58iXHT7Z2.yQit15RyBi','rt','1',NULL,NULL,'1','0','approved',NULL,NULL,'dd7MMGDFr48l9mOzsgL2OshbV69MyjFozXkJyIWZsyQVK2NViuEsxBrbzzp2','2026-10-27 12:55:00','2026-10-29 18:59:42','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('3','Pengurus RT 02 Demo','rt02.demo','$2y$12$tYw850ymmYhD0UCqge..7eypG.NURRsDj8aDSoxcClOT//sqN5j2W','rt','2',NULL,NULL,'1','0','approved',NULL,NULL,'txFp8lKrUAVshxW7Miej9RcFIb9SwlJTCyl6YDL9laVyjVs3nZv5qDCrszvh','2026-10-27 12:55:01','2026-10-27 13:21:18','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('4','Bendahara Demo','bendahara.demo','$2y$12$uFMAbJhTT2fxyDJ3B8/ZvedYBZrcDozUBi9L6k2Nv3.2Hag5e4SrO','bendahara',NULL,NULL,NULL,'1','0','approved',NULL,NULL,'6AXswiCowUZDcnrtzigtPToFYdBaNiDOViwHG3j2jIRj8ehrD3T2OEoj8Y1E','2026-10-27 12:55:01','2026-10-29 23:10:24','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('7','Risydha Lyna Dewi Azizah','risydha_lyna','$2y$12$Xl6Q8qCkm6S77pQ8jebm.e33SpDuN2xkY5KEkdeGzuyKfYaEIU28m','warga','2','E3','9','1','0','approved',NULL,'2026-10-27 13:21:35','0E8sHc8Xug9KQFUClJLgSpCsVvD4xfoEDiwkXBMI3ZiPfUU2RdY5lwvA1prv','2026-10-27 13:09:50','2026-10-29 23:48:34','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('8','Budi Arif Ariestiady','budi.arif14','$2y$12$v3Cn0T5ekj2LaAN0IDoImOjvehlMXi7OTiobwD4Q58r9SNJNUNxOK','warga','1','D4','2','1','0','approved',NULL,'2026-10-29 19:04:03',NULL,'2026-10-29 19:02:15','2026-10-29 19:04:03','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('9','lyna dewi','lyna.dewi24','$2y$12$gP1Zf4x3XZqkdduL3Ety3.zGzhNiIa3t64ULQLtJ6410lBfwmw2h.','warga','1','D2','3','1','0','approved',NULL,'2026-10-29 23:41:07','mCcHZdkUfDSUb4wjzYFu6eXLExoe39FgoAn1ZUoYivj2Wuc2aO4NYvZdHlYm','2026-10-29 19:07:07','2026-10-29 23:43:07','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('10','Ena Dewi','fajrina02','$2y$12$Tv9kn6iEGXD7FbOecBcCiugVggSII.CDuwtHtwp9mCwqII8kjz5Jq','warga','1','B5','18','1','0','approved',NULL,'2026-10-29 23:35:02',NULL,'2026-10-29 23:34:24','2026-10-29 23:35:02','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('11','Irfan Hakim','hakimirfan77','$2y$12$SL7V3HCv1sOUfuTkN4mcHesUIjFLxgdIU.kruc5hgiCKaPU.RQFHi','warga','2','C3','4','1','0','approved',NULL,'2026-10-29 23:47:10',NULL,'2026-10-29 23:44:48','2026-10-29 23:47:10','0');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('12','Inces Imut','incescentil2020','$2y$12$F2cr.AUJGUrlH2jm00is4OJ1WbGOr7l3pR50UhEx8/8SXxkyfYmva','warga','2','B2','2','1','0','approved',NULL,'2026-10-29 23:47:01',NULL,'2026-10-29 23:46:24','2026-10-29 23:47:01','0');
SET FOREIGN_KEY_CHECKS=1;
