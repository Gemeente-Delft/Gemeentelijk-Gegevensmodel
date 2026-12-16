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
    `kan_leiden_tot_klantcontact_id` INT,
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

CREATE TABLE `betrokkene` (
    `betrokkene_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(200),
    `identificatie` VARCHAR(50),
    `is_natuurlijk_persoon_id` INT,
    `is_niet_natuurlijk_persoon_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_betrekking_op_zaak_id` INT,
    `heeft_klantcontacten_betrokkene_id` INT,
    `kanaal` VARCHAR(20),
    `notitie` TEXT,
    `soort` VARCHAR(255),
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_btrkkn_zk` (
    `kp_btrkkn_zk_id` INT PRIMARY KEY,
    `betrokkene_id` INT,
    `zaak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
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

CREATE TABLE `niet_natuurlijk_persoon` (
    `niet_natuurlijk_persoon_id` INT PRIMARY KEY,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_uitschrijving` DATE,
    `datum_voortzetting` DATE,
    `faxnummer` VARCHAR(20),
    `ingeschreven` BOOLEAN,
    `in_oprichting` BOOLEAN,
    `kvk_nummer` VARCHAR(8),
    `nnpid` INT,
    `rechtsvorm` VARCHAR(255),
    `rsin_nummer` VARCHAR(8),
    `statutaire_naam` VARCHAR(500),
    `statutaire_zetel` VARCHAR(40),
    `website_url` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `zaak` (
    `zaak_id` INT PRIMARY KEY,
    `archiefnominatie` VARCHAR(1),
    `datum_einde` DATE,
    `datum_einde_gepland` DATE,
    `datum_einde_uiterlijke_afdoening` DATE,
    `datum_laatste_betaling` DATE,
    `datum_publicatie` DATE,
    `datum_registratie` DATE,
    `datum_start` DATE,
    `datum_vernietiging_dossier` DATE,
    `duur_verlenging` INT,
    `heeft_betrekking_op_andere_zaak_id` INT,
    `indicatie_betaling` VARCHAR(12),
    `indicatie_deelzaken` BOOLEAN,
    `indicatie_opschorting` VARCHAR(1),
    `is_deelzaak_van_zaak_id` INT,
    `kan_leiden_tot_aanvraag_of_melding_id` INT,
    `leges` VARCHAR(100),
    `omschrijving` VARCHAR(80),
    `omschrijving_resultaat` VARCHAR(80),
    `reden_opschorting` VARCHAR(200),
    `reden_verlenging` VARCHAR(200),
    `toelichting` VARCHAR(1000),
    `toelichting_resultaat` VARCHAR(1000),
    `vertrouwelijkheid` VARCHAR(40),
    `zaakidentificatie` VARCHAR(40),
    `zaakniveau` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY (`betrokkene_id`) REFERENCES `betrokkene` (`betrokkene_id`);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `kp_btrkkn_zk` ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft_klantcontacten FOREIGN KEY (`heeft_klantcontacten_betrokkene_id`) REFERENCES `betrokkene` (`betrokkene_id`);
-- heeft_klantcontacten (0..* to 0..1, Connector_ID: 11062)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY (`is_niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`niet_natuurlijk_persoon_id`);
-- IS (0..1 to 1, Connector_ID: 11064)

ALTER TABLE `betrokkene` ADD CONSTRAINT fk_betrokkene_is_2 FOREIGN KEY (`is_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- IS (0..1 to 1, Connector_ID: 11066)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

