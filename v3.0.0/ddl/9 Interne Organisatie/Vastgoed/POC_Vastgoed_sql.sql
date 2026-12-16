CREATE TABLE `adresaanduiding` (
    `adresaanduiding_id` INT PRIMARY KEY,
    `adres` INT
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

CREATE TABLE `kp_kdstrlnrrndzk_adrsnddng` (
    `kp_kdstrlnrrndzk_adrsnddng_id` INT PRIMARY KEY,
    `kadastrale_onroerende_zaak_id` INT,
    `adresaanduiding_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` (
    `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id` INT PRIMARY KEY,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id` INT,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vstgdbjct_kdstrlnrrndzk` (
    `kp_vstgdbjct_kdstrlnrrndzk_id` INT PRIMARY KEY,
    `vastgoedobject_id` INT,
    `kadastrale_onroerende_zaak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `monumenttypering_enum` (
    `monumenttypering_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `monumenttypering_enum` (`monumenttypering_enum_id`, value) VALUES
    (1, 'BESCHERMD_STADSGEZICHT'),
    (2, 'DEELS_RIJKSMONUMENT'),
    (3, 'GEEN_MONUMENT'),
    (4, 'GEMEENTELIJK_MONUMENT'),
    (5, 'JA'),
    (6, 'LEEG'),
    (7, 'NEE'),
    (8, 'ONBEKEND'),
    (9, 'RIJKSMONUMENT');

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

CREATE TABLE `vastgoedobject` (
    `vastgoedobject_id` INT PRIMARY KEY,
    `aantal_etages` INT,
    `aantal_parkeerplaatsen` INT,
    `aantal_rioleringen` INT,
    `adresaanduiding` VARCHAR(255),
    `afgekochte_erfpacht` BOOLEAN,
    `afgesproken_conditiescore` VARCHAR(255),
    `afkoopwaarde` DECIMAL(10,2),
    `asbestrapportage_aanwezig` BOOLEAN,
    `bedrag_aankoop` DECIMAL(10,2),
    `bestemmingsplan` VARCHAR(200),
    `boekwaarde` DECIMAL(10,2),
    `bouwjaar` INT,
    `bouwwerk` VARCHAR(80),
    `bovenliggend_niveau` VARCHAR(80),
    `bovenliggend_niveaucode` VARCHAR(20),
    `bruto_vloeroppervlakte` INT,
    `co2_uitstoot` INT,
    `conditiescore` VARCHAR(255),
    `datum_afstoten` DATE,
    `datum_berekening_oppervlak` DATE,
    `datum_eigendom` DATE,
    `datum_verkoop` DATE,
    `deelportefeuille` VARCHAR(80),
    `energiekosten` DECIMAL(10,2),
    `energielabel` VARCHAR(255),
    `energieverbruik` INT,
    `fiscale_waarde` DECIMAL(10,2),
    `foto` LONGBLOB,
    `gearchiveerd` BOOLEAN,
    `herbouwwaarde` DECIMAL(10,2),
    `hoofdstuk` VARCHAR(80),
    `identificatie` VARCHAR(80),
    `jaar_laatste_renovatie` INT,
    `kostenplaats` VARCHAR(80),
    `locatie` GEOMETRY,
    `marktwaarde` DECIMAL(10,2),
    `monument_enum_id` INT,
    `naam` VARCHAR(80),
    `objectstatus` VARCHAR(40),
    `objectstatuscode` VARCHAR(40),
    `objecttype` VARCHAR(80),
    `objecttypecode` VARCHAR(40),
    `omschrijving` VARCHAR(80),
    `onderhoudscategorie` VARCHAR(80),
    `oppervlakte_kantoor` INT,
    `portefeuille` VARCHAR(80),
    `portefeuillecode` VARCHAR(40),
    `provincie` VARCHAR(255),
    `toelichting` TEXT,
    `verhuurbaar_vloeroppervlak` INT,
    `verkoopbaarheid` VARCHAR(80),
    `verkoopbedrag` DECIMAL(10,2),
    `verzekerde_waarde` DECIMAL(10,2),
    `waarde_grond` DECIMAL(10,2),
    `waarde_opstal` DECIMAL(10,2),
    `wijk` VARCHAR(255),
    `woz_waarde` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `verhuurbaar_eenheid` (
    `verhuurbaar_eenheid_id` INT PRIMARY KEY,
    `adres` VARCHAR(350),
    `afmeting` INT,
    `bezetting` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `datum_werkelijk_begin` DATE,
    `datum_werkelijk_einde` DATE,
    `heeft_vastgoedobject_id` INT,
    `huurprijs` DECIMAL(10,2),
    `identificatie` VARCHAR(80),
    `naam` VARCHAR(80),
    `netto_omtrek` INT,
    `netto_oppervlak` INT,
    `opmerkingen` TEXT,
    `type` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `zakelijk_recht` (
    `zakelijk_recht_id` INT PRIMARY KEY,
    `aard_zakelijk_recht` VARCHAR(255),
    `datum_einde_recht` DATE,
    `datum_ingang_recht` DATE,
    `identificatie_zakelijk_recht` VARCHAR(255),
    `is_belast_met_zakelijk_recht_id` INT,
    `rust_op_kadastrale_onroerende_zaak_id` INT,
    `toelichting_bewaarder` VARCHAR(100)
) ENGINE=InnoDB;

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_vstgdbjct_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_1 FOREIGN KEY (`vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- vastgoedobject (many-to-many junction, Connector_ID: 11336)

ALTER TABLE `kp_vstgdbjct_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_2 FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11336)

ALTER TABLE `kp_kdstrlnrrndzk_adrsnddng` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_adrsnddng_1 FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11373)

ALTER TABLE `kp_kdstrlnrrndzk_adrsnddng` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_adrsnddng_2 FOREIGN KEY (`adresaanduiding_id`) REFERENCES `adresaanduiding` (`adresaanduiding_id`);
-- adresaanduiding (many-to-many junction, Connector_ID: 11373)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY (`is_belast_met_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY (`rust_op_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE `kadastrale_onroerende_zaak` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY (`gerelateerd_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE `verhuurbaar_eenheid` ADD CONSTRAINT fk_verhuurbaar_eenheid_heeft FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 0..*, Connector_ID: 11335)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_monument_enum_id FOREIGN KEY (`monument_enum_id`) REFERENCES `monumenttypering_enum` (`monumenttypering_enum_id`);
-- monument_enum_id (1 to 1, Connector_ID: enum_ref)

