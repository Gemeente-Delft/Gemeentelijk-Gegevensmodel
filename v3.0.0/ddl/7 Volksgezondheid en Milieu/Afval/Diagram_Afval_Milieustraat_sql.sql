CREATE TABLE `fractie` (
    `fractie_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `milieustraat` (
    `milieustraat_id` INT PRIMARY KEY,
    `adresaanduiding` VARCHAR(255),
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `pas` (
    `pas_id` INT PRIMARY KEY,
    `adresaanduiding` VARCHAR(255),
    `pasnummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `prijsregel` (
    `prijsregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `betreft_fractie_id` INT,
    `credit` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `kp_mlstrt_frct` (
    `kp_mlstrt_frct_id` INT PRIMARY KEY,
    `milieustraat_id` INT,
    `fractie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_pas_mlstrt` (
    `kp_pas_mlstrt_id` INT PRIMARY KEY,
    `pas_id` INT,
    `milieustraat_id` INT
) ENGINE=InnoDB;

CREATE TABLE `storting` (
    `storting_id` INT PRIMARY KEY,
    `bij_milieustraat_id` INT,
    `datumtijd` DATETIME,
    `gewicht` INT,
    `uitgevoerde_storting_pas_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_strtng_frct` (
    `kp_strtng_frct_id` INT PRIMARY KEY,
    `storting_id` INT,
    `fractie_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_pas_mlstrt` ADD CONSTRAINT fk_kp_pas_mlstrt_1 FOREIGN KEY (`pas_id`) REFERENCES `pas` (`pas_id`);
-- pas (many-to-many junction, Connector_ID: 11605)

ALTER TABLE `kp_pas_mlstrt` ADD CONSTRAINT fk_kp_pas_mlstrt_2 FOREIGN KEY (`milieustraat_id`) REFERENCES `milieustraat` (`milieustraat_id`);
-- milieustraat (many-to-many junction, Connector_ID: 11605)

ALTER TABLE `kp_strtng_frct` ADD CONSTRAINT fk_kp_strtng_frct_1 FOREIGN KEY (`storting_id`) REFERENCES `storting` (`storting_id`);
-- storting (many-to-many junction, Connector_ID: 11612)

ALTER TABLE `kp_strtng_frct` ADD CONSTRAINT fk_kp_strtng_frct_2 FOREIGN KEY (`fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- fractie (many-to-many junction, Connector_ID: 11612)

ALTER TABLE `kp_mlstrt_frct` ADD CONSTRAINT fk_kp_mlstrt_frct_1 FOREIGN KEY (`milieustraat_id`) REFERENCES `milieustraat` (`milieustraat_id`);
-- milieustraat (many-to-many junction, Connector_ID: 11613)

ALTER TABLE `kp_mlstrt_frct` ADD CONSTRAINT fk_kp_mlstrt_frct_2 FOREIGN KEY (`fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- fractie (many-to-many junction, Connector_ID: 11613)

ALTER TABLE `storting` ADD CONSTRAINT fk_storting_uitgevoerde_storting FOREIGN KEY (`uitgevoerde_storting_pas_id`) REFERENCES `pas` (`pas_id`);
-- uitgevoerde_storting (1 to 0..*, Connector_ID: 11603)

ALTER TABLE `storting` ADD CONSTRAINT fk_storting_bij FOREIGN KEY (`bij_milieustraat_id`) REFERENCES `milieustraat` (`milieustraat_id`);
-- bij (0..* to 1, Connector_ID: 11606)

ALTER TABLE `prijsregel` ADD CONSTRAINT fk_prijsregel_betreft FOREIGN KEY (`betreft_fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- betreft (1..* to 1, Connector_ID: 11614)

