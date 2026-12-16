CREATE TABLE `heffingsoort_enum` (
    `heffingsoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `heffingsoort_enum` (`heffingsoort_enum_id`, value) VALUES
    (1, 'KADEGELDEN'),
    (2, 'LEGES'),
    (3, 'PRECARIO'),
    (4, 'RECLAMEBELASTING');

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

CREATE TABLE `betrokkene` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `identificatie` VARCHAR(50),
    `is_medewerker_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `debiteur` (
    `rechtspersoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `indiener` (
    `rechtspersoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `statustype` (
    `statustype_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_statustype` CHAR(8),
    `datum_einde_geldigheid_statustype` CHAR(8),
    `doorlooptijd_status` INT,
    `heeft_zaaktype_id` INT,
    `statustype_omschrijving` VARCHAR(80),
    `statustype_omschrijving_generiek` VARCHAR(80),
    `statustype_volgnummer` INT
) ENGINE=InnoDB;

CREATE TABLE `factuur` (
    `factuur_id` INT PRIMARY KEY,
    `betaalbaar_per` DATE,
    `betaaltermijn` INT,
    `code` VARCHAR(40),
    `datum_factuur` DATE,
    `factuurbedrag_btw` DECIMAL(10,2),
    `factuurbedrag_exclusief_btw` DECIMAL(10,2),
    `factuurstatus` TEXT,
    `geaccordeerd_op` DATE,
    `geexporteerd_op` DATE,
    `heeft_debiteur_id` INT,
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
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
    `ingediend_door_indiener_id` INT,
    `kanaal` VARCHAR(80),
    `melder_rechtspersoon_id` INT,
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

CREATE TABLE `factuurregel` (
    `factuurregel_id` INT PRIMARY KEY,
    `aantal` INT,
    `bedrag_btw` DECIMAL(10,2),
    `bedrag_ex_btw` DECIMAL(10,2),
    `btw_percentage` INT,
    `heeft_factuur_id` INT,
    `nummer` INT,
    `omschrijving` VARCHAR(80)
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

CREATE TABLE `vth_aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `omschrijving` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `wabo_aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `bouwkosten` DECIMAL(10,2),
    `olo_nummer` VARCHAR(80),
    `omschrijving` VARCHAR(1000),
    `projectkosten` DECIMAL(10,2),
    `registratienummer` VARCHAR(100)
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

CREATE TABLE `heffingsverordening` (
    `document_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_verordening` DATE,
    `datum_einde_geldigheid_verordening` DATE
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
    `is_vastgelegd_in_document_id` INT,
    `omschrijving` VARCHAR(200),
    `reden_verval` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kp_btrkkn_zk` (
    `kp_btrkkn_zk_id` INT PRIMARY KEY,
    `betrokkene_id` INT,
    `zaak_id` INT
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

CREATE TABLE `status` (
    `status_id` INT PRIMARY KEY,
    `datum_status_gezet` DATE,
    `heeft_zaak_id` INT,
    `indicatie_iaatst_gezette_status` VARCHAR(1),
    `is_van_statustype_id` INT,
    `statustoelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `vth_zaak` (
    `zaak_id` INT PRIMARY KEY,
    `behandelaar` VARCHAR(20),
    `bevoegd_gezag` VARCHAR(50),
    `prioritering` INT,
    `team_behandelaar` VARCHAR(20),
    `uitvoerende_instantie` VARCHAR(50),
    `verkamering` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `heffinggrondslag` (
    `heffinggrondslag_id` INT PRIMARY KEY,
    `artikel` VARCHAR(20),
    `artikel_type` VARCHAR(50),
    `bedrag` DECIMAL(10,2),
    `domein` VARCHAR(80),
    `eenheid` TEXT,
    `externe_code` VARCHAR(50),
    `heeft_zaaktype_id` INT,
    `hoofdstuk` INT,
    `omschrijving` VARCHAR(250),
    `paragraaf` VARCHAR(8),
    `tarief` TEXT,
    `vermeld_in_heffingsverordening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_bslt_dcmnt` (
    `kp_bslt_dcmnt_id` INT PRIMARY KEY,
    `besluit_id` INT,
    `document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inspectie` (
    `inspectie_id` INT PRIMARY KEY,
    `aangemaakt_door` VARCHAR(50),
    `datum_aanmaak` DATE,
    `datum_gepland` DATE,
    `datum_inspectie` DATE,
    `datum_mutatie` DATE,
    `gemuteerd_door` VARCHAR(50),
    `heeft_vth_zaak_id` INT,
    `inspectietype` VARCHAR(50),
    `kenmerk` VARCHAR(20),
    `omschrijving` VARCHAR(80),
    `opmerkingen` VARCHAR(80),
    `status` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `heffing` (
    `heffing_id` INT PRIMARY KEY,
    `aantal_opgegeven` DECIMAL(12,2),
    `aantal_vastgesteld` DECIMAL(12,2),
    `bedrag` DECIMAL(10,2),
    `code` VARCHAR(80),
    `datum_indiening` DATE,
    `gefactureerd` BOOLEAN,
    `heeft_grondslag_heffinggrondslag_id` INT,
    `heeft_zaak_id` INT,
    `inrekening` DECIMAL(10,2),
    `in_rekening_gebracht_op_factuurregel_id` INT,
    `nummer` INT,
    `runnummer` INT,
    `soort_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `bevinding` (
    `bevinding_id` INT PRIMARY KEY,
    `aangemaakt_door` VARCHAR(40),
    `activiteit` VARCHAR(50),
    `bevinding_self_id` INT,
    `controle_element` VARCHAR(50),
    `controleniveau` VARCHAR(50),
    `datum_aanmaak` DATE,
    `datum_mutatie` DATE,
    `diepte` VARCHAR(20),
    `fase` VARCHAR(20),
    `gemuteerd_door` VARCHAR(40),
    `heeft_inspectie_id` INT,
    `resultaat` VARCHAR(50),
    `risico` VARCHAR(50)
) ENGINE=InnoDB;

ALTER TABLE `heffingsverordening` ADD CONSTRAINT fk_heffingsverordening_gen_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- Generalization to document

ALTER TABLE `indiener` ADD CONSTRAINT fk_indiener_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `vom_aanvraag_of_melding` ADD CONSTRAINT fk_vom_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `vth_aanvraag_of_melding` ADD CONSTRAINT fk_vth_aanvraag_of_melding_gen_vom_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `vom_aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to vom_aanvraag_of_melding

ALTER TABLE `vth_zaak` ADD CONSTRAINT fk_vth_zaak_gen_zaak FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- Generalization to zaak

ALTER TABLE `wabo_aanvraag_of_melding` ADD CONSTRAINT fk_wabo_aanvraag_of_melding_gen_vom_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `vom_aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to vom_aanvraag_of_melding

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY (`betrokkene_id`) REFERENCES `betrokkene` (`rechtspersoon_id`);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_bslt_dcmnt` ADD CONSTRAINT fk_kp_bslt_dcmnt_1 FOREIGN KEY (`besluit_id`) REFERENCES `besluit` (`besluit_id`);
-- besluit (many-to-many junction, Connector_ID: 11074)

ALTER TABLE `kp_bslt_dcmnt` ADD CONSTRAINT fk_kp_bslt_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11074)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY (`is_van_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `statustype` ADD CONSTRAINT fk_statustype_heeft FOREIGN KEY (`heeft_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- heeft (1 to 1..*, Connector_ID: 11023)

ALTER TABLE `status` ADD CONSTRAINT fk_status_heeft FOREIGN KEY (`heeft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft (1 to 0..*, Connector_ID: 11024)

ALTER TABLE `status` ADD CONSTRAINT fk_status_is_van FOREIGN KEY (`is_van_statustype_id`) REFERENCES `statustype` (`statustype_id`);
-- is_van (0..* to 1, Connector_ID: 11025)

ALTER TABLE `zaaktype` ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY (`is_verantwoordelijke_voor_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE `heffing` ADD CONSTRAINT fk_heffing_heeft FOREIGN KEY (`heeft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft (1 to 0..*, Connector_ID: 11055)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY (`is_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- IS (0..1 to 1, Connector_ID: 11063)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_uitkomst_van FOREIGN KEY (`is_uitkomst_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_uitkomst_van (0..* to 1, Connector_ID: 11072)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_vastgelegd_in FOREIGN KEY (`is_vastgelegd_in_document_id`) REFERENCES `document` (`document_id`);
-- is_vastgelegd_in (0..1 to 0..1, Connector_ID: 11073)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_melder FOREIGN KEY (`melder_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- melder (1..* to 0..1, Connector_ID: 11165)

ALTER TABLE `document` ADD CONSTRAINT fk_document_heeft_documenten FOREIGN KEY (`heeft_documenten_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- heeft_documenten (0..1 to 0..*, Connector_ID: 11166)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE `factuurregel` ADD CONSTRAINT fk_factuurregel_heeft FOREIGN KEY (`heeft_factuur_id`) REFERENCES `factuur` (`factuur_id`);
-- heeft (1 to 1..*, Connector_ID: 11296)

ALTER TABLE `factuur` ADD CONSTRAINT fk_factuur_heeft FOREIGN KEY (`heeft_debiteur_id`) REFERENCES `debiteur` (`rechtspersoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11302)

ALTER TABLE `inspectie` ADD CONSTRAINT fk_inspectie_heeft FOREIGN KEY (`heeft_vth_zaak_id`) REFERENCES `vth_zaak` (`zaak_id`);
-- heeft (1..* to 1.., Connector_ID: 12248)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_ingediend_door FOREIGN KEY (`ingediend_door_indiener_id`) REFERENCES `indiener` (`rechtspersoon_id`);
-- ingediend_door (0..* to 1, Connector_ID: 12249)

ALTER TABLE `heffing` ADD CONSTRAINT fk_heffing_heeft_grondslag FOREIGN KEY (`heeft_grondslag_heffinggrondslag_id`) REFERENCES `heffinggrondslag` (`heffinggrondslag_id`);
-- heeft_grondslag (0..* to 1, Connector_ID: 12252)

ALTER TABLE `heffinggrondslag` ADD CONSTRAINT fk_heffinggrondslag_heeft FOREIGN KEY (`heeft_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- heeft (1 to 0..*, Connector_ID: 12253)

ALTER TABLE `heffinggrondslag` ADD CONSTRAINT fk_heffinggrondslag_vermeld_in FOREIGN KEY (`vermeld_in_heffingsverordening_id`) REFERENCES `heffingsverordening` (`document_id`);
-- vermeld_in (1 to 0..*, Connector_ID: 12254)

ALTER TABLE `bevinding` ADD CONSTRAINT fk_bevinding_bevinding FOREIGN KEY (`bevinding_self_id`) REFERENCES `bevinding` (`bevinding_id`);
-- unnamed (1 to 0..*, Connector_ID: 12260)

ALTER TABLE `bevinding` ADD CONSTRAINT fk_bevinding_heeft FOREIGN KEY (`heeft_inspectie_id`) REFERENCES `inspectie` (`inspectie_id`);
-- heeft (0..* to 1.., Connector_ID: 12261)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY (`behandelaar_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

ALTER TABLE `heffing` ADD CONSTRAINT fk_heffing_in_rekening_gebracht_op FOREIGN KEY (`in_rekening_gebracht_op_factuurregel_id`) REFERENCES `factuurregel` (`factuurregel_id`);
-- in_rekening_gebracht_op (0..1 to 0..1, Connector_ID: 12339)

ALTER TABLE `heffing` ADD CONSTRAINT fk_heffing_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `heffingsoort_enum` (`heffingsoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

