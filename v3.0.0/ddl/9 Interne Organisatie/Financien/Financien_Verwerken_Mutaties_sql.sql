CREATE TABLE `applicatie` (
    `applicatie_id` INT PRIMARY KEY,
    `applicatie_url` VARCHAR(255),
    `beheerstatus` INT,
    `beleidsdomein` VARCHAR(255),
    `categorie` VARCHAR(255),
    `guid` VARCHAR(36),
    `naam` VARCHAR(255),
    `omschrijving` TEXT,
    `packagingstatus` INT
) ENGINE=InnoDB;

CREATE TABLE `bankrekening` (
    `bankrekening_id` INT PRIMARY KEY,
    `bank` VARCHAR(80),
    `nummer` VARCHAR(14),
    `tennaamstelling` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `externe_bron` (
    `externe_bron_id` INT PRIMARY KEY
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

CREATE TABLE `referentiegrootboekrekening` (
    `referentiegrootboekrekening_id` INT PRIMARY KEY,
    `niveau` INT,
    `omschrijving` VARCHAR(300),
    `omslagcode` VARCHAR(20),
    `referentiecode` VARCHAR(20),
    `referentiegrootboeknummer` VARCHAR(20),
    `versie_rgs` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `verbijzonderingsoort` (
    `verbijzonderingsoort_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `waardelijst` VARCHAR(2048)
) ENGINE=InnoDB;

CREATE TABLE `bankafschrift` (
    `bankafschrift_id` INT PRIMARY KEY,
    `datum` DATE,
    `heeft_bankrekening_id` INT,
    `nummer` INT
) ENGINE=InnoDB;

CREATE TABLE `batch` (
    `batch_id` INT PRIMARY KEY,
    `datum` DATE,
    `heeft_herkomst_applicatie_id` INT,
    `heeft_herkomst_externe_bron_id` INT,
    `nummer` INT,
    `tijd` TIME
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
    `omschrijving` VARCHAR(200),
    `schrijft_op_kostenplaats_id` INT
) ENGINE=InnoDB;

CREATE TABLE `hoofdrekening` (
    `hoofdrekening_id` INT PRIMARY KEY,
    `is_van_soort_referentiegrootboekrekening_id` INT,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(8),
    `omschrijving` VARCHAR(200),
    `pia_hoofcategorie_omschrijving` VARCHAR(80),
    `pia_hoofdcategorie_code` VARCHAR(20),
    `subcode` VARCHAR(20),
    `subcode_omschrijving` VARCHAR(80),
    `valt_binnen_hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_hfdrknng_kstnplts` (
    `kp_hfdrknng_kstnplts_id` INT PRIMARY KEY,
    `hoofdrekening_id` INT,
    `kostenplaats_id` INT
) ENGINE=InnoDB;

CREATE TABLE `mutatie` (
    `mutatie_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datum` DATE,
    `heeft_betrekking_op_kostenplaats_id` INT,
    `naar_hoofdrekening_id` INT,
    `van_hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `subrekening` (
    `subrekening_id` INT PRIMARY KEY,
    `heeft_hoofdrekening_id` INT,
    `heeft_kostenplaats_id` INT,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(20),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `werkorder` (
    `werkorder_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `documentnummer` INT,
    `heeft_hoofdrekening_id` INT,
    `heeft_kostenplaats_id` INT,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `werkordertype` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `bankafschriftregel` (
    `bankafschriftregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `bij` BOOLEAN,
    `datum` DATE,
    `heeft_bankafschrift_id` INT,
    `leidt_tot_mutatie_id` INT,
    `rekening_van` VARCHAR(14)
) ENGINE=InnoDB;

CREATE TABLE `batchregel` (
    `batchregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datum_betaling` DATE,
    `heeft_batch_id` INT,
    `leidt_tot_mutatie_id` INT,
    `omschrijving` VARCHAR(200),
    `rekening_naar` VARCHAR(14),
    `rekening_van` VARCHAR(14)
) ENGINE=InnoDB;

CREATE TABLE `factuurregel` (
    `factuurregel_id` INT PRIMARY KEY,
    `aantal` INT,
    `bedrag_btw` DECIMAL(10,2),
    `bedrag_ex_btw` DECIMAL(10,2),
    `btw_percentage` INT,
    `heeft_factuur_id` INT,
    `leidt_tot_mutatie_id` INT,
    `nummer` INT,
    `omschrijving` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `verbijzondering` (
    `verbijzondering_id` INT PRIMARY KEY,
    `heeft_mutatie_id` INT,
    `is_van_soort_verbijzonderingsoort_id` INT,
    `omschrijving` TEXT,
    `waarde` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `betaling` (
    `betaling_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datumtijd` DATETIME,
    `komt_voor_op_bankafschriftregel_id` INT,
    `naar_bankrekening_id` INT,
    `omschrijving` VARCHAR(200),
    `valuta` VARCHAR(3),
    `van_bankrekening_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_1 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_2 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `mutatie` ADD CONSTRAINT fk_mutatie_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 11271)

ALTER TABLE `subrekening` ADD CONSTRAINT fk_subrekening_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (1 to 0..*, Connector_ID: 11276)

ALTER TABLE `werkorder` ADD CONSTRAINT fk_werkorder_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (1 to 0..*, Connector_ID: 11277)

ALTER TABLE `mutatie` ADD CONSTRAINT fk_mutatie_naar FOREIGN KEY (`naar_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- naar (0..* to 1, Connector_ID: 11288)

ALTER TABLE `mutatie` ADD CONSTRAINT fk_mutatie_van FOREIGN KEY (`van_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- van (0..* to 1, Connector_ID: 11289)

ALTER TABLE `werkorder` ADD CONSTRAINT fk_werkorder_heeft_2 FOREIGN KEY (`heeft_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- heeft (1 to 0..*, Connector_ID: 11290)

ALTER TABLE `subrekening` ADD CONSTRAINT fk_subrekening_heeft_2 FOREIGN KEY (`heeft_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- heeft (1 to 0..*, Connector_ID: 11291)

ALTER TABLE `hoofdrekening` ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY (`valt_binnen_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE `factuurregel` ADD CONSTRAINT fk_factuurregel_leidt_tot FOREIGN KEY (`leidt_tot_mutatie_id`) REFERENCES `mutatie` (`mutatie_id`);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11294)

ALTER TABLE `factuurregel` ADD CONSTRAINT fk_factuurregel_heeft FOREIGN KEY (`heeft_factuur_id`) REFERENCES `factuur` (`factuur_id`);
-- heeft (1 to 1..*, Connector_ID: 11296)

ALTER TABLE `factuur` ADD CONSTRAINT fk_factuur_schrijft_op FOREIGN KEY (`schrijft_op_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- schrijft_op (0..* to 0..1, Connector_ID: 11298)

ALTER TABLE `batchregel` ADD CONSTRAINT fk_batchregel_leidt_tot FOREIGN KEY (`leidt_tot_mutatie_id`) REFERENCES `mutatie` (`mutatie_id`);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11311)

ALTER TABLE `batchregel` ADD CONSTRAINT fk_batchregel_heeft FOREIGN KEY (`heeft_batch_id`) REFERENCES `batch` (`batch_id`);
-- heeft (1 to 0..*, Connector_ID: 11312)

ALTER TABLE `batch` ADD CONSTRAINT fk_batch_heeft_herkomst FOREIGN KEY (`heeft_herkomst_externe_bron_id`) REFERENCES `externe_bron` (`externe_bron_id`);
-- heeft_herkomst (0..* to 1, Connector_ID: 11313)

ALTER TABLE `betaling` ADD CONSTRAINT fk_betaling_naar FOREIGN KEY (`naar_bankrekening_id`) REFERENCES `bankrekening` (`bankrekening_id`);
-- naar (1 to 0..*, Connector_ID: 11314)

ALTER TABLE `betaling` ADD CONSTRAINT fk_betaling_van FOREIGN KEY (`van_bankrekening_id`) REFERENCES `bankrekening` (`bankrekening_id`);
-- van (1 to 0..*, Connector_ID: 11315)

ALTER TABLE `betaling` ADD CONSTRAINT fk_betaling_komt_voor_op FOREIGN KEY (`komt_voor_op_bankafschriftregel_id`) REFERENCES `bankafschriftregel` (`bankafschriftregel_id`);
-- komt_voor_op (0..* to 0..1, Connector_ID: 11316)

ALTER TABLE `bankafschriftregel` ADD CONSTRAINT fk_bankafschriftregel_leidt_tot FOREIGN KEY (`leidt_tot_mutatie_id`) REFERENCES `mutatie` (`mutatie_id`);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11317)

ALTER TABLE `bankafschrift` ADD CONSTRAINT fk_bankafschrift_heeft FOREIGN KEY (`heeft_bankrekening_id`) REFERENCES `bankrekening` (`bankrekening_id`);
-- heeft (1 to 0..*, Connector_ID: 11318)

ALTER TABLE `bankafschriftregel` ADD CONSTRAINT fk_bankafschriftregel_heeft FOREIGN KEY (`heeft_bankafschrift_id`) REFERENCES `bankafschrift` (`bankafschrift_id`);
-- heeft (1 to 0..*, Connector_ID: 11319)

ALTER TABLE `batch` ADD CONSTRAINT fk_batch_heeft_herkomst_2 FOREIGN KEY (`heeft_herkomst_applicatie_id`) REFERENCES `applicatie` (`applicatie_id`);
-- heeft_herkomst (1 to 0..*, Connector_ID: 11432)

ALTER TABLE `verbijzondering` ADD CONSTRAINT fk_verbijzondering_heeft FOREIGN KEY (`heeft_mutatie_id`) REFERENCES `mutatie` (`mutatie_id`);
-- heeft (1 to 0..*, Connector_ID: 12314)

ALTER TABLE `verbijzondering` ADD CONSTRAINT fk_verbijzondering_is_van_soort FOREIGN KEY (`is_van_soort_verbijzonderingsoort_id`) REFERENCES `verbijzonderingsoort` (`verbijzonderingsoort_id`);
-- is_van_soort (0..* to 1, Connector_ID: 12315)

ALTER TABLE `hoofdrekening` ADD CONSTRAINT fk_hoofdrekening_is_van_soort FOREIGN KEY (`is_van_soort_referentiegrootboekrekening_id`) REFERENCES `referentiegrootboekrekening` (`referentiegrootboekrekening_id`);
-- is_van_soort (0..* to 0..1, Connector_ID: 12320)

