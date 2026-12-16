CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `identificatie` TEXT,
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `appartementsrecht` (
    `kadastrale_onroerende_zaak_id` INT PRIMARY KEY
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
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `kadastraal_perceel` (
    `kadastrale_onroerende_zaak_id` INT PRIMARY KEY,
    `aanduiding_soort_grootte` VARCHAR(255),
    `begrenzing_perceel` GEOMETRY,
    `grootte_perceel` DECIMAL(10,2),
    `indicatie_deelperceel` BOOLEAN,
    `omschrijving_deelperceel` VARCHAR(20),
    `plaatscoordinaten_perceel` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `kadastrale_mutatie` (
    `kadastrale_mutatie_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `kadastrale_onroerende_zaak` (
    `kadastrale_onroerende_zaak_id` INT PRIMARY KEY,
    `appartementsrechtvolgnummer` INT,
    `begrenzing` GEOMETRY,
    `cultuurcode_onbebouwd` VARCHAR(255),
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `gerelateerd_kadastrale_onroerende_zaak_id` INT,
    `identificatie` VARCHAR(250),
    `kadastrale_gemeente` VARCHAR(20),
    `kadastrale_gemeentecode` VARCHAR(20),
    `koopjaar` INT,
    `koopsom` DECIMAL(10,2),
    `land_inrichting_rente_bedrag` DECIMAL(10,2),
    `land_inrichting_rente_eindejaar` INT,
    `ligging` GEOMETRY,
    `locatie_omschrijving` VARCHAR(1000),
    `oppervlakte` INT,
    `perceelnummer` INT,
    `sectie` VARCHAR(2),
    `valutacode` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kadastrale_onroerende_zaak_aantekening` (
    `kadastrale_onroerende_zaak_aantekening_id` INT PRIMARY KEY,
    `aard_aantekening_kadastraal_object` VARCHAR(255),
    `beschrijving_aantekening_kadastraal_object` VARCHAR(24),
    `datum_begin_aantekening_kadastraal_object` DATE,
    `datum_einde_aantekening_kadastraal_object` DATE,
    `heeft_betrekking_op_kadastrale_onroerende_zaak_id` INT,
    `kadaster_identificatie_aantekening` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_kdstrlmtt_kdstrlnrrndzk` (
    `kp_kdstrlmtt_kdstrlnrrndzk_id` INT PRIMARY KEY,
    `kadastrale_mutatie_id` INT,
    `kadastrale_onroerende_zaak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` (
    `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id` INT PRIMARY KEY,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id` INT,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rchtsprsn_kdstrlmtt` (
    `kp_rchtsprsn_kdstrlmtt_id` INT PRIMARY KEY,
    `rechtspersoon_id` INT,
    `kadastrale_mutatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `rechtspersoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(149),
    `adres_correspondentie` VARCHAR(100),
    `emailadres` VARCHAR(80),
    `faxnummer` VARCHAR(20),
    `identificatie` VARCHAR(17),
    `kvk_nummer` VARCHAR(20),
    `naam` VARCHAR(200),
    `rechtsvorm` VARCHAR(100),
    `rekeningnummer` VARCHAR(34),
    `telefoonnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `zakelijk_recht` (
    `zakelijk_recht_id` INT PRIMARY KEY,
    `aard_zakelijk_recht` VARCHAR(255),
    `datum_einde_recht` DATE,
    `datum_ingang_recht` DATE,
    `heeft_betrekking_op_kadastrale_mutatie_id` INT,
    `identificatie_zakelijk_recht` VARCHAR(255),
    `is_belast_met_zakelijk_recht_id` INT,
    `rust_op_kadastrale_onroerende_zaak_id` INT,
    `toelichting_bewaarder` VARCHAR(100)
) ENGINE=InnoDB;

ALTER TABLE `appartementsrecht` ADD CONSTRAINT fk_appartementsrecht_gen_kadastrale_onroerende_zaak FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE `kadastraal_perceel` ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_rchtsprsn_kdstrlmtt` ADD CONSTRAINT fk_kp_rchtsprsn_kdstrlmtt_1 FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- rechtspersoon (many-to-many junction, Connector_ID: 11527)

ALTER TABLE `kp_rchtsprsn_kdstrlmtt` ADD CONSTRAINT fk_kp_rchtsprsn_kdstrlmtt_2 FOREIGN KEY (`kadastrale_mutatie_id`) REFERENCES `kadastrale_mutatie` (`kadastrale_mutatie_id`);
-- kadastrale_mutatie (many-to-many junction, Connector_ID: 11527)

ALTER TABLE `kp_kdstrlmtt_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_kdstrlmtt_kdstrlnrrndzk_1 FOREIGN KEY (`kadastrale_mutatie_id`) REFERENCES `kadastrale_mutatie` (`kadastrale_mutatie_id`);
-- kadastrale_mutatie (many-to-many junction, Connector_ID: 11528)

ALTER TABLE `kp_kdstrlmtt_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_kdstrlmtt_kdstrlnrrndzk_2 FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11528)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY (`is_belast_met_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE `kadastrale_onroerende_zaak_aantekening` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_aantekening_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 10953)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY (`rust_op_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE `kadastrale_onroerende_zaak` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY (`gerelateerd_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_kadastrale_mutatie_id`) REFERENCES `kadastrale_mutatie` (`kadastrale_mutatie_id`);
-- heeft_betrekking_op (1 to 0..*, Connector_ID: 11529)

