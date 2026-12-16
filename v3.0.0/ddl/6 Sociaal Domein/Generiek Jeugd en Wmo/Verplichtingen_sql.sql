CREATE TABLE `beschikte_voorziening` (
    `beschikte_voorziening_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `datum_einde` DATE,
    `datum_einde_oorspronkelijk` DATE,
    `datum_start` DATE,
    `eenheid` VARCHAR(255),
    `frequentie` VARCHAR(255),
    `leveringsvorm` VARCHAR(255),
    `omvang` INT,
    `reden_einde` VARCHAR(100),
    `status` VARCHAR(50),
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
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

CREATE TABLE `inkooporder` (
    `inkooporder_id` INT PRIMARY KEY,
    `artikelcode` VARCHAR(80),
    `betaling_meerdere_jaren` BOOLEAN,
    `betreft` VARCHAR(40),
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
    `wijze_van_aanbesteden` VARCHAR(40)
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
    `agb_code` VARCHAR(40),
    `leverancierscode` VARCHAR(8),
    `naam` VARCHAR(200),
    `soort_leverancier` VARCHAR(80),
    `soort_leverancier_code` VARCHAR(8)
) ENGINE=InnoDB;

CREATE TABLE `aom_aanvraag_wmo_jeugd` (
    `aom_aanvraag_wmo_jeugd_id` INT PRIMARY KEY,
    `client_reactie` VARCHAR(100),
    `datum_beschikking` DATE,
    `datum_eerste_afspraak` DATE,
    `datum_einde` DATE,
    `datum_plan_vastgesteld` DATE,
    `datum_start_aanvraag` DATE,
    `deskundigheid` VARCHAR(50),
    `doorloopmethodiek` VARCHAR(50),
    `heeft_client_id` INT,
    `maximale_doorlooptijd` VARCHAR(20),
    `reden_afsluiting` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `kp_inkprdr_hfdrknng` (
    `kp_inkprdr_hfdrknng_id` INT PRIMARY KEY,
    `inkooporder_id` INT,
    `hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_hfdrknng_kstnplts` (
    `kp_hfdrknng_kstnplts_id` INT PRIMARY KEY,
    `hoofdrekening_id` INT,
    `kostenplaats_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `verplichting_wmo_jeugd` (
    `inkooporder_id` INT PRIMARY KEY,
    `aom_aanvraag_wmo_jeugd_id` INT,
    `beschikte_voorziening_id` INT,
    `budgetsoort` INT,
    `budgetsoortgroep` INT,
    `einddatumgepland` DATE,
    `feitelijke_einddatum` DATE,
    `heeft_client_id` INT,
    `jaar` INT,
    `periodiciteit` INT,
    `verplichtingsoort` INT,
    `verplichting_aan_leverancier_id` INT
) ENGINE=InnoDB;

ALTER TABLE `verplichting_wmo_jeugd` ADD CONSTRAINT fk_verplichting_wmo_jeugd_gen_inkooporder FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- Generalization to inkooporder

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

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `hoofdrekening` ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY (`valt_binnen_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE `verplichting_wmo_jeugd` ADD CONSTRAINT fk_verplichting_wmo_jeugd_verplichting_aan FOREIGN KEY (`verplichting_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- verplichting_aan (1 to 0..1, Connector_ID: 11966)

ALTER TABLE `verplichting_wmo_jeugd` ADD CONSTRAINT fk_verplichting_wmo_jeugd_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (1 to 0..1, Connector_ID: 11967)

ALTER TABLE `verplichting_wmo_jeugd` ADD CONSTRAINT fk_verplichting_wmo_jeugd_beschikte_voorziening FOREIGN KEY (`beschikte_voorziening_id`) REFERENCES `beschikte_voorziening` (`beschikte_voorziening_id`);
-- unnamed (1 to 0..1, Connector_ID: 11988)

ALTER TABLE `verplichting_wmo_jeugd` ADD CONSTRAINT fk_verplichting_wmo_jeugd_aom_aanvraag_wmo_jeugd FOREIGN KEY (`aom_aanvraag_wmo_jeugd_id`) REFERENCES `aom_aanvraag_wmo_jeugd` (`aom_aanvraag_wmo_jeugd_id`);
-- unnamed (1 to 0..1, Connector_ID: 12008)

ALTER TABLE `aom_aanvraag_wmo_jeugd` ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (0..* to 1, Connector_ID: 12010)

