CREATE TABLE `activiteit` (
    `activiteit_id` INT PRIMARY KEY,
    `bovenliggende_activiteit_activiteit_id` INT,
    `gerelateerde_activiteit_activiteit_id` INT,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `juridische_regel` (
    `juridische_regel_id` INT PRIMARY KEY,
    `datum_bekend` DATE,
    `datum_einde_geldigheid` DATE,
    `datum_in_werking` DATE,
    `datum_start` DATE,
    `omschrijving` TEXT,
    `regeltekst` VARCHAR(200),
    `thema` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `hoogte` INT,
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `toepasbare_regel_bestand` (
    `toepasbare_regel_bestand_id` INT PRIMARY KEY,
    `datum_einde_geldigheid` DATE,
    `datum_start` DATE
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_actvtt` (
    `kp_jrdsch_rgl_actvtt_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `activiteit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_actvtt_lct` (
    `kp_actvtt_lct_id` INT PRIMARY KEY,
    `activiteit_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_lct` (
    `kp_jrdsch_rgl_lct_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `toepasbare_regel` (
    `toepasbare_regel_id` INT PRIMARY KEY,
    `betreft_activiteit_id` INT,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `domein` VARCHAR(2048),
    `heeft_toepasbare_regel_bestand_id` INT,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `soort_aansluitpunt` VARCHAR(200),
    `toestemming` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `conclusie` (
    `toepasbare_regel_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `indieningsvereisten` (
    `toepasbare_regel_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `kp_tpsbr_rgl_jrdsch_rgl` (
    `kp_tpsbr_rgl_jrdsch_rgl_id` INT PRIMARY KEY,
    `toepasbare_regel_id` INT,
    `juridische_regel_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tpsbr_rgl_lct` (
    `kp_tpsbr_rgl_lct_id` INT PRIMARY KEY,
    `toepasbare_regel_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `maatregelen` (
    `toepasbare_regel_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `uitvoeringsregel` (
    `uitvoeringsregel_id` INT PRIMARY KEY,
    `bevat_toepasbare_regel_bestand_id` INT,
    `heeft_toepasbare_regel_id` INT,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `regel` TEXT
) ENGINE=InnoDB;

ALTER TABLE `conclusie` ADD CONSTRAINT fk_conclusie_gen_toepasbare_regel FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- Generalization to toepasbare_regel

ALTER TABLE `indieningsvereisten` ADD CONSTRAINT fk_indieningsvereisten_gen_toepasbare_regel FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- Generalization to toepasbare_regel

ALTER TABLE `maatregelen` ADD CONSTRAINT fk_maatregelen_gen_toepasbare_regel FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- Generalization to toepasbare_regel

ALTER TABLE `kp_tpsbr_rgl_lct` ADD CONSTRAINT fk_kp_tpsbr_rgl_lct_1 FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- toepasbare_regel (many-to-many junction, Connector_ID: 11441)

ALTER TABLE `kp_tpsbr_rgl_lct` ADD CONSTRAINT fk_kp_tpsbr_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11441)

ALTER TABLE `kp_tpsbr_rgl_jrdsch_rgl` ADD CONSTRAINT fk_kp_tpsbr_rgl_jrdsch_rgl_1 FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- toepasbare_regel (many-to-many junction, Connector_ID: 11455)

ALTER TABLE `kp_tpsbr_rgl_jrdsch_rgl` ADD CONSTRAINT fk_kp_tpsbr_rgl_jrdsch_rgl_2 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11455)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_2 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_1 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `uitvoeringsregel` ADD CONSTRAINT fk_uitvoeringsregel_bevat FOREIGN KEY (`bevat_toepasbare_regel_bestand_id`) REFERENCES `toepasbare_regel_bestand` (`toepasbare_regel_bestand_id`);
-- bevat (1 to 0..*, Connector_ID: 11438)

ALTER TABLE `toepasbare_regel` ADD CONSTRAINT fk_toepasbare_regel_heeft FOREIGN KEY (`heeft_toepasbare_regel_bestand_id`) REFERENCES `toepasbare_regel_bestand` (`toepasbare_regel_bestand_id`);
-- heeft (0..* to 1, Connector_ID: 11439)

ALTER TABLE `uitvoeringsregel` ADD CONSTRAINT fk_uitvoeringsregel_heeft FOREIGN KEY (`heeft_toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- heeft (1 to 0..*, Connector_ID: 11440)

ALTER TABLE `toepasbare_regel` ADD CONSTRAINT fk_toepasbare_regel_betreft FOREIGN KEY (`betreft_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- betreft (0..* to 1, Connector_ID: 11467)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_bovenliggende_activiteit FOREIGN KEY (`bovenliggende_activiteit_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- bovenliggende_activiteit (1 to 0..1, Connector_ID: 11469)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_gerelateerde_activiteit FOREIGN KEY (`gerelateerde_activiteit_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- gerelateerde_activiteit (1 to 0..1, Connector_ID: 11470)

