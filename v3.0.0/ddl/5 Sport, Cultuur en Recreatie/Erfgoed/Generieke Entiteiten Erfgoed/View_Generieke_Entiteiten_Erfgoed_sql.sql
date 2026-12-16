CREATE TABLE `erfgoed_object` (
    `erfgoed_object_id` INT PRIMARY KEY,
    `datering_tot` INT,
    `datering_vanaf` INT,
    `omschrijving` TEXT,
    `titel` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `foto` (
    `foto_id` INT PRIMARY KEY,
    `bestandsgrootte` INT,
    `bestandsnaam` VARCHAR(200),
    `bestandstype` VARCHAR(80),
    `datumtijd` DATETIME,
    `locatie` GEOMETRY,
    `pixels_x` INT,
    `pixels_y` INT
) ENGINE=InnoDB;

CREATE TABLE `historische_rol` (
    `historische_rol_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat` VARCHAR(255),
    `anummer` VARCHAR(20),
    `bijzonder_nederlanderschap` VARCHAR(50),
    `burgerservicenummer` VARCHAR(9),
    `datum_geboorte` CHAR(8),
    `datum_overlijden` CHAR(8),
    `geboorteland` VARCHAR(255),
    `geboorteplaats` VARCHAR(200),
    `geslachtsaanduiding` VARCHAR(1),
    `geslachtsnaam` VARCHAR(200),
    `geslachtsnaam_aanschrijving` VARCHAR(200),
    `handlichting` VARCHAR(50),
    `indicatie_afscherming_persoonsgegevens` BOOLEAN,
    `indicatie_overleden` BOOLEAN,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `objectclassificatie` (
    `objectclassificatie_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `video_opname` (
    `video_opname_id` INT PRIMARY KEY,
    `bestandsgrootte` INT,
    `datumtijd` DATETIME,
    `lengte` INT,
    `videoformaat` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `archiefstuk` (
    `erfgoed_object_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `inventarisnummer` VARCHAR(20),
    `omvang` VARCHAR(40),
    `openbaarheidsbeperking` BOOLEAN,
    `trefwoorden` VARCHAR(200),
    `uiterlijke_vorm` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `museumobject` (
    `erfgoed_object_id` INT PRIMARY KEY,
    `afmeting` VARCHAR(300),
    `bezit_tot` DATE,
    `bezit_vanaf` DATE,
    `medium` VARCHAR(300),
    `verkrijging` VARCHAR(300)
) ENGINE=InnoDB;

CREATE TABLE `kp_ft_erfgd_objct` (
    `kp_ft_erfgd_objct_id` INT PRIMARY KEY,
    `foto_id` INT,
    `erfgoed_object_id` INT
) ENGINE=InnoDB;

CREATE TABLE `auteur` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `datum_geboorte` DATE,
    `datum_overlijden` DATE
) ENGINE=InnoDB;

CREATE TABLE `historisch_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `beroep` VARCHAR(200),
    `datum_geboorte` DATE,
    `datum_overlijden` DATE,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `publiek_toegankelijk` BOOLEAN,
    `woonde_op` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `kp_erfgd_objct_objctclssfct` (
    `kp_erfgd_objct_objctclssfct_id` INT PRIMARY KEY,
    `erfgoed_object_id` INT,
    `objectclassificatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vd_opnm_erfgd_objct` (
    `kp_vd_opnm_erfgd_objct_id` INT PRIMARY KEY,
    `video_opname_id` INT,
    `erfgoed_object_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_hstrsch_prsn_erfgd_objct` (
    `kp_hstrsch_prsn_erfgd_objct_id` INT PRIMARY KEY,
    `historisch_persoon_id` INT,
    `erfgoed_object_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_msmbjct_hstrsch_prsn` (
    `kp_msmbjct_hstrsch_prsn_id` INT PRIMARY KEY,
    `museumobject_id` INT,
    `historisch_persoon_id` INT
) ENGINE=InnoDB;

ALTER TABLE `archiefstuk` ADD CONSTRAINT fk_archiefstuk_gen_erfgoed_object FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- Generalization to erfgoed_object

ALTER TABLE `auteur` ADD CONSTRAINT fk_auteur_gen_historisch_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `historisch_persoon` (`natuurlijk_persoon_id`);
-- Generalization to historisch_persoon

ALTER TABLE `historisch_persoon` ADD CONSTRAINT fk_historisch_persoon_gen_natuurlijk_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `museumobject` ADD CONSTRAINT fk_museumobject_gen_erfgoed_object FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- Generalization to erfgoed_object

ALTER TABLE `kp_msmbjct_hstrsch_prsn` ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_1 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`erfgoed_object_id`);
-- museumobject (many-to-many junction, Connector_ID: 12035)

ALTER TABLE `kp_msmbjct_hstrsch_prsn` ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_2 FOREIGN KEY (`historisch_persoon_id`) REFERENCES `historisch_persoon` (`natuurlijk_persoon_id`);
-- historisch_persoon (many-to-many junction, Connector_ID: 12035)

ALTER TABLE `kp_hstrsch_prsn_erfgd_objct` ADD CONSTRAINT fk_kp_hstrsch_prsn_erfgd_objct_1 FOREIGN KEY (`historisch_persoon_id`) REFERENCES `historisch_persoon` (`natuurlijk_persoon_id`);
-- historisch_persoon (many-to-many junction, Connector_ID: 12083)

ALTER TABLE `kp_hstrsch_prsn_erfgd_objct` ADD CONSTRAINT fk_kp_hstrsch_prsn_erfgd_objct_2 FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- erfgoed_object (many-to-many junction, Connector_ID: 12083)

ALTER TABLE `kp_ft_erfgd_objct` ADD CONSTRAINT fk_kp_ft_erfgd_objct_1 FOREIGN KEY (`foto_id`) REFERENCES `foto` (`foto_id`);
-- foto (many-to-many junction, Connector_ID: 12086)

ALTER TABLE `kp_ft_erfgd_objct` ADD CONSTRAINT fk_kp_ft_erfgd_objct_2 FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- erfgoed_object (many-to-many junction, Connector_ID: 12086)

ALTER TABLE `kp_vd_opnm_erfgd_objct` ADD CONSTRAINT fk_kp_vd_opnm_erfgd_objct_1 FOREIGN KEY (`video_opname_id`) REFERENCES `video_opname` (`video_opname_id`);
-- video_opname (many-to-many junction, Connector_ID: 12087)

ALTER TABLE `kp_vd_opnm_erfgd_objct` ADD CONSTRAINT fk_kp_vd_opnm_erfgd_objct_2 FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- erfgoed_object (many-to-many junction, Connector_ID: 12087)

ALTER TABLE `kp_erfgd_objct_objctclssfct` ADD CONSTRAINT fk_kp_erfgd_objct_objctclssfct_1 FOREIGN KEY (`erfgoed_object_id`) REFERENCES `erfgoed_object` (`erfgoed_object_id`);
-- erfgoed_object (many-to-many junction, Connector_ID: 12088)

ALTER TABLE `kp_erfgd_objct_objctclssfct` ADD CONSTRAINT fk_kp_erfgd_objct_objctclssfct_2 FOREIGN KEY (`objectclassificatie_id`) REFERENCES `objectclassificatie` (`objectclassificatie_id`);
-- objectclassificatie (many-to-many junction, Connector_ID: 12088)

