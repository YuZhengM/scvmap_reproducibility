DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_0`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_0` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_0_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_0` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_1`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_1` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_1_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_1` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_2`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_2` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_2_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_2` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_3`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_3` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_3_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_3` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_4`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_4` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_4_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_4` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_5`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_5` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_5_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_5` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_6`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_6` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_6_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_6` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_7`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_7` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_7_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_7` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_8`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_8` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_8_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_8` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_9`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_9` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_9_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_9` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_10`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_10` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_10_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_10` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_11`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_11` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_11_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_11` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_12`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_12` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_12_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_12` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_13`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_13` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_13_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_13` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_14`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_14` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_14_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_14` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_15`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_15` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_15_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_15` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_16`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_16` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_16_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_16` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_17`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_17` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_17_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_17` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_18`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_18` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_18_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_18` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_19`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_19` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_19_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_19` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_20`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_20` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_20_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_20` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_21`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_21` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_21_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_21` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_22`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_22` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_22_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_22` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_23`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_23` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_23_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_23` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_24`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_24` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_24_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_24` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_25`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_25` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_25_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_25` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_26`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_26` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_26_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_26` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_27`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_27` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_27_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_27` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_28`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_28` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_28_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_28` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_29`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_29` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_29_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_29` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_30`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_30` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_30_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_30` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_31`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_31` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_31_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_31` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_32`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_32` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_32_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_32` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_33`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_33` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_33_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_33` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_34`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_34` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_34_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_34` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_35`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_35` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_35_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_35` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_36`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_36` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_36_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_36` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_37`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_37` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_37_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_37` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_38`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_38` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_38_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_38` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_39`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_39` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_39_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_39` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_40`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_40` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_40_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_40` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_41`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_41` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_41_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_41` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_42`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_42` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_42_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_42` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_43`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_43` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_43_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_43` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_44`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_44` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_44_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_44` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_45`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_45` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_45_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_45` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_46`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_46` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_46_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_46` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_47`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_47` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_47_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_47` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_48`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_48` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_48_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_48` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_49`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_49` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_49_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_49` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_50`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_50` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_50_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_50` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_51`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_51` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_51_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_51` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_52`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_52` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_52_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_52` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_53`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_53` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_53_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_53` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_54`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_54` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_54_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_54` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_55`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_55` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_55_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_55` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_56`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_56` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_56_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_56` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_57`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_57` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_57_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_57` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_58`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_58` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_58_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_58` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_59`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_59` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_59_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_59` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_60`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_60` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_60_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_60` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_61`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_61` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_61_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_61` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_62`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_62` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_62_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_62` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_63`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_63` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_63_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_63` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_64`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_64` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_64_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_64` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_65`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_65` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_65_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_65` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_66`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_66` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_66_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_66` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_67`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_67` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_67_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_67` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_68`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_68` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_68_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_68` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_69`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_69` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_69_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_69` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_70`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_70` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_70_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_70` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_71`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_71` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_71_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_71` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_72`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_72` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_72_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_72` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_73`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_73` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_73_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_73` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_74`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_74` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_74_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_74` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_75`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_75` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_75_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_75` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_76`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_76` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_76_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_76` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_77`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_77` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_77_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_77` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_78`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_78` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_78_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_78` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_79`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_79` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_79_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_79` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_80`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_80` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_80_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_80` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_81`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_81` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_81_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_81` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_82`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_82` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_82_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_82` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_83`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_83` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_83_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_83` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_84`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_84` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_84_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_84` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_85`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_85` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_85_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_85` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_86`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_86` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_86_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_86` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_87`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_87` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_87_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_87` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_88`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_88` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_88_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_88` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_89`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_89` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_89_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_89` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_90`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_90` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_90_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_90` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_91`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_91` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_91_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_91` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_92`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_92` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_92_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_92` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_93`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_93` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_93_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_93` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_94`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_94` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_94_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_94` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_95`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_95` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_95_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_95` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_96`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_96` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_96_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_96` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_97`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_97` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_97_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_97` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_98`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_98` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_98_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_98` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

DROP TABLE IF EXISTS `scvdb`.`t_trait_enrich_sciv_99`;
CREATE TABLE `scvdb`.`t_trait_enrich_sciv_99` (
  `f_trait_id` varchar(32) NOT NULL,
  `f_sample_id` varchar(32) NOT NULL,
  `f_tissue_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_label` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `f_sample_index` int NOT NULL,
  KEY `t_trait_sample_trait_id` (`f_trait_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
LOAD DATA LOCAL INFILE "/root/trait_sample/trait/sciv/trait_99_enrich.txt" INTO TABLE `scvdb`.`t_trait_enrich_sciv_99` fields terminated by '\t' optionally enclosed by '"' lines terminated by '\n';

