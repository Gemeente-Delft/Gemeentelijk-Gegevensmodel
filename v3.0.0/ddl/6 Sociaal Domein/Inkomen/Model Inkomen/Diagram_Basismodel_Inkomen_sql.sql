CREATE TABLE `component_soort` (
    `component_soort_id` INT PRIMARY KEY,
    `componentcode` VARCHAR(50),
    `kolom` VARCHAR(50),
    `kolomcode` VARCHAR(50),
    `omschrijving` TEXT,
    `regeling` VARCHAR(100),
    `regelingcode` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `inkomensvoorzieningsoort` (
    `inkomensvoorzieningsoort_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `regeling` VARCHAR(200),
    `regelingscode` VARCHAR(20),
    `vergoeding` VARCHAR(200),
    `vergoedingscode` VARCHAR(20),
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `regelingsoort` (
    `regelingsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `uitkerings_run` (
    `uitkerings_run_id` INT PRIMARY KEY,
    `datum_run` DATE,
    `frequentie` VARCHAR(20),
    `periode_run` VARCHAR(20),
    `soort_run` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `inkomensvoorziening` (
    `inkomensvoorziening_id` INT PRIMARY KEY,
    `administratieve_einddatum` DATE,
    `administratieve_startdatum` DATE,
    `bedrag` DECIMAL(10,2),
    `betalingsmomentcode` VARCHAR(4),
    `code` VARCHAR(4),
    `datum_toekenning` DATE,
    `eenmalig` BOOLEAN,
    `einddatum` DATE,
    `groep` VARCHAR(100),
    `indicatie_blokkering` BOOLEAN,
    `indicatie_studietoeslag` BOOLEAN,
    `indicatie_uitkering_splitsen` BOOLEAN,
    `indicatie_uitkeringsspecificatie` BOOLEAN,
    `ingangsdatum` DATE,
    `is_soort_voorziening_inkomensvoorzieningsoort_id` INT,
    `toekenningsdatum` DATE,
    `versterkkingsvorm` VARCHAR(200),
    `verwerkt_tot_en_met_datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `heeft_voorziening_inkomensvoorziening_id` INT,
    `is_partner_van_inkomensvoorziening_id` INT,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `component` (
    `component_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `begindatum_betrekkingop` DATE,
    `debet_credit` VARCHAR(50),
    `eindatum_betrekkingop` DATE,
    `groep` VARCHAR(50),
    `groepcode` VARCHAR(20),
    `grootboekcode` VARCHAR(50),
    `grootboekomschrijving` VARCHAR(100),
    `heeft_uitkerings_run_id` INT,
    `is_opgebouwd_uit_inkomensvoorziening_id` INT,
    `is_van_soort_component_soort_id` INT,
    `kostenplaats` VARCHAR(50),
    `omschrijving` VARCHAR(100),
    `rekening_nummer` VARCHAR(50),
    `toelichting` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `kp_clnt_inkmnsvrznng` (
    `kp_clnt_inkmnsvrznng_id` INT PRIMARY KEY,
    `client_id` INT,
    `inkomensvoorziening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `regeling` (
    `regeling_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `heeft_regeling_client_id` INT,
    `is_regelingsoort_regelingsoort_id` INT,
    `omschrijving` TEXT,
    `startdatum` DATE,
    `toekenningsdatum` DATE
) ENGINE=InnoDB;

ALTER TABLE `kp_clnt_inkmnsvrznng` ADD CONSTRAINT fk_kp_clnt_inkmnsvrznng_1 FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
-- client (many-to-many junction, Connector_ID: 11880)

ALTER TABLE `kp_clnt_inkmnsvrznng` ADD CONSTRAINT fk_kp_clnt_inkmnsvrznng_2 FOREIGN KEY (`inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- inkomensvoorziening (many-to-many junction, Connector_ID: 11880)

ALTER TABLE `regeling` ADD CONSTRAINT fk_regeling_heeft_regeling FOREIGN KEY (`heeft_regeling_client_id`) REFERENCES `client` (`client_id`);
-- heeft_regeling (1 to 0..*, Connector_ID: 11874)

ALTER TABLE `regeling` ADD CONSTRAINT fk_regeling_is_regelingsoort FOREIGN KEY (`is_regelingsoort_regelingsoort_id`) REFERENCES `regelingsoort` (`regelingsoort_id`);
-- is_regelingsoort (0..* to 1, Connector_ID: 11876)

ALTER TABLE `client` ADD CONSTRAINT fk_client_heeft_voorziening FOREIGN KEY (`heeft_voorziening_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- heeft_voorziening (1 to 1, Connector_ID: 11877)

ALTER TABLE `inkomensvoorziening` ADD CONSTRAINT fk_inkomensvoorziening_is_soort_voorziening FOREIGN KEY (`is_soort_voorziening_inkomensvoorzieningsoort_id`) REFERENCES `inkomensvoorzieningsoort` (`inkomensvoorzieningsoort_id`);
-- is_soort_voorziening (1 to 0..*, Connector_ID: 11878)

ALTER TABLE `client` ADD CONSTRAINT fk_client_is_partner_van FOREIGN KEY (`is_partner_van_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- is_partner_van (0 to 1, Connector_ID: 11882)

ALTER TABLE `component` ADD CONSTRAINT fk_component_is_opgebouwd_uit FOREIGN KEY (`is_opgebouwd_uit_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- is_opgebouwd_uit (1 to 1..*, Connector_ID: 11887)

ALTER TABLE `component` ADD CONSTRAINT fk_component_heeft FOREIGN KEY (`heeft_uitkerings_run_id`) REFERENCES `uitkerings_run` (`uitkerings_run_id`);
-- heeft (1..* to 1, Connector_ID: 11888)

ALTER TABLE `component` ADD CONSTRAINT fk_component_is_van_soort FOREIGN KEY (`is_van_soort_component_soort_id`) REFERENCES `component_soort` (`component_soort_id`);
-- is_van_soort (1..* to 1, Connector_ID: 11889)

