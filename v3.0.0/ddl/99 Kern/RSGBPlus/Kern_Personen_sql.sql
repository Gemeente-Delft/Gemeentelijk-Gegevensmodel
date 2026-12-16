CREATE TABLE `adres_buitenland` (
    `adres_buitenland_id` INT PRIMARY KEY,
    `adresregel_buitenland1` VARCHAR(50),
    `adresregel_buitenland2` VARCHAR(50),
    `adresregel_buitenland3` VARCHAR(50),
    `datum_aanvang_adres_buitenland` DATE,
    `datum_inschrijving_gemeente` DATE,
    `datum_vestiging_nederland` DATE,
    `gemeente_van_inschrijving` VARCHAR(100),
    `land_adres_buitenland` VARCHAR(50),
    `land_waarvandaan_ingeschreven` VARCHAR(50),
    `omschrijving_van_de_aangifte_adreshouding` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `huishouden` (
    `huishouden_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_huishouden` CHAR(8),
    `datum_einde_geldigheid_huishouden` CHAR(8),
    `huishoudengrootte` INT,
    `huishoudennummer` BIGINT,
    `huishoudensoort` INT
) ENGINE=InnoDB;

CREATE TABLE `verblijfstitel` (
    `verblijfstitel_id` INT PRIMARY KEY,
    `aanduiding_verblijfstitel` VARCHAR(30),
    `datum_begin_geldigheid_verblijfstitel` DATE,
    `datum_begin` DATE,
    `datum_einde` DATE,
    `datum_opname` DATE,
    `verblijfstitel_code` VARCHAR(30)
) ENGINE=InnoDB;

CREATE TABLE `rechtspersoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(149),
    `adres_correspondentie` VARCHAR(100),
    `emailadres` VARCHAR(80),
    `faxnummer` VARCHAR(20),
    `heeft_adres_buitenland_id` INT,
    `identificatie` VARCHAR(17),
    `kvk_nummer` VARCHAR(20),
    `naam` VARCHAR(200),
    `rechtsvorm` VARCHAR(100),
    `rekeningnummer` VARCHAR(34),
    `telefoonnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `ingeschreven_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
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
    `heeft_huishouden_id` INT,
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
    `rechtspersoon_id` INT PRIMARY KEY,
    `aanduiding_europees_kiesrecht` BOOLEAN,
    `aanduiding_uitgesloten_kiesrecht` BOOLEAN,
    `datum_verkrijging_verblijfstitel` DATE,
    `datum_verlies_verblijfstitel` DATE,
    `heeft_verblijfstitel_id` INT,
    `indicatie_blokkering` VARCHAR(1),
    `indicatie_curateleregister` VARCHAR(1),
    `indicatie_gezag_minderjarige` VARCHAR(1)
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
    `datumeinde` DATE,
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

CREATE TABLE `nationaliteit` (
    `nationaliteit_id` INT PRIMARY KEY,
    `buitenlandse_nationaliteit` BOOLEAN,
    `datum_einde_geldigheid` DATE,
    `datum_ingang_geldigheid` DATE,
    `datum_opnamen` DATE,
    `datum_verlies_nationaliteit` DATE,
    `heeft_natuurlijk_persoon_id` INT,
    `nationaliteitcode` VARCHAR(5),
    `omschrijving` VARCHAR(80),
    `reden_verkrijging_nl_nationaliteit` VARCHAR(100),
    `reden_verlies_nl_nationaliteit` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `ingezetene` ADD CONSTRAINT fk_ingezetene_gen_ingeschreven_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `ingezetene` ADD CONSTRAINT fk_ingezetene_heeft FOREIGN KEY (`heeft_verblijfstitel_id`) REFERENCES `verblijfstitel` (`verblijfstitel_id`);
-- heeft (0..* to 0..1, Connector_ID: 10945)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_heeft FOREIGN KEY (`heeft_huishouden_id`) REFERENCES `huishouden` (`huishouden_id`);
-- heeft (0..1 to 1..*, Connector_ID: 10963)

ALTER TABLE `nationaliteit` ADD CONSTRAINT fk_nationaliteit_heeft FOREIGN KEY (`heeft_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- heeft (1 to 1..*, Connector_ID: 10971)

ALTER TABLE `rechtspersoon` ADD CONSTRAINT fk_rechtspersoon_heeft FOREIGN KEY (`heeft_adres_buitenland_id`) REFERENCES `adres_buitenland` (`adres_buitenland_id`);
-- heeft (1 to 0..1, Connector_ID: 10973)

