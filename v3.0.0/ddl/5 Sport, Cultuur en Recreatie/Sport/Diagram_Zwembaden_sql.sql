CREATE TABLE `factuur` (
    `factuur_id` INT PRIMARY KEY,
    `betaalbaar_per` DATE,
    `betaaltermijn` INT,
    `code` VARCHAR(40),
    `datum_factuur` DATE,
    `factuurbedrag_btw` DECIMAL(10,2),
    `factuurbedrag_exclusief_btw` DECIMAL(10,2),
    `factuurstatus` TEXT,
    `geaccordeerd_op` DATE,
    `geexporteerd_op` DATE,
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `gebruikstype` (
    `gebruikstype_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `gebruikssoort` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `is_deel_van_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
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

CREATE TABLE `roosteractiviteit` (
    `roosteractiviteit_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `duur` INT,
    `eind_datum_tijd` DATETIME,
    `herhalingspatroon` VARCHAR(200),
    `omschrijving` TEXT,
    `start_datum_tijd` DATETIME,
    `status` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `sportlocatie` (
    `sportlocatie_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `rooster` (
    `rooster_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `indicatie_herhalend` BOOLEAN,
    `omschrijving` TEXT,
    `status` VARCHAR(80),
    `wordt_onderhouden_door_organisatorische_eenheid_id` INT
) ENGINE=InnoDB;

CREATE TABLE `afnemer` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE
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
    `rechtspersoon_id` INT PRIMARY KEY,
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

CREATE TABLE `sportvereniging` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `aantal_norm_teams` DECIMAL(18,6),
    `adres` VARCHAR(255),
    `binnensport` BOOLEAN,
    `buitensport` BOOLEAN,
    `email` VARCHAR(80),
    `ledenaantal` INT,
    `naam` VARCHAR(200),
    `type_sport` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `sportpark` (
    `sportlocatie_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `zwembadgebouw` (
    `zwembadgebouw_id` INT PRIMARY KEY,
    `ligt_op_sportlocatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rstr_rstrctvtt` (
    `kp_rstr_rstrctvtt_id` INT PRIMARY KEY,
    `rooster_id` INT,
    `roosteractiviteit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rstr_sprtlct` (
    `kp_rstr_sprtlct_id` INT PRIMARY KEY,
    `rooster_id` INT,
    `sportlocatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `gebruik` (
    `gebruik_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `is_van_gebruikstype_id` INT,
    `wordt_afgenomen_door_afnemer_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_sprtvrngng_sprtlct` (
    `kp_sprtvrngng_sprtlct_id` INT PRIMARY KEY,
    `sportvereniging_id` INT,
    `sportlocatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `zwembad` (
    `zwembad_id` INT PRIMARY KEY,
    `aantal_banen` INT,
    `breedte` DECIMAL(18,6),
    `diepte_maximaal` DECIMAL(18,6),
    `diepte_minimaal` DECIMAL(18,6),
    `indicatie_beweegbare_bodem` BOOLEAN,
    `indicatie_buitenbad` BOOLEAN,
    `is_onderdeel_van_zwembadgebouw_id` INT,
    `lengte` DECIMAL(18,6),
    `ligt_op_sportlocatie_id` INT,
    `naam` VARCHAR(200),
    `soort` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `kp_gbrk_fctr` (
    `kp_gbrk_fctr_id` INT PRIMARY KEY,
    `gebruik_id` INT,
    `factuur_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_gbrk_sprtlct` (
    `kp_gbrk_sprtlct_id` INT PRIMARY KEY,
    `gebruik_id` INT,
    `sportlocatie_id` INT
) ENGINE=InnoDB;

ALTER TABLE `sportpark` ADD CONSTRAINT fk_sportpark_gen_sportlocatie FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- Generalization to sportlocatie

ALTER TABLE `sportvereniging` ADD CONSTRAINT fk_sportvereniging_gen_niet_natuurlijk_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `afnemer` ADD CONSTRAINT fk_afnemer_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_sprtvrngng_sprtlct` ADD CONSTRAINT fk_kp_sprtvrngng_sprtlct_1 FOREIGN KEY (`sportvereniging_id`) REFERENCES `sportvereniging` (`rechtspersoon_id`);
-- sportvereniging (many-to-many junction, Connector_ID: 12019)

ALTER TABLE `kp_sprtvrngng_sprtlct` ADD CONSTRAINT fk_kp_sprtvrngng_sprtlct_2 FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- sportlocatie (many-to-many junction, Connector_ID: 12019)

ALTER TABLE `kp_rstr_sprtlct` ADD CONSTRAINT fk_kp_rstr_sprtlct_1 FOREIGN KEY (`rooster_id`) REFERENCES `rooster` (`rooster_id`);
-- rooster (many-to-many junction, Connector_ID: 12328)

ALTER TABLE `kp_rstr_sprtlct` ADD CONSTRAINT fk_kp_rstr_sprtlct_2 FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- sportlocatie (many-to-many junction, Connector_ID: 12328)

ALTER TABLE `kp_gbrk_sprtlct` ADD CONSTRAINT fk_kp_gbrk_sprtlct_1 FOREIGN KEY (`gebruik_id`) REFERENCES `gebruik` (`gebruik_id`);
-- gebruik (many-to-many junction, Connector_ID: 12330)

ALTER TABLE `kp_gbrk_sprtlct` ADD CONSTRAINT fk_kp_gbrk_sprtlct_2 FOREIGN KEY (`sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- sportlocatie (many-to-many junction, Connector_ID: 12330)

ALTER TABLE `kp_gbrk_fctr` ADD CONSTRAINT fk_kp_gbrk_fctr_1 FOREIGN KEY (`gebruik_id`) REFERENCES `gebruik` (`gebruik_id`);
-- gebruik (many-to-many junction, Connector_ID: 12331)

ALTER TABLE `kp_gbrk_fctr` ADD CONSTRAINT fk_kp_gbrk_fctr_2 FOREIGN KEY (`factuur_id`) REFERENCES `factuur` (`factuur_id`);
-- factuur (many-to-many junction, Connector_ID: 12331)

ALTER TABLE `kp_rstr_rstrctvtt` ADD CONSTRAINT fk_kp_rstr_rstrctvtt_1 FOREIGN KEY (`rooster_id`) REFERENCES `rooster` (`rooster_id`);
-- rooster (many-to-many junction, Connector_ID: 12335)

ALTER TABLE `kp_rstr_rstrctvtt` ADD CONSTRAINT fk_kp_rstr_rstrctvtt_2 FOREIGN KEY (`roosteractiviteit_id`) REFERENCES `roosteractiviteit` (`roosteractiviteit_id`);
-- roosteractiviteit (many-to-many junction, Connector_ID: 12335)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `zwembad` ADD CONSTRAINT fk_zwembad_is_onderdeel_van FOREIGN KEY (`is_onderdeel_van_zwembadgebouw_id`) REFERENCES `zwembadgebouw` (`zwembadgebouw_id`);
-- is_onderdeel_van (1..* to 0..1, Connector_ID: 12325)

ALTER TABLE `zwembadgebouw` ADD CONSTRAINT fk_zwembadgebouw_ligt_op FOREIGN KEY (`ligt_op_sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- ligt_op (0..* to 1, Connector_ID: 12326)

ALTER TABLE `rooster` ADD CONSTRAINT fk_rooster_wordt_onderhouden_door FOREIGN KEY (`wordt_onderhouden_door_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- wordt_onderhouden_door (0..* to 0..1, Connector_ID: 12327)

ALTER TABLE `gebruik` ADD CONSTRAINT fk_gebruik_is_van FOREIGN KEY (`is_van_gebruikstype_id`) REFERENCES `gebruikstype` (`gebruikstype_id`);
-- is_van (0..* to 1, Connector_ID: 12329)

ALTER TABLE `gebruik` ADD CONSTRAINT fk_gebruik_wordt_afgenomen_door FOREIGN KEY (`wordt_afgenomen_door_afnemer_id`) REFERENCES `afnemer` (`rechtspersoon_id`);
-- wordt_afgenomen_door (0..* to 1, Connector_ID: 12332)

ALTER TABLE `zwembad` ADD CONSTRAINT fk_zwembad_ligt_op FOREIGN KEY (`ligt_op_sportlocatie_id`) REFERENCES `sportlocatie` (`sportlocatie_id`);
-- ligt_op (0..* to 1, Connector_ID: 12336)

