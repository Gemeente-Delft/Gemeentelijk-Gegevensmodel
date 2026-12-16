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

CREATE TABLE `werkgelegenheid` (
    `werkgelegenheid_id` INT PRIMARY KEY,
    `aantal_fulltime_mannen` INT,
    `aantal_fulltime_vrouwen` INT,
    `aantal_parttime_mannen` INT,
    `aantal_parttime_vrouwen` INT,
    `grootteklasse` VARCHAR(2)
) ENGINE=InnoDB;

CREATE TABLE `maatschappelijke_activiteit` (
    `maatschappelijke_activiteit_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_correspondentie` VARCHAR(100),
    `datum_aanvang` DATE,
    `datum_einde_geldig` DATE,
    `datum_faillisement` DATE,
    `indicatie_economisch_actief` BOOLEAN,
    `is_functionaris_van_natuurlijk_persoon_id` INT,
    `kvk_nummer` VARCHAR(8),
    `rechtsvorm` VARCHAR(100),
    `rsin` VARCHAR(10),
    `statutaire_naam` VARCHAR(100),
    `telefoonnummer` VARCHAR(20),
    `url` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `vestiging` (
    `vestiging_id` INT PRIMARY KEY,
    `commerciele_vestiging` BOOLEAN,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_voortzetting` DATE,
    `fulltime_werkzame_mannen` INT,
    `fulltime_werkzame_vrouwen` INT,
    `handelsnaam` VARCHAR(625),
    `heeft_niet_natuurlijk_persoon_id` INT,
    `heeft_werkgelegenheid_id` INT,
    `is_hoofdvestiging_van_maatschappelijke_activiteit_id` INT,
    `parttime_werkzame_mannen` INT,
    `parttime_werkzame_vrouwen` INT,
    `toevoeging_adres` VARCHAR(100),
    `totaal_werkzame_personen` INT,
    `uitoefening_van_activiteiten_maatschappelijke_activiteit_id` INT,
    `verkorte_naam` VARCHAR(45),
    `vestigingsnummer` VARCHAR(12)
) ENGINE=InnoDB;

CREATE TABLE `contact` (
    `contact_id` INT PRIMARY KEY,
    `bij_vestiging_id` INT,
    `contactsoort` VARCHAR(80),
    `datum` DATE,
    `tekst` TEXT
) ENGINE=InnoDB;

CREATE TABLE `hotel` (
    `vestiging_id` INT PRIMARY KEY,
    `aantal_kamers` INT
) ENGINE=InnoDB;

CREATE TABLE `verkooppunt` (
    `vestiging_id` INT PRIMARY KEY,
    `winkelformule` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `kp_cntct_ntrljkprsn` (
    `kp_cntct_ntrljkprsn_id` INT PRIMARY KEY,
    `contact_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `hotelbezoek` (
    `hotelbezoek_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_hotel_id` INT
) ENGINE=InnoDB;

ALTER TABLE `hotel` ADD CONSTRAINT fk_hotel_gen_vestiging FOREIGN KEY (`vestiging_id`) REFERENCES `vestiging` (`vestiging_id`);
-- Generalization to vestiging

ALTER TABLE `verkooppunt` ADD CONSTRAINT fk_verkooppunt_gen_vestiging FOREIGN KEY (`vestiging_id`) REFERENCES `vestiging` (`vestiging_id`);
-- Generalization to vestiging

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_cntct_ntrljkprsn` ADD CONSTRAINT fk_kp_cntct_ntrljkprsn_1 FOREIGN KEY (`contact_id`) REFERENCES `contact` (`contact_id`);
-- contact (many-to-many junction, Connector_ID: 12189)

ALTER TABLE `kp_cntct_ntrljkprsn` ADD CONSTRAINT fk_kp_cntct_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 12189)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft FOREIGN KEY (`heeft_niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- heeft (1 to 0..*, Connector_ID: 10921)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_is_hoofdvestiging_van FOREIGN KEY (`is_hoofdvestiging_van_maatschappelijke_activiteit_id`) REFERENCES `maatschappelijke_activiteit` (`maatschappelijke_activiteit_id`);
-- is_hoofdvestiging_van (0..1 to 0..1, Connector_ID: 10939)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_uitoefening_van_activiteiten FOREIGN KEY (`uitoefening_van_activiteiten_maatschappelijke_activiteit_id`) REFERENCES `maatschappelijke_activiteit` (`maatschappelijke_activiteit_id`);
-- uitoefening_van_activiteiten (0..* to 1, Connector_ID: 10940)

ALTER TABLE `maatschappelijke_activiteit` ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY (`is_functionaris_van_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE `vestiging` ADD CONSTRAINT fk_vestiging_heeft_2 FOREIGN KEY (`heeft_werkgelegenheid_id`) REFERENCES `werkgelegenheid` (`werkgelegenheid_id`);
-- heeft (1 to 0..1, Connector_ID: 12184)

ALTER TABLE `hotelbezoek` ADD CONSTRAINT fk_hotelbezoek_heeft FOREIGN KEY (`heeft_hotel_id`) REFERENCES `hotel` (`vestiging_id`);
-- heeft (1 to 0..*, Connector_ID: 12186)

ALTER TABLE `contact` ADD CONSTRAINT fk_contact_bij FOREIGN KEY (`bij_vestiging_id`) REFERENCES `vestiging` (`vestiging_id`);
-- bij (0..* to 0..1, Connector_ID: 12188)

