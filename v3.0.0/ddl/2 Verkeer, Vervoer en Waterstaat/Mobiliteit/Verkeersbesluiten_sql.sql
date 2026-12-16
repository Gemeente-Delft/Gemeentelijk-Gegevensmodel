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

CREATE TABLE `verkeersbesluit` (
    `verkeersbesluit_id` INT PRIMARY KEY,
    `datum_besluit` DATE,
    `datum_einde` DATETIME,
    `datum_start` DATETIME,
    `huisnummer` VARCHAR(40),
    `is_vastgelegd_in_document_id` INT,
    `postcode` VARCHAR(6),
    `referentienummer` VARCHAR(80),
    `straat` VARCHAR(200),
    `titel` VARCHAR(250)
) ENGINE=InnoDB;

ALTER TABLE `verkeersbesluit` ADD CONSTRAINT fk_verkeersbesluit_is_vastgelegd_in FOREIGN KEY (`is_vastgelegd_in_document_id`) REFERENCES `document` (`document_id`);
-- is_vastgelegd_in (1 to 1, Connector_ID: 12217)

