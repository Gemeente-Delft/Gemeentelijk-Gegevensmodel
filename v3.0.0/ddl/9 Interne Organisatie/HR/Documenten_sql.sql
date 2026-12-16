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

CREATE TABLE `arbeidsovereenkomst` (
    `arbeidsovereenkomst_id` INT PRIMARY KEY,
    `arbeidsovereenkomst_document_id` INT,
    `banenafspraak` BOOLEAN,
    `cao` VARCHAR(255),
    `contractsoort` VARCHAR(255),
    `periodiek` INT,
    `reden_einde` VARCHAR(255),
    `salaris` DECIMAL(10,2),
    `schaal` INT
) ENGINE=InnoDB;

CREATE TABLE `werknemer` (
    `werknemer_id` INT PRIMARY KEY,
    `geboortedatum` DATE,
    `naam` VARCHAR(80),
    `personeelsdossier_document_id` INT,
    `voornaam` VARCHAR(40),
    `woonplaats` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `beoordeling` (
    `beoordeling_id` INT PRIMARY KEY,
    `beoordeeld_door_werknemer_id` INT,
    `beoordeling_van_werknemer_id` INT,
    `datum` DATE,
    `omschrijving` TEXT,
    `oordeel` VARCHAR(80),
    `vastlegging_document_id` INT
) ENGINE=InnoDB;

ALTER TABLE `werknemer` ADD CONSTRAINT fk_werknemer_personeelsdossier FOREIGN KEY (`personeelsdossier_document_id`) REFERENCES `document` (`document_id`);
-- personeelsdossier (None to None, Connector_ID: 10886)

ALTER TABLE `arbeidsovereenkomst` ADD CONSTRAINT fk_arbeidsovereenkomst_arbeidsovereenkomst FOREIGN KEY (`arbeidsovereenkomst_document_id`) REFERENCES `document` (`document_id`);
-- arbeidsovereenkomst (None to None, Connector_ID: 10888)

ALTER TABLE `beoordeling` ADD CONSTRAINT fk_beoordeling_vastlegging FOREIGN KEY (`vastlegging_document_id`) REFERENCES `document` (`document_id`);
-- vastlegging (None to None, Connector_ID: 10889)

ALTER TABLE `beoordeling` ADD CONSTRAINT fk_beoordeling_beoordeling_van FOREIGN KEY (`beoordeling_van_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- beoordeling_van (1 to 0..*, Connector_ID: 11263)

ALTER TABLE `beoordeling` ADD CONSTRAINT fk_beoordeling_beoordeeld_door FOREIGN KEY (`beoordeeld_door_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- beoordeeld_door (1 to 0..*, Connector_ID: 11264)

