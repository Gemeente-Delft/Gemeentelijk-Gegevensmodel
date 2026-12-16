CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `afgehandeld` BOOLEAN,
    `categorie` VARCHAR(200),
    `categoriecode` VARCHAR(80),
    `datum_aanmaak` DATE,
    `datum_afhandeling` DATE,
    `datum_begin_status` DATE,
    `datum_eerste_reactie` DATETIME,
    `datum_einde_status` DATE,
    `datum_norm_afhandeling` DATETIME,
    `hoofdcategorie` VARCHAR(80),
    `hoofdcategoriecode` VARCHAR(80),
    `identificatie` VARCHAR(40),
    `indicatie_hoge_prioriteit` BOOLEAN,
    `kanaal` VARCHAR(80),
    `onderwerp` VARCHAR(200),
    `onderwerpcode` VARCHAR(80),
    `resultaat` VARCHAR(80),
    `soort` VARCHAR(80),
    `status` VARCHAR(80),
    `statuscode` VARCHAR(80),
    `status_volgorde` VARCHAR(80),
    `subcategorie` VARCHAR(200),
    `subcategoriecode` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `beoordelingsoort_enum` (
    `beoordelingsoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `beoordelingsoort_enum` (`beoordelingsoort_enum_id`, value) VALUES
    (1, 'NIET_OKE'),
    (2, 'NIET_RELEVANT'),
    (3, 'OKE');

CREATE TABLE `boa` (
    `boa_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `object` (
    `object_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `domein` VARCHAR(200),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(50),
    `indicatie_risico` BOOLEAN,
    `kadastrale_aanduiding` VARCHAR(30),
    `naam` VARCHAR(200),
    `objecttype` VARCHAR(3),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `combibon` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `sanctie` VARCHAR(250)
) ENGINE=InnoDB;

CREATE TABLE `fietsregistratie` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `gelabeld` BOOLEAN,
    `verwijderd` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `waarneming` (
    `aanvraag_of_melding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `vth_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `activiteit` VARCHAR(80),
    `beoordeling_enum_id` INT,
    `datum_seponering` DATE,
    `datumtijd_tot` DATETIME,
    `geseponeerd` BOOLEAN,
    `locatie` GEOMETRY,
    `organisatieonderdeel` VARCHAR(80),
    `overtredingscode` VARCHAR(20),
    `overtredingsgroep` VARCHAR(200),
    `referentienummer` VARCHAR(80),
    `resultaat` VARCHAR(80),
    `soort_vth_melding` VARCHAR(80),
    `status` VARCHAR(40),
    `straatnaam` VARCHAR(250),
    `taaktype` VARCHAR(80),
    `verbalisant_boa_id` INT,
    `zaaknummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `foto` (
    `foto_id` INT PRIMARY KEY,
    `bestandsgrootte` INT,
    `bestandsnaam` VARCHAR(200),
    `bestandstype` VARCHAR(80),
    `datumtijd` DATETIME,
    `heeft_vth_melding_id` INT,
    `locatie` GEOMETRY,
    `pixels_x` INT,
    `pixels_y` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vth_mldng_objct` (
    `kp_vth_mldng_objct_id` INT PRIMARY KEY,
    `vth_melding_id` INT,
    `object_id` INT
) ENGINE=InnoDB;

ALTER TABLE `combibon` ADD CONSTRAINT fk_combibon_gen_vth_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `vth_melding` (`aanvraag_of_melding_id`);
-- Generalization to vth_melding

ALTER TABLE `fietsregistratie` ADD CONSTRAINT fk_fietsregistratie_gen_vth_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `vth_melding` (`aanvraag_of_melding_id`);
-- Generalization to vth_melding

ALTER TABLE `vth_melding` ADD CONSTRAINT fk_vth_melding_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `waarneming` ADD CONSTRAINT fk_waarneming_gen_vth_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `vth_melding` (`aanvraag_of_melding_id`);
-- Generalization to vth_melding

ALTER TABLE `kp_vth_mldng_objct` ADD CONSTRAINT fk_kp_vth_mldng_objct_1 FOREIGN KEY (`vth_melding_id`) REFERENCES `vth_melding` (`aanvraag_of_melding_id`);
-- vth_melding (many-to-many junction, Connector_ID: 12230)

ALTER TABLE `kp_vth_mldng_objct` ADD CONSTRAINT fk_kp_vth_mldng_objct_2 FOREIGN KEY (`object_id`) REFERENCES `object` (`object_id`);
-- object (many-to-many junction, Connector_ID: 12230)

ALTER TABLE `foto` ADD CONSTRAINT fk_foto_heeft FOREIGN KEY (`heeft_vth_melding_id`) REFERENCES `vth_melding` (`aanvraag_of_melding_id`);
-- heeft (0..1 to 0..*, Connector_ID: 12231)

ALTER TABLE `vth_melding` ADD CONSTRAINT fk_vth_melding_verbalisant FOREIGN KEY (`verbalisant_boa_id`) REFERENCES `boa` (`boa_id`);
-- verbalisant (1 to 0..*, Connector_ID: 12259)

ALTER TABLE `vth_melding` ADD CONSTRAINT fk_vth_melding_beoordeling_enum_id FOREIGN KEY (`beoordeling_enum_id`) REFERENCES `beoordelingsoort_enum` (`beoordelingsoort_enum_id`);
-- beoordeling_enum_id (1 to 1, Connector_ID: enum_ref)

