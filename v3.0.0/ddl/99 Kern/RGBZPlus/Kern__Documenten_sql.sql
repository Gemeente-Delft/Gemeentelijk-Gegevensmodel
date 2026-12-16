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

CREATE TABLE `samengesteld_document` (
    `document_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `enkelvoudig_document` (
    `document_id` INT PRIMARY KEY,
    `bestandsnaam` VARCHAR(255),
    `document_formaat` VARCHAR(10),
    `document_inhoud` VARCHAR(255),
    `document_link` VARCHAR(200),
    `document_status` VARCHAR(20),
    `document_taal` VARCHAR(20),
    `document_versie` VARCHAR(5),
    `omvat_samengesteld_document_id` INT
) ENGINE=InnoDB;

ALTER TABLE `enkelvoudig_document` ADD CONSTRAINT fk_enkelvoudig_document_gen_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- Generalization to document

ALTER TABLE `samengesteld_document` ADD CONSTRAINT fk_samengesteld_document_gen_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- Generalization to document

ALTER TABLE `enkelvoudig_document` ADD CONSTRAINT fk_enkelvoudig_document_omvat FOREIGN KEY (`omvat_samengesteld_document_id`) REFERENCES `samengesteld_document` (`document_id`);
-- omvat (0..1 to 2..*, Connector_ID: 11056)

