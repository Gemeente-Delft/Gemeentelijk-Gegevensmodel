CREATE TABLE `beheerobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `aangemaakt_door` VARCHAR(200),
    `begin_garantieperiode` DATE,
    `beheergebied` VARCHAR(255),
    `beheerobject_memo` TEXT,
    `beschermde_flora_en_fauna` BOOLEAN,
    `buurt` VARCHAR(80),
    `datum_mutatie` DATE,
    `datum_oplevering` DATE,
    `datum_publicatie_lv` DATE,
    `datum_verwijdering` DATE,
    `einde_garantieperiode` DATE,
    `gebiedstype` VARCHAR(255),
    `gemeente` VARCHAR(80),
    `gewijzigd_door` VARCHAR(200),
    `grondsoort` VARCHAR(255),
    `grondsoort_plus` VARCHAR(255),
    `object_begin_tijd` DATETIME,
    `object_eindtijd` DATETIME,
    `onderhoudsplichtige` VARCHAR(255),
    `openbare_ruimte` VARCHAR(80),
    `postcode` VARCHAR(6),
    `stadsdeel` VARCHAR(80),
    `theoretisch_eindejaar` INT,
    `tijdstip_registratie` DATETIME,
    `type_beheerder` VARCHAR(255),
    `type_beheerder_plus` VARCHAR(255),
    `type_eigenaar` VARCHAR(255),
    `type_eigenaar_plus` VARCHAR(255),
    `type_ligging` VARCHAR(255),
    `waterschap` VARCHAR(80),
    `wijk` VARCHAR(80),
    `woonplaats` VARCHAR(80),
    `zettingsgevoeligheid` VARCHAR(255),
    `zettingsgevoeligheid_plus` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `im_geo_object` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `geometrie_soort` VARCHAR(40),
    `identificatie` VARCHAR(255),
    `verwijst_naar_beheerobject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `begroeid_terreindeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `fysiek_voorkomen` VARCHAR(255),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(255),
    `kruinlijngeometrie` GEOMETRY,
    `lod0_geometrie` GEOMETRY,
    `op_talud` BOOLEAN,
    `plus_fysiek_voorkomen` VARCHAR(255),
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `functioneel_gebied` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_functioneel_gebied` DATE,
    `datum_einde_geldigheid_functioneel_gebied` DATE,
    `geometrie_functioneel_gebied` GEOMETRY,
    `identificatie_functioneel_gebied` VARCHAR(255),
    `naam_functioneel_gebied` VARCHAR(40),
    `status_functioneel_gebied` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `gebouwinstallatie` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_gebouwinstallatie` DATE,
    `datum_einde_geldigheid_gebouwinstallatie` DATE,
    `geometrie_gebouwinstallatie` GEOMETRY,
    `identificatie_gebouwinstallatie` VARCHAR(255),
    `lod0_geometrie_gebouwinstallatie` GEOMETRY,
    `relatieve_hoogteligging_gebouwinstallatie` INT,
    `status_gebouwinstallatie` VARCHAR(255),
    `type_gebouwinstallatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `inrichtingselement` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_inrichtingselement` DATE,
    `datum_einde_geldigheid_inrichtingselement` DATE,
    `geometrie_inrichtingselement` GEOMETRY,
    `identificatie_inrichtingselement` VARCHAR(255),
    `lod0_geometrie_inrichtingselement` GEOMETRY,
    `plus_type_inrichtingselement` VARCHAR(255),
    `relatieve_hoogteligging_inrichtingselement` INT,
    `status_inrichtingselement` VARCHAR(255),
    `type_inrichtingselement` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kunstwerkdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_kunstwerkdeel` DATE,
    `datum_einde_geldigheid_kunstwerkdeel` DATE,
    `geometrie_kunstwerkdeel` VARCHAR(255),
    `identificatie_kunstwerkdeel` VARCHAR(255),
    `lod0_geometrie_kunstwerkdeel` GEOMETRY,
    `lod1_geometrie_kunstwerkdeel` GEOMETRY,
    `lod2_geometrie_kunstwerkdeel` GEOMETRY,
    `lod3_geometrie_kunstwerkdeel` GEOMETRY,
    `relatieve_hoogteligging_kunstwerkdeel` INT,
    `status_kunstwerkdeel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `onbegroeid_terreindeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `fysiek_voorkomen` VARCHAR(255),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(255),
    `kruinlijngeometrie` GEOMETRY,
    `onbegroeid_terreindeel_op_talud` BOOLEAN,
    `plus_fysiek_voorkomen` VARCHAR(255),
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `ondersteunend_waterdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(255),
    `plus_type` VARCHAR(255),
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255),
    `type` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `ondersteunend_wegdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `functie` VARCHAR(255),
    `fysiek_voorkomen` VARCHAR(255),
    `geometrie` GEOMETRY,
    `identificatie` VARCHAR(255),
    `kruinlijngeometrie` GEOMETRY,
    `lod0_geometrie` GEOMETRY,
    `op_talud` BOOLEAN,
    `plus_functie` VARCHAR(255),
    `plus_fysiek_voorkomen` VARCHAR(255),
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overbruggingsdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_overbruggingsdeel` DATE,
    `datum_einde_geldigheid_overbruggingsdeel` DATE,
    `geometrie_overbruggingsdeel` GEOMETRY,
    `hoort_bij_type_overbrugging` VARCHAR(255),
    `identificatie_overbruggingsdeel` VARCHAR(255),
    `lod0_geometrie_overbruggingsdeel` GEOMETRY,
    `overbrugging_is_beweegbaar` TEXT,
    `relatieve_hoogteligging_overbruggingsdeel` INT,
    `status_overbruggingsdeel` VARCHAR(255),
    `type_overbruggingsdeel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overig_benoemd_terrein` (
    `im_geo_object_id` INT PRIMARY KEY,
    `gebruiksdoel_overig_benoemd_terrein` VARCHAR(255),
    `overig_benoemd_terrein_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overig_bouwwerk` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_overig_bouwwerk` DATE,
    `datum_einde_geldigheid_overig_bouwwerk` DATE,
    `geometrie_overig_bouwwerk` GEOMETRY,
    `identificatie_overig_bouwwerk` VARCHAR(255),
    `lod0_geometrie_overig_bouwwerk` GEOMETRY,
    `lod1_geometrie_overig_bouwwerk` GEOMETRY,
    `lod2_geometrie_overig_bouwwerk` GEOMETRY,
    `lod3_geometrie_overig_bouwwerk` GEOMETRY,
    `relatieve_hoogteligging_overig_bouwwerk` INT,
    `status_overig_bouwwerk` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overige_scheiding` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_overige_scheiding` DATE,
    `datum_einde_geldigheid_overige_scheiding` DATE,
    `geometrie_overige_scheiding` GEOMETRY,
    `identificatie_overige_scheiding` VARCHAR(255),
    `lod0_geometrie_overige_scheiding` GEOMETRY,
    `lod1_geometrie_overige_scheiding` GEOMETRY,
    `lod2_geometrie_overige_scheiding` GEOMETRY,
    `lod3_geometrie_overige_scheiding` GEOMETRY,
    `relatieve_hoogteligging_overige_scheiding` INT,
    `status_overige_scheiding` VARCHAR(255),
    `type_overige_scheiding` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `pand` (
    `im_geo_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `bruto_inhoud_pand` INT,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` TEXT,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie_bovenaanzicht` GEOMETRY,
    `geometrie_maaiveld` GEOMETRY,
    `geometrie_punt` GEOMETRY,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `oorspronkelijk_bouwjaar` INT,
    `oppervlakte` INT,
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255),
    `status_voortgang_bouw` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `scheiding` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_scheiding` DATE,
    `datum_einde_geldigheid_scheiding` DATE,
    `geometrie_scheiding` GEOMETRY,
    `identificatie_scheiding` VARCHAR(255),
    `lod0_geometrie_scheiding` GEOMETRY,
    `lod1_geometrie_scheiding` GEOMETRY,
    `lod2_geometrie_scheiding` GEOMETRY,
    `lod3_geometrie_scheiding` GEOMETRY,
    `relatieve_hoogteligging_scheiding` INT,
    `status_scheiding` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `spoor` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_spoor` DATE,
    `datum_einde_geldigheid_spoor` DATE,
    `geometrie_spoor` GEOMETRY,
    `identificatie_spoor` VARCHAR(255),
    `lod0_geometrie_spoor` GEOMETRY,
    `relatieve_hoogteligging_spoor` INT,
    `status_spoor` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `tunneldeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_tunneldeel` DATE,
    `datum_einde_geldigheid_tunneldeel` DATE,
    `geometrie_tunneldeel` GEOMETRY,
    `identificatie_tunneldeel` VARCHAR(255),
    `lod0_geometrie_tunneldeel` GEOMETRY,
    `relatieve_hoogteligging_tunneldeel` INT,
    `status_tunneldeel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vegetatieobject` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_vegetatieobject` DATE,
    `datum_einde_geldigheid_vegetatieobject` DATE,
    `geometrie_vegetatieobject` GEOMETRY,
    `identificatie_vegetatieobject` VARCHAR(255),
    `lod0_geometrie_vegetatieobject` GEOMETRY,
    `relatieve_hoogteligging_vegetatieobject` INT,
    `status_vegetatieobject` VARCHAR(255),
    `type_vegetatieobject` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `waterdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_waterdeel` DATE,
    `datum_einde_geldigheid_waterdeel` DATE,
    `geometrie_waterdeel` GEOMETRY,
    `identificatie_waterdeel` VARCHAR(255),
    `plus_type_waterdeel` VARCHAR(255),
    `relatieve_hoogteligging_waterdeel` INT,
    `status_waterdeel` VARCHAR(255),
    `type_waterdeel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `wegdeel` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_wegdeel` DATE,
    `datum_einde_geldigheid_wegdeel` DATE,
    `functie_wegdeel` VARCHAR(255),
    `fysiek_voorkomen_wegdeel` VARCHAR(255),
    `geometrie_wegdeel` GEOMETRY,
    `identificatie_wegdeel` VARCHAR(255),
    `kruinlijngeometrie_wegdeel` GEOMETRY,
    `lod0_geometrie_wegdeel` GEOMETRY,
    `plus_functie_wegdeel` VARCHAR(255),
    `plus_fysiek_voorkomen_wegdeel` VARCHAR(255),
    `relatieve_hoogteligging_wegdeel` INT,
    `status_wegdeel` VARCHAR(255),
    `wegdeel_op_talud` BOOLEAN
) ENGINE=InnoDB;

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `begroeid_terreindeel` ADD CONSTRAINT fk_begroeid_terreindeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `functioneel_gebied` ADD CONSTRAINT fk_functioneel_gebied_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `gebouwinstallatie` ADD CONSTRAINT fk_gebouwinstallatie_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `inrichtingselement` ADD CONSTRAINT fk_inrichtingselement_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `kunstwerkdeel` ADD CONSTRAINT fk_kunstwerkdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `onbegroeid_terreindeel` ADD CONSTRAINT fk_onbegroeid_terreindeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `ondersteunend_waterdeel` ADD CONSTRAINT fk_ondersteunend_waterdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `ondersteunend_wegdeel` ADD CONSTRAINT fk_ondersteunend_wegdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `overbruggingsdeel` ADD CONSTRAINT fk_overbruggingsdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `overig_benoemd_terrein` ADD CONSTRAINT fk_overig_benoemd_terrein_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `overig_bouwwerk` ADD CONSTRAINT fk_overig_bouwwerk_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `overige_scheiding` ADD CONSTRAINT fk_overige_scheiding_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `scheiding` ADD CONSTRAINT fk_scheiding_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `spoor` ADD CONSTRAINT fk_spoor_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `tunneldeel` ADD CONSTRAINT fk_tunneldeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `vegetatieobject` ADD CONSTRAINT fk_vegetatieobject_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `waterdeel` ADD CONSTRAINT fk_waterdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `wegdeel` ADD CONSTRAINT fk_wegdeel_gen_im_geo_object FOREIGN KEY (`im_geo_object_id`) REFERENCES `im_geo_object` (`im_geo_object_id`);
-- Generalization to im_geo_object

ALTER TABLE `im_geo_object` ADD CONSTRAINT fk_im_geo_object_verwijst_naar FOREIGN KEY (`verwijst_naar_beheerobject_id`) REFERENCES `beheerobject` (`beheerobject_id`);
-- verwijst_naar (1 to 0..1, Connector_ID: 11593)

