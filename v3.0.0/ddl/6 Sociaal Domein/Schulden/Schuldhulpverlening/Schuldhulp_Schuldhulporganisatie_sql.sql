CREATE TABLE `contactpersoon` (
    `contactpersoon_id` INT PRIMARY KEY,
    `email` TEXT,
    `functietitel` VARCHAR(200),
    `naam` VARCHAR(200),
    `telefoonnummer` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `enum_begeleidingssoort_enum` (
    `enum_begeleidingssoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_begeleidingssoort_enum` (`enum_begeleidingssoort_enum_id`, value) VALUES
    (1, 'BESCHERMINGSBEWIND'),
    (2, 'BUDGETBEGELEIDING'),
    (3, 'BUDGETBEHEER'),
    (4, 'BUDGETCOACHING'),
    (5, 'LANGE_TERMIJN_BEGELEIDING_DFD_');

CREATE TABLE `enum_oplossingssoort_enum` (
    `enum_oplossingssoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_oplossingssoort_enum` (`enum_oplossingssoort_enum_id`, value) VALUES
    (1, '0_AANBOD'),
    (2, 'BETALINGSREGELING'),
    (3, 'HERFINANCIERING'),
    (4, 'SANERINGSKREDIET'),
    (5, 'SCHULDBEMIDDELING');

CREATE TABLE `enum_schuldensoort_enum` (
    `enum_schuldensoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_schuldensoort_enum` (`enum_schuldensoort_enum_id`, value) VALUES
    (1, 'NUTS'),
    (2, 'OVERIG'),
    (3, 'PUBLIEK'),
    (4, 'ZORG');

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

CREATE TABLE `begeleidingssoort` (
    `begeleidingssoort_id` INT PRIMARY KEY,
    `soort_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `oplossingssoort` (
    `oplossingssoort_id` INT PRIMARY KEY,
    `soort_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `schuldhulporganisatie` (
    `niet_natuurlijk_persoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `oplossing` (
    `oplossing_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `soort_enum_id` INT,
    `soort_oplossingssoort_id` INT,
    `startdatum` DATE,
    `vtlb` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `kp_schldhlprgnst_bgldngssrt` (
    `kp_schldhlprgnst_bgldngssrt_id` INT PRIMARY KEY,
    `schuldhulporganisatie_id` INT,
    `begeleidingssoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_schldhlprgnst_cntctprsn` (
    `kp_schldhlprgnst_cntctprsn_id` INT PRIMARY KEY,
    `schuldhulporganisatie_id` INT,
    `contactpersoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_schldhlprgnst_oplssngssrt` (
    `kp_schldhlprgnst_oplssngssrt_id` INT PRIMARY KEY,
    `schuldhulporganisatie_id` INT,
    `oplossingssoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `schuldhulptraject` (
    `schuldhulptraject_id` INT PRIMARY KEY,
    `bevat_oplossing_id` INT,
    `einddatum` DATE,
    `omschrijving` TEXT,
    `startdatum` DATE,
    `toekenningsdatum` DATE,
    `totaal_schuldbedrag_bij_aanvang_schuld` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `begeleiding` (
    `begeleiding_id` INT PRIMARY KEY,
    `bevat_schuldhulptraject_id` INT,
    `einddatum` DATE,
    `soort_begeleidingssoort_id` INT,
    `soort_enum_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `kp_schldhlprgnst_schldhlptrjct` (
    `kp_schldhlprgnst_schldhlptrjct_id` INT PRIMARY KEY,
    `schuldhulporganisatie_id` INT,
    `schuldhulptraject_id` INT
) ENGINE=InnoDB;

ALTER TABLE `schuldhulporganisatie` ADD CONSTRAINT fk_schuldhulporganisatie_gen_niet_natuurlijk_persoon FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE `kp_schldhlprgnst_schldhlptrjct` ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_1 FOREIGN KEY (`schuldhulporganisatie_id`) REFERENCES `schuldhulporganisatie` (`niet_natuurlijk_persoon_id`);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11761)

ALTER TABLE `kp_schldhlprgnst_schldhlptrjct` ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_2 FOREIGN KEY (`schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- schuldhulptraject (many-to-many junction, Connector_ID: 11761)

ALTER TABLE `kp_schldhlprgnst_oplssngssrt` ADD CONSTRAINT fk_kp_schldhlprgnst_oplssngssrt_1 FOREIGN KEY (`schuldhulporganisatie_id`) REFERENCES `schuldhulporganisatie` (`niet_natuurlijk_persoon_id`);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11768)

ALTER TABLE `kp_schldhlprgnst_oplssngssrt` ADD CONSTRAINT fk_kp_schldhlprgnst_oplssngssrt_2 FOREIGN KEY (`oplossingssoort_id`) REFERENCES `oplossingssoort` (`oplossingssoort_id`);
-- oplossingssoort (many-to-many junction, Connector_ID: 11768)

ALTER TABLE `kp_schldhlprgnst_cntctprsn` ADD CONSTRAINT fk_kp_schldhlprgnst_cntctprsn_1 FOREIGN KEY (`schuldhulporganisatie_id`) REFERENCES `schuldhulporganisatie` (`niet_natuurlijk_persoon_id`);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11786)

ALTER TABLE `kp_schldhlprgnst_cntctprsn` ADD CONSTRAINT fk_kp_schldhlprgnst_cntctprsn_2 FOREIGN KEY (`contactpersoon_id`) REFERENCES `contactpersoon` (`contactpersoon_id`);
-- contactpersoon (many-to-many junction, Connector_ID: 11786)

ALTER TABLE `kp_schldhlprgnst_bgldngssrt` ADD CONSTRAINT fk_kp_schldhlprgnst_bgldngssrt_1 FOREIGN KEY (`schuldhulporganisatie_id`) REFERENCES `schuldhulporganisatie` (`niet_natuurlijk_persoon_id`);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11787)

ALTER TABLE `kp_schldhlprgnst_bgldngssrt` ADD CONSTRAINT fk_kp_schldhlprgnst_bgldngssrt_2 FOREIGN KEY (`begeleidingssoort_id`) REFERENCES `begeleidingssoort` (`begeleidingssoort_id`);
-- begeleidingssoort (many-to-many junction, Connector_ID: 11787)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat FOREIGN KEY (`bevat_oplossing_id`) REFERENCES `oplossing` (`oplossing_id`);
-- bevat (1 to 0..1, Connector_ID: 11770)

ALTER TABLE `oplossing` ADD CONSTRAINT fk_oplossing_soort FOREIGN KEY (`soort_oplossingssoort_id`) REFERENCES `oplossingssoort` (`oplossingssoort_id`);
-- soort (0..* to 1, Connector_ID: 11771)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_bevat FOREIGN KEY (`bevat_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- bevat (1 to 0..*, Connector_ID: 11790)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_soort FOREIGN KEY (`soort_begeleidingssoort_id`) REFERENCES `begeleidingssoort` (`begeleidingssoort_id`);
-- soort (0..* to 1, Connector_ID: 11793)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_begeleidingssoort_enum` (`enum_begeleidingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `begeleidingssoort` ADD CONSTRAINT fk_begeleidingssoort_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_begeleidingssoort_enum` (`enum_begeleidingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `oplossing` ADD CONSTRAINT fk_oplossing_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_oplossingssoort_enum` (`enum_oplossingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `oplossingssoort` ADD CONSTRAINT fk_oplossingssoort_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_oplossingssoort_enum` (`enum_oplossingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

