CREATE TABLE `ingeschreven_persoon` (
    `ingeschreven_persoon_id` INT PRIMARY KEY,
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

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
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

CREATE TABLE `leerling` (
    `ingeschreven_persoon_id` INT PRIMARY KEY,
    `kwetsbare_jongere` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `ouder_of_verzorger` (
    `ingeschreven_persoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `leerplichtambtenaar` (
    `medewerker_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `school` (
    `niet_natuurlijk_persoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

ALTER TABLE `leerplichtambtenaar` ADD CONSTRAINT fk_leerplichtambtenaar_gen_medewerker FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- Generalization to medewerker

ALTER TABLE `leerling` ADD CONSTRAINT fk_leerling_gen_ingeschreven_persoon FOREIGN KEY (`ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `ouder_of_verzorger` ADD CONSTRAINT fk_ouder_of_verzorger_gen_ingeschreven_persoon FOREIGN KEY (`ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `school` ADD CONSTRAINT fk_school_gen_niet_natuurlijk_persoon FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

