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

CREATE TABLE `ingezetene` (
    `ingeschreven_persoon_id` INT PRIMARY KEY,
    `aanduiding_europees_kiesrecht` BOOLEAN,
    `aanduiding_uitgesloten_kiesrecht` BOOLEAN,
    `datum_verkrijging_verblijfstitel` DATE,
    `datum_verlies_verblijfstitel` DATE,
    `indicatie_blokkering` VARCHAR(1),
    `indicatie_curateleregister` VARCHAR(1),
    `indicatie_gezag_minderjarige` VARCHAR(1)
) ENGINE=InnoDB;

CREATE TABLE `reisdocument` (
    `reisdocument_id` INT PRIMARY KEY,
    `aanduiding_inhouding_vermissing` VARCHAR(255),
    `autoriteit_van_afgifte` VARCHAR(255),
    `datum_einde_geldigheid_document` DATE,
    `datum_ingang_document` DATE,
    `datum_inhouding_of_vermissing` DATE,
    `datum_uitgifte` DATE,
    `is_verstrekt_aan_ingeschreven_persoon_id` INT,
    `reisdocumentnummer` VARCHAR(9),
    `soort` VARCHAR(255)
) ENGINE=InnoDB;

ALTER TABLE `ingezetene` ADD CONSTRAINT fk_ingezetene_gen_ingeschreven_persoon FOREIGN KEY (`ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `reisdocument` ADD CONSTRAINT fk_reisdocument_is_verstrekt_aan FOREIGN KEY (`is_verstrekt_aan_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- is_verstrekt_aan (1 to 0..*, Connector_ID: 10947)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

