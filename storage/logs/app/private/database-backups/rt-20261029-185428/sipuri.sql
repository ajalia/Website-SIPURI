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
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;','1793270938');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1793270938;','1793270938');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb','i:1;','1793082137');
INSERT INTO `cache` (`key`,`value`,`expiration`) VALUES ('sipuri-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer','i:1793082137;','1793082137');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `houses` (`id`,`rt_id`,`block`,`house_number`,`current_user_id`,`created_at`,`updated_at`) VALUES ('2','2','D4','2','7','2026-10-27 13:21:35','2026-10-27 13:21:35');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('1','0001_01_01_000000_create_users_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('2','0001_01_01_000001_create_cache_table','1');
INSERT INTO `migrations` (`id`,`migration`,`batch`) VALUES ('3','0001_01_01_000002_create_jobs_table','1');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `registration_reviews` (`id`,`user_id`,`reviewer_id`,`decision`,`reason`,`submitted_data`,`created_at`,`updated_at`) VALUES ('2','7','3','approved',NULL,'{\"name\":\"Risydha Lyna Dewi Azizah\",\"username\":\"risydha_lyna\",\"rt_id\":2,\"block\":\"D4\",\"house_number\":\"2\"}','2026-10-27 13:21:35','2026-10-27 13:21:35');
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
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('4nIKXdxIXnHlHQM5RyMZdsgZddEDTv3JfoEGmAqJ','7','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbnBDVTNCMGNtcEZNV05FVlRGSk1IQTBXa1pPVG1jOVBTSXNJblpoYkhWbElqb2lWVGsyT0VOSVNsaEtNV0Z1T1hWcFYwMDFZa3hGU25FM2RUTmlkMjFhVVZSSE1FbzJZV2Q2WjNkMWRFMVVSVzlETXpsT1FubGxLeTgyZFdjNFkwMVpVMkpxTjIxYVozb3ZMMmN5VFdGVWFVaFlRbU5FVlRCRVNEWTVkemQyTkV0UGRTOWtNblZMYjJOQ2MzUkhTR1p0VTNZMlltWkVTRFZFVmxKaWFuaHdUWGRtTHpWQlRrUkZNVFZTV1hCT1UyOWpja0ZXTkRKVkwxQmlORUZsWlVFMGVFeGhVa2Q1V1hKMVlrUklXRzFLUkRsUGVrWk9jRFEzTWxSNWNFOUVkbnBGY0U1M1JHSjRXa1YwWkZoeFJuQk9ZMDFXYkVKVWRHVkhNVE0zVWt4UGNrVlFlQzlITUVNeVRWbDFZMFE0UW5od04wbzNSbU42VG1oTmFFeEZRVXRPYmxoRlIzUnlkbFpCVmxjemRFWmxVWFpPV1cxRk1YVmphVlZvTjJGcFoxRTJUamRyWVhGTk9IaEJhRVk0UTNJMFJqQk9VM1pwVHpKclF6RkljelJRYkdvMGFVRXlXVlpCWTNSTWJIbFZRVlk1YUcxelJFazVaekJVYjJONVYyVTVXWEJCVWtKYU9UaDZhbVZMYUdaVUswTkdiM0p0VkZsYWVtSk9PRGMyVDFBemVHdERUVUZaYkZOQlJITnFkVlJoTUhaeFJGUldORzFoUWpjMWRGZHlNV2xJYlVvdmRFMVplbkZoV2pWbFYzRm5XVWh2VVdwM2QzWTJPV05OUzFCTFN6VmpRbU5vV25SaGIzbG5UR1EyUjBSRWIwMTVaV0phYTFBMFkzQlRXbEU0VkZKc2FWTndVVnA1U0dVelJXcHROMmQxZHpaNmJVaHZhek16YlZoTFZrVk5PR0kxTjAxSGJFbGpSVVZyV1cxUmJqUlpTbUozUFQwaUxDSnRZV01pT2lKbVltSXpOemhtTVRnNVkyUTNaalk0TnpoalltTXdOV05rT1RBNU9USmlPVEl3WlRVME9XVTVaR0prWkdSaE5qWTVPRFJtTm1ZM1lqUTJOV05sTURJeklpd2lkR0ZuSWpvaUluMD0=','1793082106');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('7DpcGnm02gdDgAnJDZiuDFRrE5FattRxjv8bhTiJ',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJbEZFVTI5V1VXeFNSMXBPVmxWamMzRm5aekJzTldjOVBTSXNJblpoYkhWbElqb2lPVE5wVDFWcU5uQkJNalF6UlVSUU1VeG1iVXN3ZWtSUWFWVnZWV0YzYTB0TGRubGpWV3hxYkVOUGFERlJTbkp2TkhORFJITkRhMmRNVVdaeGVEUjJiMjFWZUdwbGFYQlZPVlJSZFZnMldGSkJWM1pNUWpjNU1qRkVhblJUZVdaV1FXNUdjMDR3WTJ0TWRWQlVRV2hGTW1aMk9IRmlaVFp1UlRWM1dWRkZlSFZSU0hwd2EzZElSMVk0VWxRMGFUUlljVXBEUXpFeWRrRkJSVTlqUzJKRGJUWmlaRzRyYTI1VFFtMUZaVWx2TXpOU09FRTJjemg1YW5kVmJsUTVSMFJPYmtwMVVHdFBTRVk1Y1hjeGFWWm5SSFk0YWxoUVQyVXJjazRyWnpZMk0xUm5aRGh6TnpkVFVHSnZkamMyYzBGSllWbERRMnBOT1VoWWRHZG5PSEV4UlRoclYwcHBaakZQYmxjdmEyTXpTMkl6WWpOMlVVUmFXbXh5VVVWVFV6RTJUbTFpVVVwRlprVlBLMnM5SWl3aWJXRmpJam9pWmpVM05tRXhORFV4WkRFMk9EaGtPRFZrT0dJeFpEa3hOV1UwTTJSaE1qSTJaRE5pWldVM1pqTTBNbUpsTjJaaFlqSmxNV0l3T1dNM1pUSmxOR1UxWlNJc0luUmhaeUk2SWlKOQ==','1793271327');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('asRREoi6xMTf5lqICf5aeXUchkDxfz3SPyaCTu7I',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJa2hHVmxCRFIwdFplalJGYlhsMlkxUndSVUZ5VlZFOVBTSXNJblpoYkhWbElqb2ljMUpWVkhZemFYSnhMMFoyYlhBNE1HTktja0pFYTI1QmIxUkxXbEF4VjNGdFNuRmhSamgzZFU1bWJsZFJVVXBoZFdjMmVrZ3liVFJ1TDFsS2JVUTJOR2xLWmtJMFkyVXhXWEpsVXpKdmQzSmxVaTlPY1hSNlltTXlZbXd4VUhCSFFXeERTVEVyTkhCd09GVklVa2czTHpsNWNqYzJkV1JhUWpGdFpqQTRibW94Y1daTVpsTlJiU3RsTHpkaFFuazJVWGxDV0M5TWNHSmhhakYwVURKS1FtWldhRUY1TWpNMmJYQmlaSHB3U0RGRGJtMTNiQzlWV2xFdmNtUkpVMEUyUjJoQmVuaE9URkZoWmxGaFFtWkxWV1o2YmpkQ1kwdFRWRFZvSzJoYVNHWXZPR1E1VFRsNmFWSk1XblUwTTJOcWVHZFVSRlJhTkhVNVl6UkhOMXAyWmxWemFTdHpTalpST1dsUFowdHllRE4yY0hBeWVWUllla1F4ZDNSQ1RVeFBia2cxVVRjM00zTnphRTA5SWl3aWJXRmpJam9pT0RZeE1EVmtaRGt3Wm1FMk5qRXdPRFF3T1ROaFlXRmlORFZrWldWall6VXdPR1JsTldZM01UQTJaVGRqWlRFNE5EaGlORFpoTWpaa1pUVTBZbUprTkNJc0luUmhaeUk2SWlKOQ==','1793271221');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('AtooyjLbZxzpnuXvGZu3PAofFLPBc3tY09GLGa8i',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJbG8zUjFGcVVFc3JSaTlQTUd3ellqRjNTbm80TW5jOVBTSXNJblpoYkhWbElqb2lXRkJ0VW5Ga09EZHVhRXRwUWpScEszZzBXR05PTUVkbkswZGxha1I1YnpWRFprODRkRWxuTkhGWk1XUXdjUzl2WnpGMGIwVm5RMUI2TkZnelNFZzBkMGR0VjBWS2FYZEdlWG80YXpCQllVSTBVVk5OVm1odVppOVhhV2hMV25CWE9FZHlabWx0VFVnd2VXUkZTMWcwUVVrcmRHRlJaRTVsUmtwS1dYSllSRGw2UWlzdlpEYzRLMFp1VFZSbk9HdEtLeTlUVGtjdk4xaDVhWEprYWtvclRWcFNTREVyTmxwWFprSjBjV3BCU2poNWFuWlRZbmRWUmpkVGFIZEpWbkl4UW1SMFIzRjBhbEIyWVdzMk1sRldhVU51UTNZMk1qZFBOMWxvYTJoalZsWkpjMkZQTjAxUmFrOXBRakpvV0dOWmNsRkJOM1Y1ZFhRNVRYaHpaMGMzU0d0MFdFNUtkMDFuUlRGc1RHcG9kVVp0TTJONFV6QjFla1EyV1RGMWJsRm1lbEZCWVZWNlJ6VmtWV2M5SWl3aWJXRmpJam9pTWpBNFl6Vm1Oek15TWpWaU1UTmxZMkk1TXpVNVpEbGtaakptTVRRMk4ySTJPRE01TW1KaU5qTmxaR1UxWVRVeU1ETXhNVEE1TW1aaU5EaGxOekk1WmlJc0luUmhaeUk2SWlKOQ==','1793271220');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('axmGr8yBcFrH0kXBIAh8XA7sCR5AlEDS3ry2Wzgw',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJamxrSzBsdlUwcHdWM2N5TWs0MVNXOUNOVEZIU2tFOVBTSXNJblpoYkhWbElqb2lReTlOT0VsYVZVVnNWekpoVEVsc2NsSk1lRkV3TnpKNlozSnVUMVU1WlVaaFFrSnZSREZqUmxGMGVqSlZObFZxVkZVM01qWTVUVFk0ZGxab2RIVnFUaTlJUkhCd01GcHJUMk5qZFdkTFJHTmxWbkJsVjNaUlFYUkNWalJ3UjFCM01UbE1kSEl4U0dGNFQyaE1ZbmRSTWpsb09XNVlhVzhyVW1zMVFtZHFkamhTUkd4SFdVaFlWV0ZIUjJKcWJHaHFhRWhzWjFwRFRrSlZjRmxsTDJwSU1XMTNla3QxV1VWVFFURTBaRXRJVFZkM1l5OUtRbVk1YlhCR09GWk9SMWgxVURCdWNUa3ZTeXRCTWxrM1VIbHpTR3g2Vm5FemFrMVVXWGRvTTFOamNXOVhaMmRWV1docWVWaG9SbEpIYlZWQ1J6TXdlRlZoV1hZclVUVllWa2RxV25GeVZYQjJTekpXTVVSUVIzSjBia3R5VFU1UVFreFNVRmxoY3pkbWJGbE9TRWd4VkZkSmVFUjRiMFU5SWl3aWJXRmpJam9pTmpBM05EQmtOemN5WVdOaU4yRTBOekJpT1dFNFpETXdaV1poT0dRd1pHTTVORE0xTVdabFpXUTVaR000T0dNeE1qYzJOamRqTWpsa1ltTTROV0V5TkNJc0luUmhaeUk2SWlKOQ==','1793270135');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('b8pEED00wdD5bKUfrEMX2NpZjR2Dd8vux9lR7IQA','1','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJalkyZFRkM1pHMUNhbEpzVWxVMFZUTlhaVFJXV0hjOVBTSXNJblpoYkhWbElqb2lRV3BpV2k4eFRreG5RMXAyYzBGWlVEUmphSFZJZVZKMldFaFZWVWw1YkVveE4zQkRUbTFDUmt4dGFUSmlWemw1U2twWmEwdDVVR3hYWVd0QlkxYzVabk5XSzFCeVJVUkRVMlJ0WkU5aFVHTlViMmMzWVVaWGVUbFpNRU5VTmtZMFJDdEdjMDVPUzJGSE9UQlBaazVVWkhOelNEbGliRFZrUkc0cmNIaFVhMVp6VjJKTEx6SkdVMFZzYzFseWQyRTRhM3BGY0RGNE1qRlpWazFVTUU0NFFVVm9RbkIxSzJaTVZIcDJSa1pyUzNWQ1FURnBOR280Ym5keFVHVldPVzFxTTJoelVHWjJTM2w1VUhoYWNEUnBNVUp6VEZaMFdsUk1kVmR2YUhKS1FVVjVSbVJpV2pVNWJuTTBhM1JQUWxrck5WZDVUMUJ0T0doMk9EbDVjMjV6Um5GaVlUVm1SVmxyUzNsdVJWVnJTVkpuZDBWNVZWcFZWbGt6V0VsVVZUbDVla1V2TkRGNmJrRXpUell5T1c1aFZHRkVTaXRLT1hkcmNtaE1ZblZPWlU4NVRXTTNLMnhDVlhKMk1qWXZlaTl4ZUVKdlNrczBTbFExTjJoRlV6bEZhRWRpUjBaQlR6aGhaVGhIWTNBdllXMDFUa1YzUlZKM1lVdHBZVzVPVDBSRWVrTkljazVLWVdwcFQyWkVSVzVFWVdoWlp6aEVObU13UVU1SmEzRmhOMk5IYlM4cmNYVmFXR1ZxV2tkUlZVSlVlbGRUVlV0UlJsbEpWUzloWkVnMlpFaHlabXBRVEZOcFNYVTVWR0p5Tlc1WmNTOVVPVzl1WTBoWlMzTlJlVzlpZUdWelMyNUVkMk5WVFRsa2MxSlNjMnBpTUhCbVpFSklhbE5VUWsxQlJuWWlMQ0p0WVdNaU9pSTNaVEE1WVdGbFlqQmtNMlEwWkdKaU56STJOV1V4TlRkaU16RXhOMkZqTWpoaE1HWmhNVGMzTUdVMU4ySTVNREprTm1VMFpHWmxOVEJtTmpsalpXRm1JaXdpZEdGbklqb2lJbjA9','1793272058');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('c2M0IyVWbvkWvTWCTSqKavTWYd9Aj2oGROZR8lvO',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJbXhsYTFaeFVreFVXRkF2VFhSbGMyOTViMjAyTjFFOVBTSXNJblpoYkhWbElqb2lXSGw2V1V4d2RXUkxlWFZ1V0V4UUwyZEZXaloyUjJSUVUybGhaMmQ1UzNwaFIzUk1PRFpSUWtsbmJsSlRXVWx4Y25CNVR6QnpUbWw0TUVGUk5HcHFUWE5KVW1SR2FuRnFRVEZqVEVJdlkwdHVkMk5DYTBwelFqTk9OMlEwWkc1R05uVm1aVWxqYm5oVmNIcHhNMEZrYkhCR2RVaDJRbWRZVEZCaFQyY3lPSEZYVEhOc2RTdHRSVE15UWxGc05TOUtNV0kyZGs5NVVuWnpZemREUkM5b1NTdFRkRTFJVUhBeVpGQkxabVowU2taSGRYRkVibll2Y0U5WFdtUmpTalpNVWs1TFJsQmFTMkYyVlVwd2VqVlRiVE5yVUdSTlozWnZPRFZaUm05SWVVc3pOMWhHVEc5elpGaDBWMGxYU25WR05EbDJSa2N6YkRCUVNGWXdOMVpVUW5Zd1RGcHpSVGM1U2pKWE9VVlpiREJxVGpOT2NqWkxVVkkzWW5wd056VlNNWGQ1T0VSNGVIaEdiVlU5SWl3aWJXRmpJam9pWkRBeE5ESm1aakF4TWpobVpEaG1aRFkyTkRFeU56Vm1NV05qWVRCbE1XTTJNbU5rWkRnM016TXhaV1ZsTVdVeE1UQTBPREEwTURFMk1ESmlZekU1TlNJc0luUmhaeUk2SWlKOQ==','1793271326');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('cKTF8RjNzTKSW4vuo4XkWltewJdQ2h8OnKHq42VF',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJazFEU0N0bFZuQm1la05pY0RSTWFXbHFTSHBNYWtFOVBTSXNJblpoYkhWbElqb2lOemx4Wmtjd1pVOVZaR1oyWlZJeGFVVm5kWEp6ZHpkVGVqWkNiR0ZLY0RRNWVYRTFSV2w0TmpoMkswWTVhbGRQU1VkdFJ6RnRSRGxoU21sck16azJRM1o1TVUxcFUyYzJUblpEUVRsclVGWTBla0phWWl0VmN6TXhZbXBQVTFjNVkzaEVhWFZEY25jMVowaEJjbTFIVW5SS0t6SmxlR2REYzNwUlYwd3JTWFJMVldobWN6TTNiWEJDYW1KeFJXVnJTaTl5ZEdWamVFRjRVeTk2WmxoUGQwNUdMMjk2TWpjeU1VSk9SVXRoWkVKREwwNTFka0pFSzBOa1JrbEhPVU0xVG0xTlREUkZaM05aY2pKd2NITlZSMHcxTlRWSmNWSlFPRzVNWkdFd2JWZEdWVVJoWW5odGFYaElTMUptWkVKUmIzUlJOMEZNYkVaQ1IxZFhhSFp0YVd4S2NYWmhaelJzY1ZGSFJIcFBjMkk1VkRkMVpWWnJibk5TV1c1V2FtSnJka2xYY0hWRmFsTm1iMWs5SWl3aWJXRmpJam9pWldSbFkyRmtZVGRqTkdNd1kyTmpPREV6WkRWaU4yRm1ZVGMzWVdVd09EWXpOakJsWW1ReU1UUm1ZVEJrTWpWaU56QTNabVF4TnpNME9UTXlNemxtTVNJc0luUmhaeUk2SWlKOQ==','1793271326');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('DXOnf8nQJHtTXosJIEX1qREArlz2zGymCMeFxYEu',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJbVZ6TjFwRWIwVldTMlZ1WlU4d2MzVnNaMGRLV0djOVBTSXNJblpoYkhWbElqb2lSeTlRVkRrNFpqaFFXRWh6YWtJclZ6SjNlbVIyZG5RMWFGZzBabGhDTVV3d2IxQkZSRkp0TlRCSGNXbDZaM2RUYm5rdlFtMHJVMVpSWkdJM1pEaFZTM00zT1RSS2VXRnNlRU4zZGpSUGEzcGxUazVKZFVjM1ZHUnJhVzFaZFdkUWNuTm9LMEZSTkVkaFlrUkJablZQWlZOQlRUUnBia3RrT1hGQ1pHbHFjM0pRT0RSUFp6RTVlR1l4Ym1aSU9GRjBXRkEzTDFwaVkyTm9Sek5NUzBSUksyaHNUQzlRV1VFeVowTlVlRXhvWlcxUE5EaHBSbmg2YmtndmNtOHJSMWh6TkNzMmNXZzVNM05hUTNaaFYwdHVhbTVyVTBnelRUQlhRbkZXU0V0WVJYaEpTbE5ZWjBSWVNHZGlhWEJTV2xCd1prZHlMMGRhVm10clMwZENUbk5NWTJkTmFqUmhjV3QwU1RKSGNHWk1Wek0wVWswM1NqZzNVR2xKTkZCV1IwbFhZV3RRZWs4NU5HMU5RMVU5SWl3aWJXRmpJam9pTkdSak5EaGxaamszTnpjNE5EaGhPVEExTW1NNU1ERXlNakEyTlRVMFpHTXpOakZrTVRFellqUXpObVJsTXpVNE1UZG1OekEzTkdKalpqYzFNek5qWkNJc0luUmhaeUk2SWlKOQ==','1793272045');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('LKkFwaBzniR3ZW2muIqu9T5tVg4Z1pMHTluLdX05','3','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJa0YzTlRCTk1HNWtTeXRwVDJ0eFpIVm1ORmR5YzBFOVBTSXNJblpoYkhWbElqb2lTR1kwY1dwV1RsZ3labGcwWVRWRlduRlZMekpLUjBGR2FXRjJabmRFU1dZclNXeFdUVFU1Y3pZcmVERTNOMkp0UlZsRlkzQkpOak00UjBaR09VcG1ibkpOUWtsS01FWmxTRnAzZFhsNmRHVTRURk0wSzJOMWNFeFVhak5IV1ZOdGNVUlhOVzB4WlRrMk9WTkxOVGd3YUZsR05qUjNjMUY1Tmk4d09EQmhaR1J2TmtsNGEzUkJRMlk1UWtWaGEwVXlXV2syVUhwT2VURnFNRzA0Y1hobFJ6Uk1WVVJYVDJORGVHZE9jVFI2YVhaMGRqaHVSa1ZhWlUweVYwNXlSVVYyYVdkS1ExZG5SVzB6WlV0cGJqUnVRbmRuWjNCYVJXcFhOa3ByVVZSdU4yMUtLM1I2U2tkRVJsVmlkbmR4VVhoV2VsRm9Ra0ZHTkU0NVV6WkdaV3AyUTFOWU9VUjBRVlIyYUVSMGJFWldXa2d2VkZKVGVrbFNjM0pwYld4YU1HeERVM2xhY2xGMVZWTXhNR1pPVDJzM1FqVXlaVXBqVUVKaFYxUmhhMWN4VWtwNFNUQnBLMDVTT1N0cE5FRjBTbGhhTVd4WmFtaFdaMDE2Wm10elNsQklVR1kyTUcxWFVtMHdNbmRVV1ZCeU9GUjRkRXRJWTJsUFQwaHhNWFJqZG1KcVNrSk1aSGQwU1hwb1ZVSjFhMVkwU1hGemJYazBkMUl6YUhndlYzWk9hRkZsY0RGbEwxbHhNVk5uYkRaM1EwcEpUakpoVVdGVFNVNXRObmhITnpaUFRrUnNXSEpDV1dkTWVrcE1TM1pKUVdZMFNuWjVWMkpKV1U1bVIwMWxNRGh6YW5KaGFIbHhPWGgyTnpsUk5USnZRazlpVVRsemRXc3dTSE5JYTFsWmFETklOVWRPZVUwNFRqbEpjbFp5UlZsNWNIRnNkbmgzUFQwaUxDSnRZV01pT2lKbU9XWmpZelUyTkdKaU1qZ3laRGRtTXpWbFlqUXpaR05qWTJJeVlqZzJaR1JqT0dKbFl6SXpNelE0TURrM1pHTm1aREE1TVRobVptSTRabUZoWVRNeklpd2lkR0ZuSWpvaUluMD0=','1793082054');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('lTCqcYZlaWWBqj4d8irRDkiPrVFnBAcDki0lsB2k',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJblIyV21vNGQxTldPRTFsZFZseVMyUkRZbGxwY1ZFOVBTSXNJblpoYkhWbElqb2lZMU5YT0dKTlYyMVBaM2wwTDB4WmJHWnFlR2RTVTFkVFIwNVpkbGxFWTBKM1RFOXBTMVF2UlVwc1pHNHJWRkZUV0dkRGIyRXJXR0ZxVUVFMGRXMW1URmhJYUZsbGEyaDBNRUp3U0VzeVRuaE5ZekpoTkdSM1RsTk5OVFVyY0RGd2R6Um5ZUzlWZUN0ck1XNU5NMFo1WjJGNU1IZ3JVVU15TWtGd09VTnpNRkpDTHk5dk5uVmlXVkpZTkM4d1Iwa3hiWFUwTlZwSFNqTm5NR2syVm0xbldrNWFaR2RKWlhObmNWUjVTbGhvVVdSdVprMW5lSFpoTlVncmFqVmFjMDFDTlhSQmQzZGpSVEozY2xscFV5dHdWMHBrYm1aR1NtNXNlRGR4V2s1dmNUaDRjVlV4V2xoa1NISlpRMjlCWWt0RllrWjNTRGx6YjB0UksyeEtTa3hHYzFaMlp6QnRhVFZaWTNwcE5uVTNjRmhvTjBWeWEyUllWSGd4YlUxd00yY3diVkU1YW1Fck5tNVBXRUU5SWl3aWJXRmpJam9pWTJSbU5Ea3lOR015T1dFM05HWTFOREk0TkdZek16UTNNbVZqTVRaaE9EUm1aVEZtTWpVeE16TTBZVEF6Tm1KaU5tRmhOekJtTnpFNVpqa3lNall6TmlJc0luUmhaeUk2SWlKOQ==','1793270135');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('VgqQ1VPukWOtwYKNXrV2okajMSrxuCNQhEWNHjBx',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9711','ZXlKcGRpSTZJbFZtWVZFd2JHMDFlVVZrVTNWeE5qTlBWa3h2YVdjOVBTSXNJblpoYkhWbElqb2lhbk5pTlhwRlFUa3piM2hXVjNVMFpEVkxlbkV2TjFkemFUa3hORGhhUW5VM2QzbDNTR1pVVUhGWU5uWjJNMWx6U2pkcUx6Sk9OMFpXVlZJMFFtTlNPSE5uVVROeVFsVk9hMUJ3VkZSQ2VWaEdNRE5zTDBoRU1GRlRVMDVIYkVKS1lsbGhjWHAxV2xWeFdWaHlXR0o2VkVRMFREUnVkemxoWjJGcVdtWlJNM2N5UVVkelpWWldiR1p6VGxWU2RVY3phR2xZVGtGM2FtNDVVVTg0UlVwU1lYVnBVR3Q0VHl0bmFteFpWM2RWTjJNeVVUSndNVkZTU1VKeE16WnhkbkJTTjNaR1JVbDVOblU1TldaQlpsQk1SR2t3YjAxS0wySXZhREZOY25ka1IyTk5PWEZyVWtNeFFrTlZMMnB3YmpKWFZ6ZHZVVUZCVlZvd1dYZDNOVGRKU25CRmFIbG1hemR2UkRCeFFtTkRiMFZKUmtSYU0zaHpkakUzVG5GME5DOVBRWFI2YkhscU5Fd3hRVUU5SWl3aWJXRmpJam9pTlRRMU9EZGxNVGN4T0RrMVpEVmlOV1UwWm1SaVl6VTBaRFkzTmpZNE1qYzBZVGxqTXpWaE1UWm1NVEl6TTJNMU56aGtZbU15TlRSalpqSm1ObUUyT1NJc0luUmhaeUk2SWlKOQ==','1793271220');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('ydxYFbS4vpDOrBobOhEf8uwZRejmykxbbKosbJid','3','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','ZXlKcGRpSTZJalU1T0dZMll5OURNbFpvVEVaNVNXWmFVRzk2YzFFOVBTSXNJblpoYkhWbElqb2lMMUZ2TTA5WVlXTm9RVkJHYVRCalQzY3dWR3d4TDBKQ0swaFRRMDlaZUdGNU9HNVVaazlGT0M5eFNFOHpNbGd5VDNGQlowbGpjMDA1VVVFMVZERjBVV2MxTm10aU9XeDNha2xqUVhOT1JIcHRXWGhpTHpsNVFuRktZMFZKZGtkSlF5OU1iRzF6ZGxob1NURnVWV3d2U21oNWRWazFlbWs0T1hsU1JtdGpWUzh6T1ZGdWJucHJZVUU1YzFSRFlqWjFhREkzTm5CbGEzbFJRMkl6TWt3NVdtRnFhM1F5UkRoUmJrVjJPVkpPTmpOSlNFdGFiblZaYzFWTFMyVlNaRlZLT0dwcVVuVnpVa3Q1UzNCbWJqTjBXRUk1Vm5JM1VHMVFjV1pxUVhabWNYVTRiMEpSTlRNdmNrOUxXa2R6TlRCQ0syYzRRak51TldONE1sbEpNVE5qTlhWaVoxQmxVR0Y2YmxSRFRsWlRSVGhWTjNOUWIyWm5lVWR3V0hsWVpHeFlhbWQwTDNWdFNFVnRSMjFQU2xRNGRXb3hNazFtT0RCMk9VRlFORVF6UW5obGJuTlFSV0ZOVlhkRk5uUXZMM2xtU0VKNk9FRlpZMVpCU2twSFptcG1RM1ZRTlV4cFdWWTJZMVp6Y1ZnemVVZHJkR05LVGtaTGJrVm9lSGhUUVU1TmExVjNWR0pDY0VrdlVtTkhiREpzTUhCbE1XMUZZMFJtV2xZelkyTkVaMFpYZGpadk1HVldMMGt5WkZjeFMwUkJVa0V5VFhsM05uaENUM1JzY2xWWWJFMUZRek5oVkdKTWFucGFlVlJZTmpOTGJuWXpabk15YzBScmQyMTZkbm95WTBkdFVDdG1MM1ZPTkhSYVUzSlJZWG81UmpBMVFWZzRjMHh0TWpOdWVtaEJWMWt6Tm1oUGFGUjVOMjg0U0M5T01XTlFlVm81TkN0UlRuaG1jMDh5YlZCUFNFOXZWVlZEZERSUlBTSXNJbTFoWXlJNklqWTBNelZrWlRObU9HTmxNRFl6TkRVNE5tSTRNMlprTXpjNVlUbGpaVGt3WkRZNU5qVTVaV1JtTmpNeE1qazNZekZpWVRjeE1Ua3lNR1ppTmpFelpEa2lMQ0owWVdjaU9pSWlmUT09','1793082096');
INSERT INTO `sessions` (`id`,`user_id`,`ip_address`,`user_agent`,`payload`,`last_activity`) VALUES ('ztcjA7lJyoh370MDVwtKCUTnEiqhaKxRerFziniS',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.143.1 Chrome/150.0.7871.250 Electron/43.7.7 Safari/537.36','ZXlKcGRpSTZJakJPZVhWb1FrSkZSbWh0TlcxQ0wxSjVkelZvWjBFOVBTSXNJblpoYkhWbElqb2lOak00TUU1a1ExVkNSRmNyYkhWMVJYYzJSVVZOU1cweVMyVnNUSEJXY2tOSU1WWmxSakJZUVhGdmRtWnVNRFZ1WTFsNWRrNXBPRUV2VFVOek16UjJZVGhKTTNGUGVISjZRMUZ0UTJSWVYycGtlREZoTjBwTFNEVnhjVEZFZDFKRk1ERktValZ0ZUhCaWNtOVBSbEZWU21SRVNWaFFUek5TV1dGV1dGSjVkbFJUTmtoVlZuUlFNa05JYjBkNVZXUktRWGhtUWtsaE1rUlhkRzV4YlUxSmQxa3hlRWxMTTNOT1VuQXlNVU5FWVdKdE0wZzJUMFpKTVZJd2VGaG1aeTlGVVc5UGNYaHRLMFJCVFU1aVVUazJZMnRaWkVSUmVFaGxLMWh4VURCcWVHcFhaSGMxZWpSbWFUTjNOVU5wWVhndlNscGhiR0pYYkhKT1NXOWpZblJHZVZrMFpESkVkekJXUVhkdlExQlFiako1UW5veWQyTmxXVllyYkRSU1ZGbHljalZhVTFCcFQzRlhPWGM5SWl3aWJXRmpJam9pTkdJM05UTmhOakUyT0dWbFpHTmpOalk1WlRRMU5URTROR1ZqWW1Sak1EZzVZV0ZpT1Raak16TTBOamt5TW1FelkySTBPVFk0TmprMU1UVTJNbVF3WWlJc0luUmhaeUk2SWlKOQ==','1793270419');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('1','Admin Demo','admin.demo','$2y$12$A78aeBZ1uRV1OgV.8D0n2ON.dgUee26jM1/v.RTSMkpwZl5TyuOOa','admin',NULL,NULL,NULL,'1','0','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('2','Pengurus RT 01 Demo','rt01.demo','$2y$12$nlf9BD3955qqZCa1Khnx7Os.6BldJz/xLHJnPAoGRUqtXGV0BKiLS','rt','1',NULL,NULL,'1','1','approved',NULL,NULL,NULL,'2026-10-27 12:55:00','2026-10-27 12:55:00');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('3','Pengurus RT 02 Demo','rt02.demo','$2y$12$tYw850ymmYhD0UCqge..7eypG.NURRsDj8aDSoxcClOT//sqN5j2W','rt','2',NULL,NULL,'1','0','approved',NULL,NULL,'s4LZxcJeebXBvVaP2yqOO7yYAlfZIaaYUi7A0WqWgAOkwwVjHtptAzmI2gQm','2026-10-27 12:55:01','2026-10-27 13:21:18');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('4','Bendahara Demo','bendahara.demo','$2y$12$LqEMh7HvRXuvxT3pZCm1ROKVbOquwQd2AG4ZUUa3nCMzCs30P0Gli','bendahara',NULL,NULL,NULL,'1','1','approved',NULL,NULL,NULL,'2026-10-27 12:55:01','2026-10-27 12:55:01');
INSERT INTO `users` (`id`,`name`,`username`,`password`,`role`,`rt_id`,`block`,`house_number`,`is_active`,`must_change_password`,`registration_status`,`rejection_reason`,`approved_at`,`remember_token`,`created_at`,`updated_at`) VALUES ('7','Risydha Lyna Dewi Azizah','risydha_lyna','$2y$12$U5owinNu48EZ1e4uwHBz8eVGs9rxctbjFfDMRn1nhzPaYEvCNRwmO','warga','2','D4','2','1','0','approved',NULL,'2026-10-27 13:21:35',NULL,'2026-10-27 13:09:50','2026-10-27 13:21:35');
SET FOREIGN_KEY_CHECKS=1;
