CREATE TABLE `domein_taakveld` (
    `domein_taakveld_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `prijzenboek` (
    `prijzenboek_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `onderwerp` (
    `onderwerp_id` INT PRIMARY KEY,
    `valt_binnen_domein_taakveld_id` INT
) ENGINE=InnoDB;

CREATE TABLE `product` (
    `product_id` INT PRIMARY KEY,
    `valt_binnen_domein_taakveld_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_prjznbk_prdct` (
    `kp_prjznbk_prdct_id` INT PRIMARY KEY,
    `prijzenboek_id` INT,
    `product_id` INT
) ENGINE=InnoDB;

CREATE TABLE `zaaktype` (
    `zaaktype_id` INT PRIMARY KEY,
    `archiefcode` VARCHAR(20),
    `betreft_product_id` INT,
    `datum_begin_geldigheid_zaaktype` CHAR(8),
    `datum_einde_geldigheid_zaaktype` CHAR(8),
    `doorlooptijd_behandeling` INT,
    `indicatie_publicatie` VARCHAR(1),
    `publicatietekst` VARCHAR(1000),
    `servicenorm_behandeling` INT,
    `trefwoord` VARCHAR(30),
    `vertrouwelijk_aanduiding` VARCHAR(20),
    `zaakcategorie` VARCHAR(40),
    `zaaktype_omschrijving` VARCHAR(80),
    `zaaktype_omschrijving_generiek` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `dienst` (
    `dienst_id` INT PRIMARY KEY,
    `betreft_product_id` INT,
    `heeft_onderwerp_id` INT,
    `start_zaaktype_id` INT,
    `valt_binnen_domein_taakveld_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_prjznbk_prdct` ADD CONSTRAINT fk_kp_prjznbk_prdct_1 FOREIGN KEY (`prijzenboek_id`) REFERENCES `prijzenboek` (`prijzenboek_id`);
-- prijzenboek (many-to-many junction, Connector_ID: 11403)

ALTER TABLE `kp_prjznbk_prdct` ADD CONSTRAINT fk_kp_prjznbk_prdct_2 FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);
-- product (many-to-many junction, Connector_ID: 11403)

ALTER TABLE `zaaktype` ADD CONSTRAINT fk_zaaktype_betreft FOREIGN KEY (`betreft_product_id`) REFERENCES `product` (`product_id`);
-- betreft (0..1 to 0..*, Connector_ID: 11402)

ALTER TABLE `product` ADD CONSTRAINT fk_product_valt_binnen FOREIGN KEY (`valt_binnen_domein_taakveld_id`) REFERENCES `domein_taakveld` (`domein_taakveld_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11418)

ALTER TABLE `onderwerp` ADD CONSTRAINT fk_onderwerp_valt_binnen FOREIGN KEY (`valt_binnen_domein_taakveld_id`) REFERENCES `domein_taakveld` (`domein_taakveld_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11419)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_betreft FOREIGN KEY (`betreft_product_id`) REFERENCES `product` (`product_id`);
-- betreft (0..* to 0..1, Connector_ID: 11420)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_heeft FOREIGN KEY (`heeft_onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- heeft (0..* to 1, Connector_ID: 11421)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_start FOREIGN KEY (`start_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- start (0..* to 0..1, Connector_ID: 11422)

ALTER TABLE `dienst` ADD CONSTRAINT fk_dienst_valt_binnen FOREIGN KEY (`valt_binnen_domein_taakveld_id`) REFERENCES `domein_taakveld` (`domein_taakveld_id`);
-- valt_binnen (0..* to 1, Connector_ID: 11423)

