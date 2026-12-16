CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `is_deel_van_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `product_of_dienst` (
    `product_of_dienst_id` INT PRIMARY KEY,
    `afhandeltijd` INT,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `betrokkene` (
    `betrokkene_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `identificatie` VARCHAR(50),
    `is_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `klantbeoordeling` (
    `klantbeoordeling_id` INT PRIMARY KEY,
    `beoordeling` VARCHAR(10),
    `categorie` VARCHAR(50),
    `contact_opnemen` BOOLEAN,
    `dd_beoordeling` DATE,
    `doet_betrokkene_id` INT,
    `kanaal` VARCHAR(100),
    `onderwerp` VARCHAR(50),
    `sub_categorie` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `klantbeoordelingreden` (
    `klantbeoordelingreden_id` INT PRIMARY KEY,
    `heeft_klantbeoordeling_id` INT,
    `reden` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `kp_orgnstrschnhd_klntbrdlng` (
    `kp_orgnstrschnhd_klntbrdlng_id` INT PRIMARY KEY,
    `organisatorische_eenheid_id` INT,
    `klantbeoordeling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_prdctfdnst_klntbrdlng` (
    `kp_prdctfdnst_klntbrdlng_id` INT PRIMARY KEY,
    `product_of_dienst_id` INT,
    `klantbeoordeling_id` INT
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
    `heeft_klantbeoordeling_id` INT,
    `indicatie_betaling` VARCHAR(12),
    `indicatie_deelzaken` BOOLEAN,
    `indicatie_opschorting` VARCHAR(1),
    `is_deelzaak_van_zaak_id` INT,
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

CREATE TABLE `kp_btrkkn_zk` (
    `kp_btrkkn_zk_id` INT PRIMARY KEY,
    `betrokkene_id` INT,
    `zaak_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY (`betrokkene_id`) REFERENCES `betrokkene` (`betrokkene_id`);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_prdctfdnst_klntbrdlng` ADD CONSTRAINT fk_kp_prdctfdnst_klntbrdlng_1 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11152)

ALTER TABLE `kp_prdctfdnst_klntbrdlng` ADD CONSTRAINT fk_kp_prdctfdnst_klntbrdlng_2 FOREIGN KEY (`klantbeoordeling_id`) REFERENCES `klantbeoordeling` (`klantbeoordeling_id`);
-- klantbeoordeling (many-to-many junction, Connector_ID: 11152)

ALTER TABLE `kp_orgnstrschnhd_klntbrdlng` ADD CONSTRAINT fk_kp_orgnstrschnhd_klntbrdlng_1 FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11154)

ALTER TABLE `kp_orgnstrschnhd_klntbrdlng` ADD CONSTRAINT fk_kp_orgnstrschnhd_klntbrdlng_2 FOREIGN KEY (`klantbeoordeling_id`) REFERENCES `klantbeoordeling` (`klantbeoordeling_id`);
-- klantbeoordeling (many-to-many junction, Connector_ID: 11154)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY (`is_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- IS (0..1 to 1, Connector_ID: 11065)

ALTER TABLE `klantbeoordeling` ADD CONSTRAINT fk_klantbeoordeling_doet FOREIGN KEY (`doet_betrokkene_id`) REFERENCES `betrokkene` (`betrokkene_id`);
-- doet (1 to 0..*, Connector_ID: 11151)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft FOREIGN KEY (`heeft_klantbeoordeling_id`) REFERENCES `klantbeoordeling` (`klantbeoordeling_id`);
-- heeft (1 to 0..1, Connector_ID: 11153)

ALTER TABLE `klantbeoordelingreden` ADD CONSTRAINT fk_klantbeoordelingreden_heeft FOREIGN KEY (`heeft_klantbeoordeling_id`) REFERENCES `klantbeoordeling` (`klantbeoordeling_id`);
-- heeft (1 to 0..*, Connector_ID: 11155)

