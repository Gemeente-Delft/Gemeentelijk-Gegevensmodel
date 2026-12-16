CREATE TABLE `energielabel_enum` (
    `energielabel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `energielabel_enum` (`energielabel_enum_id`, value) VALUES
    (1, 'A'),
    (2, 'B'),
    (3, 'C'),
    (4, 'D'),
    (5, 'E'),
    (6, 'F');

CREATE TABLE `natuurlijk_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat` VARCHAR(255),
    `anummer` VARCHAR(20),
    `bijzonder_nederlanderschap` VARCHAR(50),
    `burgerservicenummer` VARCHAR(9),
    `datum_geboorte` CHAR(8),
    `datum_overlijden` CHAR(8),
    `geboorteland` VARCHAR(255),
    `geboorteplaats` VARCHAR(200),
    `geslachtsaanduiding` VARCHAR(1),
    `geslachtsnaam` VARCHAR(200),
    `geslachtsnaam_aanschrijving` VARCHAR(200),
    `handlichting` VARCHAR(50),
    `indicatie_afscherming_persoonsgegevens` BOOLEAN,
    `indicatie_overleden` BOOLEAN,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `niet_natuurlijk_persoon` (
    `niet_natuurlijk_persoon_id` INT PRIMARY KEY,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_uitschrijving` DATE,
    `datum_voortzetting` DATE,
    `faxnummer` VARCHAR(20),
    `ingeschreven` BOOLEAN,
    `in_oprichting` BOOLEAN,
    `kvk_nummer` VARCHAR(8),
    `nnpid` INT,
    `rechtsvorm` VARCHAR(255),
    `rsin_nummer` VARCHAR(8),
    `statutaire_naam` VARCHAR(500),
    `statutaire_zetel` VARCHAR(40),
    `website_url` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `oppervlakte_woning_enum` (
    `oppervlakte_woning_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `oppervlakte_woning_enum` (`oppervlakte_woning_enum_id`, value) VALUES
    (1, '100_124_M2'),
    (2, '125_149_M2'),
    (3, '150_EN_GROTER'),
    (4, '15_49_M2'),
    (5, '50_74_M2'),
    (6, '75_99_M2'),
    (7, 'KLEINER_DAN_15_M2');

CREATE TABLE `programma` (
    `programma_id` INT PRIMARY KEY,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `projectleider` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `projectontwikkelaar` (
    `niet_natuurlijk_persoon_id` INT PRIMARY KEY,
    `adres` VARCHAR(200),
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `plan` (
    `plan_id` INT PRIMARY KEY,
    `70_procent_verkocht` BOOLEAN,
    `aardgasloos` BOOLEAN,
    `bestemming_goedgekeurd` BOOLEAN,
    `binnen_programma_programma_id` INT,
    `eerste_oplevering` DATE,
    `eigendom_gemeente` BOOLEAN,
    `gebiedstransformatie` BOOLEAN,
    `intentie` BOOLEAN,
    `is_projectleider_van_projectleider_id` INT,
    `laatste_oplevering` DATE,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(40),
    `onherroepelijk` BOOLEAN,
    `percelen` GEOMETRY,
    `startbouw` DATE,
    `start_verkoop` DATE
) ENGINE=InnoDB;

CREATE TABLE `gebouw` (
    `gebouw_id` INT PRIMARY KEY,
    `aantal` INT,
    `aantal_adressen` INT,
    `aantal_kamers` INT,
    `aardgasloos` BOOLEAN,
    `bestaat_uit_plan_id` INT,
    `duurzaam` BOOLEAN,
    `energielabel_enum_id` INT,
    `natuurinclusief` BOOLEAN,
    `oppervlakte_enum_id` INT,
    `regenwater` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `kp_prjctntwkklr_pln` (
    `kp_prjctntwkklr_pln_id` INT PRIMARY KEY,
    `projectontwikkelaar_id` INT,
    `plan_id` INT
) ENGINE=InnoDB;

CREATE TABLE `omgevingsvergunning` (
    `omgevingsvergunning_id` INT PRIMARY KEY,
    `betrekking_op_plan_id` INT
) ENGINE=InnoDB;

CREATE TABLE `huurwoningen` (
    `gebouw_id` INT PRIMARY KEY,
    `huurprijs` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `koopwoningen` (
    `gebouw_id` INT PRIMARY KEY,
    `koopprijs` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `studentenwoningen` (
    `gebouw_id` INT PRIMARY KEY,
    `huurprijs` DECIMAL(10,2),
    `zelfstandig` BOOLEAN
) ENGINE=InnoDB;

ALTER TABLE `huurwoningen` ADD CONSTRAINT fk_huurwoningen_gen_gebouw FOREIGN KEY (`gebouw_id`) REFERENCES `gebouw` (`gebouw_id`);
-- Generalization to gebouw

ALTER TABLE `koopwoningen` ADD CONSTRAINT fk_koopwoningen_gen_gebouw FOREIGN KEY (`gebouw_id`) REFERENCES `gebouw` (`gebouw_id`);
-- Generalization to gebouw

ALTER TABLE `projectleider` ADD CONSTRAINT fk_projectleider_gen_natuurlijk_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `projectontwikkelaar` ADD CONSTRAINT fk_projectontwikkelaar_gen_niet_natuurlijk_persoon FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE `studentenwoningen` ADD CONSTRAINT fk_studentenwoningen_gen_gebouw FOREIGN KEY (`gebouw_id`) REFERENCES `gebouw` (`gebouw_id`);
-- Generalization to gebouw

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_prjctntwkklr_pln` ADD CONSTRAINT fk_kp_prjctntwkklr_pln_1 FOREIGN KEY (`projectontwikkelaar_id`) REFERENCES `projectontwikkelaar` (`niet_natuurlijk_persoon_id`);
-- projectontwikkelaar (many-to-many junction, Connector_ID: 11504)

ALTER TABLE `kp_prjctntwkklr_pln` ADD CONSTRAINT fk_kp_prjctntwkklr_pln_2 FOREIGN KEY (`plan_id`) REFERENCES `plan` (`plan_id`);
-- plan (many-to-many junction, Connector_ID: 11504)

ALTER TABLE `plan` ADD CONSTRAINT fk_plan_is_projectleider_van FOREIGN KEY (`is_projectleider_van_projectleider_id`) REFERENCES `projectleider` (`natuurlijk_persoon_id`);
-- is_projectleider_van (0..1 to 0..*, Connector_ID: 11502)

ALTER TABLE `plan` ADD CONSTRAINT fk_plan_binnen_programma FOREIGN KEY (`binnen_programma_programma_id`) REFERENCES `programma` (`programma_id`);
-- binnen_programma (0..1 to 0..*, Connector_ID: 11503)

ALTER TABLE `gebouw` ADD CONSTRAINT fk_gebouw_bestaat_uit FOREIGN KEY (`bestaat_uit_plan_id`) REFERENCES `plan` (`plan_id`);
-- bestaat_uit (1 to 1..*, Connector_ID: 11507)

ALTER TABLE `omgevingsvergunning` ADD CONSTRAINT fk_omgevingsvergunning_betrekking_op FOREIGN KEY (`betrekking_op_plan_id`) REFERENCES `plan` (`plan_id`);
-- betrekking_op (0..* to 0..1, Connector_ID: 11515)

ALTER TABLE `gebouw` ADD CONSTRAINT fk_gebouw_energielabel_enum_id FOREIGN KEY (`energielabel_enum_id`) REFERENCES `energielabel_enum` (`energielabel_enum_id`);
-- energielabel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `gebouw` ADD CONSTRAINT fk_gebouw_oppervlakte_enum_id FOREIGN KEY (`oppervlakte_enum_id`) REFERENCES `oppervlakte_woning_enum` (`oppervlakte_woning_enum_id`);
-- oppervlakte_enum_id (1 to 1, Connector_ID: enum_ref)

