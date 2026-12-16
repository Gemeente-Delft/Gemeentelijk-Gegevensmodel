CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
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

CREATE TABLE `reden_aanvraag` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `diensttype` TEXT,
    `gewenste_ingangsdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `aanvraag` (
    `aanvraag_id` INT PRIMARY KEY,
    `aanvraagdatum` DATE,
    `code_ontvangende_gemeente` VARCHAR(4),
    `doet_aanvraag_client_id` INT
) ENGINE=InnoDB;

CREATE TABLE `debiteur` (
    `debiteur_id` INT PRIMARY KEY,
    `eigen_kenmerk` TEXT,
    `opvoerdatum` DATE,
    `soort_debiteur` VARCHAR(255),
    `verwijst_client_id` INT
) ENGINE=InnoDB;

CREATE TABLE `normafwijking` (
    `normafwijking_id` INT PRIMARY KEY,
    `datum_vaststelling_normafwijking` DATE,
    `datum_vaststelling_verwijtbaarheid` DATE,
    `identificatie` TEXT,
    `motivatie_verwijtbaarheid` TEXT,
    `recidive` VARCHAR(255),
    `type_normafwijking` VARCHAR(255),
    `veroorzaakt_client_id` INT,
    `verwijtbaarheid` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `terugvorderingsverzoek` (
    `terugvorderingsverzoek_id` INT PRIMARY KEY,
    `aanmaakdatum` DATE,
    `behandelstatus_verzoek` VARCHAR(255),
    `betreft_client_id` INT,
    `categorie` VARCHAR(255),
    `fiscaal` VARCHAR(255),
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `priotype` TEXT,
    `regeling` VARCHAR(255),
    `subcategorie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `leveringscomponent` (
    `leveringscomponent_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `einddatum` DATE,
    `gevalsrubriek` VARCHAR(255),
    `heeft_kostenplaats_id` INT,
    `omschrijving_afwijking` TEXT,
    `percentage` DECIMAL(5,2),
    `periode_startdatum` DATE,
    `soort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `profiel` (
    `profiel_id` INT PRIMARY KEY,
    `bevat_reden_aanvraag_id` INT,
    `datum_aanvang_profiel` DATE,
    `datum_einde_profiel` DATE,
    `heeft_client_id` INT,
    `profieltype` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `leveringsspecificatie` (
    `leveringsspecificatie_id` INT PRIMARY KEY,
    `bestaat_uit_leveringscomponent_id` INT,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `periodiciteit` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `leveringsopdracht` (
    `leveringsopdracht_id` INT PRIMARY KEY,
    `bestaat_uit_leveringsspecificatie_id` INT,
    `leveringskanaal` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `dienst` (
    `dienst_id` INT PRIMARY KEY,
    `aantal_kostendelers` INT,
    `begindatum` DATE,
    `einddatum` DATE,
    `in_kader_van_leveringsopdracht_id` INT,
    `neemt_dienst_af_client_id` INT,
    `periodiciteit_statusformulier` VARCHAR(255),
    `startdatum_statusformulier` DATE,
    `terugvorderingsverzoek_betreft_dienst_terugvorderingsverzoek_id` INT
) ENGINE=InnoDB;

ALTER TABLE `profiel` ADD CONSTRAINT fk_profiel_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (1 to 1..*, Connector_ID: 11739)

ALTER TABLE `terugvorderingsverzoek` ADD CONSTRAINT fk_terugvorderingsverzoek_betreft FOREIGN KEY (`betreft_client_id`) REFERENCES `client` (`client_id`);
-- betreft (0..* to 1..2, Connector_ID: 11809)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_verwijst FOREIGN KEY (`verwijst_client_id`) REFERENCES `client` (`client_id`);
-- verwijst (0..1 to 1, Connector_ID: 11828)

ALTER TABLE `profiel` ADD CONSTRAINT fk_profiel_bevat FOREIGN KEY (`bevat_reden_aanvraag_id`) REFERENCES `reden_aanvraag` (`reden_aanvraag_id`);
-- bevat (1 to 0..1, Connector_ID: 11851)

ALTER TABLE `normafwijking` ADD CONSTRAINT fk_normafwijking_veroorzaakt FOREIGN KEY (`veroorzaakt_client_id`) REFERENCES `client` (`client_id`);
-- veroorzaakt (1 to 0..*, Connector_ID: 11868)

ALTER TABLE `leveringsopdracht` ADD CONSTRAINT fk_leveringsopdracht_bestaat_uit FOREIGN KEY (`bestaat_uit_leveringsspecificatie_id`) REFERENCES `leveringsspecificatie` (`leveringsspecificatie_id`);
-- bestaat_uit (1..* to 1..1, Connector_ID: 11895)

ALTER TABLE `leveringsspecificatie` ADD CONSTRAINT fk_leveringsspecificatie_bestaat_uit FOREIGN KEY (`bestaat_uit_leveringscomponent_id`) REFERENCES `leveringscomponent` (`leveringscomponent_id`);
-- bestaat_uit (1..* to 1..1, Connector_ID: 11897)

ALTER TABLE `leveringscomponent` ADD CONSTRAINT fk_leveringscomponent_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..* to 0..1, Connector_ID: 11899)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_neemt_dienst_af FOREIGN KEY (`neemt_dienst_af_client_id`) REFERENCES `client` (`client_id`);
-- neemt_dienst_af (1..2 to 0..*, Connector_ID: 11906)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_in_kader_van FOREIGN KEY (`in_kader_van_leveringsopdracht_id`) REFERENCES `leveringsopdracht` (`leveringsopdracht_id`);
-- in_kader_van (1..1 to 1..*, Connector_ID: 11908)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_terugvorderingsverzoek_betreft_dienst FOREIGN KEY (`terugvorderingsverzoek_betreft_dienst_terugvorderingsverzoek_id`) REFERENCES `terugvorderingsverzoek` (`terugvorderingsverzoek_id`);
-- terugvorderingsverzoek_betreft_dienst (1..1 to 0..*, Connector_ID: 11909)

ALTER TABLE `aanvraag` ADD CONSTRAINT fk_aanvraag_doet_aanvraag FOREIGN KEY (`doet_aanvraag_client_id`) REFERENCES `client` (`client_id`);
-- doet_aanvraag (1 to 0..*, Connector_ID: 11918)

