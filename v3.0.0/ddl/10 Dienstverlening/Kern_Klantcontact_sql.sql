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

CREATE TABLE `soorten_klantcontact_enum` (
    `soorten_klantcontact_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soorten_klantcontact_enum` (`soorten_klantcontact_enum_id`, value) VALUES
    (1, 'BALIE'),
    (2, 'BRIEF'),
    (3, 'INTERNET'),
    (4, 'SELFSERVICELOKET'),
    (5, 'TELEFONISCH');

CREATE TABLE `vestiging_van_zaakbehandelende_organisatie` (
    `vestiging_van_zaakbehandelende_organisatie_id` INT PRIMARY KEY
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

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_betrekking_op_zaak_id` INT,
    `is_gevoerd_door_medewerker_id` INT,
    `kanaal` VARCHAR(20),
    `locatie_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `notitie` TEXT,
    `soort_enum_id` INT,
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_mdwrkr` (
    `kp_zk_mdwrkr_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `medewerker_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_locatie FOREIGN KEY (`locatie_vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- locatie (0..* to 0..1, Connector_ID: 11051)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY (`is_gevoerd_door_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `soorten_klantcontact_enum` (`soorten_klantcontact_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

