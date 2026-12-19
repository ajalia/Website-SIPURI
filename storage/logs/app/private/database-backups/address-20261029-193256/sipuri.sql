-- Restore only into a NEW EMPTY database. No DROP statements.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;','1793275687');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1793275687;','1793275687');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1793082137;','1793082137');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('1','2','7','Risydha Lyna Dewi Azizah','D4','2','2026-10-27 13:21:35',NULL,NULL,NULL,'2026-10-27 13:21:35','2026-10-27 13:21:35');
INSERT INTO `house_residencies` (`id`,`house_id`,`user_id`,`resident_name`,`block`,`house_number`,`started_at`,`moved_at`,`move_note`,`recorded_by`,`created_at`,`updated_at`) VALUES ('2','3','8','Budi Arif Ariestiady','D4','2','2026-10-29 19:04:03',NULL,NULL,NULL,'2026-10-29 19:04:03','2026-10-29 19:04:03');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('2','2','D4','2','7','2026-10-27 13:21:35','2026-10-27 13:21:35');
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('3','1','D4','2','8','2026-10-29 19:04:03','2026-10-29 19:04:03');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('4','2026_10_29_000003_create_house_residencies','2');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('2','7','3','approved',NULL,'{\"name\":\"Risydha Lyna Dewi Azizah\",\"username\":\"risydha_lyna\",\"rt_id\":2,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-27 13:21:35','2026-10-27 13:21:35');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('3','8','2','approved',NULL,'{\"name\":\"Budi Arif Ariestiady\",\"username\":\"budi.arif14\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:04:03','2026-10-29 19:04:03');
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('4','9','2','rejected','udah ada yg daftar di situ','{\"name\":\"lyna dewi\",\"username\":\"lyna.dewi24\",\"rt_id\":1,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-29 19:07:35','2026-10-29 19:07:35');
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
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('4gxfdNnn23ZGuvsH3T6Uta0R9mfNqigbtIT162e9',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbFp4TnpkbVVYcDBXbkkwVHpnME1EQnJSbVZJTmxFOVBTSXNJblpoYkhWbElqb2lhaXROTmxBeGVqaEhlR3BLZEhCWWNIaEJUbGR3UnpWSVlVTXZhekJxTWxSaVJUZEJWakJVY2pOalRsSXphVk5MVkVKeldscHJiWEJIUW04clMyVm5VV0l3WkZCc1JrMU9UMlp6UkVkRFR6VXpVRVpEUkZOMGVFUnVWVkZDWm5Wd2NVOXVibUZxVWxSa01Ia3ZRblUwTWk5TE1uWlBTazh5SzFjNGVtRnNSV3M0U0hacWRYSjBjMDFxTDFGV1psZFNlbk5IUTNad1ZIUkVSRkZNUVVSUWFsQlJVV05rTm1oSVJubHNXa1p1Y1RkRmFFTmhhSEV6ZFZjd1FqYzROMEZyZDFGTmNXNUxUSEprYUZwSE1WTlZiWGxZUmtaVVlqaDZhR3hHUXpKQlZXTlJRbXg1Y0hGa05FWlhUbkJxTDNwNVpWRm5RbmhIYTNwd2VIQmlPVU5MT1ZSSkswVldNMlJuZEVWdEsxVndSSEkzUTFKa1ZXbHBVa0ZsZVhwR1JGSlZSVW8wWlZKbGIxVTFLemc5SWl3aWJXRmpJam9pWmpRMk5tTmpZekJqTXpNelptRmpaREF4T1dNNVpUWTBZbU0zTWpFMVlUY3laVGsxT0RWbFlUVTVZemsxTm1Ka056STJOMll5TlRsaVptVmtZVGxtTWlJc0luUmhaeUk2SWlKOQ==','1793275759');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('hr1VNbQ76971L8dij1ESBoclQ1DhO9HprkUiYn5e',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJa3BZZGpoRU9UTmFaMUJCUmt0VlREaG1URzVwUlhjOVBTSXNJblpoYkhWbElqb2lPR0Z0VG5WcFFteHJaakZRWkZscGVuUlJjazFDYkZKUU1XcHVibXhPUkRnMGNXRndXbEp6YlVjd1ZXZFdhM0V6UlZNMGJrczJkRk5ZZWxWaFR6aHZaakJMTjBGemRrWktkMFJHVGtGVlZtNDFSM0p6V0dKRk5tVTNhV3REVjFKUmRUUlFWRFJZZVdKaVZsazNibVpQTDA1Q2FHWTJia2RVTUhoNVFrOXlOMXBJY0d3NWJGVk5URTFhVG1SMlFtMWpkMk15TlRacmVGWnJSM28yU25WWlRtdzFWMUZCWkV4U00wRmhhRzgzWm5GNVdqZFVOMXBPVTFKSWVISmpZMlJ2Tkd0aGNtdEpXREJVVWl0YWJXWnBVRlppZDNwek9GaHZhbWxTUVZSS1ZXdHVjemxtVWpWbFdWTlZlRGQwV0UxSmVuaHNXaTlXWjJwUUsycE1hMDVpSzNNcldrcFRUVEZuYmtJNU1GWmxWWGxOYVhsVk0wWlNVMUZHY1c0MFNsazRMelYzWVhOVGJWSjRia2s5SWl3aWJXRmpJam9pTkRBd01UaGlNemRrTjJObVpqQTBZMll6WXpFd05tVmpNall4WkRVM1pEQmxOell4TlRjellqQm1NakU0TUROaU5qY3pObVkyT1Rjek9XTXhORFV5TVNJc0luUmhaeUk2SWlKOQ==','1793275033');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('kg0gkqsGNYj0RNPVfMKb9aLE6zDkrF7OLSj3ckdS','2','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJakJqVHl0Rk9IZDRZazVQZDJsWmRubE1WVU51VjBFOVBTSXNJblpoYkhWbElqb2lZWFUxWWtkNU9VOUpVVEJpZDNVNFZHbDNaVFkzVW5CMUwzbFZXVzVqYzBsM0wyUkpVVVpLU0ZCbU9XcDVTbkExWjJoRVVHZ3hVR3RPYlhKS2EwZFVaME5OTDIxVWEyUXhVRVZxWkdVdlltcFViMnBJTTJwcE5sRXlXRXBuZVhjNE1IZzNZa2xYU2tZeWJWbHdTMnd3WWpReUwxSkplbTVqYUVKTWFHZEVZbXREY0daa2JXcE9UemxNWjJ0cFEwMHdjRVUwT1ZKVmRFOUdVRXhSY1dGTlJESldiMkk1TDJwUlQwbExWbnBGTmxoVWQwZExRekl5YUhKa1VXY3pWV2RYU2tGWk1IYzFhbGRYVW5aaFpGQjBia2hNU2s5Sk1UWmFWRkUxYVhoR2JVeHZjRWhUWkM5UFVXZHdaa3BwZVVoUWJrOVZkWGRsTVVoRk5UbHlhMFYxUnpkTlFtMHhZa1E1Tkd4RWJYZEhaREo0YlhoVGFUWXJRMjl4TVdKWVJEWk5UbmxWY0RCSWVEZFFaSE53YkRoNmRHWXZRbWM0VTJGV1ptOW9TVFoyV0RGR2F6WmhkalJNV0hCamNEaFVXblZGYldZMFltZGhiREZNTDJWdWJrNXJRVzVISzJSclpXaERTMDVrZEc1R1l5dGhTVnA2T0ZOQk1UbFBRVmhhVVVKM2VYTm1PVEJsTVRRdldYSnhaRzgwYW5CbFJIUTNTMUZ2T1ZCUWJqRnVVbWhUVVdKTE1EaEhTbWw1VDA5NU5saEpOMWRuUzNKTVEwbzFkamczVWpWTGRVTldSREZvTTJZdk1rZHBjME00U1hnMmJXOXpiVEJuSzBjclJXRmxMM0o0VW5SdGJVVTBURmRZTUc5NFptSjZNemRCYVRoa1kyNW9lVTlxU0hGU1ltWlJZemxRWXpCNE9XdENSMHRqWTJSeWJIRnJRVk5uUFQwaUxDSnRZV01pT2lJeVl6Qm1ORFE0WlROalpHSXpPR1V4WmpZeVpXVmxOakptTmpGallqVm1NMk0yTm1abU1qRmtNekF5T1dFellqZzNNV00zTnpNek1qSTNNalkxTUdRMUlpd2lkR0ZuSWpvaUluMD0=','1793275138');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('ntv6oqKaTSA4rKgyN27jHFBfbSvpL2JCrXBQnQIO',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJa1pvTlU0NVJUQnRXbUpxZGtkU1JHRmlhR1pzUTNjOVBTSXNJblpoYkhWbElqb2lVMUpsWTNkUU5HMXdSbEpyTnlzMU9EZFBXbFJKYkRZNGRWaFpjV1JVVDJvMmNEUlVhVTFxYVd3dmNtNVNMMUZqUVZOR1JYcFFaVXN6VEdWc1dqZERObWd6Um1oRFJsaHNXR3R2UjNWdlpXWXJSVTFDVFhoWGNXUmhhWG92WkZVNVVVcE1ja1V5U0VsamVXVllTR1pHYTNsSVdVRm9SVEpKV1ZCUU5tZEhRbVZSYWxCRVVUTnFjRWgxVkU1NFJHMXJNV0ptYTA4eEwxTjRWSHBVV1N0VGRFSkZaM2xVYWtsUGRERlpaVlZETm04MGFucHZSM054YVN0eVYwbE9MM0EwTjBKaVJ6VkVZMDVEU2tVMlNGQm5hbXRCVmxkblRIZHFjMVpXZUVGWk1HUjNaMGh6VTBWYVRrMWtTbVZOSzBWa1ZHVnlOMU13U3poRmRsZDRSVVpWYWpsc1dFMW5XbkVyVFdaYWVIQXZjMEZ3WjI5dmJYcFVhVzE1Y0hCUVVHZG9RaTl0U0ZjNVRrVXJUMnM5SWl3aWJXRmpJam9pTldJeVpXTXlOelUzWlRNeVpUYzRPRFEzWXpkbU0yVmhaakV3TTJaak1tUTVNREUzTnpBNU5qWm1aamhtWkdaa00yTXpPREE0TkRnNU5UVTVNREJtTXlJc0luUmhaeUk2SWlKOQ==','1793275033');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('PVhbYyyAv6ZYjJdWh7JA8oYHuNkehsJA0k7V5szs','2','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJazlNVTNGcVowbElhbWh6T1RjeFprMUhjV0pwYVZFOVBTSXNJblpoYkhWbElqb2lTRkZ1YWk5TGFHMWxjak4xTVZoR2QxRlBibkJOV1ZKdGMyUm5WVk5IUlVsMGNsbFBhR00xTmt3elEyRmlXVXd4U25SRWRFMW5aMDByUmpGUk0wcG1heXRqWlhGNE1VaHlRUzh2UVVvM05scDNSamM0UzA5WVJVbFNSbXBNY2s4eGQyb3lZbmhvY2xneGJHeG9XRnBITkhrNU1IcEhUVXcyZW14aVdHcHBSbWQyVkV0UFJsaHlNR3BEUzBSRE5HVlpRMVZGVGpSTWRHcE5XbmhGYkZWSmVIRnFWbXB5TVhvNVRFUlBUbkYyUjNKR00xSlJWbXM0UlRoblEwZFdlSEI0TVhSdGNuSjNlSGMwYzNCblVHaHlhVEY1UjAxYVFVNUlkMll4ZGxWSk1ITkxRM0UyYldGaU5UaG9jSHB6YW5aV1dWcDRSVEl6ZWtadFVsY3pWMmhSZVdoc01UWTVWMEZKYzFJeGVtdHNabVpqWkVwclVubEJTMUEzYkZVMWR6VjVSa2hyUzNkalVuQlBSVmx1V1dndlVtVm1NVzlMUlVkTE9GVnZOVGRPYld0VllXSmhhRGREV1ZCRmNFRTJUamRuZWtJdlVrZzFkazl2SzJrdlFXRTNNWEl6WVVaT1FVWjRORmxVV1hBNWJuSmFUbkpXVjFSbVRXUmpXVWxOVkhSNGVHdGliM05EUTFab2MwSmFORmx2ZUhsVE5EaGtRblZpVVhkMFdHaHZhMHhpU0RaTldITnVlbTFDVFVvd2RVOVpNM1p4U0dZNVZUUXdkbm93TTB0aVUxcEhUM0U1UkVjeVpuSXdWRFp4Wm1aSlkwTkJVMlpIVkN0aE1XOXBVVUYzU0dReEwxZEpXbEp2YWtSU1dIUlpiVEEzYW5wdWNtRlphbEpJUkhKRGExZHZaV2RtTTNCSE5sa3JXVEpuVDA1cU1VdERRMkpSUFQwaUxDSnRZV01pT2lJMlkyVXhOekZsWldNd1pUUmhNR1F5TTJJMU5XWmpOamsyWlRrek5USmtOalpqTkRJMk1HWm1NRFJoT1dRM01tUTRObUV6WWpBNVl6TTNORGxqWXpVeklpd2lkR0ZuSWpvaUluMD0=','1793276219');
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('1','Admin Demo','admin.demo','$2y$12$A78aeBZ1uRV1OgV.8D0n2ON.dgUee26jM1/v.RTSMkpwZl5TyuOOa','admin',NULL,NULL,NULL,'1','0','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('2','Pengurus RT 01 Demo','rt01.demo','$2y$12$SGq8itYcLODD4bC5dHSmV.LnY88TSuc8E58iXHT7Z2.yQit15RyBi','rt','1',NULL,NULL,'1','0','approved',NULL,NULL,'eaGsoSKWZwfVSaFxEwl1cIbaNY2vQsO9S0pImkuSNjBKYQ6p8NIQeWDYLMDs','2026-10-27 12:55:00','2026-10-29 18:59:42');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('3','Pengurus RT 02 Demo','rt02.demo','$2y$12$tYw850ymmYhD0UCqge..7eypG.NURRsDj8aDSoxcClOT//sqN5j2W','rt','2',NULL,NULL,'1','0','approved',NULL,NULL,'s4LZxcJeebXBvVaP2yqOO7yYAlfZIaaYUi7A0WqWgAOkwwVjHtptAzmI2gQm','2026-10-27 12:55:01','2026-10-27 13:21:18');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('4','Bendahara Demo','bendahara.demo','$2y$12$LqEMh7HvRXuvxT3pZCm1ROKVbOquwQd2AG4ZUUa3nCMzCs30P0Gli','bendahara',NULL,NULL,NULL,'1','1','approved',NULL,NULL,NULL,'2026-10-27 12:55:01','2026-10-27 12:55:01');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('7','Risydha Lyna Dewi Azizah','risydha_lyna','$2y$12$U5owinNu48EZ1e4uwHBz8eVGs9rxctbjFfDMRn1nhzPaYEvCNRwmO','warga','2','D4','2','1','0','approved',NULL,'2026-10-27 13:21:35',NULL,'2026-10-27 13:09:50','2026-10-27 13:21:35');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('8','Budi Arif Ariestiady','budi.arif14','$2y$12$v3Cn0T5ekj2LaAN0IDoImOjvehlMXi7OTiobwD4Q58r9SNJNUNxOK','warga','1','D4','2','1','0','approved',NULL,'2026-10-29 19:04:03',NULL,'2026-10-29 19:02:15','2026-10-29 19:04:03');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('9','lyna dewi','lyna.dewi24','$2y$12$g3C6oq2X5G8NVVT2RO0uR.OX18cPo4NQD0LMC3I0lXHJu98nauu5G','warga','1','D4','2','1','0','rejected','udah ada yg daftar di situ',NULL,NULL,'2026-10-29 19:07:07','2026-10-29 19:07:35');
SET FOREIGN_KEY_CHECKS=1;
