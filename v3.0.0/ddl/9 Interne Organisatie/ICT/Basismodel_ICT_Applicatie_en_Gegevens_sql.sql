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

CREATE TABLE `classificatie` (
    `classificatie_id` INT PRIMARY KEY,
    `bevat_persoonsgegevens` BOOLEAN,
    `gerelateerd_persoonsgegevens` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `datatype` (
    `datatype_id` INT PRIMARY KEY,
    `datum_opname` DATE,
    `definitie` TEXT,
    `domein` VARCHAR(255),
    `ea_guid` VARCHAR(36),
    `herkomst` VARCHAR(255),
    `kardinaliteit` VARCHAR(40),
    `lengte` VARCHAR(40),
    `naam` VARCHAR(255),
    `patroon` VARCHAR(40),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `externe_bron` (
    `externe_bron_id` INT PRIMARY KEY,
    `guid` VARCHAR(36),
    `naam` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `generalisatie` (
    `generalisatie_id` INT PRIMARY KEY,
    `datum_opname` DATE,
    `definitie` TEXT,
    `ea_guid` VARCHAR(36),
    `herkomst` VARCHAR(255),
    `herkomst_definitie` VARCHAR(255),
    `indicatie_materiele_historie` BOOLEAN,
    `naam` VARCHAR(255),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `objecttype` (
    `objecttype_id` INT PRIMARY KEY,
    `datum_opname` DATE,
    `definitie` TEXT,
    `ea_guid` VARCHAR(36),
    `generalisatie_id` INT,
    `herkomst` VARCHAR(255),
    `herkomst_definitie` VARCHAR(255),
    `indicatie_abstract` BOOLEAN,
    `kwaliteit` VARCHAR(255),
    `naam` VARCHAR(255),
    `populatie` TEXT,
    `stereotype` VARCHAR(255),
    `toelichting` TEXT,
    `unieke_aanduiding` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `attribuutsoort` (
    `attribuutsoort_id` INT PRIMARY KEY,
    `authentiek` BOOLEAN,
    `bezit_objecttype_id` INT,
    `datum_opname` DATE,
    `definitie` TEXT,
    `domein` VARCHAR(80),
    `ea_guid` VARCHAR(36),
    `heeft_datatype_id` INT,
    `herkomst` VARCHAR(80),
    `herkomst_definitie` VARCHAR(80),
    `identificerend` BOOLEAN,
    `indicatie_afleidbaar` BOOLEAN,
    `indicatie_materiele_historie` BOOLEAN,
    `kardinaliteit` VARCHAR(40),
    `lengte` VARCHAR(40),
    `mogelijk_geen_waarde` BOOLEAN,
    `naam` VARCHAR(80),
    `patroon` VARCHAR(40),
    `precisie` INT,
    `stereotype` VARCHAR(40),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `gegeven` (
    `gegeven_id` INT PRIMARY KEY,
    `alias` VARCHAR(255),
    `bevat_applicatie_id` INT,
    `ea_guid` VARCHAR(36),
    `gedefinieerd_door_objecttype_id` INT,
    `levert_externe_bron_id` INT,
    `naam` VARCHAR(255),
    `stereotype` VARCHAR(255),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `relatiesoort` (
    `relatiesoort_id` INT PRIMARY KEY,
    `authentiek` BOOLEAN,
    `bezit_objecttype_id` INT,
    `datum_opname` DATE,
    `definitie` TEXT,
    `ea_guid` VARCHAR(36),
    `gerelateerd_objecttype_objecttype_id` INT,
    `herkomst` VARCHAR(80),
    `herkomst_definitie` VARCHAR(80),
    `indicatie_afleidbaar` BOOLEAN,
    `indicatie_materiele_historie` BOOLEAN,
    `kardinaliteit` VARCHAR(40),
    `mogelijk_geen_waarde` BOOLEAN,
    `naam` VARCHAR(80),
    `toelichting` TEXT,
    `unidirectioneel` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kp_ggvn_clssfct` (
    `kp_ggvn_clssfct_id` INT PRIMARY KEY,
    `gegeven_id` INT,
    `classificatie_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_ggvn_clssfct` ADD CONSTRAINT fk_kp_ggvn_clssfct_1 FOREIGN KEY (`gegeven_id`) REFERENCES `gegeven` (`gegeven_id`);
-- gegeven (many-to-many junction, Connector_ID: 11427)

ALTER TABLE `kp_ggvn_clssfct` ADD CONSTRAINT fk_kp_ggvn_clssfct_2 FOREIGN KEY (`classificatie_id`) REFERENCES `classificatie` (`classificatie_id`);
-- classificatie (many-to-many junction, Connector_ID: 11427)

ALTER TABLE `relatiesoort` ADD CONSTRAINT fk_relatiesoort_gerelateerd_objecttype FOREIGN KEY (`gerelateerd_objecttype_objecttype_id`) REFERENCES `objecttype` (`objecttype_id`);
-- gerelateerd_objecttype (0..* to 1, Connector_ID: 11404)

ALTER TABLE `relatiesoort` ADD CONSTRAINT fk_relatiesoort_bezit FOREIGN KEY (`bezit_objecttype_id`) REFERENCES `objecttype` (`objecttype_id`);
-- bezit (1 to 0..*, Connector_ID: 11405)

ALTER TABLE `objecttype` ADD CONSTRAINT fk_objecttype_generalisatie FOREIGN KEY (`generalisatie_id`) REFERENCES `generalisatie` (`generalisatie_id`);
-- unnamed (1 to 0..1, Connector_ID: 11414)

ALTER TABLE `gegeven` ADD CONSTRAINT fk_gegeven_gedefinieerd_door FOREIGN KEY (`gedefinieerd_door_objecttype_id`) REFERENCES `objecttype` (`objecttype_id`);
-- gedefinieerd_door (0..* to 0..1, Connector_ID: 11415)

ALTER TABLE `gegeven` ADD CONSTRAINT fk_gegeven_levert FOREIGN KEY (`levert_externe_bron_id`) REFERENCES `externe_bron` (`externe_bron_id`);
-- levert (0..1 to 0..*, Connector_ID: 11417)

ALTER TABLE `attribuutsoort` ADD CONSTRAINT fk_attribuutsoort_bezit FOREIGN KEY (`bezit_objecttype_id`) REFERENCES `objecttype` (`objecttype_id`);
-- bezit (0..1 to 0..*, Connector_ID: 11428)

ALTER TABLE `attribuutsoort` ADD CONSTRAINT fk_attribuutsoort_heeft FOREIGN KEY (`heeft_datatype_id`) REFERENCES `datatype` (`datatype_id`);
-- heeft (0..* to 0..1, Connector_ID: 11429)

ALTER TABLE `gegeven` ADD CONSTRAINT fk_gegeven_bevat FOREIGN KEY (`bevat_applicatie_id`) REFERENCES `applicatie` (`applicatie_id`);
-- bevat (0..1 to 0..*, Connector_ID: 11433)

