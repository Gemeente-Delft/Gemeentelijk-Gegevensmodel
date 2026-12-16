CREATE TABLE `artefactsoort` (
    `artefactsoort_id` INT PRIMARY KEY,
    `code` VARCHAR(8),
    `naam` VARCHAR(200),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `document` (
    `document_id` INT PRIMARY KEY,
    `datum_creatie_document` DATE,
    `datum_ontvangstdocument` DATE,
    `datum_verzending_document` DATE,
    `document_auteur` VARCHAR(200),
    `document_beschrijving` VARCHAR(1000),
    `document_identificatie` VARCHAR(40),
    `document_titel` VARCHAR(200),
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `kaart` (
    `kaart_id` INT PRIMARY KEY,
    `content` LONGBLOB,
    `naam` VARCHAR(200),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `locatie_punt` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `stelling` (
    `stelling_id` INT PRIMARY KEY,
    `inhoud` TEXT,
    `stellingcode` VARCHAR(2)
) ENGINE=InnoDB;

CREATE TABLE `project` (
    `project_id` INT PRIMARY KEY,
    `coordinaten` GEOMETRY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `jaar_tot` INT,
    `jaar_van` INT,
    `locatie` GEOMETRY,
    `naam` VARCHAR(80),
    `naamcode` VARCHAR(40),
    `project_cd` VARCHAR(40),
    `toponiem` VARCHAR(80),
    `trefwoorden` VARCHAR(250),
    `vastlegging_document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `magazijnlocatie` (
    `magazijnlocatie_id` INT PRIMARY KEY,
    `heeft_stelling_id` INT,
    `key` VARCHAR(20),
    `stelling` VARCHAR(8),
    `vaknummer` VARCHAR(8),
    `volgletter` VARCHAR(8)
) ENGINE=InnoDB;

CREATE TABLE `archeologiebesluit` (
    `archeologiebesluit_id` INT PRIMARY KEY,
    `heeft_project_id` INT
) ENGINE=InnoDB;

CREATE TABLE `boring` (
    `boring_id` INT PRIMARY KEY,
    `heeft_project_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_prjct_lct` (
    `kp_prjct_lct_id` INT PRIMARY KEY,
    `project_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `put` (
    `put_id` INT PRIMARY KEY,
    `heeft_project_id` INT,
    `key` VARCHAR(40),
    `project_cd` VARCHAR(40),
    `putnummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `vindplaats` (
    `vindplaats_id` INT PRIMARY KEY,
    `aard` VARCHAR(20),
    `begindatering` VARCHAR(40),
    `beschrijving` TEXT,
    `bibliografie` VARCHAR(200),
    `datering` VARCHAR(40),
    `depot` VARCHAR(40),
    `documentatie` VARCHAR(200),
    `einddatering` VARCHAR(40),
    `gemeente` VARCHAR(40),
    `hoort_bij_project_id` INT,
    `locatie` GEOMETRY,
    `mobilia` VARCHAR(40),
    `onderzoek` TEXT,
    `projectcode` VARCHAR(20),
    `vindplaats_omschrijving` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `magazijnplaatsing` (
    `magazijnplaatsing_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `datum_geplaatst` DATE,
    `herkomst` VARCHAR(250),
    `hoort_bij_project_id` INT,
    `key` VARCHAR(40),
    `key_doos` VARCHAR(40),
    `key_magazijnlocatie` VARCHAR(40),
    `project_cd` VARCHAR(40),
    `staat_op_magazijnlocatie_id` INT,
    `uitgeleend` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `kp_put_lct` (
    `kp_put_lct_id` INT PRIMARY KEY,
    `put_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `vlak` (
    `vlak_id` INT PRIMARY KEY,
    `diepte_tot` INT,
    `diepte_van` INT,
    `heeft_put_id` INT,
    `key` VARCHAR(40),
    `key_put` VARCHAR(40),
    `project_cd` VARCHAR(20),
    `putnummer` VARCHAR(20),
    `vlaknummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `doos` (
    `doos_id` INT PRIMARY KEY,
    `doosnummer` VARCHAR(40),
    `herkomst` VARCHAR(200),
    `inhoud` TEXT,
    `key` VARCHAR(40),
    `key_magazijnlocatie` VARCHAR(40),
    `project_cd` VARCHAR(40),
    `staat_op_magazijnlocatie_id` INT,
    `zit_in_magazijnplaatsing_id` INT
) ENGINE=InnoDB;

CREATE TABLE `spoor` (
    `spoor_id` INT PRIMARY KEY,
    `aard` VARCHAR(80),
    `beschrijving` TEXT,
    `datering` VARCHAR(20),
    `datum` DATE,
    `heeft_vlak_id` INT,
    `hoogte_boven` VARCHAR(20),
    `hoogte_onder` VARCHAR(20),
    `key` VARCHAR(40),
    `key_vlak` VARCHAR(40),
    `project_cd` VARCHAR(40),
    `putnummer` VARCHAR(40),
    `spoornummer` VARCHAR(40),
    `vlaknummer` VARCHAR(40),
    `vorm` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `vulling` (
    `vulling_id` INT PRIMARY KEY,
    `grondsoort` VARCHAR(80),
    `heeft_spoor_id` INT,
    `key` VARCHAR(40),
    `key_spoor` VARCHAR(40),
    `kleur` VARCHAR(80),
    `project_cd` VARCHAR(20),
    `putnummer` VARCHAR(20),
    `spoornummer` VARCHAR(20),
    `structuur` VARCHAR(80),
    `vlaknummer` VARCHAR(20),
    `vullingnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `vondst` (
    `vondst_id` INT PRIMARY KEY,
    `datum` DATE,
    `heeft_vulling_id` INT,
    `key` VARCHAR(40),
    `key_vulling` VARCHAR(40),
    `omschrijving` TEXT,
    `omstandigheden` TEXT,
    `project_cd` VARCHAR(20),
    `putnummer` VARCHAR(20),
    `spoornummer` VARCHAR(20),
    `vlaknummer` VARCHAR(20),
    `vondstnummer` VARCHAR(20),
    `vullingnummer` VARCHAR(20),
    `x_coordinaat` INT,
    `y_coordinaat` INT
) ENGINE=InnoDB;

CREATE TABLE `artefact` (
    `artefact_id` INT PRIMARY KEY,
    `artefectnummer` VARCHAR(20),
    `beschrijving` TEXT,
    `bevat_vondst_id` INT,
    `conserveren` BOOLEAN,
    `datering` VARCHAR(40),
    `datering_complex` VARCHAR(20),
    `determinatieniveau` VARCHAR(40),
    `dianummer` VARCHAR(200),
    `doosnummer` VARCHAR(40),
    `exposabel` BOOLEAN,
    `fotonummer` VARCHAR(200),
    `functie` VARCHAR(80),
    `herkomst` VARCHAR(80),
    `is_van_soort_artefactsoort_id` INT,
    `key` VARCHAR(40),
    `key_doos` VARCHAR(40),
    `key_magazijnplaatsing` VARCHAR(40),
    `key_put` VARCHAR(40),
    `key_vondst` VARCHAR(40),
    `literatuur` VARCHAR(200),
    `maten` VARCHAR(80),
    `naam` VARCHAR(40),
    `opmerkingen` TEXT,
    `origine` VARCHAR(80),
    `project_cd` VARCHAR(20),
    `putnummer` VARCHAR(20),
    `restauratie_wenselijk` BOOLEAN,
    `tekeningnummer` VARCHAR(200),
    `type` VARCHAR(80),
    `vindbaar_op_magazijnplaatsing_id` INT,
    `vondstnummer` VARCHAR(20),
    `zit_in_doos_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_prjct_lct` ADD CONSTRAINT fk_kp_prjct_lct_1 FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`);
-- project (many-to-many junction, Connector_ID: 12127)

ALTER TABLE `kp_prjct_lct` ADD CONSTRAINT fk_kp_prjct_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 12127)

ALTER TABLE `kp_put_lct` ADD CONSTRAINT fk_kp_put_lct_1 FOREIGN KEY (`put_id`) REFERENCES `put` (`put_id`);
-- put (many-to-many junction, Connector_ID: 12128)

ALTER TABLE `kp_put_lct` ADD CONSTRAINT fk_kp_put_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 12128)

ALTER TABLE `project` ADD CONSTRAINT fk_project_vastlegging FOREIGN KEY (`vastlegging_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging (None to None, Connector_ID: 10895)

ALTER TABLE `vondst` ADD CONSTRAINT fk_vondst_heeft FOREIGN KEY (`heeft_vulling_id`) REFERENCES `vulling` (`vulling_id`);
-- heeft (1 to 0..*, Connector_ID: 12118)

ALTER TABLE `spoor` ADD CONSTRAINT fk_spoor_heeft FOREIGN KEY (`heeft_vlak_id`) REFERENCES `vlak` (`vlak_id`);
-- heeft (1 to 0..*, Connector_ID: 12119)

ALTER TABLE `vulling` ADD CONSTRAINT fk_vulling_heeft FOREIGN KEY (`heeft_spoor_id`) REFERENCES `spoor` (`spoor_id`);
-- heeft (1 to 0..*, Connector_ID: 12120)

ALTER TABLE `vlak` ADD CONSTRAINT fk_vlak_heeft FOREIGN KEY (`heeft_put_id`) REFERENCES `put` (`put_id`);
-- heeft (1 to 0..*, Connector_ID: 12121)

ALTER TABLE `vindplaats` ADD CONSTRAINT fk_vindplaats_hoort_bij FOREIGN KEY (`hoort_bij_project_id`) REFERENCES `project` (`project_id`);
-- hoort_bij (0..1 to 1, Connector_ID: 12122)

ALTER TABLE `put` ADD CONSTRAINT fk_put_heeft FOREIGN KEY (`heeft_project_id`) REFERENCES `project` (`project_id`);
-- heeft (1 to 0..*, Connector_ID: 12123)

ALTER TABLE `magazijnplaatsing` ADD CONSTRAINT fk_magazijnplaatsing_hoort_bij FOREIGN KEY (`hoort_bij_project_id`) REFERENCES `project` (`project_id`);
-- hoort_bij (0..* to 0..1, Connector_ID: 12124)

ALTER TABLE `magazijnlocatie` ADD CONSTRAINT fk_magazijnlocatie_heeft FOREIGN KEY (`heeft_stelling_id`) REFERENCES `stelling` (`stelling_id`);
-- heeft (1 to 0..*, Connector_ID: 12125)

ALTER TABLE `magazijnplaatsing` ADD CONSTRAINT fk_magazijnplaatsing_staat_op FOREIGN KEY (`staat_op_magazijnlocatie_id`) REFERENCES `magazijnlocatie` (`magazijnlocatie_id`);
-- staat_op (0..* to 0..1, Connector_ID: 12126)

ALTER TABLE `doos` ADD CONSTRAINT fk_doos_zit_in FOREIGN KEY (`zit_in_magazijnplaatsing_id`) REFERENCES `magazijnplaatsing` (`magazijnplaatsing_id`);
-- zit_in (0..1 to 0..*, Connector_ID: 12129)

ALTER TABLE `doos` ADD CONSTRAINT fk_doos_staat_op FOREIGN KEY (`staat_op_magazijnlocatie_id`) REFERENCES `magazijnlocatie` (`magazijnlocatie_id`);
-- staat_op (0..* to 1, Connector_ID: 12130)

ALTER TABLE `boring` ADD CONSTRAINT fk_boring_heeft FOREIGN KEY (`heeft_project_id`) REFERENCES `project` (`project_id`);
-- heeft (1 to 0..*, Connector_ID: 12131)

ALTER TABLE `artefact` ADD CONSTRAINT fk_artefact_bevat FOREIGN KEY (`bevat_vondst_id`) REFERENCES `vondst` (`vondst_id`);
-- bevat (0..1 to 0..*, Connector_ID: 12132)

ALTER TABLE `artefact` ADD CONSTRAINT fk_artefact_is_van_soort FOREIGN KEY (`is_van_soort_artefactsoort_id`) REFERENCES `artefactsoort` (`artefactsoort_id`);
-- is_van_soort (0..* to 1, Connector_ID: 12133)

ALTER TABLE `artefact` ADD CONSTRAINT fk_artefact_zit_in FOREIGN KEY (`zit_in_doos_id`) REFERENCES `doos` (`doos_id`);
-- zit_in (0..* to 0..1, Connector_ID: 12134)

ALTER TABLE `artefact` ADD CONSTRAINT fk_artefact_vindbaar_op FOREIGN KEY (`vindbaar_op_magazijnplaatsing_id`) REFERENCES `magazijnplaatsing` (`magazijnplaatsing_id`);
-- vindbaar_op (0..* to 0..1, Connector_ID: 12135)

ALTER TABLE `archeologiebesluit` ADD CONSTRAINT fk_archeologiebesluit_heeft FOREIGN KEY (`heeft_project_id`) REFERENCES `project` (`project_id`);
-- heeft (1 to 0..*, Connector_ID: 12136)

