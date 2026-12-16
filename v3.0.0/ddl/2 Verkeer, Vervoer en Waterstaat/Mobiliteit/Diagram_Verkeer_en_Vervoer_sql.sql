CREATE TABLE `kast` (
    `kast_id` INT PRIMARY KEY,
    `aantal_deuren` INT,
    `aantal_sloten` INT,
    `bag_code` VARCHAR(36),
    `boven_of_ondergronds` VARCHAR(255),
    `breedte` INT,
    `deurindeling` TEXT,
    `ean_code` TEXT,
    `hoogte` INT,
    `inbelgegevens` TEXT,
    `jaar_onderhoud_uitgevoerd` INT,
    `kastinrichting` TEXT,
    `laptopaansluiting` BOOLEAN,
    `lengte` INT,
    `mag_beplakt_worden` BOOLEAN,
    `meternummer` INT,
    `modelnaam` VARCHAR(255),
    `oppervlaktebehandeling` VARCHAR(255),
    `positie_deur` TEXT,
    `productiejaar` INT,
    `richtingen` VARCHAR(255),
    `serienummer` TEXT,
    `sleutelnummer` TEXT,
    `soort_kast` VARCHAR(255),
    `telecomadres` VARCHAR(36),
    `type_afwerking` VARCHAR(255),
    `type_slot` VARCHAR(255),
    `verfoppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_snsr_hft_dl` (
    `kp_snsr_hft_dl_id` INT PRIMARY KEY,
    `heeft_deel_1_id` INT,
    `heeft_deel_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `paal` (
    `paal_id` INT PRIMARY KEY,
    `botsklasse` VARCHAR(255),
    `botsvriendelijk` BOOLEAN,
    `jaar_onderhoud_uitgevoerd` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `masttopdiameter` INT,
    `materiaal` VARCHAR(255),
    `oppervlaktebehandeling` VARCHAR(255),
    `soort_paal` VARCHAR(255),
    `typenummer` TEXT
) ENGINE=InnoDB;

CREATE TABLE `sensor` (
    `sensor_id` INT PRIMARY KEY,
    `afstand_tussen_drager_en_maaiveld` INT,
    `breedte` INT,
    `hoogte` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `modelnaam` VARCHAR(255),
    `productiejaar` INT,
    `serienummer` TEXT,
    `soort_sensor` VARCHAR(255),
    `type_bevestiging` VARCHAR(255),
    `verplaatsbaar` BOOLEAN,
    `voltage` INT
) ENGINE=InnoDB;

CREATE TABLE `verkeerstelling` (
    `verkeerstelling_id` INT PRIMARY KEY,
    `aantal` INT,
    `gegenereerd_door_sensor_id` INT,
    `tijd_tot` DATETIME,
    `tijd_vanaf` DATETIME
) ENGINE=InnoDB;

CREATE TABLE `v_log_info` (
    `v_log_info_id` INT PRIMARY KEY,
    `detectie_verkeer` INT,
    `eindegroen` BOOLEAN,
    `gegenereerd_door_kast_id` INT,
    `gegenereerd_door_paal_id` INT,
    `gegenereerd_door_sensor_id` INT,
    `snelheid` INT,
    `startgroen` BOOLEAN,
    `tijdstip` DATETIME,
    `verkeer_wil_groen` BOOLEAN,
    `wachttijd` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_snsr_hft_dl` ADD CONSTRAINT fk_kp_snsr_hft_dl_1 FOREIGN KEY (`heeft_deel_1_id`) REFERENCES `sensor` (`sensor_id`);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE `kp_snsr_hft_dl` ADD CONSTRAINT fk_kp_snsr_hft_dl_2 FOREIGN KEY (`heeft_deel_2_id`) REFERENCES `sensor` (`sensor_id`);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE `v_log_info` ADD CONSTRAINT fk_v_log_info_gegenereerd_door FOREIGN KEY (`gegenereerd_door_kast_id`) REFERENCES `kast` (`kast_id`);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12213)

ALTER TABLE `v_log_info` ADD CONSTRAINT fk_v_log_info_gegenereerd_door_2 FOREIGN KEY (`gegenereerd_door_paal_id`) REFERENCES `paal` (`paal_id`);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12214)

ALTER TABLE `v_log_info` ADD CONSTRAINT fk_v_log_info_gegenereerd_door_3 FOREIGN KEY (`gegenereerd_door_sensor_id`) REFERENCES `sensor` (`sensor_id`);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12215)

ALTER TABLE `verkeerstelling` ADD CONSTRAINT fk_verkeerstelling_gegenereerd_door FOREIGN KEY (`gegenereerd_door_sensor_id`) REFERENCES `sensor` (`sensor_id`);
-- gegenereerd_door (1 to 0..*, Connector_ID: 12216)

