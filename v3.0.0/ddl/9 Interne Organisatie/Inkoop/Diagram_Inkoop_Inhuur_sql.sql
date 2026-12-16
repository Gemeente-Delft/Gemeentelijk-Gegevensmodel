CREATE TABLE `aanbesteding_inhuur` (
    `aanbesteding_inhuur_id` INT PRIMARY KEY,
    `aanvraag_gesloten` DATETIME,
    `aanvraagnummer` VARCHAR(80),
    `datum_creatie` DATETIME,
    `datum_opening_kluis` DATETIME,
    `datum_sluiting` DATETIME,
    `datum_verzending` DATETIME,
    `document_id` INT,
    `eigenaar_medewerker_id` INT,
    `fase` VARCHAR(80),
    `hoogste_tarief` DECIMAL(10,2),
    `laagste_tarief` DECIMAL(10,2),
    `mondt_uit_gunning_id` INT,
    `omschrijving` TEXT,
    `perceel` VARCHAR(80),
    `procedure` VARCHAR(80),
    `projectnaam` VARCHAR(200),
    `projectreferentie` VARCHAR(40),
    `publicatie` VARCHAR(80),
    `referentie` VARCHAR(80),
    `status` VARCHAR(80),
    `titel` VARCHAR(200),
    `type` VARCHAR(255),
    `valt_binnen_categorie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `categorie` (
    `categorie_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `omschrijving` VARCHAR(300)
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

CREATE TABLE `formulier_inhuur` (
    `formulier_inhuur_id` INT PRIMARY KEY,
    `aanvrager_medewerker_id` INT,
    `akkoord_financieel_adviseur` BOOLEAN,
    `akkoord_hr_adviseur` BOOLEAN,
    `datum_ingang_inhuur` DATE,
    `document_id` INT,
    `functienaam_inhuur` VARCHAR(200),
    `heeft_kostenplaats_id` INT,
    `mondt_uit_in_aanbesteding_inhuur_id` INT
) ENGINE=InnoDB;

CREATE TABLE `gunning` (
    `gunning_id` INT PRIMARY KEY,
    `bericht` VARCHAR(300),
    `betreft_kandidaat_id` INT,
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
    `omschrijving` VARCHAR(140),
    `oorspronkelijk_inkooporder_id` INT,
    `ordernummer` VARCHAR(8),
    `saldo` DECIMAL(10,2),
    `totaal_netto_bedrag` DECIMAL(10,2),
    `verplichting_aan_leverancier_id` INT,
    `wijze_van_aanbesteden` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kandidaat` (
    `kandidaat_id` INT PRIMARY KEY,
    `betreft_natuurlijk_persoon_id` INT,
    `biedt_aan_leverancier_id` INT,
    `datum_ingestuurd` DATETIME,
    `ingediend_voor_aanbesteding_inhuur_id` INT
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

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_lvrncr_ctgr` (
    `kp_lvrncr_ctgr_id` INT PRIMARY KEY,
    `leverancier_id` INT,
    `categorie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_mdwrkr_orgnstrschnhd` (
    `kp_mdwrkr_orgnstrschnhd_id` INT PRIMARY KEY,
    `medewerker_id` INT,
    `organisatorische_eenheid_id` INT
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

CREATE TABLE `natuurlijk_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat` VARCHAR(255),
    `anummer` VARCHAR(20),
    `bijzonder_nederlanderschap` VARCHAR(50),
    `burgerservicenummer` VARCHAR(9),
    `datum_geboorte` CHAR(8),
    `datum_overlijden` CHAR(8),
    `geboorteland` VARCHAR(255),
    `geboorteplaats` VARCHAR(200),
    `geslachtsaanduiding` VARCHAR(1),
    `geslachtsnaam` VARCHAR(200),
    `geslachtsnaam_aanschrijving` VARCHAR(200),
    `handlichting` VARCHAR(50),
    `indicatie_afscherming_persoonsgegevens` BOOLEAN,
    `indicatie_overleden` BOOLEAN,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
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

CREATE TABLE `uitnodiging` (
    `uitnodiging_id` INT PRIMARY KEY,
    `afgewezen` BOOLEAN,
    `betreft_aanbesteding_inhuur_id` INT,
    `datum` DATETIME,
    `geaccepteerd` BOOLEAN,
    `gericht_aan_leverancier_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_lvrncr_ctgr` ADD CONSTRAINT fk_kp_lvrncr_ctgr_1 FOREIGN KEY (`leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- leverancier (many-to-many junction, Connector_ID: 11194)

ALTER TABLE `kp_lvrncr_ctgr` ADD CONSTRAINT fk_kp_lvrncr_ctgr_2 FOREIGN KEY (`categorie_id`) REFERENCES `categorie` (`categorie_id`);
-- categorie (many-to-many junction, Connector_ID: 11194)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `formulier_inhuur` ADD CONSTRAINT fk_formulier_inhuur_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- unnamed (None to None, Connector_ID: 10881)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY (`vastlegging_als_contract_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE `aanbesteding_inhuur` ADD CONSTRAINT fk_aanbesteding_inhuur_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- unnamed (None to None, Connector_ID: 10884)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY (`is_verantwoordelijk_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY (`is_contactpersoon_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (`geleverd_via_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE `uitnodiging` ADD CONSTRAINT fk_uitnodiging_gericht_aan FOREIGN KEY (`gericht_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- gericht_aan (0..* to 1, Connector_ID: 11177)

ALTER TABLE `kandidaat` ADD CONSTRAINT fk_kandidaat_biedt_aan FOREIGN KEY (`biedt_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- biedt_aan (1 to 0..*, Connector_ID: 11180)

ALTER TABLE `kandidaat` ADD CONSTRAINT fk_kandidaat_betreft FOREIGN KEY (`betreft_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- betreft (0..* to 1, Connector_ID: 11181)

ALTER TABLE `gunning` ADD CONSTRAINT fk_gunning_inhuur FOREIGN KEY (`inhuur_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- inhuur (0..* to 0..1, Connector_ID: 11183)

ALTER TABLE `gunning` ADD CONSTRAINT fk_gunning_betreft FOREIGN KEY (`betreft_kandidaat_id`) REFERENCES `kandidaat` (`kandidaat_id`);
-- betreft (0..1 to 1, Connector_ID: 11185)

ALTER TABLE `formulier_inhuur` ADD CONSTRAINT fk_formulier_inhuur_aanvrager FOREIGN KEY (`aanvrager_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- aanvrager (0..* to 1, Connector_ID: 11190)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_contractant FOREIGN KEY (`contractant_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (`bovenliggend_contract_id`) REFERENCES `contract` (`contract_id`);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE `kandidaat` ADD CONSTRAINT fk_kandidaat_ingediend_voor FOREIGN KEY (`ingediend_voor_aanbesteding_inhuur_id`) REFERENCES `aanbesteding_inhuur` (`aanbesteding_inhuur_id`);
-- ingediend_voor (0..* to 1, Connector_ID: 11202)

ALTER TABLE `formulier_inhuur` ADD CONSTRAINT fk_formulier_inhuur_mondt_uit_in FOREIGN KEY (`mondt_uit_in_aanbesteding_inhuur_id`) REFERENCES `aanbesteding_inhuur` (`aanbesteding_inhuur_id`);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11203)

ALTER TABLE `uitnodiging` ADD CONSTRAINT fk_uitnodiging_betreft FOREIGN KEY (`betreft_aanbesteding_inhuur_id`) REFERENCES `aanbesteding_inhuur` (`aanbesteding_inhuur_id`);
-- betreft (0..* to 1, Connector_ID: 11204)

ALTER TABLE `aanbesteding_inhuur` ADD CONSTRAINT fk_aanbesteding_inhuur_valt_binnen FOREIGN KEY (`valt_binnen_categorie_id`) REFERENCES `categorie` (`categorie_id`);
-- valt_binnen (0..* to 1, Connector_ID: 11205)

ALTER TABLE `aanbesteding_inhuur` ADD CONSTRAINT fk_aanbesteding_inhuur_eigenaar FOREIGN KEY (`eigenaar_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- eigenaar (0..* to 0..1, Connector_ID: 11206)

ALTER TABLE `aanbesteding_inhuur` ADD CONSTRAINT fk_aanbesteding_inhuur_mondt_uit FOREIGN KEY (`mondt_uit_gunning_id`) REFERENCES `gunning` (`gunning_id`);
-- mondt_uit (1 to 0..1, Connector_ID: 11208)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE `formulier_inhuur` ADD CONSTRAINT fk_formulier_inhuur_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..* to 1, Connector_ID: 11273)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY (`betreft_contract_id`) REFERENCES `contract` (`contract_id`);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY (`verplichting_aan_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

