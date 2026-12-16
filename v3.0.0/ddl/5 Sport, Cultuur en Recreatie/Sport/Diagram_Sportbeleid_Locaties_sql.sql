CREATE TABLE `overig_benoemd_terrein` (
    `overig_benoemd_terrein_id` INT PRIMARY KEY,
    `gebruiksdoel_overig_benoemd_terrein` VARCHAR(255),
    `overig_benoemd_terrein_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `sportlocatie` (
    `sportlocatie_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `verblijfsobject` (
    `verblijfsobject_id` INT PRIMARY KEY,
    `aantal_kamers` INT,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `gebruiksdoel` VARCHAR(255),
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `ontsluiting_verdieping` VARCHAR(255),
    `oppervlakte` INT,
    `soort_woonobject` VARCHAR(255),
    `status` VARCHAR(255),
    `toegang_bouwlaag` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `wijk` (
    `wijk_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `versie` INT,
    `wijkcode` VARCHAR(2),
    `wijknaam` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `sportpark` (
    `sportlocatie_id` INT PRIMARY KEY,
    `ligt_op_overig_benoemd_terrein_id` INT
) ENGINE=InnoDB;

CREATE TABLE `binnenlocatie` (
    `sportlocatie_id` INT PRIMARY KEY,
    `adres` VARCHAR(255),
    `bedient_wijk_id` INT,
    `bouwjaar` INT,
    `gemeentelijk` BOOLEAN,
    `geschatte_kosten_per_jaar` DECIMAL(10,2),
    `gymzaal` BOOLEAN,
    `is_gevestigd_in_verblijfsobject_id` INT,
    `klokuren_onderwijs` DECIMAL(18,6),
    `klokuren_verenigingen` DECIMAL(18,6),
    `locatie` GEOMETRY,
    `onderhoudsniveau` VARCHAR(80),
    `onderhoudsstatus` INT,
    `sporthal` BOOLEAN,
    `vloeroppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `veld` (
    `veld_id` INT PRIMARY KEY,
    `heeft_sportpark_id` INT,
    `ligt_op_overig_benoemd_terrein_id` INT,
    `naam` VARCHAR(200)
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
    `inspectierapport_binnenlocatie_id` INT,
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

ALTER TABLE `binnenlocatie` ADD CONSTRAINT fk_binnenlocatie_gen_sportlocatie FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- Generalization to sportlocatie

ALTER TABLE `sportpark` ADD CONSTRAINT fk_sportpark_gen_sportlocatie FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- Generalization to sportlocatie

ALTER TABLE `document` ADD CONSTRAINT fk_document_inspectierapport FOREIGN KEY (`inspectierapport_binnenlocatie_id`) REFERENCES `binnenlocatie` (`sportlocatie_id`);
-- inspectierapport (0..1 to 0..*, Connector_ID: 10893)

ALTER TABLE `veld` ADD CONSTRAINT fk_veld_ligt_op FOREIGN KEY (`ligt_op_overig_benoemd_terrein_id`) REFERENCES `overig_benoemd_terrein` (`overig_benoemd_terrein_id`);
-- ligt_op (0..1 to 1, Connector_ID: 12014)

ALTER TABLE `sportpark` ADD CONSTRAINT fk_sportpark_ligt_op FOREIGN KEY (`ligt_op_overig_benoemd_terrein_id`) REFERENCES `overig_benoemd_terrein` (`overig_benoemd_terrein_id`);
-- ligt_op (0..1 to 1, Connector_ID: 12016)

ALTER TABLE `veld` ADD CONSTRAINT fk_veld_heeft FOREIGN KEY (`heeft_sportpark_id`) REFERENCES `sportpark` (`sportlocatie_id`);
-- heeft (0..1 to 0..*, Connector_ID: 12017)

ALTER TABLE `binnenlocatie` ADD CONSTRAINT fk_binnenlocatie_bedient FOREIGN KEY (`bedient_wijk_id`) REFERENCES `wijk` (`wijk_id`);
-- bedient (0..* to 1, Connector_ID: 12025)

ALTER TABLE `binnenlocatie` ADD CONSTRAINT fk_binnenlocatie_is_gevestigd_in FOREIGN KEY (`is_gevestigd_in_verblijfsobject_id`) REFERENCES `verblijfsobject` (`verblijfsobject_id`);
-- is_gevestigd_in (0..* to 0..1, Connector_ID: 12026)

