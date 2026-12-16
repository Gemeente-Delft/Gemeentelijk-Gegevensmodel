CREATE TABLE `besluittype` (
    `besluittype_id` INT PRIMARY KEY,
    `besluitcategorie` VARCHAR(40),
    `besluittype_omschrijving` VARCHAR(80),
    `besluittype_omschrijving_generiek` VARCHAR(80),
    `datum_begin_geldigheid_besluittype` CHAR(8),
    `datum_einde_geldigheid_besluittype` CHAR(8),
    `indicatie_publicatie` VARCHAR(1),
    `publicatietekst` VARCHAR(1000),
    `publicatietermijn` INT,
    `reactietermijn` INT
) ENGINE=InnoDB;

CREATE TABLE `documenttype` (
    `documenttype_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_documenttype` CHAR(8),
    `datum_einde_geldigheid_documenttype` CHAR(8),
    `document_categorie` VARCHAR(80),
    `documenttype_omschrijving` VARCHAR(80),
    `documenttype_omschrijving_generiek` VARCHAR(80),
    `documenttype_trefwoord` VARCHAR(30)
) ENGINE=InnoDB;

CREATE TABLE `vestiging_van_zaakbehandelende_organisatie` (
    `vestiging_van_zaakbehandelende_organisatie_id` INT PRIMARY KEY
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
    `is_van_documenttype_id` INT,
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `is_deel_van_organisatorische_eenheid_id` INT,
    `is_gehuisvest_in_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `samengesteld_document` (
    `document_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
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

CREATE TABLE `betrokkene` (
    `betrokkene_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `identificatie` VARCHAR(50),
    `is_medewerker_id` INT,
    `is_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_mdwrkr_orgnstrschnhd` (
    `kp_mdwrkr_orgnstrschnhd_id` INT PRIMARY KEY,
    `medewerker_id` INT,
    `organisatorische_eenheid_id` INT
) ENGINE=InnoDB;

CREATE TABLE `zaaktype` (
    `zaaktype_id` INT PRIMARY KEY,
    `archiefcode` VARCHAR(20),
    `datum_begin_geldigheid_zaaktype` CHAR(8),
    `datum_einde_geldigheid_zaaktype` CHAR(8),
    `doorlooptijd_behandeling` INT,
    `indicatie_publicatie` VARCHAR(1),
    `is_verantwoordelijke_voor_medewerker_id` INT,
    `is_verantwoordelijke_voor_organisatorische_eenheid_id` INT,
    `publicatietekst` VARCHAR(1000),
    `servicenorm_behandeling` INT,
    `trefwoord` VARCHAR(30),
    `vertrouwelijk_aanduiding` VARCHAR(20),
    `zaakcategorie` VARCHAR(40),
    `zaaktype_omschrijving` VARCHAR(80),
    `zaaktype_omschrijving_generiek` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `statustype` (
    `statustype_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_statustype` CHAR(8),
    `datum_einde_geldigheid_statustype` CHAR(8),
    `doorlooptijd_status` INT,
    `heeft_zaaktype_id` INT,
    `statustype_omschrijving` VARCHAR(80),
    `statustype_omschrijving_generiek` VARCHAR(80),
    `statustype_volgnummer` INT
) ENGINE=InnoDB;

CREATE TABLE `zaak` (
    `zaak_id` INT PRIMARY KEY,
    `archiefnominatie` VARCHAR(1),
    `datum_einde` DATE,
    `datum_einde_gepland` DATE,
    `datum_einde_uiterlijke_afdoening` DATE,
    `datum_laatste_betaling` DATE,
    `datum_publicatie` DATE,
    `datum_registratie` DATE,
    `datum_start` DATE,
    `datum_vernietiging_dossier` DATE,
    `duur_verlenging` INT,
    `heeft_betrekking_op_andere_zaak_id` INT,
    `indicatie_betaling` VARCHAR(12),
    `indicatie_deelzaken` BOOLEAN,
    `indicatie_opschorting` VARCHAR(1),
    `is_deelzaak_van_zaak_id` INT,
    `is_van_zaaktype_id` INT,
    `leges` VARCHAR(100),
    `omschrijving` VARCHAR(80),
    `omschrijving_resultaat` VARCHAR(80),
    `reden_opschorting` VARCHAR(200),
    `reden_verlenging` VARCHAR(200),
    `toelichting` VARCHAR(1000),
    `toelichting_resultaat` VARCHAR(1000),
    `vertrouwelijkheid` VARCHAR(40),
    `zaakidentificatie` VARCHAR(40),
    `zaakniveau` INT
) ENGINE=InnoDB;

CREATE TABLE `besluit` (
    `besluit_id` INT PRIMARY KEY,
    `besluitidentificatie` VARCHAR(50),
    `besluittoelichting` VARCHAR(1000),
    `datum_besluit` DATE,
    `datum_publicatie` DATE,
    `datum_start` DATE,
    `datum_uiterlijke_reactie` DATE,
    `datum_verval` DATE,
    `datum_verzending` DATE,
    `is_uitkomst_van_zaak_id` INT,
    `is_van_besluittype_id` INT,
    `is_vastgelegd_in_document_id` INT,
    `omschrijving` VARCHAR(200),
    `reden_verval` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kp_btrkkn_zk` (
    `kp_btrkkn_zk_id` INT PRIMARY KEY,
    `betrokkene_id` INT,
    `zaak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_dcmnt` (
    `kp_zk_dcmnt_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_mdwrkr` (
    `kp_zk_mdwrkr_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `status` (
    `status_id` INT PRIMARY KEY,
    `datum_status_gezet` DATE,
    `heeft_zaak_id` INT,
    `indicatie_iaatst_gezette_status` VARCHAR(1),
    `is_van_statustype_id` INT,
    `statustoelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `kp_bslt_dcmnt` (
    `kp_bslt_dcmnt_id` INT PRIMARY KEY,
    `besluit_id` INT,
    `document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `object` (
    `object_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `betreft_zaak_id` INT,
    `domein` VARCHAR(200),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(50),
    `indicatie_risico` BOOLEAN,
    `is_besluit_id` INT,
    `kadastrale_aanduiding` VARCHAR(30),
    `naam` VARCHAR(200),
    `objecttype` VARCHAR(3),
    `toelichting` TEXT
) ENGINE=InnoDB;

ALTER TABLE `enkelvoudig_document` ADD CONSTRAINT fk_enkelvoudig_document_gen_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- Generalization to document

ALTER TABLE `samengesteld_document` ADD CONSTRAINT fk_samengesteld_document_gen_document FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- Generalization to document

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_mdwrkr_orgnstrschnhd` ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY (`betrokkene_id`) REFERENCES `betrokkene` (`betrokkene_id`);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_bslt_dcmnt` ADD CONSTRAINT fk_kp_bslt_dcmnt_1 FOREIGN KEY (`besluit_id`) REFERENCES `besluit` (`besluit_id`);
-- besluit (many-to-many junction, Connector_ID: 11074)

ALTER TABLE `kp_bslt_dcmnt` ADD CONSTRAINT fk_kp_bslt_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11074)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY (`is_van_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `statustype` ADD CONSTRAINT fk_statustype_heeft FOREIGN KEY (`heeft_zaaktype_id`) REFERENCES `zaaktype` (`zaaktype_id`);
-- heeft (1 to 1..*, Connector_ID: 11023)

ALTER TABLE `status` ADD CONSTRAINT fk_status_heeft FOREIGN KEY (`heeft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft (1 to 0..*, Connector_ID: 11024)

ALTER TABLE `status` ADD CONSTRAINT fk_status_is_van FOREIGN KEY (`is_van_statustype_id`) REFERENCES `statustype` (`statustype_id`);
-- is_van (0..* to 1, Connector_ID: 11025)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `zaaktype` ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY (`is_verantwoordelijke_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11028)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_gehuisvest_in FOREIGN KEY (`is_gehuisvest_in_vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- is_gehuisvest_in (1..* to 1, Connector_ID: 11029)

ALTER TABLE `object` ADD CONSTRAINT fk_object_betreft FOREIGN KEY (`betreft_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- betreft (0..1 to 1, Connector_ID: 11041)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY (`is_verantwoordelijk_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE `zaaktype` ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor_2 FOREIGN KEY (`is_verantwoordelijke_voor_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY (`is_contactpersoon_voor_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE `enkelvoudig_document` ADD CONSTRAINT fk_enkelvoudig_document_omvat FOREIGN KEY (`omvat_samengesteld_document_id`) REFERENCES `samengesteld_document` (`document_id`);
-- omvat (0..1 to 2..*, Connector_ID: 11056)

ALTER TABLE `document` ADD CONSTRAINT fk_document_is_van FOREIGN KEY (`is_van_documenttype_id`) REFERENCES `documenttype` (`documenttype_id`);
-- is_van (0..* to 1, Connector_ID: 11059)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY (`is_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- IS (0..1 to 1, Connector_ID: 11063)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is_2 FOREIGN KEY (`is_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- IS (0..1 to 1, Connector_ID: 11065)

ALTER TABLE `object` ADD CONSTRAINT fk_object_is FOREIGN KEY (`is_besluit_id`) REFERENCES `besluit` (`besluit_id`);
-- IS (0..1 to 1.., Connector_ID: 11070)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_van FOREIGN KEY (`is_van_besluittype_id`) REFERENCES `besluittype` (`besluittype_id`);
-- is_van (0..* to 1, Connector_ID: 11071)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_uitkomst_van FOREIGN KEY (`is_uitkomst_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_uitkomst_van (0..* to 1, Connector_ID: 11072)

ALTER TABLE `besluit` ADD CONSTRAINT fk_besluit_is_vastgelegd_in FOREIGN KEY (`is_vastgelegd_in_document_id`) REFERENCES `document` (`document_id`);
-- is_vastgelegd_in (0..1 to 0..1, Connector_ID: 11073)

