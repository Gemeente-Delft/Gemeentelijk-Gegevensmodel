CREATE TABLE `enum_huishoudenssoort_enum` (
    `enum_huishoudenssoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_huishoudenssoort_enum` (`enum_huishoudenssoort_enum_id`, value) VALUES
    (1, 'INSTITUTIONEEL_HUISHOUDEN'),
    (2, 'PARTICULIER_HUISHOUDEN');

CREATE TABLE `enum_schuldensoort_enum` (
    `enum_schuldensoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_schuldensoort_enum` (`enum_schuldensoort_enum_id`, value) VALUES
    (1, 'NUTS'),
    (2, 'OVERIG'),
    (3, 'PUBLIEK'),
    (4, 'ZORG');

CREATE TABLE `enum_woningbezit_enum` (
    `enum_woningbezit_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_woningbezit_enum` (`enum_woningbezit_enum_id`, value) VALUES
    (1, 'EIGEN_WONING'),
    (2, 'HUURWONING'),
    (3, 'HUURWONING_GEEN_HUURTOESLAG'),
    (4, 'HUURWONING_WEL_HUURTOESLAG');

CREATE TABLE `ondernemer` (
    `ondernemer_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `startdatum` DATE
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

CREATE TABLE `huishouden` (
    `huishouden_id` INT PRIMARY KEY,
    `soort_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `woningbezit` (
    `woningbezit_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `soort_enum_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `schuldeiser` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `peildatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `maakt_onderdeel_uit_van_huishouden_id` INT,
    `wettelijke_vertegenwoordiging` VARCHAR(80)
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
    `maakt_onderdeel_uit_van_huishouden_id` INT,
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `leefsituatie` (
    `leefsituatie_id` INT PRIMARY KEY,
    `datum_geldig_tot` DATE,
    `datum_geldig_vanaf` DATE,
    `heeft_financiele_situatie_client_id` INT,
    `is_ondernemer_id` INT
) ENGINE=InnoDB;

CREATE TABLE `schuldhulptraject` (
    `schuldhulptraject_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `heeft_traject_client_id` INT,
    `omschrijving` TEXT,
    `startdatum` DATE,
    `toekenningsdatum` DATE,
    `totaal_schuldbedrag_bij_aanvang_schuld` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `inkomen` (
    `inkomen_id` INT PRIMARY KEY,
    `bruto_bedrag` DECIMAL(10,2),
    `einddatum` DATE,
    `heeft_leefsituatie_id` INT,
    `inkomenscategorie` INT,
    `inkomstenbron` INT,
    `netto_bedrag` DECIMAL(10,2),
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `kp_lfstt_wnngbzt` (
    `kp_lfstt_wnngbzt_id` INT PRIMARY KEY,
    `leefsituatie_id` INT,
    `woningbezit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `partner` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `datum_tot` DATE,
    `datum_vanaf` DATE,
    `getrouwd_of_geregistreerd_partner` BOOLEAN,
    `heeft_leefsituatie_id` INT,
    `samenwonend` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `schuld` (
    `schuld_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `heeft_schuldhulptraject_id` INT,
    `peildatum` DATE,
    `schuldsoort_enum_id` INT,
    `schuld_bij_schuldeiser_id` INT,
    `zakelijke_schuld` BOOLEAN
) ENGINE=InnoDB;

ALTER TABLE `partner` ADD CONSTRAINT fk_partner_gen_natuurlijk_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `schuldeiser` ADD CONSTRAINT fk_schuldeiser_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_lfstt_wnngbzt` ADD CONSTRAINT fk_kp_lfstt_wnngbzt_1 FOREIGN KEY (`leefsituatie_id`) REFERENCES `leefsituatie` (`leefsituatie_id`);
-- leefsituatie (many-to-many junction, Connector_ID: 11778)

ALTER TABLE `kp_lfstt_wnngbzt` ADD CONSTRAINT fk_kp_lfstt_wnngbzt_2 FOREIGN KEY (`woningbezit_id`) REFERENCES `woningbezit` (`woningbezit_id`);
-- woningbezit (many-to-many junction, Connector_ID: 11778)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_maakt_onderdeel_uit_van FOREIGN KEY (`maakt_onderdeel_uit_van_huishouden_id`) REFERENCES `huishouden` (`huishouden_id`);
-- maakt_onderdeel_uit_van (1..* to 0..1, Connector_ID: 11726)

ALTER TABLE `client` ADD CONSTRAINT fk_client_maakt_onderdeel_uit_van FOREIGN KEY (`maakt_onderdeel_uit_van_huishouden_id`) REFERENCES `huishouden` (`huishouden_id`);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11740)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_heeft_traject FOREIGN KEY (`heeft_traject_client_id`) REFERENCES `client` (`client_id`);
-- heeft_traject (0..* to 1..2, Connector_ID: 11759)

ALTER TABLE `schuld` ADD CONSTRAINT fk_schuld_heeft FOREIGN KEY (`heeft_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- heeft (1 to 0..*, Connector_ID: 11764)

ALTER TABLE `schuld` ADD CONSTRAINT fk_schuld_schuld_bij FOREIGN KEY (`schuld_bij_schuldeiser_id`) REFERENCES `schuldeiser` (`rechtspersoon_id`);
-- schuld_bij (0..* to 1, Connector_ID: 11765)

ALTER TABLE `leefsituatie` ADD CONSTRAINT fk_leefsituatie_heeft_financiele_situatie FOREIGN KEY (`heeft_financiele_situatie_client_id`) REFERENCES `client` (`client_id`);
-- heeft_financiele_situatie (1 to 0..*, Connector_ID: 11775)

ALTER TABLE `leefsituatie` ADD CONSTRAINT fk_leefsituatie_is FOREIGN KEY (`is_ondernemer_id`) REFERENCES `ondernemer` (`ondernemer_id`);
-- IS (1 to 0..1, Connector_ID: 11777)

ALTER TABLE `partner` ADD CONSTRAINT fk_partner_heeft FOREIGN KEY (`heeft_leefsituatie_id`) REFERENCES `leefsituatie` (`leefsituatie_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11779)

ALTER TABLE `inkomen` ADD CONSTRAINT fk_inkomen_heeft FOREIGN KEY (`heeft_leefsituatie_id`) REFERENCES `leefsituatie` (`leefsituatie_id`);
-- heeft (1 to 0..*, Connector_ID: 11782)

ALTER TABLE `schuld` ADD CONSTRAINT fk_schuld_schuldsoort_enum_id FOREIGN KEY (`schuldsoort_enum_id`) REFERENCES `enum_schuldensoort_enum` (`enum_schuldensoort_enum_id`);
-- schuldsoort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `woningbezit` ADD CONSTRAINT fk_woningbezit_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_woningbezit_enum` (`enum_woningbezit_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `huishouden` ADD CONSTRAINT fk_huishouden_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_huishoudenssoort_enum` (`enum_huishoudenssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

