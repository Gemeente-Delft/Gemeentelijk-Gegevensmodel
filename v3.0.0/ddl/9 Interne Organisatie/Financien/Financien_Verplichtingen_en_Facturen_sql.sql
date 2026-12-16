CREATE TABLE `activasoort` (
    `activasoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` VARCHAR(200)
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

CREATE TABLE `hoofdrekening` (
    `hoofdrekening_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(8),
    `omschrijving` VARCHAR(200),
    `pia_hoofcategorie_omschrijving` VARCHAR(80),
    `pia_hoofdcategorie_code` VARCHAR(20),
    `subcode` VARCHAR(20),
    `subcode_omschrijving` VARCHAR(80),
    `valt_binnen_hoofdrekening_id` INT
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

CREATE TABLE `activa` (
    `activa_id` INT PRIMARY KEY,
    `is_soort_activasoort_id` INT,
    `naam` VARCHAR(80),
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_hfdrknng_kstnplts` (
    `kp_hfdrknng_kstnplts_id` INT PRIMARY KEY,
    `hoofdrekening_id` INT,
    `kostenplaats_id` INT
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

CREATE TABLE `kp_hfdrknng_actv` (
    `kp_hfdrknng_actv_id` INT PRIMARY KEY,
    `hoofdrekening_id` INT,
    `activa_id` INT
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

CREATE TABLE `factuur` (
    `factuur_id` INT PRIMARY KEY,
    `betaalbaar_per` DATE,
    `betaaltermijn` INT,
    `code` VARCHAR(40),
    `crediteur_leverancier_id` INT,
    `datum_factuur` DATE,
    `factuurbedrag_btw` DECIMAL(10,2),
    `factuurbedrag_exclusief_btw` DECIMAL(10,2),
    `factuurstatus` TEXT,
    `geaccordeerd_op` DATE,
    `gedekt_via_inkooporder_id` INT,
    `geexporteerd_op` DATE,
    `omschrijving` VARCHAR(200),
    `schrijft_op_kostenplaats_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inkooporderregel` (
    `inkooporderregel_id` INT PRIMARY KEY,
    `aantal` DECIMAL(10,2),
    `artikelcode` VARCHAR(80),
    `bedrag_btw` DECIMAL(10,2),
    `bedrag_ex_btw` DECIMAL(10,2),
    `btw_percentage` DECIMAL(5,2),
    `datum_levering` DATE,
    `eenheid` VARCHAR(20),
    `heeft_inkooporder_id` INT,
    `heeft_kostenplaats_id` INT,
    `omschrijving` VARCHAR(200),
    `prijs_per_eenheid` DECIMAL(10,2),
    `regelnummer` INT,
    `status` VARCHAR(80),
    `wordt_geschreven_op_hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_inkprdr_hfdrknng` (
    `kp_inkprdr_hfdrknng_id` INT PRIMARY KEY,
    `inkooporder_id` INT,
    `hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `factuurregel` (
    `factuurregel_id` INT PRIMARY KEY,
    `aantal` INT,
    `bedrag_btw` DECIMAL(10,2),
    `bedrag_ex_btw` DECIMAL(10,2),
    `betreft_inkooporderregel_id` INT,
    `btw_percentage` INT,
    `heeft_factuur_id` INT,
    `nummer` INT,
    `omschrijving` VARCHAR(80)
) ENGINE=InnoDB;

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_inkprdr_hfdrknng` ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_1 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11287)

ALTER TABLE `kp_inkprdr_hfdrknng` ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_2 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11287)

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_1 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_2 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `kp_hfdrknng_actv` ADD CONSTRAINT fk_kp_hfdrknng_actv_1 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11320)

ALTER TABLE `kp_hfdrknng_actv` ADD CONSTRAINT fk_kp_hfdrknng_actv_2 FOREIGN KEY (`activa_id`) REFERENCES `activa` (`activa_id`);
-- activa (many-to-many junction, Connector_ID: 11320)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY (`vastlegging_als_contract_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_contractant FOREIGN KEY (`contractant_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (`bovenliggend_contract_id`) REFERENCES `contract` (`contract_id`);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY (`betreft_contract_id`) REFERENCES `contract` (`contract_id`);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY (`verplichting_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

ALTER TABLE `hoofdrekening` ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY (`valt_binnen_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE `factuur` ADD CONSTRAINT fk_factuur_crediteur FOREIGN KEY (`crediteur_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- crediteur (0..* to 0..1, Connector_ID: 11295)

ALTER TABLE `factuurregel` ADD CONSTRAINT fk_factuurregel_heeft FOREIGN KEY (`heeft_factuur_id`) REFERENCES `factuur` (`factuur_id`);
-- heeft (1 to 1..*, Connector_ID: 11296)

ALTER TABLE `factuur` ADD CONSTRAINT fk_factuur_gedekt_via FOREIGN KEY (`gedekt_via_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gedekt_via (0..* to 0..1, Connector_ID: 11297)

ALTER TABLE `factuur` ADD CONSTRAINT fk_factuur_schrijft_op FOREIGN KEY (`schrijft_op_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- schrijft_op (0..* to 0..1, Connector_ID: 11298)

ALTER TABLE `activa` ADD CONSTRAINT fk_activa_is_soort FOREIGN KEY (`is_soort_activasoort_id`) REFERENCES `activasoort` (`activasoort_id`);
-- is_soort (0..* to 1, Connector_ID: 11321)

ALTER TABLE `inkooporderregel` ADD CONSTRAINT fk_inkooporderregel_heeft FOREIGN KEY (`heeft_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- heeft (1 to 1..*, Connector_ID: 12321)

ALTER TABLE `inkooporderregel` ADD CONSTRAINT fk_inkooporderregel_wordt_geschreven_op FOREIGN KEY (`wordt_geschreven_op_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- wordt_geschreven_op (0..* to 0..1, Connector_ID: 12322)

ALTER TABLE `inkooporderregel` ADD CONSTRAINT fk_inkooporderregel_heeft_2 FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..* to 0..1, Connector_ID: 12323)

ALTER TABLE `factuurregel` ADD CONSTRAINT fk_factuurregel_betreft FOREIGN KEY (`betreft_inkooporderregel_id`) REFERENCES `inkooporderregel` (`inkooporderregel_id`);
-- betreft (0..* to 0..1, Connector_ID: 12324)

