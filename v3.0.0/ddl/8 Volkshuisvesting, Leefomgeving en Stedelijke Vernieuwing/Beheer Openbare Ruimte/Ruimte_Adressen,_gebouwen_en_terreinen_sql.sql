CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `heeft_als_hoofdadres_nummeraanduiding_id` INT,
    `identificatie` TEXT,
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `ligplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `nummeraanduiding` (
    `nummeraanduiding_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `einde_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `heeft_als_nevenadres_adresseerbaar_object_id` INT,
    `huisletter` VARCHAR(1),
    `huisnummer` INT,
    `huisnummertoevoeging` VARCHAR(4),
    `identificatie` TEXT,
    `ligt_aan_openbare_ruimte_id` INT,
    `postcode` VARCHAR(6),
    `status` VARCHAR(255),
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `openbare_ruimte` (
    `openbare_ruimte_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `huisnummerrange_even_en_oneven_nummers` VARCHAR(11),
    `huisnummerrange_even_nummers` VARCHAR(11),
    `huisnummerrange_oneven_nummers` VARCHAR(11),
    `identificatie` TEXT,
    `label_naam` VARCHAR(80),
    `naam_openbareruimte` VARCHAR(80),
    `status` VARCHAR(255),
    `straatcode` VARCHAR(80),
    `straatnaam` VARCHAR(24),
    `type_openbareruimte` VARCHAR(255),
    `versie` INT,
    `wegsegment` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `overig_benoemd_terrein` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `gebruiksdoel_overig_benoemd_terrein` VARCHAR(255),
    `heeft_als_officieel_adres_overige_adrssrbr_object_aanduiding_id` INT,
    `overig_benoemd_terrein_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overige_adresseerbaar_object_aanduiding` (
    `nummeraanduiding_id` INT PRIMARY KEY,
    `identificatiecode` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overig_gebouwd_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `bouwjaar` INT,
    `heeft_als_officieel_adres_overige_adrssrbr_object_aanduiding_id` INT,
    `indicatie_planobject` BOOLEAN,
    `overig_gebouwd_object_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `standplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `verblijfsobject` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `aantal_kamers` INT,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `gebruiksdoel` VARCHAR(255),
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `ontsluiting_verdieping` VARCHAR(255),
    `oppervlakte` INT,
    `soort_woonobject` VARCHAR(255),
    `status` VARCHAR(255),
    `toegang_bouwlaag` INT,
    `versie` INT
) ENGINE=InnoDB;

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `overig_benoemd_terrein` ADD CONSTRAINT fk_overig_benoemd_terrein_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `overig_gebouwd_object` ADD CONSTRAINT fk_overig_gebouwd_object_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `overige_adresseerbaar_object_aanduiding` ADD CONSTRAINT fk_overige_adresseerbaar_object_aanduiding_gen_nummeraanduiding FOREIGN KEY (`nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- Generalization to nummeraanduiding

ALTER TABLE `overig_gebouwd_object` ADD CONSTRAINT fk_overig_gebouwd_object_heeft_als_officieel_adres FOREIGN KEY (`heeft_als_officieel_adres_overige_adrssrbr_object_aanduiding_id`) REFERENCES `overige_adresseerbaar_object_aanduiding` (`nummeraanduiding_id`);
-- heeft_als_officieel_adres (0..1 to 0..1, Connector_ID: 10923)

ALTER TABLE `overig_benoemd_terrein` ADD CONSTRAINT fk_overig_benoemd_terrein_heeft_als_officieel_adres FOREIGN KEY (`heeft_als_officieel_adres_overige_adrssrbr_object_aanduiding_id`) REFERENCES `overige_adresseerbaar_object_aanduiding` (`nummeraanduiding_id`);
-- heeft_als_officieel_adres (0..1 to 1, Connector_ID: 10932)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (`heeft_als_nevenadres_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (`heeft_als_hoofdadres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (`ligt_aan_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

