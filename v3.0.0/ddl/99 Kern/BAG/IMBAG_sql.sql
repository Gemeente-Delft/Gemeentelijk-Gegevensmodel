CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `heeft_als_hoofdadres_nummeraanduiding_id` INT,
    `identificatie` TEXT,
    `type_adresseerbaar_object_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `boolean_enum` (
    `boolean_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `boolean_enum` (`boolean_enum_id`, value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE `buurt` (
    `buurt_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `code` VARCHAR(2),
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_openbare_ruimte_id` INT,
    `ligt_in_wijk_id` INT,
    `naam` VARCHAR(40),
    `status_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `gebruiksdoel_enum` (
    `gebruiksdoel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `gebruiksdoel_enum` (`gebruiksdoel_enum_id`, value) VALUES
    (1, 'BIJEENKOMSTFUNCTIE'),
    (2, 'CELFUNCTIE_'),
    (3, 'GEZONDHEIDSZORGFUNCTIE'),
    (4, 'INDUSTRIEFUNCTIE'),
    (5, 'KANTOORFUNCTIE'),
    (6, 'LEEG'),
    (7, 'LOGIESFUNCTIE'),
    (8, 'ONBEKEND'),
    (9, 'ONDERWIJSFUNCTIE_'),
    (10, 'OVERIGE_GEBRUIKSFUNCTIE_'),
    (11, 'SPORTFUNCTIE_'),
    (12, 'WINKELFUNCTIE_'),
    (13, 'WOONFUNCTIE_');

CREATE TABLE `gemeente` (
    `gemeente_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `gemeentecode` VARCHAR(4),
    `gemeentenaam` VARCHAR(80),
    `gemeentenaam_nen` VARCHAR(24),
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_gmnt_is_ovrggn_in` (
    `kp_gmnt_is_ovrggn_in_id` INT PRIMARY KEY,
    `is_overgegaan_in_1_id` INT,
    `is_overgegaan_in_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vrbljfsbjct_pnd` (
    `kp_vrbljfsbjct_pnd_id` INT PRIMARY KEY,
    `verblijfsobject_id` INT,
    `pand_id` INT
) ENGINE=InnoDB;

CREATE TABLE `ligplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status_enum_id` INT,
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
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `heeft_als_nevenadres_adresseerbaar_object_id` INT,
    `huisletter` VARCHAR(1),
    `huisnummer` INT,
    `huisnummertoevoeging` VARCHAR(4),
    `identificatie` TEXT,
    `ligt_aan_openbare_ruimte_id` INT,
    `ligt_in_buurt_id` INT,
    `ligt_in_woonplaats_id` INT,
    `postcode` VARCHAR(6),
    `status_enum_id` INT,
    `type_adresseerbaar_object_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `ontsluitingswijze_verdieping_enum` (
    `ontsluitingswijze_verdieping_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `ontsluitingswijze_verdieping_enum` (`ontsluitingswijze_verdieping_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'LIFT'),
    (3, 'ONBEKEND'),
    (4, 'ROLTRAP'),
    (5, 'TRAP');

CREATE TABLE `openbare_ruimte` (
    `openbare_ruimte_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `huisnummerrange_even_en_oneven_nummers` VARCHAR(11),
    `huisnummerrange_even_nummers` VARCHAR(11),
    `huisnummerrange_oneven_nummers` VARCHAR(11),
    `identificatie` TEXT,
    `label_naam` VARCHAR(80),
    `ligt_in_woonplaats_id` INT,
    `naam_openbareruimte` VARCHAR(80),
    `status_enum_id` INT,
    `straatcode` VARCHAR(80),
    `straatnaam` VARCHAR(24),
    `type_openbareruimte_enum_id` INT,
    `versie` INT,
    `wegsegment` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `pand` (
    `pand_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `bruto_inhoud_pand` INT,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` TEXT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie_bovenaanzicht` GEOMETRY,
    `geometrie_maaiveld` GEOMETRY,
    `geometrie_punt` GEOMETRY,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `oorspronkelijk_bouwjaar` INT,
    `oppervlakte` INT,
    `relatieve_hoogteligging` INT,
    `status_voortgang_bouw_enum_id` INT,
    `status_enum_id` INT,
    `versie` INT,
    `zonder_verblijfsobject_ligt_in_buurt_id` INT
) ENGINE=InnoDB;

CREATE TABLE `soort_woonobject_enum` (
    `soort_woonobject_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_woonobject_enum` (`soort_woonobject_enum_id`, value) VALUES
    (1, 'BIJZONDER_WOONGEBOUW'),
    (2, 'LEEG'),
    (3, 'ONBEKEND'),
    (4, 'OVERIG_WOONVERBLIJF'),
    (5, 'RECREATIEWONING'),
    (6, 'WONING'),
    (7, 'WOONEENHEID');

CREATE TABLE `standplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `status_ligplaats_enum` (
    `status_ligplaats_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_ligplaats_enum` (`status_ligplaats_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'PLAATS_AANGEWEZEN'),
    (4, 'PLAATS_INGETROKKEN');

CREATE TABLE `status_nummeraanduiding_enum` (
    `status_nummeraanduiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_nummeraanduiding_enum` (`status_nummeraanduiding_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NAAMGEVING_INGETROKKEN'),
    (3, 'NAAMGEVING_UITGEGEVEN'),
    (4, 'ONBEKEND');

CREATE TABLE `status_openbare_ruimte_enum` (
    `status_openbare_ruimte_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NAAMGEVING_INGETROKKEN'),
    (3, 'NAAMGEVING_UITGEGEVEN'),
    (4, 'ONBEKEND');

CREATE TABLE `status_pand_enum` (
    `status_pand_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_pand_enum` (`status_pand_enum_id`, value) VALUES
    (1, 'BOUWAANVRAAG_ONTVANGEN'),
    (2, 'BOUWVERGUNNING_VERLEEND'),
    (3, 'BOUW_GESTART'),
    (4, 'LEEG'),
    (5, 'NIET_GEREALISEERD_PAND'),
    (6, 'ONBEKEND'),
    (7, 'PAND_BUITEN_GEBRUIK'),
    (8, 'PAND_GESLOOPT'),
    (9, 'PAND_IN_GEBRUIK'),
    (10, 'PAND_IN_GEBRUIK_NIET_INGEMETEN_'),
    (11, 'PAND_TEN_ONRECHTE_OPGEVOERD'),
    (12, 'SLOOPVERGUNNING_VERLEEND'),
    (13, 'VERBOUWING_PAND');

CREATE TABLE `status_standplaats_enum` (
    `status_standplaats_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_standplaats_enum` (`status_standplaats_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'PLAATS_AANGEWEZEN'),
    (4, 'PLAATS_INGETROKKEN');

CREATE TABLE `status_verblijfsobject_enum` (
    `status_verblijfsobject_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_verblijfsobject_enum` (`status_verblijfsobject_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NIET_GEREALISEERD_VERBLIJFSOBJECT'),
    (3, 'ONBEKEND'),
    (4, 'VERBLIJFSOBJECT_BUITEN_GEBRUIK'),
    (5, 'VERBLIJFSOBJECT_GEVORMD'),
    (6, 'VERBLIJFSOBJECT_INGETROKKEN'),
    (7, 'VERBLIJFSOBJECT_IN_GEBRUIK'),
    (8, 'VERBLIJFSOBJECT_IN_GEBRUIK_NIET_INGEMETEN_'),
    (9, 'VERBLIJFSOBJECT_VERBOUWING');

CREATE TABLE `status_voortgang_bouw_enum` (
    `status_voortgang_bouw_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_voortgang_bouw_enum` (`status_voortgang_bouw_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NIEUWBOUWVERGUNNING_INGETROKKEN'),
    (3, 'NIEUWBOUWVERGUNNING_VERLEEND'),
    (4, 'NIEUWBOUW_GEREED'),
    (5, 'NIEUWBOUW_GESTART'),
    (6, 'ONBEKEND'),
    (7, 'SLOOPVERGUNNING_INGETROKKEN'),
    (8, 'SLOOPVERGUNNING_VERLEEND'),
    (9, 'SLOOP_GEREED'),
    (10, 'SLOOP_GESTART'),
    (11, 'VERBOUWVERGUNNING_INGETROKKEN'),
    (12, 'VERBOUWVERGUNNING_VERLEEND'),
    (13, 'VERBOUW_GEREED'),
    (14, 'VERBOUW_GESTART');

CREATE TABLE `status_woonplaats_enum` (
    `status_woonplaats_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_woonplaats_enum` (`status_woonplaats_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'WOONPLAATS_AANGEWEZEN'),
    (4, 'WOONPLAATS_INGETROKKEN_');

CREATE TABLE `type_adresseerbaar_object_enum` (
    `type_adresseerbaar_object_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`, value) VALUES
    (1, 'LIGPLAATS'),
    (2, 'STANDPLAATS'),
    (3, 'VERBLIJFSOBJECT');

CREATE TABLE `typering_openbare_ruimte_enum` (
    `typering_openbare_ruimte_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `typering_openbare_ruimte_enum` (`typering_openbare_ruimte_enum_id`, value) VALUES
    (1, 'ADMINISTRATIEF_GEBIED'),
    (2, 'FUNCTIONEEL_GEBIED'),
    (3, 'KUNSTWERK'),
    (4, 'LANDSCHAPPELIJK_GEBIED'),
    (5, 'LEEG'),
    (6, 'ONBEKEND'),
    (7, 'SPOORBAAN'),
    (8, 'TERREIN'),
    (9, 'WATER'),
    (10, 'WEG');

CREATE TABLE `verblijfsobject` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `aantal_kamers` INT,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `gebruiksdoel_enum_id` INT,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `ontsluiting_verdieping_enum_id` INT,
    `oppervlakte` INT,
    `soort_woonobject_enum_id` INT,
    `status_enum_id` INT,
    `toegang_bouwlaag` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `wijk` (
    `wijk_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_woonplaats_id` INT,
    `status_enum_id` INT,
    `versie` INT,
    `wijkcode` VARCHAR(2),
    `wijknaam` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `woonplaats` (
    `woonplaats_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `eind_registratie` DATETIME,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_gemeente_id` INT,
    `status_enum_id` INT,
    `tijdstip_actief` DATETIME,
    `tijdstip_registratie` DATETIME,
    `versie` INT,
    `voorkomen` DATE,
    `woonplaatsnaam` VARCHAR(80),
    `woonplaatsnaam_nen` VARCHAR(24)
) ENGINE=InnoDB;

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `kp_vrbljfsbjct_pnd` ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_1 FOREIGN KEY (`verblijfsobject_id`) REFERENCES `verblijfsobject` (`adresseerbaar_object_id`);
-- verblijfsobject (many-to-many junction, Connector_ID: 11105)

ALTER TABLE `kp_vrbljfsbjct_pnd` ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_2 FOREIGN KEY (`pand_id`) REFERENCES `pand` (`pand_id`);
-- pand (many-to-many junction, Connector_ID: 11105)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY (`is_overgegaan_in_1_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY (`is_overgegaan_in_2_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (1..* to 1, Connector_ID: 11097)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (1..* to 1, Connector_ID: 11111)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_ligt_in FOREIGN KEY (`ligt_in_gemeente_id`) REFERENCES `gemeente` (`gemeente_id`);
-- ligt_in (1..* to 1.., Connector_ID: 11120)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_zonder_verblijfsobject_ligt_in FOREIGN KEY (`zonder_verblijfsobject_ligt_in_buurt_id`) REFERENCES `buurt` (`buurt_id`);
-- zonder_verblijfsobject_ligt_in (0..* to 0..1, Connector_ID: 11122)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (`ligt_in_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_ligt_in_2 FOREIGN KEY (`ligt_in_wijk_id`) REFERENCES `wijk` (`wijk_id`);
-- ligt_in (1..* to 1, Connector_ID: 11126)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (`heeft_als_nevenadres_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (`heeft_als_hoofdadres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_in_2 FOREIGN KEY (`ligt_in_buurt_id`) REFERENCES `buurt` (`buurt_id`);
-- ligt_in (1 to 1, Connector_ID: 11133)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (`ligt_aan_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_nummeraanduiding_enum` (`status_nummeraanduiding_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_type_adresseerbaar_object_enum_id FOREIGN KEY (`type_adresseerbaar_object_enum_id`) REFERENCES `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`);
-- type_adresseerbaar_object_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `gemeente` ADD CONSTRAINT fk_gemeente_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_ligplaats_enum` (`status_ligplaats_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_type_adresseerbaar_object_enum_id FOREIGN KEY (`type_adresseerbaar_object_enum_id`) REFERENCES `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`);
-- type_adresseerbaar_object_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_type_openbareruimte_enum_id FOREIGN KEY (`type_openbareruimte_enum_id`) REFERENCES `typering_openbare_ruimte_enum` (`typering_openbare_ruimte_enum_id`);
-- type_openbareruimte_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_status_voortgang_bouw_enum_id FOREIGN KEY (`status_voortgang_bouw_enum_id`) REFERENCES `status_voortgang_bouw_enum` (`status_voortgang_bouw_enum_id`);
-- status_voortgang_bouw_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_pand_enum` (`status_pand_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_standplaats_enum` (`status_standplaats_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gebruiksdoel_enum_id FOREIGN KEY (`gebruiksdoel_enum_id`) REFERENCES `gebruiksdoel_enum` (`gebruiksdoel_enum_id`);
-- gebruiksdoel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_ontsluiting_verdieping_enum_id FOREIGN KEY (`ontsluiting_verdieping_enum_id`) REFERENCES `ontsluitingswijze_verdieping_enum` (`ontsluitingswijze_verdieping_enum_id`);
-- ontsluiting_verdieping_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_soort_woonobject_enum_id FOREIGN KEY (`soort_woonobject_enum_id`) REFERENCES `soort_woonobject_enum` (`soort_woonobject_enum_id`);
-- soort_woonobject_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_verblijfsobject_enum` (`status_verblijfsobject_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_woonplaats_enum` (`status_woonplaats_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

