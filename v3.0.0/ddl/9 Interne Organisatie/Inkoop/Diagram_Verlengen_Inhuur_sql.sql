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

CREATE TABLE `leverancier` (
    `leverancier_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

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
    `omschrijving` VARCHAR(140),
    `oorspronkelijk_inkooporder_id` INT,
    `ordernummer` VARCHAR(8),
    `saldo` DECIMAL(10,2),
    `totaal_netto_bedrag` DECIMAL(10,2),
    `verplichting_aan_leverancier_id` INT,
    `wijze_van_aanbesteden` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kp_mdwrkr_orgnstrschnhd` (
    `kp_mdwrkr_orgnstrschnhd_id` INT PRIMARY KEY,
    `medewerker_id` INT,
    `organisatorische_eenheid_id` INT
) ENGINE=InnoDB;

CREATE TABLE `formulier_verlenging_inhuur` (
    `formulier_verlenging_inhuur_id` INT PRIMARY KEY,
    `aanvrager_medewerker_id` INT,
    `betreft_inkooporder_id` INT,
    `betreft_medewerker_id` INT,
    `datum_einde_nieuw` DATE,
    `document_id` INT,
    `indicatie_reden_inhuur_gewijzigd` BOOLEAN,
    `indicatie_verhogen_inkooporder` BOOLEAN,
    `ingehuurd_via_leverancier_id` INT,
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `formulier_verlenging_inhuur` ADD CONSTRAINT fk_formulier_verlenging_inhuur_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- unnamed (None to None, Connector_ID: 10880)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY (`vastlegging_als_contract_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY (`is_verantwoordelijk_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY (`is_contactpersoon_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (`geleverd_via_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE `formulier_verlenging_inhuur` ADD CONSTRAINT fk_formulier_verlenging_inhuur_betreft FOREIGN KEY (`betreft_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- betreft (0..* to 1, Connector_ID: 11187)

ALTER TABLE `formulier_verlenging_inhuur` ADD CONSTRAINT fk_formulier_verlenging_inhuur_ingehuurd_via FOREIGN KEY (`ingehuurd_via_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- ingehuurd_via (0..* to 1, Connector_ID: 11188)

ALTER TABLE `formulier_verlenging_inhuur` ADD CONSTRAINT fk_formulier_verlenging_inhuur_aanvrager FOREIGN KEY (`aanvrager_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- aanvrager (0..* to 1, Connector_ID: 11189)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_contractant FOREIGN KEY (`contractant_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (`bovenliggend_contract_id`) REFERENCES `contract` (`contract_id`);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE `formulier_verlenging_inhuur` ADD CONSTRAINT fk_formulier_verlenging_inhuur_betreft_2 FOREIGN KEY (`betreft_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- betreft (0..* to 1, Connector_ID: 11279)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY (`betreft_contract_id`) REFERENCES `contract` (`contract_id`);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY (`verplichting_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

