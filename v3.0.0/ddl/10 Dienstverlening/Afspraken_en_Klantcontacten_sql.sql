CREATE TABLE `afspraakstatus` (
    `afspraakstatus_id` INT PRIMARY KEY,
    `status` VARCHAR(40)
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

CREATE TABLE `product_of_dienst` (
    `product_of_dienst_id` INT PRIMARY KEY,
    `afhandeltijd` INT,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `telefoononderwerp` (
    `telefoononderwerp_id` INT PRIMARY KEY,
    `onderwerp` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `telefoonstatus` (
    `telefoonstatus_id` INT PRIMARY KEY,
    `contact_connection_state` VARCHAR(20),
    `status` VARCHAR(20)
) ENGINE=InnoDB;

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

CREATE TABLE `telefoontje` (
    `telefoontje_id` INT PRIMARY KEY,
    `afhandeltijd_na_gesprek` INT,
    `delta_isdn_connectie` INT,
    `eindtijd` DATETIME,
    `heeft_telefoononderwerp_id` INT,
    `heeft_telefoonstatus_id` INT,
    `starttijd` DATETIME,
    `totale_on_hold_tijd` INT,
    `totale_spreektijd` INT,
    `totale_tijdsduur` INT,
    `totale_wachttijd` INT,
    `track_id` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_mdwrkr` (
    `kp_zk_mdwrkr_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_betrekking_op_zaak_id` INT,
    `heeft_telefoononderwerp_id` INT,
    `is_gevoerd_door_medewerker_id` INT,
    `kanaal` VARCHAR(20),
    `locatie_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `mondt_uit_in_telefoontje_id` INT,
    `notitie` TEXT,
    `soort` VARCHAR(255),
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `balieafspraak` (
    `balieafspraak_id` INT PRIMARY KEY,
    `eindtijd_gepland` DATETIME,
    `heeft_afspraakstatus_id` INT,
    `heeft_betrekking_op_zaak_id` INT,
    `locatie_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `met_medewerker_id` INT,
    `mondt_uit_in_klantcontact_id` INT,
    `notitie` TEXT,
    `starttijd_gepland` DATETIME,
    `tijd_aangemaakt` DATETIME,
    `tijdsduur_gepland` INT,
    `toelichting` TEXT,
    `wachttijd_na_start_afspraak` INT,
    `wachttijd_totaal` INT,
    `wachttijd_voor_start_afspraak` INT,
    `werkelijke_tijdsduur` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_klntcntct_prdctfdnst` (
    `kp_klntcntct_prdctfdnst_id` INT PRIMARY KEY,
    `klantcontact_id` INT,
    `product_of_dienst_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_blfsprk_prdctfdnst` (
    `kp_blfsprk_prdctfdnst_id` INT PRIMARY KEY,
    `balieafspraak_id` INT,
    `product_of_dienst_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY (`klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_blfsprk_prdctfdnst` ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY (`balieafspraak_id`) REFERENCES `balieafspraak` (`balieafspraak_id`);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE `kp_blfsprk_prdctfdnst` ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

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

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY (`mondt_uit_in_telefoontje_id`) REFERENCES `telefoontje` (`telefoontje_id`);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE `telefoontje` ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY (`heeft_telefoonstatus_id`) REFERENCES `telefoonstatus` (`telefoonstatus_id`);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE `telefoontje` ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY (`heeft_telefoononderwerp_id`) REFERENCES `telefoononderwerp` (`telefoononderwerp_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY (`heeft_telefoononderwerp_id`) REFERENCES `telefoononderwerp` (`telefoononderwerp_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_locatie FOREIGN KEY (`locatie_vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- locatie (0..* to 0..1, Connector_ID: 11158)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11160)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_met FOREIGN KEY (`met_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- met (0..* to 0..1, Connector_ID: 11161)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY (`mondt_uit_in_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY (`heeft_afspraakstatus_id`) REFERENCES `afspraakstatus` (`afspraakstatus_id`);
-- heeft (0..* to 1, Connector_ID: 11163)

