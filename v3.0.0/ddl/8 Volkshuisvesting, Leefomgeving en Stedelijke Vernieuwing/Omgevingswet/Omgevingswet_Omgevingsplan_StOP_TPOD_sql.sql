CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `hoogte` INT,
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `omgevingsdocument` (
    `omgevingsdocument_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `thema` (
    `thema_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `subthema_thema_id` INT
) ENGINE=InnoDB;

CREATE TABLE `regeltekst` (
    `regeltekst_id` INT PRIMARY KEY,
    `bevat_omgevingsdocument_id` INT,
    `identificatie` VARCHAR(200),
    `is_gerelateerd_regeltekst_id` INT,
    `omschrijving` TEXT,
    `tekst` TEXT,
    `werkingsgebied_regeltekst_id` INT
) ENGINE=InnoDB;

CREATE TABLE `juridische_regel` (
    `juridische_regel_id` INT PRIMARY KEY,
    `datum_bekend` DATE,
    `datum_einde_geldigheid` DATE,
    `datum_in_werking` DATE,
    `datum_start` DATE,
    `is_opgenomen_in_regeltekst_id` INT,
    `omschrijving` TEXT,
    `regeltekst` VARCHAR(200),
    `thema` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_rgltkst_lct` (
    `kp_rgltkst_lct_id` INT PRIMARY KEY,
    `regeltekst_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rgltkst_thm` (
    `kp_rgltkst_thm_id` INT PRIMARY KEY,
    `regeltekst_id` INT,
    `thema_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_lct` (
    `kp_jrdsch_rgl_lct_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_thm` (
    `kp_jrdsch_rgl_thm_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `thema_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_thm` ADD CONSTRAINT fk_kp_jrdsch_rgl_thm_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11457)

ALTER TABLE `kp_jrdsch_rgl_thm` ADD CONSTRAINT fk_kp_jrdsch_rgl_thm_2 FOREIGN KEY (`thema_id`) REFERENCES `thema` (`thema_id`);
-- thema (many-to-many junction, Connector_ID: 11457)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_1 FOREIGN KEY (`regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- regeltekst (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `kp_rgltkst_thm` ADD CONSTRAINT fk_kp_rgltkst_thm_1 FOREIGN KEY (`regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- regeltekst (many-to-many junction, Connector_ID: 11476)

ALTER TABLE `kp_rgltkst_thm` ADD CONSTRAINT fk_kp_rgltkst_thm_2 FOREIGN KEY (`thema_id`) REFERENCES `thema` (`thema_id`);
-- thema (many-to-many junction, Connector_ID: 11476)

ALTER TABLE `thema` ADD CONSTRAINT fk_thema_subthema FOREIGN KEY (`subthema_thema_id`) REFERENCES `thema` (`thema_id`);
-- subthema (0..1 to 0..*, Connector_ID: 11445)

ALTER TABLE `juridische_regel` ADD CONSTRAINT fk_juridische_regel_is_opgenomen_in FOREIGN KEY (`is_opgenomen_in_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- is_opgenomen_in (1..* to 1, Connector_ID: 11471)

ALTER TABLE `regeltekst` ADD CONSTRAINT fk_regeltekst_is_gerelateerd FOREIGN KEY (`is_gerelateerd_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- is_gerelateerd (0..1 to 0..*, Connector_ID: 11473)

ALTER TABLE `regeltekst` ADD CONSTRAINT fk_regeltekst_werkingsgebied FOREIGN KEY (`werkingsgebied_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- werkingsgebied (0..1 to 0..*, Connector_ID: 11475)

ALTER TABLE `regeltekst` ADD CONSTRAINT fk_regeltekst_bevat FOREIGN KEY (`bevat_omgevingsdocument_id`) REFERENCES `omgevingsdocument` (`omgevingsdocument_id`);
-- bevat (1 to 1..*, Connector_ID: 11477)

