CREATE TABLE `maatregel` (
    `maatregel_id` INT PRIMARY KEY,
    `datum_aanvang_maatregel` DATE,
    `datum_einde_maatregel` DATE,
    `datum_vaststelling_maatregel` DATE,
    `identificatie` TEXT,
    `type_maatregel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `boete` (
    `maatregel_id` INT PRIMARY KEY,
    `bedrag_boete` DECIMAL(10,2),
    `boetevorm` TEXT,
    `reden_boete` TEXT,
    `voorwaarde_boete` TEXT
) ENGINE=InnoDB;

CREATE TABLE `maatregel_op_uitkering` (
    `maatregel_id` INT PRIMARY KEY,
    `code_reden_maatregel` VARCHAR(255),
    `motivatie_vermindering_maatregel` TEXT,
    `percentage_maatregel` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `normafwijking` (
    `normafwijking_id` INT PRIMARY KEY,
    `datum_vaststelling_normafwijking` DATE,
    `datum_vaststelling_verwijtbaarheid` DATE,
    `identificatie` TEXT,
    `motivatie_verwijtbaarheid` TEXT,
    `normafwijking_leidt_tot_maatregel_maatregel_id` INT,
    `recidive` VARCHAR(255),
    `type_normafwijking` VARCHAR(255),
    `verwijtbaarheid` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `afwijkende_maatregel` (
    `maatregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `code_reden_afwijking_maatregel` TEXT,
    `motivatie_afwijking_maatregel` TEXT,
    `percentage` DECIMAL(5,2),
    `refereert_maatregel_op_uitkering_id` INT
) ENGINE=InnoDB;

ALTER TABLE `afwijkende_maatregel` ADD CONSTRAINT fk_afwijkende_maatregel_gen_maatregel FOREIGN KEY (`maatregel_id`) REFERENCES `maatregel` (`maatregel_id`);
-- Generalization to maatregel

ALTER TABLE `boete` ADD CONSTRAINT fk_boete_gen_maatregel FOREIGN KEY (`maatregel_id`) REFERENCES `maatregel` (`maatregel_id`);
-- Generalization to maatregel

ALTER TABLE `maatregel_op_uitkering` ADD CONSTRAINT fk_maatregel_op_uitkering_gen_maatregel FOREIGN KEY (`maatregel_id`) REFERENCES `maatregel` (`maatregel_id`);
-- Generalization to maatregel

ALTER TABLE `normafwijking` ADD CONSTRAINT fk_normafwijking_normafwijking_leidt_tot_maatregel FOREIGN KEY (`normafwijking_leidt_tot_maatregel_maatregel_id`) REFERENCES `maatregel` (`maatregel_id`);
-- normafwijking_leidt_tot_maatregel (0..1 to 1..1, Connector_ID: 11870)

ALTER TABLE `afwijkende_maatregel` ADD CONSTRAINT fk_afwijkende_maatregel_refereert FOREIGN KEY (`refereert_maatregel_op_uitkering_id`) REFERENCES `maatregel_op_uitkering` (`maatregel_id`);
-- refereert (1..1 to 1..1, Connector_ID: 11872)

