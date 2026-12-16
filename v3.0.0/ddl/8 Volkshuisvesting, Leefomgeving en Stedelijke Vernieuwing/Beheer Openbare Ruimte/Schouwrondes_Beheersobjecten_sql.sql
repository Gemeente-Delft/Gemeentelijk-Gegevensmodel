CREATE TABLE `crow_kwaliteitsniveaus_enum` (
    `crow_kwaliteitsniveaus_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `crow_kwaliteitsniveaus_enum` (`crow_kwaliteitsniveaus_enum_id`, value) VALUES
    (1, 'NIVEAU_A'),
    (2, 'NIVEAU_A_'),
    (3, 'NIVEAU_B'),
    (4, 'NIVEAU_C'),
    (5, 'NIVEAU_D');

CREATE TABLE `kwaliteitscatalogus_openbare_ruimte` (
    `kwaliteitscatalogus_openbare_ruimte_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `leverancier_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `logboek` (
    `logboek_id` INT PRIMARY KEY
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

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geleverd_via_leverancier_id` INT,
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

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
    `heeft_logboek_id` INT,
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

CREATE TABLE `schouwronde` (
    `schouwronde_id` INT PRIMARY KEY,
    `voert_uit_medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `melding` (
    `melding_id` INT PRIMARY KEY,
    `advies` TEXT,
    `bevat_logboek_id` INT,
    `categorie` VARCHAR(80),
    `constatering` TEXT,
    `datum_advies` DATETIME,
    `datum_melding` DATETIME,
    `datum_uitvoering` DATETIME,
    `foto` LONGBLOB,
    `heeft_schouwronde_id` INT,
    `locatie` GEOMETRY,
    `melder_medewerker_id` INT,
    `melder_natuurlijk_persoon_id` INT,
    `opmerkingen` TEXT,
    `status` VARCHAR(40),
    `uitgevoerd` BOOLEAN,
    `uitvoerder_leverancier_id` INT,
    `uitvoerder_medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `actie` (
    `melding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `crow_melding` (
    `melding_id` INT PRIMARY KEY,
    `conform_kwaliteitscatalogus_openbare_ruimte_id` INT,
    `kwaliteitsniveau_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inspectie` (
    `melding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `kp_mldng_bhrbjct` (
    `kp_mldng_bhrbjct_id` INT PRIMARY KEY,
    `melding_id` INT,
    `beheerobject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `melding_ongeval` (
    `melding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `storing` (
    `melding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

ALTER TABLE `actie` ADD CONSTRAINT fk_actie_gen_melding FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- Generalization to melding

ALTER TABLE `crow_melding` ADD CONSTRAINT fk_crow_melding_gen_melding FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- Generalization to melding

ALTER TABLE `inspectie` ADD CONSTRAINT fk_inspectie_gen_melding FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- Generalization to melding

ALTER TABLE `melding_ongeval` ADD CONSTRAINT fk_melding_ongeval_gen_melding FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- Generalization to melding

ALTER TABLE `storing` ADD CONSTRAINT fk_storing_gen_melding FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- Generalization to melding

ALTER TABLE `kp_mldng_bhrbjct` ADD CONSTRAINT fk_kp_mldng_bhrbjct_1 FOREIGN KEY (`melding_id`) REFERENCES `melding` (`melding_id`);
-- melding (many-to-many junction, Connector_ID: 11594)

ALTER TABLE `kp_mldng_bhrbjct` ADD CONSTRAINT fk_kp_mldng_bhrbjct_2 FOREIGN KEY (`beheerobject_id`) REFERENCES `beheerobject` (`beheerobject_id`);
-- beheerobject (many-to-many junction, Connector_ID: 11594)

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (`geleverd_via_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE `schouwronde` ADD CONSTRAINT fk_schouwronde_voert_uit FOREIGN KEY (`voert_uit_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- voert_uit (1 to 0..*, Connector_ID: 11511)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_heeft FOREIGN KEY (`heeft_schouwronde_id`) REFERENCES `schouwronde` (`schouwronde_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11521)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_uitvoerder FOREIGN KEY (`uitvoerder_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- uitvoerder (0..* to 0..1, Connector_ID: 11522)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_uitvoerder_2 FOREIGN KEY (`uitvoerder_leverancier_id`) REFERENCES `leverancier` (`leverancier_id`);
-- uitvoerder (0..* to 0..1, Connector_ID: 11523)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_melder FOREIGN KEY (`melder_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- melder (0..* to 0..1, Connector_ID: 11524)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_melder_2 FOREIGN KEY (`melder_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- melder (0..* to 0..1, Connector_ID: 11525)

ALTER TABLE `melding` ADD CONSTRAINT fk_melding_bevat FOREIGN KEY (`bevat_logboek_id`) REFERENCES `logboek` (`logboek_id`);
-- bevat (1 to 0..*, Connector_ID: 11526)

ALTER TABLE `crow_melding` ADD CONSTRAINT fk_crow_melding_conform FOREIGN KEY (`conform_kwaliteitscatalogus_openbare_ruimte_id`) REFERENCES `kwaliteitscatalogus_openbare_ruimte` (`kwaliteitscatalogus_openbare_ruimte_id`);
-- conform (0..* to 1, Connector_ID: 11532)

ALTER TABLE `beheerobject` ADD CONSTRAINT fk_beheerobject_heeft FOREIGN KEY (`heeft_logboek_id`) REFERENCES `logboek` (`logboek_id`);
-- heeft (1 to 0..1, Connector_ID: 11595)

ALTER TABLE `crow_melding` ADD CONSTRAINT fk_crow_melding_kwaliteitsniveau_enum_id FOREIGN KEY (`kwaliteitsniveau_enum_id`) REFERENCES `crow_kwaliteitsniveaus_enum` (`crow_kwaliteitsniveaus_enum_id`);
-- kwaliteitsniveau_enum_id (1 to 1, Connector_ID: enum_ref)

