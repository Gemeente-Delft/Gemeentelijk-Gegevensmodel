CREATE TABLE `aanbesteding` (
    `aanbesteding_id` INT PRIMARY KEY,
    `betreft_zaak_id` INT,
    `datum_publicatie` DATETIME,
    `datum_start` DATE,
    `digitaal` BOOLEAN,
    `document_id` INT,
    `mondt_uit_gunning_id` INT,
    `naam` VARCHAR(200),
    `procedure_enum_id` INT,
    `procesleider_medewerker_id` INT,
    `referentienummer` VARCHAR(80),
    `score_maximaal` INT,
    `status` VARCHAR(80),
    `tenderned_kenmerk` VARCHAR(80),
    `type_enum_id` INT,
    `valt_onder_cpv_code_id` INT,
    `volgende_sluiting` DATETIME
) ENGINE=InnoDB;

CREATE TABLE `aanbestedingsoort_enum` (
    `aanbestedingsoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `aanbestedingsoort_enum` (`aanbestedingsoort_enum_id`, value) VALUES
    (1, 'ENKELVOUDIG_ONDERHANDS'),
    (2, 'EUROPESE_AANBESTEDING'),
    (3, 'MEERVOUDIG_ONDERHANDS'),
    (4, 'NATIONALE_AANBESTEDING');

CREATE TABLE `aankondiging` (
    `aankondiging_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `categorie_enum_id` INT,
    `datum` DATETIME,
    `mondt_uit_aanbesteding_id` INT,
    `mondt_uit_startformulier_aanbesteden_id` INT,
    `naam` VARCHAR(200),
    `type_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `contract` (
    `contract_id` INT PRIMARY KEY,
    `autorisatiegroep` VARCHAR(200),
    `beschrijving` TEXT,
    `bovenliggend_contract_id` INT,
    `categorie` VARCHAR(80),
    `classificatie` VARCHAR(80),
    `contractant_leverancier_id` INT,
    `contract_revisie` INT,
    `datum_creatie` DATE,
    `datum_einde` DATE,
    `datum_start` DATE,
    `groep` VARCHAR(80),
    `intern_contract_id` VARCHAR(40),
    `intern_contract_revisie` INT,
    `opmerkingen` TEXT,
    `status` VARCHAR(80),
    `type` VARCHAR(80),
    `vastlegging_als_contract_document_id` INT,
    `voorwaarde` VARCHAR(80),
    `zoekwoorden` VARCHAR(300)
) ENGINE=InnoDB;

CREATE TABLE `cpv_code` (
    `cpv_code_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `omschrijving` VARCHAR(300)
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
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `gunning` (
    `gunning_id` INT PRIMARY KEY,
    `bericht` VARCHAR(300),
    `betreft_inschrijving_id` INT,
    `betreft_offerte_id` INT,
    `datum_gunning` DATETIME,
    `datum_publicatie` DATETIME,
    `datum_voorlopige_gunning` DATETIME,
    `gegunde_prijs` DECIMAL(10,2),
    `inhuur_medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inkooporder` (
    `inkooporder_id` INT PRIMARY KEY,
    `artikelcode` VARCHAR(80),
    `betaling_meerdere_jaren` BOOLEAN,
    `betreft` VARCHAR(40),
    `betreft_contract_id` INT,
    `datum_einde` DATE,
    `datum_ingediend` DATE,
    `datum_start` DATE,
    `gerelateerd_inkooporder_id` INT,
    `goederencode` VARCHAR(80),
    `heeft_inkooppakket_id` INT,
    `omschrijving` VARCHAR(140),
    `oorspronkelijk_inkooporder_id` INT,
    `ordernummer` VARCHAR(8),
    `saldo` DECIMAL(10,2),
    `totaal_netto_bedrag` DECIMAL(10,2),
    `verplichting_aan_leverancier_id` INT,
    `wijze_van_aanbesteden` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `inkooppakket` (
    `inkooppakket_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `naam` VARCHAR(200),
    `type_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inkooprol_enum` (
    `inkooprol_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `inkooprol_enum` (`inkooprol_enum_id`, value) VALUES
    (1, 'BEHEERDER'),
    (2, 'EIGENAAR'),
    (3, 'INKOOPADVISEUR');

CREATE TABLE `inschrijving` (
    `inschrijving_id` INT PRIMARY KEY,
    `betreft_aanbesteding_id` INT,
    `datum` DATETIME,
    `heeft_leverancier_id` INT,
    `prijs` DECIMAL(10,2),
    `score` INT
) ENGINE=InnoDB;

CREATE TABLE `kostenplaats` (
    `kostenplaats_id` INT PRIMARY KEY,
    `btw_code` VARCHAR(40),
    `btw_omschrijving` VARCHAR(80),
    `indicatie_hulpkostenplaats` BOOLEAN,
    `kostenplaatssoort_code` VARCHAR(20),
    `kostenplaatssoort_omschrijving` VARCHAR(80),
    `kostenplaatstype_code` VARCHAR(20),
    `kostenplaatstype_omschrijving` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_inkppkkt_cpv_cd` (
    `kp_inkppkkt_cpv_cd_id` INT PRIMARY KEY,
    `inkooppakket_id` INT,
    `cpv_code_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_mdwrkr_orgnstrschnhd` (
    `kp_mdwrkr_orgnstrschnhd_id` INT PRIMARY KEY,
    `medewerker_id` INT,
    `organisatorische_eenheid_id` INT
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

CREATE TABLE `kwalificatie` (
    `kwalificatie_id` INT PRIMARY KEY,
    `betreft_aanbesteding_id` INT,
    `einde_geldigheid` DATE,
    `heeft_leverancier_id` INT,
    `start_geldigheid` DATE
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `leverancier_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geleverd_via_leverancier_id` INT,
    `geslachtsaanduiding` VARCHAR(1),
    `is_contactpersoon_voor_organisatorische_eenheid_id` INT,
    `is_verantwoordelijk_voor_organisatorische_eenheid_id` INT,
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `offerte` (
    `offerte_id` INT PRIMARY KEY,
    `betreft_aanbesteding_id` INT,
    `datum_offerte` DATE,
    `ingediend_door_leverancier_id` INT,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `prijs` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `offerteaanvraag` (
    `offerteaanvraag_id` INT PRIMARY KEY,
    `betreft_aanbesteding_id` INT,
    `datum_aanvraag` DATE,
    `datum_sluiting` DATE,
    `gericht_aan_leverancier_id` INT,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opdrachtcategorie_enum` (
    `opdrachtcategorie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`, value) VALUES
    (1, 'DIENSTEN_REGULIER'),
    (2, 'DIENSTEN_SOCIALE_OF_SPECIFIEKE_DIENSTEN'),
    (3, 'LEVERINGEN'),
    (4, 'WERKEN');

CREATE TABLE `opdrachtsoort_enum` (
    `opdrachtsoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `opdrachtsoort_enum` (`opdrachtsoort_enum_id`, value) VALUES
    (1, 'INHUUR_EXTERN_PERSONEEL'),
    (2, 'OPDRACHT_VOOR_LEVERING_DIENSTEN_OF_WERKEN'),
    (3, 'SUBSIDIES');

CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `heeft_kostenplaats_id` INT,
    `is_deel_van_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `selectietabel_aanbesteding` (
    `selectietabel_aanbesteding_id` INT PRIMARY KEY,
    `aanbestedingsoort_enum_id` INT,
    `drempelbedrag_tot` DECIMAL(10,2),
    `drempelbedrag_vanaf` DECIMAL(10,2),
    `opdrachtcategorie_enum_id` INT,
    `openbaar` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `startformulier_aanbesteden` (
    `startformulier_aanbesteden_id` INT PRIMARY KEY,
    `beoogde_looptijd` INT,
    `beoogde_totale_opdrachtwaarde` DECIMAL(10,2),
    `betreft_zaak_id` INT,
    `dient_in_medewerker_id` INT,
    `indicatie_aanvullende_opdracht_leverancier` BOOLEAN,
    `indicatie_beoogde_aanbesteding_onderhands` BOOLEAN,
    `indicatie_beoogde_proc_komt_overeen` BOOLEAN,
    `indicatie_eenmalige_los` BOOLEAN,
    `indicatie_meerjarige_raamovereenkomst` BOOLEAN,
    `indicatie_meerjarig_repeterend` BOOLEAN,
    `indicator_overkoepelend_project` BOOLEAN,
    `mondt_uit_aanbesteding_id` INT,
    `omschrijving` TEXT,
    `opdrachtcategorie_enum_id` INT,
    `opdrachtsoort_enum_id` INT,
    `toelichting_aanvullende_opdracht` TEXT,
    `toelichting_eenmalig_of_repeterend` TEXT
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

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_inkppkkt_cpv_cd` ADD CONSTRAINT fk_kp_inkppkkt_cpv_cd_1 FOREIGN KEY (`inkooppakket_id`) REFERENCES `inkooppakket` (`inkooppakket_id`);
-- inkooppakket (many-to-many junction, Connector_ID: 11191)

ALTER TABLE `kp_inkppkkt_cpv_cd` ADD CONSTRAINT fk_kp_inkppkkt_cpv_cd_2 FOREIGN KEY (`cpv_code_id`) REFERENCES `cpv_code` (`cpv_code_id`);
-- cpv_code (many-to-many junction, Connector_ID: 11191)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY (`vastlegging_als_contract_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- unnamed (None to None, Connector_ID: 10885)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY (`is_verantwoordelijk_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY (`is_contactpersoon_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE `startformulier_aanbesteden` ADD CONSTRAINT fk_startformulier_aanbesteden_dient_in FOREIGN KEY (`dient_in_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- dient_in (1 to 0..*, Connector_ID: 11172)

ALTER TABLE `startformulier_aanbesteden` ADD CONSTRAINT fk_startformulier_aanbesteden_betreft FOREIGN KEY (`betreft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- betreft (0..* to 0..1, Connector_ID: 11173)

ALTER TABLE `offerte` ADD CONSTRAINT fk_offerte_ingediend_door FOREIGN KEY (`ingediend_door_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- ingediend_door (0..* to 1, Connector_ID: 11174)

ALTER TABLE `offerteaanvraag` ADD CONSTRAINT fk_offerteaanvraag_gericht_aan FOREIGN KEY (`gericht_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- gericht_aan (0..* to 1, Connector_ID: 11175)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (`geleverd_via_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE `kwalificatie` ADD CONSTRAINT fk_kwalificatie_heeft FOREIGN KEY (`heeft_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- heeft (1 to 0..*, Connector_ID: 11179)

ALTER TABLE `inschrijving` ADD CONSTRAINT fk_inschrijving_heeft FOREIGN KEY (`heeft_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- heeft (1 to 0..*, Connector_ID: 11182)

ALTER TABLE `gunning` ADD CONSTRAINT fk_gunning_inhuur FOREIGN KEY (`inhuur_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- inhuur (0..* to 0..1, Connector_ID: 11183)

ALTER TABLE `gunning` ADD CONSTRAINT fk_gunning_betreft FOREIGN KEY (`betreft_offerte_id`) REFERENCES `offerte` (`offerte_id`);
-- betreft (0..1 to 0..1, Connector_ID: 11184)

ALTER TABLE `gunning` ADD CONSTRAINT fk_gunning_betreft_2 FOREIGN KEY (`betreft_inschrijving_id`) REFERENCES `inschrijving` (`inschrijving_id`);
-- betreft (0..1 to 0..1, Connector_ID: 11186)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_contractant FOREIGN KEY (`contractant_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (`bovenliggend_contract_id`) REFERENCES `contract` (`contract_id`);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE `aankondiging` ADD CONSTRAINT fk_aankondiging_mondt_uit FOREIGN KEY (`mondt_uit_startformulier_aanbesteden_id`) REFERENCES `startformulier_aanbesteden` (`startformulier_aanbesteden_id`);
-- mondt_uit (0..1 to 0..*, Connector_ID: 11201)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_valt_onder FOREIGN KEY (`valt_onder_cpv_code_id`) REFERENCES `cpv_code` (`cpv_code_id`);
-- valt_onder (1 to 0..*, Connector_ID: 11209)

ALTER TABLE `inschrijving` ADD CONSTRAINT fk_inschrijving_betreft FOREIGN KEY (`betreft_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- betreft (0..* to 1, Connector_ID: 11210)

ALTER TABLE `offerte` ADD CONSTRAINT fk_offerte_betreft FOREIGN KEY (`betreft_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- betreft (0..* to 1, Connector_ID: 11211)

ALTER TABLE `startformulier_aanbesteden` ADD CONSTRAINT fk_startformulier_aanbesteden_mondt_uit FOREIGN KEY (`mondt_uit_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- mondt_uit (0..1 to 0..1, Connector_ID: 11212)

ALTER TABLE `aankondiging` ADD CONSTRAINT fk_aankondiging_mondt_uit_2 FOREIGN KEY (`mondt_uit_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- mondt_uit (0..* to 0..1, Connector_ID: 11213)

ALTER TABLE `offerteaanvraag` ADD CONSTRAINT fk_offerteaanvraag_betreft FOREIGN KEY (`betreft_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- betreft (0..* to 1, Connector_ID: 11214)

ALTER TABLE `kwalificatie` ADD CONSTRAINT fk_kwalificatie_betreft FOREIGN KEY (`betreft_aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- betreft (0..* to 1, Connector_ID: 11215)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_mondt_uit FOREIGN KEY (`mondt_uit_gunning_id`) REFERENCES `gunning` (`gunning_id`);
-- mondt_uit (0..1 to 0..1, Connector_ID: 11216)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_betreft FOREIGN KEY (`betreft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- betreft (0..1 to 0..1, Connector_ID: 11217)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_procesleider FOREIGN KEY (`procesleider_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- procesleider (0..* to 0..1, Connector_ID: 11218)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY (`betreft_contract_id`) REFERENCES `contract` (`contract_id`);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY (`verplichting_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_heeft FOREIGN KEY (`heeft_inkooppakket_id`) REFERENCES `inkooppakket` (`inkooppakket_id`);
-- heeft (0..* to 1, Connector_ID: 11285)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_procedure_enum_id FOREIGN KEY (`procedure_enum_id`) REFERENCES `aanbestedingsoort_enum` (`aanbestedingsoort_enum_id`);
-- procedure_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `aanbesteding` ADD CONSTRAINT fk_aanbesteding_type_enum_id FOREIGN KEY (`type_enum_id`) REFERENCES `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `aankondiging` ADD CONSTRAINT fk_aankondiging_categorie_enum_id FOREIGN KEY (`categorie_enum_id`) REFERENCES `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`);
-- categorie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `aankondiging` ADD CONSTRAINT fk_aankondiging_type_enum_id FOREIGN KEY (`type_enum_id`) REFERENCES `aanbestedingsoort_enum` (`aanbestedingsoort_enum_id`);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `inkooppakket` ADD CONSTRAINT fk_inkooppakket_type_enum_id FOREIGN KEY (`type_enum_id`) REFERENCES `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `selectietabel_aanbesteding` ADD CONSTRAINT fk_selectietabel_aanbesteding_aanbestedingsoort_enum_id FOREIGN KEY (`aanbestedingsoort_enum_id`) REFERENCES `aanbestedingsoort_enum` (`aanbestedingsoort_enum_id`);
-- aanbestedingsoort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `selectietabel_aanbesteding` ADD CONSTRAINT fk_selectietabel_aanbesteding_opdrachtcategorie_enum_id FOREIGN KEY (`opdrachtcategorie_enum_id`) REFERENCES `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`);
-- opdrachtcategorie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `startformulier_aanbesteden` ADD CONSTRAINT fk_startformulier_aanbesteden_opdrachtcategorie_enum_id FOREIGN KEY (`opdrachtcategorie_enum_id`) REFERENCES `opdrachtcategorie_enum` (`opdrachtcategorie_enum_id`);
-- opdrachtcategorie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `startformulier_aanbesteden` ADD CONSTRAINT fk_startformulier_aanbesteden_opdrachtsoort_enum_id FOREIGN KEY (`opdrachtsoort_enum_id`) REFERENCES `opdrachtsoort_enum` (`opdrachtsoort_enum_id`);
-- opdrachtsoort_enum_id (1 to 1, Connector_ID: enum_ref)

