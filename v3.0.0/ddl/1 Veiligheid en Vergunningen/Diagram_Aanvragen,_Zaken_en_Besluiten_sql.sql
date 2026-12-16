CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `afgehandeld` BOOLEAN,
    `categorie` VARCHAR(200),
    `categoriecode` VARCHAR(80),
    `datum_aanmaak` DATE,
    `datum_afhandeling` DATE,
    `datum_begin_status` DATE,
    `datum_eerste_reactie` DATETIME,
    `datum_einde_status` DATE,
    `datum_norm_afhandeling` DATETIME,
    `hoofdcategorie` VARCHAR(80),
    `hoofdcategoriecode` VARCHAR(80),
    `identificatie` VARCHAR(40),
    `indicatie_hoge_prioriteit` BOOLEAN,
    `kanaal` VARCHAR(80),
    `onderwerp` VARCHAR(200),
    `onderwerpcode` VARCHAR(80),
    `resultaat` VARCHAR(80),
    `soort` VARCHAR(80),
    `status` VARCHAR(80),
    `statuscode` VARCHAR(80),
    `status_volgorde` VARCHAR(80),
    `subcategorie` VARCHAR(200),
    `subcategoriecode` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `vom_aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `activiteiten` VARCHAR(500),
    `adres` VARCHAR(500),
    `bagid` VARCHAR(255),
    `dossiernummer` VARCHAR(200),
    `intaketype` VARCHAR(80),
    `intern_nummer` VARCHAR(80),
    `kadastrale_aanduiding` VARCHAR(30),
    `kenmerk` VARCHAR(80),
    `locatie` GEOMETRY,
    `locatie_omschrijving` VARCHAR(300),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `zaak` (
    `zaak_id` INT PRIMARY KEY,
    `archiefnominatie` VARCHAR(1),
    `datum_einde` DATE,
    `datum_einde_gepland` DATE,
    `datum_einde_uiterlijke_afdoening` DATE,
    `datum_laatste_betaling` DATE,
    `datum_publicatie` DATE,
    `datum_registratie` DATE,
    `datum_start` DATE,
    `datum_vernietiging_dossier` DATE,
    `duur_verlenging` INT,
    `heeft_betrekking_op_andere_zaak_id` INT,
    `indicatie_betaling` VARCHAR(12),
    `indicatie_deelzaken` BOOLEAN,
    `indicatie_opschorting` VARCHAR(1),
    `is_deelzaak_van_zaak_id` INT,
    `kan_leiden_tot_aanvraag_of_melding_id` INT,
    `leges` VARCHAR(100),
    `omschrijving` VARCHAR(80),
    `omschrijving_resultaat` VARCHAR(80),
    `reden_opschorting` VARCHAR(200),
    `reden_verlenging` VARCHAR(200),
    `toelichting` VARCHAR(1000),
    `toelichting_resultaat` VARCHAR(1000),
    `vertrouwelijkheid` VARCHAR(40),
    `zaakidentificatie` VARCHAR(40),
    `zaakniveau` INT
) ENGINE=InnoDB;

CREATE TABLE `besluit` (
    `besluit_id` INT PRIMARY KEY,
    `besluitidentificatie` VARCHAR(50),
    `besluittoelichting` VARCHAR(1000),
    `datum_besluit` DATE,
    `datum_publicatie` DATE,
    `datum_start` DATE,
    `datum_uiterlijke_reactie` DATE,
    `datum_verval` DATE,
    `datum_verzending` DATE,
    `is_uitkomst_van_zaak_id` INT,
    `omschrijving` VARCHAR(200),
    `reden_verval` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `object` (
    `object_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `betreft_zaak_id` INT,
    `domein` VARCHAR(200),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(50),
    `indicatie_risico` BOOLEAN,
    `is_besluit_id` INT,
    `kadastrale_aanduiding` VARCHAR(30),
    `naam` VARCHAR(200),
    `objecttype` VARCHAR(3),
    `toelichting` TEXT
) ENGINE=InnoDB;

ALTER TABLE `vom_aanvraag_of_melding` ADD CONSTRAINT fk_vom_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `object` ADD CONSTRAINT fk_object_betreft FOREIGN KEY (`betreft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- betreft (0..1 to 1, Connector_ID: 11041)

ALTER TABLE `object` ADD CONSTRAINT fk_object_is FOREIGN KEY (`is_besluit_id`) REFERENCES `besluit` (`besluit_id`);
-- IS (0..1 to 1.., Connector_ID: 11070)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_uitkomst_van FOREIGN KEY (`is_uitkomst_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_uitkomst_van (0..* to 1, Connector_ID: 11072)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

