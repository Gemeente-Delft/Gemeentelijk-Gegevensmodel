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
    `toekenningsdatum` DATE,
    `versterkkingsvorm` VARCHAR(200),
    `verwerkt_tot_en_met_datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `huisvestingsoort` (
    `huisvestingsoort_id` INT PRIMARY KEY,
    `begindatum_geldigheid` DATE,
    `einddatum_geldigheid` DATE,
    `omschrijving` TEXT,
    `soorthuisvesting_code` VARCHAR(4),
    `soort_huisvesting_inkomensvoorziening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `reden_blokkering` (
    `reden_blokkering_id` INT PRIMARY KEY,
    `begindatum_geldigheid` DATE,
    `einddatum_geldigheid` DATE,
    `omschrijving` TEXT,
    `reden_blokkering_code` VARCHAR(4),
    `reden_blokkering_inkomensvoorziening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `reden_instroom` (
    `reden_instroom_id` INT PRIMARY KEY,
    `begindatum_geldigheid` DATE,
    `cbs_code` VARCHAR(4),
    `cbs_omschrijving` TEXT,
    `einddatum_geldigheid` DATE,
    `omschrijving` TEXT,
    `reden_instroom_code` VARCHAR(4),
    `reden_instroom_inkomensvoorziening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `reden_uitstroom` (
    `reden_uitstroom_id` INT PRIMARY KEY,
    `begindatum_geldigheid` DATE,
    `cbs_code` VARCHAR(4),
    `cbs_omschrijving` TEXT,
    `einddatum_geldigheid` DATE,
    `omschrijving` TEXT,
    `reden_uitstroom_code` VARCHAR(4),
    `reden_uitstroom_inkomensvoorziening_id` INT
) ENGINE=InnoDB;

ALTER TABLE `reden_blokkering` ADD CONSTRAINT fk_reden_blokkering_reden_blokkering FOREIGN KEY (`reden_blokkering_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- reden_blokkering (1 to 0..*, Connector_ID: 11883)

ALTER TABLE `reden_instroom` ADD CONSTRAINT fk_reden_instroom_reden_instroom FOREIGN KEY (`reden_instroom_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- reden_instroom (1 to 1..*, Connector_ID: 11884)

ALTER TABLE `reden_uitstroom` ADD CONSTRAINT fk_reden_uitstroom_reden_uitstroom FOREIGN KEY (`reden_uitstroom_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- reden_uitstroom (1 to 0..*, Connector_ID: 11885)

ALTER TABLE `huisvestingsoort` ADD CONSTRAINT fk_huisvestingsoort_soort_huisvesting FOREIGN KEY (`soort_huisvesting_inkomensvoorziening_id`) REFERENCES `inkomensvoorziening` (`inkomensvoorziening_id`);
-- soort_huisvesting (1 to 0..*, Connector_ID: 11886)

