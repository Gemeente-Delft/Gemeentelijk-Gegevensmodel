CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `heeft_als_hoofdadres_nummeraanduiding_id` INT,
    `identificatie` TEXT,
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `boolean_enum` (
    `boolean_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `boolean_enum` (`boolean_enum_id`, value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `maatschappelijke_activiteit` (
    `maatschappelijke_activiteit_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_correspondentie` VARCHAR(100),
    `datum_aanvang` DATE,
    `datum_einde_geldig` DATE,
    `datum_faillisement` DATE,
    `heeft_als_eigenaar_rechtspersoon_id` INT,
    `indicatie_economisch_actief_enum_id` INT,
    `is_functionaris_van_natuurlijk_persoon_id` INT,
    `kvk_nummer` VARCHAR(8),
    `rechtsvorm` VARCHAR(100),
    `rsin` VARCHAR(10),
    `statutaire_naam` VARCHAR(100),
    `telefoonnummer` VARCHAR(20),
    `url` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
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
    `indicatie_afscherming_persoonsgegevens_enum_id` INT,
    `indicatie_overleden_enum_id` INT,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `niet_natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_uitschrijving` DATE,
    `datum_voortzetting` DATE,
    `faxnummer` VARCHAR(20),
    `ingeschreven_enum_id` INT,
    `in_oprichting_enum_id` INT,
    `kvk_nummer` VARCHAR(8),
    `nnpid` INT,
    `rechtsvorm_enum_id` INT,
    `rsin_nummer` VARCHAR(8),
    `statutaire_naam` VARCHAR(500),
    `statutaire_zetel` VARCHAR(40),
    `website_url` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `nummeraanduiding` (
    `nummeraanduiding_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `einde_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `heeft_als_nevenadres_adresseerbaar_object_id` INT,
    `huisletter` VARCHAR(1),
    `huisnummer` INT,
    `huisnummertoevoeging` VARCHAR(4),
    `identificatie` TEXT,
    `postcode` VARCHAR(6),
    `status` VARCHAR(255),
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `rechtspersoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(149),
    `adres_correspondentie` VARCHAR(100),
    `emailadres` VARCHAR(80),
    `faxnummer` VARCHAR(20),
    `identificatie` VARCHAR(17),
    `kvk_nummer` VARCHAR(20),
    `naam` VARCHAR(200),
    `rechtsvorm` VARCHAR(100),
    `rekeningnummer` VARCHAR(34),
    `telefoonnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `sbi_activiteit` (
    `sbi_activiteit_id` INT PRIMARY KEY,
    `datum_einde_sbi_activiteit` DATE,
    `datum_ingang_sbi_activiteit` DATE,
    `hoofdniveau` VARCHAR(60),
    `hoofdniveau_omschrijving` VARCHAR(100),
    `naam_activiteit` VARCHAR(60),
    `sbi_code` VARCHAR(10),
    `sbi_groep` VARCHAR(10),
    `sbi_groep_omschrijving` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `sbi_activiteit_vestiging` (
    `sbi_activiteit_vestiging_id` INT PRIMARY KEY,
    `indicatie_hoofdactiviteit` VARCHAR(100),
    `sbi_code` VARCHAR(50),
    `vestiging_id` INT
) ENGINE=InnoDB;

CREATE TABLE `soort_rechtsvorm_enum` (
    `soort_rechtsvorm_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_rechtsvorm_enum` (`soort_rechtsvorm_enum_id`, value) VALUES
    (1, 'BESLOTEN_VENNOOTSCHAP'),
    (2, 'COMMANDITAIRE_VENNOOTSCHAP'),
    (3, 'COOPERATIE_EUROPEES_ECONOMISCHE_SAMENWERKING'),
    (4, 'EUROPESE_COOPERATIEVE_VENNOOTSCHAP'),
    (5, 'EUROPESE_NAAMLOZE_VENNOOTSCHAP'),
    (6, 'KAPITAALVENNOOTSCHAP_BINNEN_EER'),
    (7, 'KAPITAALVENNOOTSCHAP_BUITEN_EER'),
    (8, 'KERKELIJKE_ORGANISATIE'),
    (9, 'LEEG'),
    (10, 'MAATSCHAP'),
    (11, 'NAAMLOZE_VENNOOTSCHAP'),
    (12, 'ONBEKEND'),
    (13, 'ONDERLINGE_WAARBORG_MAATSCHAPPIJ'),
    (14, 'OVERIGE_BUITENLANDSE_RECHTSPERSOON_VENNOOTSCHAP'),
    (15, 'OVERIG_PRIVAATRECHTELIJKE_RECHTSPERSOON'),
    (16, 'PUBLIEKRECHTELIJKE_RECHTSPERSOON'),
    (17, 'REDERIJ'),
    (18, 'STICHTING'),
    (19, 'VENNOOTSCHAP_ONDER_FIRMA'),
    (20, 'VERENIGING'),
    (21, 'VERENIGING_VAN_EIGENAARS');

CREATE TABLE `vestiging` (
    `vestiging_id` INT PRIMARY KEY,
    `commerciele_vestiging_enum_id` INT,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_voortzetting` DATE,
    `fulltime_werkzame_mannen` INT,
    `fulltime_werkzame_vrouwen` INT,
    `handelsnaam` VARCHAR(625),
    `heeft_als_locatie_adres_nummeraanduiding_id` INT,
    `heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id` INT,
    `heeft_nevenlocatie_in_of_op_adresseerbaar_object_id` INT,
    `heeft_niet_natuurlijk_persoon_id` INT,
    `is_hoofdvestiging_van_maatschappelijke_activiteit_id` INT,
    `parttime_werkzame_mannen` INT,
    `parttime_werkzame_vrouwen` INT,
    `toevoeging_adres` VARCHAR(100),
    `totaal_werkzame_personen` INT,
    `uitoefening_van_activiteiten_maatschappelijke_activiteit_id` INT,
    `verkorte_naam` VARCHAR(45),
    `vestigingsnummer` VARCHAR(12)
) ENGINE=InnoDB;

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `sbi_activiteit_vestiging` ADD CONSTRAINT fk_sbi_activiteit_vestiging_vestiging FOREIGN KEY (`vestiging_id`) REFERENCES `vestiging` (`vestiging_id`);
-- unnamed (1 to 1..*, Connector_ID: 10907)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft FOREIGN KEY (`heeft_niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- heeft (1 to 0..*, Connector_ID: 10921)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_is_hoofdvestiging_van FOREIGN KEY (`is_hoofdvestiging_van_maatschappelijke_activiteit_id`) REFERENCES `maatschappelijke_activiteit` (`maatschappelijke_activiteit_id`);
-- is_hoofdvestiging_van (0..1 to 0..1, Connector_ID: 10939)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_uitoefening_van_activiteiten FOREIGN KEY (`uitoefening_van_activiteiten_maatschappelijke_activiteit_id`) REFERENCES `maatschappelijke_activiteit` (`maatschappelijke_activiteit_id`);
-- uitoefening_van_activiteiten (0..* to 1, Connector_ID: 10940)

ALTER TABLE `maatschappelijke_activiteit` ADD CONSTRAINT fk_maatschappelijke_activiteit_heeft_als_eigenaar FOREIGN KEY (`heeft_als_eigenaar_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- heeft_als_eigenaar (0..1 to 1, Connector_ID: 10941)

ALTER TABLE `maatschappelijke_activiteit` ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY (`is_functionaris_van_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY (`heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY (`heeft_nevenlocatie_in_of_op_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (`heeft_als_nevenadres_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (`heeft_als_hoofdadres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY (`heeft_als_locatie_adres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `maatschappelijke_activiteit` ADD CONSTRAINT fk_mtschppljk_activiteit_indicatie_economisch_actief_enum_id FOREIGN KEY (`indicatie_economisch_actief_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_economisch_actief_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_prsnsggvns_enum_id FOREIGN KEY (`indicatie_afscherming_persoonsgegevens_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY (`indicatie_overleden_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_ingeschreven_enum_id FOREIGN KEY (`ingeschreven_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- ingeschreven_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_in_oprichting_enum_id FOREIGN KEY (`in_oprichting_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- in_oprichting_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_rechtsvorm_enum_id FOREIGN KEY (`rechtsvorm_enum_id`) REFERENCES `soort_rechtsvorm_enum` (`soort_rechtsvorm_enum_id`);
-- rechtsvorm_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_commerciele_vestiging_enum_id FOREIGN KEY (`commerciele_vestiging_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- commerciele_vestiging_enum_id (1 to 1, Connector_ID: enum_ref)

