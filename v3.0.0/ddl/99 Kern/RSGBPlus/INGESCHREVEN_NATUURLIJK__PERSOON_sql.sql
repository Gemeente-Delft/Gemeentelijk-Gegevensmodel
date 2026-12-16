CREATE TABLE `aangever_enum` (
    `aangever_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `aangever_enum` (`aangever_enum_id`, value) VALUES
    (1, 'ECHTGENOOT_GEREGISTREERD_PARTNER'),
    (2, 'GEZAGHOUDER'),
    (3, 'HOOFD_INSTELLING'),
    (4, 'INGESCHREVENE'),
    (5, 'INWONEND_OUDER_VOOR_MEERDERJARIG_KIND'),
    (6, 'MEERDERJARIG_GEMACHTIGDE'),
    (7, 'MEERDERJARIG_INWONEND_KIND_VOOR_OUDER'),
    (8, 'VERZORGER');

CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `identificatie` TEXT,
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `bron_adres_buitenland_enum` (
    `bron_adres_buitenland_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `bron_adres_buitenland_enum` (`bron_adres_buitenland_enum_id`, value) VALUES
    (1, 'AANGEWEZEN_BESTUURSORGAAN'),
    (2, 'COLLEGE');

CREATE TABLE `burgelijke_staat_enum` (
    `burgelijke_staat_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `burgelijke_staat_enum` (`burgelijke_staat_enum_id`, value) VALUES
    (1, 'ACHTERGEBELEVEN_PARTNER'),
    (2, 'GEHUWD'),
    (3, 'GESCHEIDEN'),
    (4, 'ONBEKEND'),
    (5, 'ONGEHUWD_EN_NOOIT_GEHUWD_GEWEEST'),
    (6, 'PARNETSCHAP_BEEEINDIGD'),
    (7, 'PARTNERSCHAP'),
    (8, 'WEDUWE_WEDUWNAAR');

CREATE TABLE `ingeschreven_persoon` (
    `ingeschreven_persoon_id` INT PRIMARY KEY,
    `adres_herkomst` VARCHAR(1),
    `anummer` VARCHAR(20),
    `beschrijving_locatie` VARCHAR(200),
    `buitenlands_reisdocument` VARCHAR(80),
    `burgerlijke_staat` INT,
    `datum_begin_geldigheid_verblijfplaats` DATE,
    `datum_einde_geldigheid_verblijfsplaats` DATE,
    `datum_inschrijving_gemeente` DATE,
    `datum_opschorting_bijhouding` DATE,
    `datum_vertrek_uit_nederland` CHAR(8),
    `datum_vestiging_nederland` CHAR(8),
    `gemeente_van_inschrijving` VARCHAR(80),
    `gezinsrelatie` VARCHAR(255),
    `indicatie_geheim` BOOLEAN,
    `ingezetene` BOOLEAN,
    `land_waarnaar_vertrokken` VARCHAR(255),
    `land_waarvandaan_ingeschreven` VARCHAR(255),
    `ouder1` VARCHAR(40),
    `ouder2` VARCHAR(40),
    `ouder_1_ingeschreven_persoon_id` INT,
    `ouder_2_ingeschreven_persoon_id` INT,
    `partner_id` VARCHAR(40),
    `reden_einde_bewoning` VARCHAR(200),
    `reden_opschorting_bijhouding` VARCHAR(200),
    `signalering_reisdocument` BOOLEAN,
    `verblijfstitel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `nationaliteit_ingeschreven_natuurlijk_persoon` (
    `nationaliteit_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `buitenlands_persoonsnummer` VARCHAR(40),
    `nationaliteit` INT,
    `reden_verkrijging` VARCHAR(255),
    `reden_verlies` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `reden_wijziging_adres_enum` (
    `reden_wijziging_adres_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `reden_wijziging_adres_enum` (`reden_wijziging_adres_enum_id`, value) VALUES
    (1, 'AANGIFTE_DOOR_PERSOON'),
    (2, 'AMBTSHALVE'),
    (3, 'INFRASTRUCTURELE_WIJZIGING'),
    (4, 'MINISTERIEEL_BESLUIT'),
    (5, 'ONBEKEND'),
    (6, 'TECHNISCHE_WIJZIGINGEN_I_V_M_BAG');

CREATE TABLE `soort_bewind_enum` (
    `soort_bewind_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_bewind_enum` (`soort_bewind_enum_id`, value) VALUES
    (1, 'ONDER_BEWIND'),
    (2, 'PROVISIONEEL_BEWIND');

CREATE TABLE `soort_bijzondere_rechtstoestand_natuurlijk_persoon_enum` (
    `soort_bijzondere_rechtstoestand_natuurlijk_persoon_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_bijzondere_rechtstoestand_natuurlijk_persoon_enum` (`soort_bijzondere_rechtstoestand_natuurlijk_persoon_enum_id`, value) VALUES
    (1, 'FAILLISSEMENT'),
    (2, 'SCHULDSANERING'),
    (3, 'SURSEANSE_VAN_BETALING');

CREATE TABLE `soort_migratie_enum` (
    `soort_migratie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_migratie_enum` (`soort_migratie_enum_id`, value) VALUES
    (1, 'EMIGRATIE'),
    (2, 'IMMIGRATIE');

CREATE TABLE `verblijfsrecht_ingeschreven_natuurlijk_persoon` (
    `verblijfsrecht_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_verblijfsrecht` VARCHAR(255),
    `datum_aanvang_verblijfsrecht` DATE,
    `datum_mededeling_verblijfsrecht` DATE,
    `datum_voorzien_einde_verblijfsrecht` DATE
) ENGINE=InnoDB;

CREATE TABLE `verstrekkingsbeperking_partieel_ingeschreven_natuurlijk_persoon` (
    `vrstrkkngsbprkng_partieel_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `gemeente_verordening` VARCHAR(255),
    `omschrijving_derde` VARCHAR(250),
    `partij` VARCHAR(255)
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
    `geconstateerd` BOOLEAN,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `tijdstip_actief` DATETIME,
    `tijdstip_registratie` DATETIME,
    `versie` INT,
    `voorkomen` DATE,
    `woonplaatsnaam` VARCHAR(80),
    `woonplaatsnaam_nen` VARCHAR(24)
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

CREATE TABLE `reisdocument` (
    `reisdocument_id` INT PRIMARY KEY,
    `aanduiding_inhouding_vermissing` VARCHAR(255),
    `autoriteit_van_afgifte` VARCHAR(255),
    `datum_einde_geldigheid_document` DATE,
    `datum_ingang_document` DATE,
    `datum_inhouding_of_vermissing` DATE,
    `datum_uitgifte` DATE,
    `is_verstrekt_aan_ingeschreven_persoon_id` INT,
    `reisdocumentnummer` VARCHAR(9),
    `soort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `migratie_ingeschreven_natuurlijk_persoon` (
    `migratie_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `aangever_migratie_enum_id` INT,
    `reden_wijziging_migratie_enum_id` INT,
    `soort_migratie_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `geboorte_ingeschreven_natuurlijk_persoon` (
    `geboorte_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `buitenlandse_plaats_geboorte` VARCHAR(40),
    `buitenlandse_regio_geboorte` VARCHAR(35),
    `datum_geboorte` DATE,
    `gemeente_geboorte` VARCHAR(80),
    `heeft_plaatsgevonden_in_woonplaats_id` INT,
    `land_of_gebied_geboorte` VARCHAR(255),
    `omschrijving_locatie_geboorte` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `overlijden_ingeschreven_natuurlijk_persoon` (
    `overlijden_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `buitenlandse_plaats_overlijden` VARCHAR(40),
    `buitenlandse_regio_overlijden` VARCHAR(35),
    `datum_overlijden` DATE,
    `gemeente_overlijden` VARCHAR(80),
    `heeft_plaatsegevonden_in_woonplaats_id` INT,
    `land_of_gebied_overlijden` VARCHAR(255),
    `omschrijving_locatie_overlijden` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` (
    `verblijfadres_ingeschreven_natuurlijk_persoon_id` INT PRIMARY KEY,
    `adres_herkomst` VARCHAR(1),
    `beschrijving_locatie` VARCHAR(35),
    `is_ingeschreven_op_adresseerbaar_object_id` INT,
    `verblijft_in_verblijfsobject_id` INT,
    `verblijft_op_ligplaats_id` INT,
    `verblijft_op_standplaats_id` INT,
    `verblijft_op_woonplaats_id` INT
) ENGINE=InnoDB;

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `reisdocument` ADD CONSTRAINT fk_reisdocument_is_verstrekt_aan FOREIGN KEY (`is_verstrekt_aan_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- is_verstrekt_aan (1 to 0..*, Connector_ID: 10947)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`ingeschreven_persoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE `geboorte_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_geboorte_ingeschreven_natuurlijk_persoon_heeft_pltsgvndn_in FOREIGN KEY (`heeft_plaatsgevonden_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- heeft_plaatsgevonden_in (0..* to 0..1, Connector_ID: 11090)

ALTER TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_verblijfadres_ingeschreven_natuurlijk_persoon_verblijft_op FOREIGN KEY (`verblijft_op_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- verblijft_op (0..* to 0..1, Connector_ID: 11094)

ALTER TABLE `overlijden_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_overlijden_ingeschreven_natuurlijk_persoon_heeft_pltsgvndn_in FOREIGN KEY (`heeft_plaatsegevonden_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- heeft_plaatsegevonden_in (0..* to 0..1, Connector_ID: 11096)

ALTER TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_verblijfadres_ingeschreven_natuurlijk_persoon_verblijft_in FOREIGN KEY (`verblijft_in_verblijfsobject_id`) REFERENCES `verblijfsobject` (`adresseerbaar_object_id`);
-- verblijft_in (0..* to 0..1, Connector_ID: 11098)

ALTER TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_verblijfadres_ingeschreven_natuurlijk_persoon_verblijft_op_2 FOREIGN KEY (`verblijft_op_standplaats_id`) REFERENCES `standplaats` (`adresseerbaar_object_id`);
-- verblijft_op (0..* to 0..1, Connector_ID: 11101)

ALTER TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_vrbljfdrs_ingeschreven_natuurlijk_persoon_is_ingeschreven_op FOREIGN KEY (`is_ingeschreven_op_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- is_ingeschreven_op (0..* to 0..1, Connector_ID: 11115)

ALTER TABLE `verblijfadres_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_verblijfadres_ingeschreven_natuurlijk_persoon_verblijft_op_3 FOREIGN KEY (`verblijft_op_ligplaats_id`) REFERENCES `ligplaats` (`adresseerbaar_object_id`);
-- verblijft_op (0..* to 0..1, Connector_ID: 11118)

ALTER TABLE `migratie_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_migratie_ingschrvn_ntrljk_persoon_aangever_migratie_enum_id FOREIGN KEY (`aangever_migratie_enum_id`) REFERENCES `aangever_enum` (`aangever_enum_id`);
-- aangever_migratie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `migratie_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_mgrt_ingschrvn_ntrljk_persoon_reden_wjzgng_migratie_enum_id FOREIGN KEY (`reden_wijziging_migratie_enum_id`) REFERENCES `reden_wijziging_adres_enum` (`reden_wijziging_adres_enum_id`);
-- reden_wijziging_migratie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `migratie_ingeschreven_natuurlijk_persoon` ADD CONSTRAINT fk_migratie_ingschrvn_natuurlijk_persoon_soort_migratie_enum_id FOREIGN KEY (`soort_migratie_enum_id`) REFERENCES `soort_migratie_enum` (`soort_migratie_enum_id`);
-- soort_migratie_enum_id (1 to 1, Connector_ID: enum_ref)

