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
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab','i:1;','1794157726');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer','i:1794157726;','1794157726');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;','1794157770');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1794157770;','1794157770');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1793082137;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda','i:1;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-902ba3cda1883801594b6e1b452790cc53948fda:timer','i:1793292949;','1793292949');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4','i:2;','1794157171');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-bd307a3ec329e10a2cff8fb87480823da114f8f4:timer','i:1794157171;','1794157171');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0','i:1;','1793275241');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0:timer','i:1793275241;','1793275241');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('1','1','13',NULL,'officer_reset','5493bb03791c2d5b9b30ba8472847f18e77864dfdd6f9aa1a76de34364cf8f52','2026-11-08 23:56:40');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('2','13','13',NULL,'self_change','11a325cf36e190a857732e8c4cd499e574525d277776bc8bad05dd563553601a','2026-11-08 23:58:58');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('3','14','14',NULL,'self_change','66361109064d4ae337be3fca62ec06d2467d7f4bd33f54def99d6f33b46aca4c','2026-11-09 00:06:19');
INSERT INTO `credential_events` (`id`,`actor_id`,`target_id`,`actor_label`,`kind`,`nonce_hash`,`created_at`) VALUES ('4','1','13',NULL,'officer_reset','f6b79f4ad5e5a4663973d24493643665d52f080ca52b720cc0710857b0099130','2026-11-09 00:07:46');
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('4','2026_10_29_000003_create_house_residencies','2');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('5','2026_10_29_000004_normalize_addresses_and_add_write_lock','3');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('6','2026_10_29_000005_create_dues_and_payments','4');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('7','2026_10_30_000006_add_credential_security','5');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('8','2026_11_08_000007_create_cash_book_and_reports','6');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('9','2026_11_08_000008_create_staff_account_audit','7');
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
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('eWns1xoo3Cs948Zf6vIowLHH5NGf7fWT8BByrl7y','1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbkJvZGtsV2NVMXlNR2RPYlRSd1pFZE1SWEJDWkhjOVBTSXNJblpoYkhWbElqb2lhamh3T0VGbVFqQTFUazVwTW5SNE4xbEtWR3RWUzJoSk5rVXpTRFJwUldORVN5OVJUa054UVZkcGQzWXdOMFpUUjFsTFQzUjVUazVhYXpVNWNpOHZXR1J5Y1ZWS1NqRlhXSEZXYjFKUGFGQlphR3hwU205blZYWTNkWGRHWkdFeVYwWkZUaXQ2TjBaVVdrUlFRM28wYzNsdlkxTkNkRlJxYkVaTk9XMHZOVTFxZDFkQmRsQjFlR2RZZWtaa2FuY3ZLMHh3ZURCR05FdGxVSFZtVWxCVFduaDFSRkJSWkhGbFNURk9TRzVXT1VWYVJ6VXpNVGd5UjI5RlJ6Tm1UVzExVFhkU01WRXdhMWRvZWtoVk4xUkJPRkY0WTBKTFJXWjNTazlvVkU5SGRIZG1TemRXYlV0bGQwNWxhbWx4T1hWdGJrSmxkbEF2YkV4VVRGcFFjRTFOT1ZCaVVWQlBiVVJIVUZoRFpEbHRhMWRvTlRsSWFqSmhTVzVpU0daQlkxTmtkVnBWWkdkWGJHZG1LMDAyT0ZSYVpHSnljRTkzVkdGU1YwVjBhMmhCU2xFMFFXNUliR3d3Y1hneVMweDBkRFJ6Tm1SdllqVTFlVkZGYUVSdFRYZHlUVXRTYkdVeGNqTTJXVzVhVGtOR2JFSk9URGxMYUU1TGRGazFhekJ5U1RWTFdtbHdTV280VjFGUmJWZGFSbm8yY0ZKVWJDczJha05tUTJKUmRrVkJUelpVYkRGNlZIRlBPV2hCU1RWRFZFOTVlV3czZHpWVU0wSkZhVkJKTm5odlExbENSV1puZFZZeWRHd3dRbkZwYWxaUEsxWmFVRVZ1YUROdk9FNUZWR05DUml0UldrcG1MM1J0VVZKSFNFeFZkRVpqTmxoaldsQnNaa0l2VmxrME5qTjJlVkpuY1ZGd1RUY3llRzFOYUROMVpIUTFibGhDYkVkUWRtTkJUbUZ6V210cGNuRkZUVnBLYjNjeWFpdHFjR2h3ZEZKeFMzZFVTM2RqWVRnellqZDBlRk5zY0hReU5EYzJaVzlIVTNsMVlVWjBSVFIwUVhSWWVHZENZMlJrWjBGU1pGWnRPRGRtYVdsMVNWcG9kMDUzWXpoek9XeE5OMnBJWlZReFFrOXdlbTlVUWxnelNHTTBTbWRCTVVwM2JuYzFWRzV2TDBVemNHdzVXVmQwWkRORFdXUklPR2x5T1dWUFkzb3ZWMVI0VkRrMmJsSkdlVGgxWldzclpVMVFiRFJWVml0b09DODJiMk5pY2tjd2NqRXpVVTlHVlZObmRGRk1OVkYxTlRkSlQydFpLM1ZyUjFwdWFuVktPRmhxVmxKbFFqRXphVkp5YWtGblVuVjFURmR5YWxCc2FrbG1XaXNyU1Vwb09IbzFLM0JhWldWTWQxZ3ZTM0JIWmxoSVQyMUhNaTkzYm5CaFVtWTFiRVpvTmxsaFRsaHNWM013YmxsTmEzY3JMMFJzZG1aWWFUUkdXSE41Y2xCVVp6bERhVmhzUms1WVdrYzFTM0J0TW5OUmEwRnlTMk14YmpsSFMwdEJiSFp1YlcwNFdVUjNLMHBvTjJ0bVdHeDZkbWhUTUV0dGJIQmlVaXNyUVVONVdGWm5OMDQzWkZacGJsVXhORmgwVjB4dU0xQkRablpqT1RkcGRHNU1ORmhtVWtsVFFUbHFUR2xWZDB4dVZUSldlSGs1T1c1eE5VZGljVTluT0d0bVpYVmpiREJKT0NzMmFXVmpVVU4wTjI1d2QxaFVUSFJSVVVoSGNGcE1kblJSUmxKWFRHOVNOSElyVGxvclRISkdXRXhzTmxGUGJuWmpSaXN3VDNOYWVUaGpVVkJ6Y204NVNFcE1jMjVrWWs5RVluUnBUMHRZZWpCVWNsWmpZalpCWVhCb2JUSnJaMm96WkdWRFlXWXJZMEZ3YjBSQ1pUVkZiRkpHTld3MFlsVmpOMlUxT1ZJdlZsVnBhRmhaWkNzMmFVNWtVMGx0Y20xV2QyMXlUVVpxTkcwellUSlljVmxFVG5SWk1ERmpTbWxyVkRocFoxUnhja3BEZFdSdmJHMXliMkpZZDIxbVZYTjVORU55YlRGRGNESkdhaXRtWjFsNFkzUlBLemRTTmxCclJpczVjVE5qVVcxaFpqY3JjblptYzFCMFRXTnpWRWg0VDNob04wSXhOVzk0U1ZORmRGZDZOVFl5TjBSbWMwazRObWw2TW1sVVJGaEZSRFZCYVd0aFUwbHpVbTVOYlVSWEwzbzRNbTA1YjFOS1JGUnpWRkJSWkdKelEyZEthV1pyU0VscFVqRnBORTlFSzJKSGVrMWlPR3BGTjBkSWNrVlpZMVF5Vlhsdk16QXhZbm92TTNFek9UY3lWVmx5WjNaUVpWbFJVREZWY0dob01qWllaRFJWZGl0cFNIVm9ZV1YyYlVOSGNEVklha1pCU0ZoalFXRkRjR2RYVVRCcFdtMXJVekJpU2s4dlEwVkRTbUZ4UWpoS2RGZDNTSE5aY0hSWFRrSjBNVmsyWjJOMFlsTjRSUzlyZFdObE9XUldXSGRNUlhsWk9VcFNXWFJ0YmtodlVpOUZNVzFtVjFSVVlVdG1hVkJ6YkhWQmMwcFJNWEZvWkRVNWNsTm5Zalp0VW5GWFRHSXdhRVpHY21Rck4xQnVhamhrYjJGU2JrMTRSbHA0Y0ROTFlrRk9XRlp2YzJ4QlFYTjVLM1pzTnpkcWFqRTFUMHhDTWswMVpFZHBNbmxHVTJwMmFHWklZMU5TZERZcmRFNUJibk54VW5KalRtMWlVRVV6WnpKdVRFSXpWRFpYZDBwdE1GQkRNelJ3UzNrMFRsaE1XbmQ2VUdkTk0zWk5hR0Z2TnpsbkswVlJhbkZKVEhwbk4xaHNXbXBpUTNCVVltTnNOMHRaYVRnNU1ERmxZVW93Y214UVFYVXhSa3hvSzAxUk9DOW5kRTB6VUhWdFQyWTRSMmw1Tm5aU1VrSk9jVFZLYkVwSFduUlZUQzlJVGxGYVdTdHZTMk5xVFRFNU5Tc3pNREpXZUZsQ09WVmlSa2w1TnpGc2NrWkplbk5uVm5GM1RHMTZlbXBaUTFwSU1GUnBhV054Tlc1TE1VOTNRa1V3Y0V0RlYzUjZWRTUxYW1KcldqQXJWR1V4ZUVJNVVXdEdkMVpDUldWYU1td3JOWFpTUmtJd1JXRTBVU3MzVmpJMFdFSjJRa2RsWm1wQmNqVlNZbUZvUTJrelZXdzVjbEkxTjJ0TGEzSlJTM0J5ZFVJcldXSXljRVZMWVZGTlNGbE9OVkowZVhWNVRHdHVRMnd5VUdFNFJTOUtjbWx6WlRGcE0zSklibEo1WjFnM2R6QTVabVI0YmpsVEwwSmthVEIzU0VaMGFVZGlRVkJuY1ZsV1RFZ3piVTVNWkd4NlVHZDVWamhvVm5GMU5FWkRZMjQ1VVdWR1ZYUllXbE55YjJwd2NGVkhSbU5TYVZJMVJuZzNRemRDWkZob1lpdERZMHBtUm1keFNYZHJZekpNV1VRMFRVRjJjRmRMU2tsQlVDc3Zhblp6VlROa2QzUjFaazlVVFc5S2JGcDRMMDB6VFcxd1ZDODVUVmw2WWtoalEwNUdVMmRxU0VVMlZrSnJhak4zVGxOeFJYUmhlRUUxYVM5WlZGTlhTbFZuT1dOUmJ6QTVNbGxFUkV4bWVWTkZZbWx5WWxkemQxRjJjR1ZUZVdkMmJVcHRjR3A2UW5sQlpIcG9jM2syZDNadWJuZE5XakJTY0RrMWFFbFNTRUZhVlRKNlNuUmxNVWQwTUZOblNFeFdjbGRLTW1nck5reERZbGRsS3pkbE9UZG1ORGN2Y25obGRXaEdTbGc0UlZvNGEzSkpiV0ZwZW5aelZFYzRNMFZoYVhsS2VVNUZaVzVQUjFKUGJsSkpjRmN3VjFONVVtcDRPSHBrYVRSM1ZWa3ZXQ3RGUVhoUU9HTlhVVEZIWlc5dVV5OVVXRWRsT0haaE5uTlRRVmg0Vm1sVmVGUnhTM1ExY0Voa01GbFJVVlV3TDFkNFJYcFpjVXBHUmxGell5dEJVa0ZXWTFnNE9ITTFkbXRCV25wVU9UZFViMUJGTTNwSFkzUjZkM2hWUmxCblFqVkZUbEpyYm1wdmFrTnNXUzlhYTNJdmNuaFdZM2xJUjAxWlVrNXpiMDFsVDJKeGJGaHRWMUZWVm5OV0wzbGpVRzEwYlhWMU0xVXZWU3ROWjFWQkwyaElWbFpwTDBad2NYSnhlbkJGTkVGdVNVdzBjM0VyY205cllVdFFjVTlNTmtJeVFqZzFSVTlrV0U1M1FpOWFWVWQxYm1GSmJsUXpRbFpvVDJ4UWNqY3ZlbnBXV2pSRWQyRkZRMDVCWm1zNVJuQmxXSEZMVmxKYVRGTkNMMGhITldsMlRqQnZVV3BvT0VSTGJUbEJlR3RGTjJkTlMwUnJkbUUyWjIweE1WTTFPV2REWWt0RE1HWjFWakY2VFUwNFVFVTJlazk2ZVdRdmFXa3dTRGgzU0VWd1kxZHNZemgzYm00clFsWXJZVWh6VWxWdmJraDFiVUp0YmxaeE9VdGlNRTFWWW5CWGJqZ3JUemQ2U1d0a2NYbHZNMGhhZDBFd1J6RklVM1pSWmxKWVJVSlhMeXRvT0ZScFRqUkVTbUUzZUdkTU9HdE5LM1pNYjJWM1JrWkdjVFJ0YlhwQ1JVRkZVRkV3V0hCTFlYSjBiak0yVTBoaFFXbE1WME4xZDNwdlEwZHNhMlUwUlVRNU1TOTFjVWhMT0RKb1JEUk1kM0ZaUjIxTmFVaHBSVXh5UzFSRmJrbFZhV3RUVFc5NFNDdFpPRGRFUmxSd1JrVXlVVlZPUTA5blZFcERRM0l4VkZscWFsbEpMMDUxVVdaTVpFaGlTbkF4Tmt4UVZWZHpOMnczT0dVeWJXRkdUV1V2V2xOTmQzQnJXVWRvWkdsS05WVm9NVzlTY2pKbFFWWlZOVGxxVW1kSWFURjRUME5tWVROUVlXeGhRM1E0TkVadE5VWnJjbmQ1TlRoVVUwSTNTblZoU2pSS2NqaHJZMlJvV1RCdFYxUmFibWRLU21WUFltUkxUbU0zUWxKdWJtY3lXR1pWWlZCd1RTdExlbTlNVEdoVVVrTm9WSEIyVDI5MWVGaFhaMjFaZERoTFZTc3lPVGhRTDA5d1pUSlhMMjU0T1V4TFYxWmhla1ZFUm5kclpVRjJNM050Y1VJMGIwSlZWWGx3VjJ3d1JIUjVlbFpsVFdWTGNURnBSbXhKVDI5dlNsbEVVR00xTmxadFoweExLMWRRTlROV1NrVlhlbFZETXpOS2EydEtOMjg1T1VwTU4xcHhUVlkwYkU5V1FYUk1VbTEzUTNsSmNWSXdObFpxVWpKMmRubzNaQzlZU0RsVFIwNXpOaklyU0VaYVNVSjJVVTFOT0UwMk5GVTRLekEyZUVKU05YVkVWaTlvUkdVMVNEQkllRXhyU1dnMGNYZFhVek51ZFUwd2JVcElOMGxLU1ZCTmEyNWlSR0V6WlVaTWFFVmFiazkwZDFGVFZGUjNlREpoUmsxeU9VMHdZbTltYmpsTllqUXlXamRQYjFscGF6TlRSWFpYZW1obVRHazJNVkpsZFRNd1ZWUTJibEJETkc1cmJURmpORVYwT1ZGV1dTOVBORWwyUjJGeWNGUjFWSFpHYW1GVE5sSTFjRlkxYkVaTWNUUXpNVUlyV1c4d01VRXJTR1JFZEdaT1MyUTVlbll6Tm5GNFFtTkNkWEpKY1ZCMlpURnlWalZUY1RKS1R6bFJNRVozYldORFpYVmtiVU5qYVdwQlNEZHZPRU52VldwMFMzQkpNbFIzZUM5M1RuWnlhbEZCYVZacFdrdENjVGhyU0RSQmNtMXNWbTlZWTI5T01XVndjR1JoTjBab2NFZHFWRk1yTlVWVVVUQmpha3RWVmtzdlpuUnRXVWQ1UlVoV2RuQnNaRWQxUzNCSk0zb3dObmx1TjJRNVZVMVdiaXQyU213eVNYVXZXa015Vm5SNU9UTjVhM0ZqYUV0bVFtTTNjekZFV1dOWE5qQTJUV0Z2WVZsVVZVcFpTR3d5VTJRemRpdGFPR0ZMVm05NGNESlNURlJTVTJFeGNqbExVVTkyZG5KeWRpOUhVV0UzV1ZveVRWRXZjeXRvYmxGWWNrNXZXVVl4VmpCV05VVXpVSG95V2tGNk1VSmlVRWhUYXpsaGVWVm5lSGsxVjJsRlRpOW9jalZJTW1STUwyd3hUSGt5YmpabE1sSk1abXRDTkZNNGMxTXJlbGh1VHpobmVGRlJiMGt4UnpSNlRFRTJNRUUzUlVOek1FRk5URlo0Tml0UE1FSTBiVE5HV25OU0x6aEVLME5aTm05SFNFSlpNRGhYVkdaeGRVZGtiazVHWVVaSFQybFZaeXRVU1ZKaFJWSlJZMmRRYURCNVQxaGpUSEJwTUVNNGRGa3dTeXRvTkVKWFduRkNUR1ZDZDNsMGRuUlZVMWxRWVhaaFpGUlVlVGh2TldWblYwNVBOV1pLZFdReVJGVk5TSHB6ZFU5VVoxbzFjbnBwZDNRMVEycHhTM2g2T1c4elRHMUdTMkV5VFVGYVJGQmhTRFJaYkRGblVVNVZia0ZETjJoR1lXRnNhRGhHVG1KVlJHNTVMMGRFY1RWcFJGVm1aVkYxWkVsS1YyTmpjVEJLU2taM1duZHhVME5uYW5KNGVFcFlkM2xCZDJaWmVtaEZObmx6U0c5U2RuTnNkbmRJTDFKclUxSlVaSGRIUlhFM1lXVnBRVUowZW5sdlRISmtkbkoyVFc4dmJrTlBURXRGZFZKb2VEUTRjRFU1Tm5KTldYTlVXamcxY1UwMEwzVXdlSGR1Tms1dllqWnNhMFJ2V0VRek5XZDJaRWd4UTNKdVowNXRVVkJ1U2xaMVRHc3JaRWRYUzNSdFVHSTBibEpSVTFwMmFtbEhSMVZaUWxaS1ZXeHVjeTluVTBaa09GVldSSEUxZUVWWGMzRkRNM0ZOUmxoc1p6SndSRlpDZEVOWVFVVkVkRFUwTmxWalYxYzVXSEpYVVdaVVRHdFRkVkY0Ym1sb1VVcE5kRWRqWXpKYVpDdE1kRkZaVjFGdGRGcERWMmxJV1RSRk5qVklXSFJIUlZOdGRXTjZVREUxTUhWa0t6VnRjbVJMY1RWaWVGcHpTVzRyUTJGalEwOXNibVpVZWsxT1prTTNUbEJQVUdORFNWWXpaeXRNU0cxc05XZE1hRkJWU0ZoSFRVVlBRVkoxTTNKVmNFdFRSM1pYT0hZMWEwMTJSbGhFUWpKdVFuZDZWeXR1U2sxTFQyMXRaM1F6VVM5SVIwVm5TVFExZFN0cGMyaFpTMUZuWW5SM04xbDFRV1ZPWm5KcGNFeFdaVGRDYlM5M1JEZGtZbXhuWW1oVFFWVTBabGRyT0ZGQ01uTXJla2RRTjJGWVREVjFkU3M1VEZOc2J5c3pSalJrUnpWbFpETjJVa0poYVRGYVJGQk9UVTF5ZW0xVk9WQnVSVkE1ZGtWalVFSnVWMnhOTUhWdFptRTJWbTFPZFRsVU1TODJhREppZGtZNE5tTnpaVEJ1Vml0bVZYUkNRVEU0YkhRMGFUVldjRTlsZFdGRlNXbHpkV05WVGxWdFRGYzFNRGhNTUZkUlMxaHpiVVY1UlVaVmQyNXBWVWRyZEN0c1ZFNXpZMGxpVldkaE5sQlBTbXhsUTFkMU5WUnBaRzlrVFcwdk5sZHVlblE0YkcweVltZE5ZbWQxU2pOMVNHcERSME56VGxoSlNTOWtSVVJ2UWpWTE5ITlZTVGRoUW5sbk9FZDVWQzg0WkN0WFZWY3dhamd3WVhkbFpFMXpaRTU2U2tSTGMyaFdVVmRqVTBOcmQyc3JjVlJtUXpBMFZUQTBVbWhqVWtsMFJFdEdUM1ZrU0hoUFFWRjVWbFZPUkhnd1pFazJaMkpIWkVkV1FqZFJXa1V3WVVsME9HbEpjRnB4ZVVwMk4wVkVZM3AxV2xwYVFreEZOME51VDFKM016VTFSRE4zUldSaU5rNW1iMWt2VEZkWVFVSjVORzVzYlUxMVdVUklZaXR4VlZGbmVHUnJTMGx4Tm1Oc1VqSjRkVVJqWjFKMlkwRnJRVXBVWkZRd1MySjBXbGxZTlVFMFZFZG1aekl4YTJwQ2VUVmtSMEZIZVVsVVRXSkJNVXgxTm0xdFR6ZDNSa3BMUTJScGRuUmFkVzVZUldadVIxaGxiVmc1VTB4UlRsZExTbFZwVXpsRE1VZzRSSGhIVmxWWVprdEVjRWhIV0RsRWJ5dHRhMnhDTm1JeU5WRnplbXBSY1VFNU9HbHBia2xHUWpkRWRVWTJRa0l3Um13eGIyRjFjVWh1ZGpONVlWUllTekpwYW1FM1ptOTJWVmhSVjBWeFIwNVFiMnMyTjNkRWFHUlVSbGxyUzNkalFpOXVhVWhuZDJGaGRtMXhTVXhKUVhWV1l6SnBURmR2Y0RjNFJHYzFNR2hYS3pOUGNFVkpka0pCU2pWVGVVRjVRV1JaZUhkdGFTOUhWVEkwYUM5Qk1tVlZhamRwVUdVeU9EWlNZMmxJVDBSelJrcDVVVTFOZFV0bVkycHpZV2h0V1ZWSE4xbzFaV042Y0VkcGRWRk1hek13TUhkbFUwY3dUamROVGpGb2JteHZabXhZYlV4MFV6Sm1WVW81T0RjeE1EVnJabTlGZDNsVmJURnVhMXBqU1hwcFVFWnNaRGh3ZW5kM2FEQnFXbFJJZVVzMFEzWTNMMDlCWVN0SE5qUlZVazVWYVROMGJucFpTVUoxVVZodU5YRmxXU3RFYjI1d1dIVmtNRlZuVFVOSVVGUm9MMHRhTVRaek4zcDNhWGswZEVVMGR6VnpSSHBCY1hadFMweHVOR3hLTjFabGMyMHhWSGxRYjJkdWNtRnlZbTFKU1U5bVJ6RnJNWEJWUVdWMk4wVjViWFV3U0M5cWVXWTNjMEZJTVdwQ1RURndWV0ZzTTNGNVEwY3hMM0ZZVUdacFdtOVRRVE5vYkVwSFRUTkJibnBTVFVNNVNVOUJTSFF4UVZoa2FXTkpMemhPWlcxallYVmtlbEl6YUdWM1JYSTRlWFEzYW1GclZYcE1jbTAyWmtJNGQzSlpTWFlyTm14eGQzZENWbTB2WVVOdlZUQldXVkl4WlZoYVIyUXhTelJCVTB4UVdTczVOVFJOY2pCVVpHeE9VMkZSUkdSdlRtNW5LMGxGTm1sRlZrTnpTVlU1ZFROMVptSjFiR2RVYlZOek1GUndjRUZ1WlVOMVVGTk9kbnBQYVVvME0xSjNiMWRxYm1wMFdHUmxlRmhXU0hCM1IxZHlNR1kyWkVKdGJUaDZhWGQ1ZFdSaWMyVlphMUp5YUdwVlVsTXpRbGRaTTJ4blRUWmlUMkY0VGsxWlNXVmtOekJuUVdONlExRjJURk5HZVUxMU9IZHFTRFpQVm5KaWJqSTNaVXB1U1RWNWFFeHdNRlpNTURJellrOU1XbEV4Ymxwa1YxZEhMMUJLWWtwNlpURlRiV1l5YjBOeGVGcDJTVXhOWkZsSkwzQnZaM3BxV0RsUVJFbHVMekJXZFVKR00wSTNkR2RWYTFwM2NUbEpUV3RUVDNGaFN6aE5ZekppTlRSNFozWXpORXBHZGxORVIyNHhTMGgzWmtsRVFuSklUSEJNYjBKalNsaHdjWEZJY1VZeFVrRk1TWHBCU205TVRVcFVaVzlHT0RsRU9ETlhOMDB3VUVaRmRVazJaMjV1VDBjMVpsTnZkMmxqVFVaMlF5ODNZVFJrVTFoaFZFVjRWbU5oVWpCdVYwY3ZNRmd3YVRZdlNFcHpWR013Y1RCWVUyY3ZVbTRyTTJrelIyMUhkbkp6YVc5Qk1GVjZkRzVUTkhJMFpXeFdZMFk0V2psM1REQlFPRzVEVEc5YVQwUk5aSFJEYTFwVmIySnFhVTR6VXpWRFdHSTBlSGxLYkZCck5HSndlazlDYm1GdVJrOXBNRXhzV2xKS1JETldaMWhxUkc5QmFHMUZUWGR6UkdSdFRrRlFZbFJFWlU5MlFXZFpkR2xWWVROS0szZHBlRFk1Y2xWRGEzQTVZMmQ2UTJWT05qWm9iVk4xUTJaclREZFZkR3RzWlRsaFNYRmpUakpDTVhCNk1IWnpOMGhNTlRORldEaG9PWHBRTlROa01uZERWMWRvTW1vM1ltZzJZa3ByZFVORGN5dEZNMG81ZDNoVVluWXdUbXN3UkdNell6Tk9OMVJCV1U5R2VsUm5OVEI2WVd0S1kyTjBWMGM0WkV4SmFsb3haaXQ0UXlzMFpWSjFSMG94WTFaSkszQnRiSFZLYmtkU1owNTBZaTgyY0d3NGNVUnBibXcwUVdvMk15OTFSWEIyVkdGTVRqbEVVRGRNY2taSGJUWlVPRE5TTW1rNWFtMVJSWEkxUW1KUVZFeHBUM1Z3UkNzMFduaERMMngyY1dsYUwyaHhWM0pTT1hCVGNtVk5XVzA0UmxnelUxUkJWVGxXVkhoVmNVUnhUVlZzYUc5MmNWQlFPRnA0ZEVNNFFteFNiVVZaYlZCRU5FUlZOMUpIU3pSa2NscE5PREZvVlhoQ1Z6ZExSMFpPVlhZd2VYZDRUSGQ1VkdWTFdHSlZkSHBpYUZwMWIxb3dSa2hCYkd4dUwwZExTQzltZEZkVEx5OUpSMkZoVkZKTmJFcEtPVU4wY0V4M2R6UTVNVkJsWVhsaGRGVXlObmQ2YTFwc2RtZGFTa0pzVFZRNGN6aFlNVFIzTkhsdlNtNDRSR2RpYVRkcVNIWkNhVWRCU0Uxd2MxVnllRTFRWTJjdlIyNUNOVlF5U25sNFFtWjFOMmxRYm0xU05GZDFkemQxUlRkSk5ITnJNMnRLUkRBNFYzRmlVVXQ1T1hSV09GVnhNa3B0VWtJd0sxTkZVakUzU1ZsRldYQXJNVGhGVWpnNGJVMU9lazV3YWtwdU4wWjZNblpWYW1sTFNFZDNRbTFxTDBGd2FUSXZNV2xpTHpsb09VSXpja2QzVTFkNksyTXhTMnRKT0cxMU1XTk5PWE5KWVc1clN6TXlVRGQ0ZWxkYVYzVjNPR1J1V1UxNkwwZGFaRGRJT0ZoSlpYUXJkMWxuVDJKU1pWbFBjRkpTUjNkSVdYTm9ZbXhVUVZGd1YwazFUVmsxYm1oSFNYVmlSa3hsVmxaMmRrOVZUMnRyTDBrNE4yaFhPSE4wWjI5alMxQnJRVzFCVjJ0T2J6YzFZM1ZJYW5adEx6VlRSRzVZTDBkMEswRlBhMU0ySzNGR1VFMVROelJ5YWtSeVlqSjNRM1Z4UjNac05WWjZOMEZaSzBGbWVuQXpNR2wxTWxwemNVRkhTbmd5U1ROYVZtRldSMVJUVjFWTWNuUnFOQ3RGZFVsT1dHZzRkSFZUVlc4eWRERXJaek13UnpoMFYySlFWREkwTVhWWWVHbGtRek5LVW5aTE5WWjFPVGRRZHk5VFdWaDRjRmMzTTNKQ2FERlNNRlY1T0ZNeWFXTk1UVmwzTURaT1pHTkZhMkpQVFhjMk1HTXhZMjl4U2pocVdYbHJLME0xVkhsUVRXOTNNWFZSTjBndlVFOW9Tbk5rV1RSVk1reG9XbTFTZUc1UVduRTFOVkZqUWxKamNHVkhlVGxTVlZwMlEyNVRSMVpRTkhFNGJYY3ZWbTAyVkZoalpHc3lha2g1TWs1eGVUZHNURXgyZG1nMmJtZEhVREZDUkVWdlowdGtjVWxMYTBNclYxRTRNa1ZXUkd0R1YwUTJVR3RDV20xS00zUlpUelZ3YVN0NFJGbHNSVkJoVldWNlJqZGtWRFI0WmpWYVRXWXhhV2MxZVdVNU5HWmtVbUZNVlhwRloyUkxaaloxV0ROaU9EaFBhV2c0WlZsNE5YVTBaME55Y25KMVNXSmFWVVpJWVhVNFEzaHBiM1psWnpGRmRXSm9XR2hxUmxKeVdFZEhlbXRNZURkcFZXOWpNVmR2S3pkS2MwSjVjRkpwZWpkSVYyazNLM0ZYZWtJd05VUnhLMFl4WW5aVk1VaEdia1EwVEVaNmIwbG1VazFtU1hkemNTOVJWa05KTkdsU1ZpdGFlRGxSUmxWV1VXaElSVTVoWkRZeVVIWmhTaXR0Y2pBMU1uTmhlRWhJUlROeFlXSkJZbHAzYjNadmRtVjJWM2QzZURSc1UzVkxOa2xNTUdGbFVIb3JUWFpaUVVwbGVIQkVUVzQyYkdGMmQybFRVV3R0Y1RoaGF6UlFaaTgwUVcxT1MzRjFTR012SzNodWFYSTJXSE13Y21vclYwZE5jWGMyWmxkcU1UTkdiME41Tm5GMlZHZ3ZTMjVRUWxSWU1teHpjVEF4V21aVmNuVmxUMVZUV0V0TFkyb3habE55VEdvNVNYSjNNRmg0TDJsNFUydEJRMjV6TTNCbEwyZFFiMWcyTTJ4M1VVRkdNMFF6YjNKdGRXMXNPREpxYmt4YWNHTllTekZoUnpJMGRVTmlkWGc0VkdkcVNpdHhkamg1WmpaVE4zRk9WVTVYZVRCVVR6SnBSVVJGTVRaMFFURjJTR2xwT0ZwNEx6ZExTall4ZWpNdmFFUjRSV3hRUmtSclYwUmljamR4V21vclNYbHlibVpYWkdOdlMzWldka1pSY0RZelNHVXdXRU12WmpZMWFub3laVVJSVFVkVGNXeENUMWsyVVZGSGVsQnVNWGwxY1dveFFrb3dSbEIzSzJaVU5HNUJRVkJsU1U5SGRYZGFZa3AwV0M5MFprWlZhRVZUT0hCMVdsUkNSM0pVVTBwUFpXZENhRU52T1dONWVuRmpORVJOU3pCYVZqWnpXV0oxVGpkTWEzZGlabXBWUlRZeGEybHROU3QwV1VGRWRVVnVNRFZWZVVsdVRIZHZURkJZVWtOUVNWWnNUek5UYTJwb2NWUm1SVlZCUlZreWRGTkJTRVE0ZVRrNGFreHpibWh0V0dsb1R6SmtWSFZTZDJKbmVXNHJSbTFQZDNRNFVGRnVWVVZuUkd0TVZWa3hSV2RzYjNOelZETmxZbUZIZFc1R1lrOU1ha1p2VmxadU9WbDFaVEIxVVRCUmVrZHZNMmxhVFVkT09GQkJXV05NVUd4bVJYWnlNekJ6WlVWcFVqTldPVFJ0TUdoSE1DdGtTWGs0WWxsa1UxVkpla2RSYnpOU1EwTmlRUzgxUmxkWFVYTnllRmhVTDFGaE0yNWtkbE0wVEUxMFJHWnpSR0pYUlRack9FbFljSFJvWWpVclMySlVMMlJFV0V4T1NtMVNTazlxVG5wWE5uWlRUVGhYTVhaWU16Vk9Oek5MYjNwS2Nta3hVREpaWW1VclUwZ3lVWFIxY21KSGJUVnlMMjFHYzNGTE1GVmxkbVZ3ZEVReGFHRkNUekZZVVVNNU9GRjRSVUZEVFhCaFNGQTFNSE5SZDI5RlZqQkNhek5OVlZWVmF6QTNRVlYwVjJ0RFdIWlBTWEZqTVVKblNWWkVVMEYxU2xSRGEyMVFjVXczWW01Q2NUaDZNSFZzYlVwU2JFTnpTalY2VkM4MFIwRTFkR2xDZFVsNE9IZEpRWHB5YzI5aFNWbzNZVkZMWm5adVUwUklhWEJXVlhCNk9IRnpSREl5YmxoMVRXSllZaXRuV1ZNeE1sRjRUVTV1T0VWdWRIWnJZelZIVVRVMVYwNVpjMlZ3WVdKcGMzRnhWR2h1YUVkbFlsbDRZVlJzVjJaemIyUjVPWHBtTkhaM05EVkNLMXBwZDJWdVZFUnFObFpSUkVsdlJtSmtRMUZITjBselJYbEdibWxaVkRsemJFSkZhWE5tVkcxQmRqQlhOVWRCVDJ4ak0zUTRXV3Q1YkV4T01HTmpORmNyV0d4R1ozaEJUVlZITUVGWmVtSnpjMVZHV1ZkVlkxZFpUVlpFVGpGM01sZEtNMlJ0UVhJM1RWQjBUVFUwYTJWTFpuTklWbXhJVDFOeVZXUjRaVmR6VlhneWVrcHhTbFJHYVZSQ1JIRTBhek5LYzAxSE9UTmhUMU0xYmxoR1RqRkdZVEprVVVrMWIxVnhlSHBpTWpoS1VtdExkRVk1T0daTVNtbzFZbXBDVUdSMlZIbGpjSGhRWTNvd05EbFhhWGhRYkZsQmFtWjVXamxNWlN0NlIyMXdVVk0zZGtwWVdURnlXak14V2xsQ2FVVlJja2hNV1VGWmVGUmtWMVl2WVVreVJsazVjMXBpSzBkalpEQnNWakZqVjFWd1YwVm5aSEk1ZEVVNVowVnNiVVpXZEVablZ6RmpSMFpTUW00eWRsUm1VREUwTTJObFJqRTFhRmw1T0hBM1pHVkJjVFJtZEhjd1pEWnVObUpEYzIxU1JubFNjQ3RTTjJ4NmFtOW1hbFpFYUdkdWMxQkRhR1ZxWVRsWmRXMVNWRXRMZGpRd1dGUnpXRzFIVlZsSUsxcHBkM1JsZGtkNFVVdEhNMjlwVmpSR1ZFbE5iM1p6VUU5VlQyWXdOMjFHWXpOc2RuaFBORU5sUVZSalNHcHBOVkJSWnpSSlYyaHpSVGRXWVdGdVRrNXhlQ3RrYzFWRlZ6SklRVXRSZW1aTlZGTkdObHBFZUdsVk5WRlVkbTFYVFcxMGNWUmFOR2RFZEhoWE0zZGFTbmg0WjNWS1duQm5Sa1JWVTFkWGFGVkZhbkY2UmpkMlJIQk5kVk5VY1VsV2JXdzNNRmxpV1cxRGEydFRiVlk0UkdSNU5XMXJkM2xOTW1sWU5tSXdUMk5ITjBoQlkxWkpVVXhzTW1VM2NqVnFSa0pXT0VGQk5FY3JZa3BRZEhJNVZtYzRVRkEyU1hGb1ZrZFliREF3WjNSM2FuRllaelkyTUZSSFJGWlNiR3d6TjNCS09YTnVNVlJaWjNFeFkwcHBVMFpFTlZGM1ZtZzNRMjFIVGpGcVpVVjVZWFkzYW5od1NYVjNkbEJ0T0hkb1JGTXplVGhaU21wTFQwUkhhVGxZTVd0R1QyMXdjMU5vWXpNMVRXSkRSMEpOY0dOWksxVm1jWHBOWjFGWmJWTnVTRzVLUVZob2NsQnlUWFV6VkUwMVMwUmlkakEwYVRSb2FFdEhObGxyTUhGVGIwRnhTelJtYlRWRWFIbGlkRmxKVlVacFFXNHZWa1p1UzNwNmRYQk5ZazQyVms5QlRuWjZTMVZtU0RadWFEVTJjV2xEVUdsTlRrSlBTRGR2UkdSUWMwbFBSVlYyU2pkdVZ5dFphRTk2WjI5RmFFTk9hblpNWTNWR2FHdE5TSE55TmpFNFYzUnNlbVZ1Um5GUFZXSllWbkJxS3pOb1ZtTjZPR3hyT0ZaWFZGbFRVMFpDU25OV1QySkdLMDAxYVVORVRGUlhXWE5sZFdWd05YUlJXVk5vUkhkbVlXUllaM0V5VVRJeFRtVXljV05CYVZNM2VVZGtiMGREVkRsRWRXVm9aMWRGY1dWQlZtWXZXREpxYkVJcllUTlRaVkY2U2taT1NtVkZNSEZ5T0dablJUTk1WMkZpYVZCcVVEQlFjMHBIUlc1Nk9UUllXVFJuYWtkWlNUVTBWV1J5VHk4ck9HbFJWbkZQTlVoV1pqWXlkaTlSYWxoTmNXUjFRV2RCYWpBMlZYa3laRTVRWldNNGJGbFBOV0YwY21JNEswd3plWGQxWldka2MyWmFXRmRZUldjck5WSjJjQzkxWlVsM1YzcGhUVU1yTTJaT1VWaGljbkl5Y0dsTFlVRkROVUk1U1RObFJ6bFBja2M1WVhaYWVVVXpjVVJyVUhkdFVIUTROMHMxWVhKWmVVbFpVMVJ5ZHpSRldUZ3dNRmMyTTA5R2FrODBlRlUyVm1aamEycFpRVXBUYm04eVkweFliRkIyUzNNeVZqSXdaR0YzV2l0UmJqbGljREpTYTJNclEzbFpSVWxWYTBVeFVESkJXSHBGU2tRMGRtaDZWeTlYZVVsSWVucG5URk5vVVhOVmVrVXpUV1kzUWtNd2VXRkNOVUY1ZFVOWlZuVXpibHA1SzBkbWJsaHpTelJ4UjNab1RtNDFTRlpwVVV3clpqTndOWFZyT1dKUlNIVmFNVFl6YkU1bVlVRXJiRzlRYTJwclprTnpSekZGY1ROR2F6TXJOREZTWm1GWVREQjJXamRLTVdSRFFUWkhUeXR1YlVZMlJFeEdlVlIzWmtWUFJVd3piVlUyVmxSSkswSlJVazl2TDBOVlZFSlJVRTlUVG5OTE9YZFNjVmRCVWtoRGJYaElSRzl1WkdGelVsVlNjalpHUkZVM05WWXhPRGRDYzFCM1ZFc3hTMlpMY1U1NU1GTndXVkl3VG1SMlpETkJSelZTVGpSR1VEZHRkbmxNUTI1RVR6VmhSMVZLVEVaTU0yUnJjVmRXVERkamJrRlBSVXR3VTJWdU9FcFZibmRPWWpoRFZqQk9LMVE1ZDJNM2NscEtZME5wWW1OVWNVUkpLM2x4Tm5WSGNGVlViWEZoZEhWeEsyZHlReTlDVlV0M2NtUlhWRkY0YjJzMFNIcGFTMmh2SzFCRFJIVnNhRzVtVXk5V2VHY3dlRXhSWms0MFEwUXhObXhZTXl0MFZrRmtUa0pGYldkbWNIbDBPRlJIZDJaSGIxSTJjVU5RWlZCUVdWUTFZVUZWZEdkQ1JXVnllRWRoWlV4a2JUUkxlalV4WjA0M1dWZFNZMnBMTkhBdlRsUnlObWQ2ZUZsbVZ5czVTVFZDZHpOMVpDdEtSekpIZW5WRVJrUkJkbFZyWWprMU0zUnRjMVJWY1dGUlJTdEZWVUkzWlZWbGQyZDBaRmx6WjFJM1UwTjZTVFl2Um5Wek5EbEhWbU5qTlZoRFR6ZHNUV3hKUmt3MU1YcDNiVVpJTlc5UU5qUkdNVFJTUkd0UFpXaFJjRVZ0YUROdk9HWklUVko1TlhwamNuRllha0ZZUkZKWWJXMXZZWHBCYTNWRVJGRlRSR1JIVW1nNU5FRmlieTlsWjJacE5IcHZZbUV4UkN0SU4xQkROSFY0VGtoQlJWZEdia0ZIT1ZwQ1lUZEpLMWd6VVhSblRtUm1UWHBzVjBaVVNYaDZObEpzVUhSelp5dE1VRWxqY0ZOdlJIUTVXa0l6TDFwM00yZEliRlZTTldoWU9VNVVUeXR6UmxWdmExSlVSVEp2ZFhsWlRHSTNkbElyY1ZOVmRuWlJNRGRGTm1KR1IxVkdablJrWm1WSGN6aEhiV05vVTJseVJsQnhSSEF5VFcxNVowTXlSVWRUZFZoQlFYcHBXVzFpYmpJM1FuWkxkR1YxYUZsTU4yUkpVbWxIVURkcGVtRXhOVmxpTVhJNFoweG1SbVJCWVZOemRteGxLMUJsV1ZFeFJHb3ZhU3RVT0hBMldVbENlRmhVTmpsMWNGa3hlVUV2YWtwMk0waDJUemd3Y0RSclIwNUVNRGQwTVZCb1QyNTVRbEpQYW1aUkwwWlBNMHh2V0VkTU9YWmhSSGRDV1VvelRESjJZV3AxU0cwMmVrWlhSRXBqTTNwMlRXMXljM0I0UzFrdlRrWklRbTEyZWtsV1JrMVZPSEp2Vms0dmJVdEVPR1JhZHpJM01VRlFRa2hHWlhVMmFtTTFkblJNYkd0bU1VMHpjVFJsYWs1a05DdHlOa0ZFWlRSdGFVVXpTVTF6TTJoaWVqWmhaazlyVmpCWlNteGtSVkptWTNOUFIyWllSMGRpVkZOS05FbHlabU4wVERKT2MxTm9Ua2h2YlVOTmFtOXJTbkJVZGpWUWMzWnhaVUU1UkZCNGNrNVhiVmd2ZUU5aU16ZHpaVXBWYVU5dlVubG9XSEU0VXpkTE0yRnNUMmN4VFdzemJuWnhSV0phV2pOWmNVdzJOV3h0ZFhwRVNYaHRja1JZUlRoNk0yaHNaemg2ZEZoWFJERkxTbmgwTXpacmJFVnpNM1pqZVRNNVRWcDBkQ3RZWWs5NmNtUXdkbWRpVHpRNEt6WTBhbEEyZERRd1UzUXhWR0pWWW5WRlZrTjBjbGRHYm13MmRYbERZVmxNYUU4MWJUTkRVMnBPYldwQ1lWbGtWMndyVUhSbE1XcGpSV00zUVZCblVESnNWWEZXSzJWb1VETnNUMGxWVEVsWFdHMDVOVlpsVnpWNmQwWjNWV2hJVVhSc1kwVm1iR1ZuT0hGS1FpdFNRVWxJU1dsSVRtMTVOR0pHT0VKMVpIQlVPWGhJT0hFdmRrMHdWV3hEUTFSaWVWbHZRVkpGVGxoNlFYbFFUVEowVm5OdVdVVkRSVEYyTlM5VFRtZHhSMlpzVDFsRE0yNVJRVXcwYWxsSlFYQTFObGc1TlhsSVIwUnRZbWxoYUN0dlVYWjZlRWxJVmxwNVEwUjZSVGxyUTNkSGEzaFdTakp1VjFOeE1GaHZaRWhLUzFGNFFrTkNZbWRrTm5adVdVcGpRbWwyUWpWak1tMVlhRGx4Y0ROVWVWVllSVkZGVmpoNU5uRndRVkYzU0dsUmRERkxPWEJWUlVSaWFVOW5UbEJPVG1aaFJreDBZM1p0U2xaemMwMVlVM1ZZTXpnd1JtaFZSRGRKU0ZsdWVIQXpSSEJEU1c1SWFqaDNVazV6ZEhGalVUVkdTVGxHVVd0QllXRm9TREZ6WjFWSlMyaENhM0p0WVV4c09WVmtOVk5aT1dFd2FsbE1NRzlsVTBWTmFVdE9NRko0YXk5aVEzTTRWRFpFTVdKb1QweHBVVTlEZFRST2FqWXlUVWhuVTFKclRXMXFXVzF2YVZwTFRtOHdVVE50U0ZsMFIxcEViR05OVlhwcmJtNTNWV1JZV0VnNVdHeGpaV2swYVU5V1VrMXNlRWh6TmxNMllrMDNUa2t3YVdwb1dHTXJTVGs1UmtWVFQxRldaWGh2VFUxeFRFNWlVSFkzVm1KYWRFRnhaV1JhUm1GcVpEWnZPRGhFYjNaaFVEWmxWRmRJZG1odE5uTlNaa3RuVVRKQ1kyRmlWMWx0YzFVcmFXcENOVGNyVlc0ME4xUnRabVV6TW5WR1JVNXZXV1p0TVdFcmFtUk1OVmhhWVUxMFlXbFBjVGhGY3poM1IwdEtMMHRLU1VGbGRHOURWVkk1VTFGT1NsaENjalJEZFhWMldGY3JZVVZRZDNaSFpIWXZZVGhEUTFSRllWVXpaRE50Vm14WGFXSjNWREpzWTNKVlZtSm5lbmhMYTNnMk9FZHJkR3REZWtGR1lsbGpZMlJ6V1ZSME1YQkZkRWd3Ym1sblkyUnhjRzF4SzI1UkwwWk9LMVE1UkdaUWFHUjNNR05HTUhGelpHVjFPVGcyUjNGNGN6QktNRmxKV2pSVFNIZHdNbkV4U0d0TlN6RmhMMFZsVmxaeWJqZExSRlU0ZFZZM1pXMWlUVms1VW5kbWNrMVVNMnMzU1hreE1pOUlkQ3RsVmpkeVFrdHRlbVpSYlhCdFJFVjJRWGhUVVdGRFIzWjNlRm81VEdWNFVrbDZOVXB0VGpoemNTOXViakI2VWpKdldrdHZhalEzYjNVNVRWQXhlSFo0TWpkQlJUTjNXbGRtWW14TVNFWXhiWEJUVVZWVFRqaFZRMDlSVnpjdldFZG9lbUYzZWs1MlJXVjJiVXhsVGxsdWVuRTBWR2M1TWtOc1NsaG1PVmcxTkRsWVl6TXlNMFJhWmxwU1kwMXlaVE5PY1hGVFVteGhSV000YmtoQlUwZHBlbGtyWW5aa1JXeDNaMFJvT0dSWlRWUkxRazQ1WkVOc1MyczNUemhFUlhRM2JIQktWbkZQWW0wMVoxZEZkMVZJTXpacGNFVXJPVlU1WVU4M2VXVjZaQzlvU21KaFFqaERabkkyVFZodWRXWlFNMWt4TldkSVFTOUViRkJoU21aMFFtbHRUSFpRZDJobU0yRnNVVFpvYkhKRlFYcDBlbUZqYlhCRWNVdG1lamREZUdZeU1XMXlaM2xrVEZkNVpUZHhjVXBvTjNaSU5XRllOVE16ZFhKUlYyYzVOVVpvYmtKdFozVXdja0pJVTNsMFRuWkdXamhaWVUwelJVNWlRbXMzVEdkeVpHcDZORXhsVGxkRVdUVTNkV0V3Y21WRGFucDZWV1F4YVRKVldITkxUVWMwTDJVNVVFTXdPV05HWmxkSlFtdFdSME0wZUZReVMwOXBPVFZoUTJwTFZrbDBhamhEV21wRmFtSlpkamgwVVVaUVNFcEdkRVZ3WlZsUlpXUXhPRVJUZFRoUGRHY3hXVE5UUkhwSFRWcHlWa3R6V25Ga1dVNXViR1J0UlhKb2VVdHFZM2d6WWxkQ2RsZzBPQ3MyWW5CT2JFWmpTbnBsT0ZRMVYyaHNkMUVyZVhKMVZuTXpNMlpoVldWTU1tTXlZVmhGUkVKbE0ycHdNRlJGTld0NUx6ZDFUbWxZUkRWUFVYRlVUMWwzWVU1YWNHSlBXVGhZVkUwNVozcGpVUzlMZG5nMmF6RjZiM2xQVERKek1YaFlhSGszTDB0UWNHMVdaVzlhT0U0elNVeFNlVE5EYnpacFRIVkpRbFY1YnprMFZHMW9VRzFPVUVaNWVHWk1ZM001UVVjNVdERTNlVzlST1VacE5YbHdaRGs1Y0c4clEyZ3hSMlp4VVhwWFJWZERVMU5WWmt4dGNsZGFTMHN5TVcxQlJuTTBiV3d3YVRaMkszRlFhVzFzWW5oWVRWSlZiWGg2YjJneVJXUlNOSE5yTWxWdlVsZG1WRFV6VFRCUGVVNHdVVWhpVVVSM00wSlJXblJWYlZkaWNURkhNMUZ5UlhCS2RqRkVjM1kwTVZWdk1TOUhSV3cwTjJwMU5XUkpTVlI2UlhSMlZqZHdaMk5tZEhwQ0x6Sm1lR3RQWVhoUFpUVk9OV00yV0VKd2JWWndVME56Wm5nMmRIZzJZbVZvVG5SRGVEUXpVR3RsUWtkT05qTlRZbVJSWVRrck9XMUhNMlp0ZWtwdFlWSTJWMEZhV0RCWk1ucDZNMWxIYms5U09IRjFWM0JGZEdzMmVWa3hXSEZGYldSb2MxUkRZMUZyV1ZOTGNqTmplalJXVUhsRU5XSjZXVnBtV2l0aldHVkZTRUpJTmpCa1pYcGxVelUzTlhCUFZ6SnRaR1ZLTkhsck9IVTJkbmxsZFZVeE1uRmxRVUV2YkhZdk0wNUpWMlU0YURaUmFVcDRkVE5PVWtkU2NFUkxPRGhxYVdwNGNqRklWV3h3TkVKd1IwdFFhMUZNVVU5SWJVczFZM1p5Wnl0c2NVZGxZMjh6UVhCQ01XdFJNbGxSY1hacGMxZDZSbXR6T0ZOeU5IcE1OWFl2TDBwc2JFc3JNazE2Y2xoWE1VbHFaVTF5YzNWNFJVSnZSV2hEWjNkbVVYQmFUV1pJV0dJdmRERkxjV0Y0VWpCRVNHNDBRMDVpUVhwV2FqY3hSVzlTSzBwbVVscERaWFYzVEROM2IwOXNUVTF6U1V4SU5WWTFkVUZMYVUxdFJVMHlWRTlvWkVkeFdGTlBVemQzU1djNWJISk5UMVlyTUVoR2JHcGxXa1pwVHpCb05XOXlZbVJwU0ZGWWJFSlFia3gwTHpaWFFYSmlibUpWZDA5cFNtUTBTVXdyTm1oVmQxcEtiMlpCTkV4TFlVeE1aRnBYZUROVk1uVm1kbFpWVkhOcmFUQnNaRXRRUTBSeWNHVnZPVlFyU1cxd01USTViSE13WjBad2VuaEtjRTk2V25sQ1ZuaHhTMkZIZG5GUlYxVmhRMjlNWWtacE9FNXJRVmR1VURCR1QzUndiWEpuTURWb1lrZEVUMFpCYUdaRmNFaEtjRnB0VkRWcmVXVjBibXRRYlZGdU0wUXJUMnB1TUdnMFVUVkxSMVJDSzNSNWVtcERPRXBYY1hGME1tNWFhVTFuV0RCNmRrNTZWWGhTVjNSdmFWSkVSMnhyUXpaU1ZGcE5SVmhPWkRsdlFqSXhOVFZRWlUxQmRrMU9OSEF2ZWpSS00yZzNjemxQUkVWbmVHRmtiMnN2WkdoTFdDdG5Za05rUTFSMFNESmpPVGR0VWt4M1FteDRlalZCUkdFM1NYSklNRFpET0dNd04wRTFMMFZrVFdSbGRHZEpaSGRPUWtaVE1IcEliemRsY204d1JVcEJaV2REUjNobmNWSmlhWEp1ZGtoeU9GcFFRalV5WXpSdFQzQkhVM1F4T0hCS1NFTkJhRzlPVTFCS2EwRTFPR0ZDZG5CbUsxWXpjM0pxUjIxRlV6WXdWazlPVWsxd2RHdExXRWR5TlUwMFZGTjFhV0l4ZGxsV0wwSkdVRUp5U1ZWd2R5OHdTazVDYmxBemFGTjFReTh6VUdwb1ZYcFlaa3hRTTJ3NWQyTXJWVmx4WldGQlExUlVOMUpNYmxSd1EyMW9URTFTYWtnMGRIZHdNRzlUWWtkWFQxUldkQ3RoTmk4eFFtZEJWbmR0SzFGTFRVMU1aamhvWjJOaFoxWk9UR2hVTWxaQ2JVOWFOMjF5TUZaQlZXSkxNVzFYUlhaNFFtUXllVk5VUWpsTFlWaE5ZMUpDZUdKM1JVdG1VamRRT1RKUGQxZEVZakJ3YkRVeFFtWlBNa1Y0UW5OVU1VVkxNVEpZTTNRdmVFczFWbk5DVWpsNlNVTndSMjVvWWxkQ05tZE1OM2RuTjNFd2RXdEJORVZzU2trMFNtWjNla2RoZFRGWmFtZzJiMlp1VGpkaGNqTlJhblEwZVV0eGJVazNhRlE0WlM5WU0yVTRVME12WnpWcVoySktiR2xyUjBwTWNtODBNVzFXZUdSRFZEUlVWMVowSzJwYVJtdHVTVFJXT0hrMVdVdzJjR0phUTBZM1ZsaE9NMUJNZGpCVGRVRTNUVGRuWkdORGFFUlpTbEl5Wm5NeFIyTklVWFFyYzFvd2FsSnFWRXRDVjBkRFRsTXpMMll4UmxOR1JuWjBaVmtyT0RscVV6aHFWbmhITkdSUFoxaDZTWG95WlZsS2R6SXZPRk5oWVZwa2N6UnNRbEl4YzBSeFRrWXZhSEJMUzAxME5YZElOVTQyV0VwTlpucHpVWEJOWVhWVGNrRXpjMlZQUjJkVU1HRjJSMFoxZGtsdldIUmFkMGRUUlVaUlZVcGhlRzVOVVhkaWVsRnRObEZxV1RadWJsbDRVRU5wV0d4S2FIWjVORVpCTUhNdmREUXdORkJGV0hWV01EQlhTQ3N4ZVdSdVpESnhXSFZCVEV0RmFrSk1SbFpqU1hScmVGVk1ibTFrU1Zvek1XTnRVMU01U21KaWJFSTFkWGxSUkc5WFZuQkdNREozV2pWS1JsZFRaREphSzFVdmVrTjBhbFJCWms1VVZUaDNaVkF4VnpNck5VNU5ObmxoYkVWaEsxbHhWMUJvZDBOVlFsTnhZMUZUY0RZeFRYVk5kVFZyVVRaUFFqQklZbnBxZFhkdlNVMWlTRWQxVTNaRVFrRlFSVFZrYkRCM2NVbzNabUZzY21aeVoxRnFhV2RPVjBzMVpsWlJNVkF4VnpjNVZIVnFhMUp3VFhaSE9XNDVTSFYyYVV4UE5rTm1kRmhIUmtRNWMycEpTbFJwUjFkRWJqTTJiRkJsY1RsaVJYSlhVMlZUYVd4cFkzQm1NRzlPYXpNMFV6SXZVWG93YWpsa1RHMXlNbkI0UkdORmRHbGhXV3AyU0dGVU1FTTVaMjlJTW5acVZHZEZVVkJWZFU5VGIyMWpOVnA2UldocGJGbHhSbTUzU1VaT2RsbDNPV3RxY0hWV2RuZE1iMGhUY3pSWk5FWkljamcwYlc5SldqQXZkSGxXTUcxa2FUUllUR3hJZVUxaWVqZHhiR2RDUkdjM2REa3hWR3hEVHpNelkwOTVRa0pMVFU1TGEybFFiV0pxY0RSWU5HdElWSHBpT0RCTmRqbHBVbFJoUW5BNVNFSk1TMEpwVVRCSGVrWjZTVWxKV1djelVDdFhhR05WY2pGNmFFVTRiRVpvUm5ZM1ZVcGxZM1Z2V2xacU0xTnVjeTloWlZaNGJHcFlRV2d4VWpaSGVHOXJNR3BaVEZCR1dFbENXVll6ZDBsSU5VeFJVelIzZG05MWRHRXpURFU0V0U5UVJ5OU5WMjEyZEdjMk1uZDJkbHB0Y0VkRlZFUnhlVElyVVZkMmRtWXliVFozTkZSelV6RllUSFYyZEZwVlNYY3ZaMlZPWm1KeVQyOVlPRWRvYXpKd1JsRlhhVk5vUTBaNGVtVnNPVFJIYUdwVU1UZE5hSFUwYlc1MlRubE9LM014VUZKS1dWZHRUWFJvWkdsNGNYWm5jWEV4VWpSSWRIbFBaemxMYjBSNlpsRkphekZhYVNzcmVuRXhiM05FTHl0YVEwMUlNekZ6VVdONlNrMUlkVkZ4T1ZkYWNqazVXVzFZVmtwelFWSm9UVWMyVFM5a05tcGlPR1ZPZVRGaWIwOUpUMjF6ZFhKMFlsa3JXR2xyTlV0SFIwZzFVREZWVmpZeFNrazNZMjFyU3l0V01UaEZkMHRSWjJGUFNGTlBSbUYwYjFZdlZFYzVTV1ZFT1cxRU1XWm5NR3g0UVd0b1kyZHVkbGs1ZURScGREaDJkbGhWYkVoNVlVZG1VR28xWTFsak9TOURkMVYwYlRrclNGTkVURXRXT1V4clpUYzBPVEZNU0ZkSVMyRjJTREJ5TTBwelFXeDJiQ3RXVjBSdU1VNXJRbFJRTUc5MWFXY3lXV05qWTI5aE5EQTJaR2R6VFhWTWFsVmlVRUpuTmpKMU5VNWhiVFZyTVZSR1FUaFVNM1JGWkRaSVRrbFhSM1pMUlVzMFNHeFdVMHhtSzB0TGVUTkRPR2t3VDFOVWJWTnBRMnRDT0VKQk5rUnlkWG80VXk4MGRuWkVObkZYZW1waFNXdGpaa3hZUmtsUWMyVTNUMkpSZEZWS0wzbHFlRFIxV21FMk5GbE1TMGRWVFZWcU9GTkVjSE5YZGs1Q2F6Y3llQ3QxYVRGcmJFdElkMEkxZDBSR1VsZzNNbkZVVWxab1drTXJZbGhsZVVwNGR6aG1VMFY2TmpaR1RsWXJjMjV1Y21kSlJHNXNMMjB5T0N0bVJuaG9SVXhOZWtkMldETlROMW80UVZCR1ZrZDJabXByYVV0SVZEZEJlaXN5VFdvMVdXUk5kbWxNYjJSV1prSnJZM1pUTUVWWEwyRnNhMk5HTjFaVlNFRTlQU0lzSW0xaFl5STZJbUppWlRRM09XVmxNMk5sTURreFpUYzFOekppTWpOaVpUQXhNbUl5TkRZNFptWm1ZV0l5WkRnMU9USTJOelJqT0dGbFltRTFNRGN6TldRM1kyTm1aVFlpTENKMFlXY2lPaUlpZlE9PQ==','1794157679');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('GC0ZA62yLX4WXufqnM1kIsnnz4mkx0EnP2oJiBpn',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818','ZXlKcGRpSTZJbTF6VkhZNGMyOW9WVm81UldkTk9VbzJWWGxMVGxFOVBTSXNJblpoYkhWbElqb2lSVFIxT0RZMmNIVnBja0k1VUhoMFowTjBVWEJUVldnclREbGpSMjlSYVRGaVFqQTBlbXhzWWxKaGNVeFFhUzlrZVZsWmNYRkZhR0ZoT1ZKUGVqVXZaWE15TXpWcVZrNTJlRGR1YmpOV05VaGtiVlphY1cxRFNTOTRXblo1TjNCek5YRTBiMnh2YldwTFpVSlNaRmRVT1RWcE1sSTBNVlZQYUdnNFduUkJSV3R6V1ZOT2FrUnFiSFZtY1Zac1pEZE5jbmhxTHpSaWMzcExNbll2ZWtSTGRtUjZlRkZJU1RnNEsyZEZVV3RZVFZkeGVqbDNNa3BhUlhOc1p6WmFXV0p3Wm5kcVJqZDVORkpJVGpKbWNYUTJSV2hRZGxkWmMyc3dURzRyUTI4NWIxWkhTMkZtZVRRd2NtaGxiM1pWVFRkRVdFdzJNa0ZUUkVKdFVHMDFOMHRzZG14U09WRkZRV0ZxU0hWVE9XaFVTWGhVTVdwc1psaElPVGhrTlZwMWFHcE5RekpQZUdZMVdUVTBhMGs5SWl3aWJXRmpJam9pWWpJM01EY3lOemMwWldZNU56VTBOall6Wm1VelpEbGxZVEpqTURrMllqVmtNMk5rTUdNNU9EaGhabVJrTm1ZMU16a3pNMlpoWTJabU1URTJORGt3WmlJc0luUmhaeUk2SWlKOQ==','1794155702');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('kPjiSfKYDdRuAoi6OBwMPEET9NCgPNABBjhGrZrT','14','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbmRVZFRoRVpFUlhkMGd3UWt0MWVsVnJNa1lyUzFFOVBTSXNJblpoYkhWbElqb2lTblZpTkM5bWVYTlNhMVJMVEUwNVVFMDNSWHB3TkVWek9ISnFVM2RWU3pRd2IyRlJUMDVZY1c4eE5HTkZVeTlNTjFVM1NqSlFUalEwU3pOWVIySXhNbTgwT0cweGQxSXZaV050U0V4aVFUTnRSbkp3VFhoc1RIaGxSR2RPYTNCQmIyVkpiM0ZpT1ZwcVRERjRkM1U1Y1RCMVVsaDJNSE5OY2sxblVtSnJPVlZFV1ZnemJreEhObXhJWjA1WGJEazVNRFZsUkdnMlNsVk9aVU5QUm0weVZqWnFPWFEzYWtocFNtMXNWR3B6YW5sMU9XeG1lWEJ1ZVRnNFZEZGpXVXcyVFRCTlR6ZExXbm80Y1RWRFRtOWpUR0ZWYTJSR1NUbHdVM1ZDWkM4eVZsWXZjemN3WVdsdU4xRlFVeTlXZUhRMmRVOUhWRk54WW5sUmRrVTJVV00yYm14emFHSmFjVlZWVUZWcWNURXdaMFJSTDFBd1NXaEVja1k1VkZSQ2NIcElUVmwwUzNkS1pVcElWelZ2UlVsNlRYZFdUekJKWnpSSmRVNXRlVXRuTVU5emEydDBSV2Q0UzJObVRVUm9XRzUyTUd0eGJrZDRUemxPVUdGcFRTdElSRTlzWjBKNkwzbEpkbGR4ZFhwbU5GUXdNR1ZrVkZORWJraElOM2hLYzNkVE0yTXJaV2h2YTJ4eU9UTlBTbGRCYzBwUmVuZGhNbkJNTURoalkwUnhiWEp3YzNOdFdYWnRZV2g0UmpsUGFESkJRekphTkZkV1JYaHZMeTlXTkd3Mk1rbExSVUZYYlRWU1UzUmtTRzFuYkZaRmJqZHpkazgyY0M5WFNGVjJOVTU1ZG5Od1dWVjVNMGR3WkV4UmRHWk5aRmw0VjFSa2NreG9Obkp5T1hreGFDOU5iVXB5T1RsU2FGa3pTbEUxVVRKM2NHcENNbVZxVUhNNGNuSnpSbmxITkRoVWVWbDFZVkZNTTFONlNEVlpkbFJMZFZCMk1FTjBRMXBQVEZwd2JrSnZaMXBYYlcxTFkwc3lNa00yVUhaSmRrdG1jRnB1U210V1puRmpLM2hZUXlzNFoxb3lOa2RLUTB0bWJqQTRWVTVvVGpob2QyMXVNQzk2V2xaTVRtSTJjR05aVFdGRVFrOXFNa2h4TVZCdVNuRlVUMVZxT1VFOVBTSXNJbTFoWXlJNkltRmpaRFl3TXpKalpUSTRNRGxtTlRNelpURTBabUkxWXpJNU1UQmxNamRqTURobFlqUTBOV00yWXpJME5qYzJNR0ZtTUdReU1qWXhOVFE0WkRZeE1UZ2lMQ0owWVdjaU9pSWlmUT09','1794157580');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('u8lYXmZ1oXIxo5MjTsBe49GQw7jnwJ44951Bdt0H',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJalJxUjJzeU5sWlNZMDAzVTNaRmRWaEpTa3N3U0djOVBTSXNJblpoYkhWbElqb2lNelZwYlVKcmEweHViVUZFYWxsWldXMTZaWGszY2xvMk1HbGFUMHMyU214eWFXSktLMFJ3U1cxWk1HRkVjVTV2ZFdGbU4weHpXVEJYTXpFMmIwdFFOWFZQUkhGUmJuTkpPQ3RKTkdoSU9FZHhibFJYT1VkNlVFeEllblpJUVM5UldrTjRSa3RPU1VGRmFWZFJORlUzWnpJMll5OHplV2x0WTBwS1dVZDRiRXRpWTJaYWJqazVURkZOTTFoMWRFNWxNSFpIVTNGb2NXaDVRbFJyVW05SlRGRlBWM0JLY25aelZUVk9SMFZTVTJzMmVtSjNVRTVTZVhaVFRtNVFWWFpyV25jekwwSlpaMkV5UjJZNFpHSXlTVmwyY25SWVFTdFhkVnBHZFdoUVJ6RlJOWEp1WjJab1dEQnBWV3M1YUVSS00zZ3ZVbFptVVc5a0wyVjVRbmRHT1M5RFVEUmpjVEJPVEdJeFVISndUVzkyTUdrck5HRlVXamhyTTAwdlowWnJSVUppYURaaGIwWTRRVVU5SWl3aWJXRmpJam9pTVdGaU1tSmhPR1l4WlRRMVkyRmxNbVpqTlRVMk5tSXpZVGRrTlRJell6QTFZbUkxTlRZeU5qUTNZalprTnprM09UQmxNVFl3WXpBM09UYzNaRGs0WXlJc0luUmhaeUk2SWlKOQ==','1794157710');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('ZaIsOzsiAo3Et4AaSqDrs2n2Dy9zh3dTBcIHt8ix',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','ZXlKcGRpSTZJbXN4ZW0xV05GaFRWSFZpTVZCUFJUbFFWRmhQTldjOVBTSXNJblpoYkhWbElqb2lUMms0U3pKTlNGcGhNVnBLYzBob1pYRmpaSEYwUkdwSGJHOVNVSGN2YjBOUGNHUk5hQ3N5UjNNNFEzcDFkR1F4Vm5WNEszbENNRkF6YzFaalYxcGpjbWRzZGtWcVdDdHRPVFpwVjI1aGJsUnRTM2h3VlhaSWNUSTBaMUZPY0doQ2FucENibGw1WjI1SFRtb3ljMWxYWm1ObkwweFFUV1Y0VUVoYWNWcE5SbkI1Yml0RVozWnVWVFZET1hSUk4yeGxSVWgwUzFabGJVRk9WVklyYUdWSmJuWTFTVFl5UkhaTVdqZGxhemwzZUdKNk1WRnpOM05pWW1wNVRtUnhTemh3Y0dndlFVMWpUVmhLY0hOemJUZHhZalJaVFdWc1dWUTBlV2RzYkdSRGRrWXpTblJDTmpGbFlVUmhkelZYUzAwekwzZzRURnBZYmt0NWF5OTNhbEZtVTFWMmNFaHFZbWhYTUhCd01ITktSVWxvY1ROQ2FUVmFhV2xuYVVWT09WVmxTR1ExYkhoSVlrVTFUMEU5SWl3aWJXRmpJam9pTmpneE5XWXlaRFk1WWpabU56Sm1Zell5WmpVME5ERXhNekUzTVRNM05ERmpZelV6WkRGbE9URmtaRE00TVdOa1pEZzVORGswT0dFNU1HVXpZakJsTUNJc0luUmhaeUk2SWlKOQ==','1794158838');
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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('13','Pengurus RT 04 demo','rt04.demo','$2y$12$xsLo69eX5EJ0D0ESm2i1c.1JwVU5c0NUUr.tuq1Uo.cdM2hi/cOIG','rt','4',NULL,NULL,'0','1','approved',NULL,NULL,'HaJGB2XUSSrcRXQzJACkhraRLfxZ4cm4QqzBsif7xKlB9fksQQkwv7JdGZaE','2026-11-08 23:51:22','2026-11-09 00:07:46','6');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`,`credentials_version`) VALUES ('14','Pengurus RT 04 Baru','rt04.baru','$2y$12$qwa58AY11OXfAU/PtjCig.M1mGnvItaEVzV6IrTQWaW0JM3lbNFIW','rt','4',NULL,NULL,'1','0','approved',NULL,NULL,'dlWbzHNY1IkAk2pvh5DTM7Zemv1hwInmEr4OYPJT0NcQkGSgLo6JIJEB0PcA','2026-11-09 00:05:41','2026-11-09 00:06:19','1');
SET FOREIGN_KEY_CHECKS=1;
