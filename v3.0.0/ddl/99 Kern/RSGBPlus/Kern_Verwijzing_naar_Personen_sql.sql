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

CREATE TABLE `ingezetene` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_europees_kiesrecht` BOOLEAN,
    `aanduiding_uitgesloten_kiesrecht` BOOLEAN,
    `datum_verkrijging_verblijfstitel` DATE,
    `datum_verlies_verblijfstitel` DATE,
    `indicatie_blokkering` VARCHAR(1),
    `indicatie_curateleregister` VARCHAR(1),
    `indicatie_gezag_minderjarige` VARCHAR(1)
) ENGINE=InnoDB;

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `ingezetene` ADD CONSTRAINT fk_ingezetene_gen_ingeschreven_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`natuurlijk_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

