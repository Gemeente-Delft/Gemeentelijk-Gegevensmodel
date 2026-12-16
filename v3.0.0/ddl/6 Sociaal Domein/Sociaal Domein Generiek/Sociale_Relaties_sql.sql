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

CREATE TABLE `sociale_groep` (
    `sociale_groep_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `startdatum` DATE,
    `typering` TEXT
) ENGINE=InnoDB;

CREATE TABLE `sociale_relatie` (
    `sociale_relatie_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `startdatum` DATE,
    `typering` TEXT
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `ingeschreven_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `adres_herkomst` VARCHAR(1),
    `anummer` VARCHAR(20),
    `beschrijving_locatie` VARCHAR(200),
    `buitenlands_reisdocument` VARCHAR(80),
    `burgerlijke_staat` INT,
    `datum_begin_geldigheid_verblijfplaats` DATE,
    `datum_einde_geldigheid_verblijfsplaats` DATE,
    `datum_inschrijving_gemeente` DATE,
    `datum_opschorting_bijhouding` DATE,
    `datum_vertrek_uit_nederland` CHAR(8),
    `datum_vestiging_nederland` CHAR(8),
    `gemeente_van_inschrijving` VARCHAR(80),
    `gezinsrelatie` VARCHAR(255),
    `indicatie_geheim` BOOLEAN,
    `ingezetene` BOOLEAN,
    `land_waarnaar_vertrokken` VARCHAR(255),
    `land_waarvandaan_ingeschreven` VARCHAR(255),
    `ouder1` VARCHAR(40),
    `ouder2` VARCHAR(40),
    `ouder_1_ingeschreven_persoon_id` INT,
    `ouder_2_ingeschreven_persoon_id` INT,
    `partner_id` VARCHAR(40),
    `reden_einde_bewoning` VARCHAR(200),
    `reden_opschorting_bijhouding` VARCHAR(200),
    `signalering_reisdocument` BOOLEAN,
    `verblijfstitel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_ntrljkprsn_scl_grp` (
    `kp_ntrljkprsn_scl_grp_id` INT PRIMARY KEY,
    `natuurlijk_persoon_id` INT,
    `sociale_groep_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_scl_rlt_ntrljkprsn` (
    `kp_scl_rlt_ntrljkprsn_id` INT PRIMARY KEY,
    `sociale_relatie_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

ALTER TABLE `client` ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `kp_scl_rlt_ntrljkprsn` ADD CONSTRAINT fk_kp_scl_rlt_ntrljkprsn_1 FOREIGN KEY (`sociale_relatie_id`) REFERENCES `sociale_relatie` (`sociale_relatie_id`);
-- sociale_relatie (many-to-many junction, Connector_ID: 11717)

ALTER TABLE `kp_scl_rlt_ntrljkprsn` ADD CONSTRAINT fk_kp_scl_rlt_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11717)

ALTER TABLE `kp_ntrljkprsn_scl_grp` ADD CONSTRAINT fk_kp_ntrljkprsn_scl_grp_1 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11718)

ALTER TABLE `kp_ntrljkprsn_scl_grp` ADD CONSTRAINT fk_kp_ntrljkprsn_scl_grp_2 FOREIGN KEY (`sociale_groep_id`) REFERENCES `sociale_groep` (`sociale_groep_id`);
-- sociale_groep (many-to-many junction, Connector_ID: 11718)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

