CREATE TABLE `aanvraagdata` (
    `aanvraagdata_id` INT PRIMARY KEY,
    `data` TEXT,
    `heeft_data_aanvraag_of_melding_id` INT,
    `is_conform_formuliersoortveld_id` INT,
    `veld` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `aanvraag_met_formuliersoort_id` INT,
    `afgehandeld` BOOLEAN,
    `behandelaar_medewerker_id` INT,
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
    `kan_leiden_tot_klantcontact_id` INT,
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

CREATE TABLE `betaling` (
    `betaling_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datumtijd` DATETIME,
    `heeft_betaling_zaak_id` INT,
    `omschrijving` VARCHAR(200),
    `valuta` VARCHAR(3)
) ENGINE=InnoDB;

CREATE TABLE `document` (
    `document_id` INT PRIMARY KEY,
    `datum_creatie_document` DATE,
    `datum_ontvangstdocument` DATE,
    `datum_verzending_document` DATE,
    `document_auteur` VARCHAR(200),
    `document_beschrijving` VARCHAR(1000),
    `document_identificatie` VARCHAR(40),
    `document_titel` VARCHAR(200),
    `heeft_documenten_aanvraag_of_melding_id` INT,
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `formuliersoort` (
    `formuliersoort_id` INT PRIMARY KEY,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80),
    `onderwerp` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `formuliersoortveld` (
    `formuliersoortveld_id` INT PRIMARY KEY,
    `heeft_velden_formuliersoort_id` INT,
    `helptekst` TEXT,
    `is_verplicht` BOOLEAN,
    `label` VARCHAR(80),
    `max_lengte` INT,
    `veldnaam` VARCHAR(40),
    `veldtype` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `heffing` (
    `heffing_id` INT PRIMARY KEY,
    `aantal_opgegeven` DECIMAL(12,2),
    `aantal_vastgesteld` DECIMAL(12,2),
    `bedrag` DECIMAL(10,2),
    `code` VARCHAR(80),
    `datum_indiening` DATE,
    `gefactureerd` BOOLEAN,
    `heeft_zaak_id` INT,
    `inrekening` DECIMAL(10,2),
    `nummer` INT,
    `runnummer` INT,
    `soort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_betrekking_op_zaak_id` INT,
    `is_gevoerd_door_medewerker_id` INT,
    `kanaal` VARCHAR(20),
    `locatie_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `notitie` TEXT,
    `soort` VARCHAR(255),
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_anvrgfmldng_ondrwrp` (
    `kp_anvrgfmldng_ondrwrp_id` INT PRIMARY KEY,
    `aanvraag_of_melding_id` INT,
    `onderwerp_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_frmlrsrt_zktyp` (
    `kp_frmlrsrt_zktyp_id` INT PRIMARY KEY,
    `formuliersoort_id` INT,
    `zaaktype_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_klntcntct_prdctfdnst` (
    `kp_klntcntct_prdctfdnst_id` INT PRIMARY KEY,
    `klantcontact_id` INT,
    `product_of_dienst_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_dcmnt` (
    `kp_zk_dcmnt_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_mdwrkr` (
    `kp_zk_mdwrkr_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `medewerker_id` INT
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

CREATE TABLE `onderwerp` (
    `onderwerp_id` INT PRIMARY KEY,
    `hoofdonderwerp_onderwerp_id` INT,
    `is_actief` BOOLEAN,
    `naam` VARCHAR(80),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `product_of_dienst` (
    `product_of_dienst_id` INT PRIMARY KEY,
    `afhandeltijd` INT,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80)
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
    `is_van_zaaktype_id` INT,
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

CREATE TABLE `zaaktype` (
    `zaaktype_id` INT PRIMARY KEY,
    `archiefcode` VARCHAR(20),
    `datum_begin_geldigheid_zaaktype` CHAR(8),
    `datum_einde_geldigheid_zaaktype` CHAR(8),
    `doorlooptijd_behandeling` INT,
    `indicatie_publicatie` VARCHAR(1),
    `is_verantwoordelijke_voor_medewerker_id` INT,
    `publicatietekst` VARCHAR(1000),
    `servicenorm_behandeling` INT,
    `trefwoord` VARCHAR(30),
    `vertrouwelijk_aanduiding` VARCHAR(20),
    `zaakcategorie` VARCHAR(40),
    `zaaktype_omschrijving` VARCHAR(80),
    `zaaktype_omschrijving_generiek` VARCHAR(80)
) ENGINE=InnoDB;

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY (`klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_frmlrsrt_zktyp` ADD CONSTRAINT fk_kp_frmlrsrt_zktyp_1 FOREIGN KEY (`formuliersoort_id`) REFERENCES `formuliersoort` (`formuliersoort_id`);
-- formuliersoort (many-to-many junction, Connector_ID: 11157)

ALTER TABLE `kp_frmlrsrt_zktyp` ADD CONSTRAINT fk_kp_frmlrsrt_zktyp_2 FOREIGN KEY (`zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- zaaktype (many-to-many junction, Connector_ID: 11157)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY (`onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY (`is_van_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `zaaktype` ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY (`is_verantwoordelijke_voor_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_locatie FOREIGN KEY (`locatie_vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- locatie (0..* to 0..1, Connector_ID: 11051)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY (`is_gevoerd_door_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE `heffing` ADD CONSTRAINT fk_heffing_heeft FOREIGN KEY (`heeft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft (1 to 0..*, Connector_ID: 11055)

ALTER TABLE `betaling` ADD CONSTRAINT fk_betaling_heeft_betaling FOREIGN KEY (`heeft_betaling_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betaling (0..1 to 0..*, Connector_ID: 11069)

ALTER TABLE `onderwerp` ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY (`hoofdonderwerp_onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE `formuliersoortveld` ADD CONSTRAINT fk_formuliersoortveld_heeft_velden FOREIGN KEY (`heeft_velden_formuliersoort_id`) REFERENCES `formuliersoort` (`formuliersoort_id`);
-- heeft_velden (1 to 0..*, Connector_ID: 11156)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE `document` ADD CONSTRAINT fk_document_heeft_documenten FOREIGN KEY (`heeft_documenten_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- heeft_documenten (0..1 to 0..*, Connector_ID: 11166)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_aanvraag_met FOREIGN KEY (`aanvraag_met_formuliersoort_id`) REFERENCES `formuliersoort` (`formuliersoort_id`);
-- aanvraag_met (0..* to 0..1, Connector_ID: 11167)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE `aanvraagdata` ADD CONSTRAINT fk_aanvraagdata_heeft_data FOREIGN KEY (`heeft_data_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- heeft_data (1 to 0..*, Connector_ID: 11170)

ALTER TABLE `aanvraagdata` ADD CONSTRAINT fk_aanvraagdata_is_conform FOREIGN KEY (`is_conform_formuliersoortveld_id`) REFERENCES `formuliersoortveld` (`formuliersoortveld_id`);
-- is_conform (0..* to 1, Connector_ID: 11171)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY (`behandelaar_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

