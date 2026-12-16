CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `heeft_als_hoofdadres_nummeraanduiding_id` INT,
    `identificatie` TEXT,
    `type_adresseerbaar_object` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `beschermde_status` (
    `beschermde_status_id` INT PRIMARY KEY,
    `bronnen` VARCHAR(400),
    `complex` VARCHAR(200),
    `datum_inschrijving_register` DATE,
    `gemeentelijk_monument_code` VARCHAR(80),
    `gezichtscode` VARCHAR(20),
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `opmerkingen` TEXT,
    `rijksmonumentcode` VARCHAR(80),
    `type` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kadastrale_onroerende_zaak` (
    `kadastrale_onroerende_zaak_id` INT PRIMARY KEY,
    `appartementsrechtvolgnummer` INT,
    `begrenzing` GEOMETRY,
    `betreft_beschermde_status_id` INT,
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

CREATE TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` (
    `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id` INT PRIMARY KEY,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id` INT,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id` INT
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
    `betreft_beschermde_status_id` INT,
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

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kadastrale_onroerende_zaak` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY (`gerelateerd_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (`heeft_als_nevenadres_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (`heeft_als_hoofdadres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (`ligt_aan_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE `kadastrale_onroerende_zaak` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_betreft FOREIGN KEY (`betreft_beschermde_status_id`) REFERENCES `beschermde_status` (`beschermde_status_id`);
-- betreft (1 to 0..*, Connector_ID: 12076)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_betreft FOREIGN KEY (`betreft_beschermde_status_id`) REFERENCES `beschermde_status` (`beschermde_status_id`);
-- betreft (0..1 to 0..*, Connector_ID: 12079)

