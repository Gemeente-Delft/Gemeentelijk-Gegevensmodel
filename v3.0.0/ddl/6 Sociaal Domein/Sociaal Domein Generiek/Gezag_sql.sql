CREATE TABLE `gerechtelijke_uitspraak` (
    `gerechtelijke_uitspraak_id` INT PRIMARY KEY
) ENGINE=InnoDB;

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

CREATE TABLE `client` (
    `ingeschreven_persoon_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `gezagsverhouding` (
    `gezagsverhouding_id` INT PRIMARY KEY,
    `basis_van_gerechtelijke_uitspraak_id` INT,
    `betreft_ingeschreven_persoon_id` INT,
    `einddatum` DATE,
    `gezaghebbende_ingeschreven_persoon_id` INT,
    `gezaghebbende_niet_natuurlijk_persoon_id` INT,
    `indicatie_curateleregister` INT,
    `indicatie_gezag_minderjarige` INT,
    `ingangsdatum` DATE
) ENGINE=InnoDB;

ALTER TABLE `client` ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY (`ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE `gezagsverhouding` ADD CONSTRAINT fk_gezagsverhouding_gezaghebbende FOREIGN KEY (`gezaghebbende_niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- gezaghebbende (0..1 to 0..*, Connector_ID: 11730)

ALTER TABLE `gezagsverhouding` ADD CONSTRAINT fk_gezagsverhouding_gezaghebbende_2 FOREIGN KEY (`gezaghebbende_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- gezaghebbende (0..1 to 0..*, Connector_ID: 11731)

ALTER TABLE `gezagsverhouding` ADD CONSTRAINT fk_gezagsverhouding_betreft FOREIGN KEY (`betreft_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- betreft (0..2 to 1, Connector_ID: 11732)

ALTER TABLE `gezagsverhouding` ADD CONSTRAINT fk_gezagsverhouding_basis_van FOREIGN KEY (`basis_van_gerechtelijke_uitspraak_id`) REFERENCES `gerechtelijke_uitspraak` (`gerechtelijke_uitspraak_id`);
-- basis_van (0..1 to 0..*, Connector_ID: 11733)

