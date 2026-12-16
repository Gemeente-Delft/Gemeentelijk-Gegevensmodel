CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `afgehandeld` BOOLEAN,
    `behandelaar_medewerker_id` INT,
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
    `melder_rechtspersoon_id` INT,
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

CREATE TABLE `document` (
    `document_id` INT PRIMARY KEY,
    `datum_creatie_document` DATE,
    `datum_ontvangstdocument` DATE,
    `datum_verzending_document` DATE,
    `document_auteur` VARCHAR(200),
    `document_beschrijving` VARCHAR(1000),
    `document_identificatie` VARCHAR(40),
    `document_titel` VARCHAR(200),
    `heeft_documenten_aanvraag_of_melding_id` INT,
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `enum_incidenttype_enum` (
    `enum_incidenttype_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `enum_leefgebied_enum` (
    `enum_leefgebied_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `enum_verzoeksoort_enum` (
    `enum_verzoeksoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `incident` (
    `incident_id` INT PRIMARY KEY,
    `berust_op_zorgelijke_situatie_id` INT,
    `datum_tijd_tot` DATETIME,
    `datumtijd_vanaf` DATETIME,
    `locatie` GEOMETRY,
    `omschrijving` TEXT,
    `soort_enum_id` INT,
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `informering` (
    `informering_id` INT PRIMARY KEY,
    `datum` DATE,
    `indicatie_geinformeerd` BOOLEAN,
    `informering_incident_id` INT,
    `informering_natuurlijk_persoon_id` INT,
    `reactie` TEXT,
    `reden_niet_geinformeerd` TEXT
) ENGINE=InnoDB;

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_betrekking_op_zaak_id` INT,
    `is_gevoerd_door_medewerker_id` INT,
    `kanaal` VARCHAR(20),
    `notitie` TEXT,
    `soort` VARCHAR(255),
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_anvrgfmldng_ondrwrp` (
    `kp_anvrgfmldng_ondrwrp_id` INT PRIMARY KEY,
    `aanvraag_of_melding_id` INT,
    `onderwerp_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_dcmnt` (
    `kp_zk_dcmnt_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `document_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zk_mdwrkr` (
    `kp_zk_mdwrkr_id` INT PRIMARY KEY,
    `zaak_id` INT,
    `medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zrgmldng_mdwrkr` (
    `kp_zrgmldng_mdwrkr_id` INT PRIMARY KEY,
    `zorgmelding_id` INT,
    `medewerker_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zrgmldng_ntrljkprsn` (
    `kp_zrgmldng_ntrljkprsn_id` INT PRIMARY KEY,
    `zorgmelding_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `leefgebied` (
    `leefgebied_id` INT PRIMARY KEY,
    `leefgebied_omschrijving_enum_id` INT,
    `toelichting` TEXT,
    `toelichting_zorgelijke_situatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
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
    `rechtspersoon_id` INT PRIMARY KEY,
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

CREATE TABLE `onderwerp` (
    `onderwerp_id` INT PRIMARY KEY,
    `hoofdonderwerp_onderwerp_id` INT,
    `is_actief` BOOLEAN,
    `naam` VARCHAR(80),
    `toelichting` TEXT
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

CREATE TABLE `zorgelijke_situatie` (
    `zorgelijke_situatie_id` INT PRIMARY KEY,
    `naar_aanleiding_van_zorgmelding_id` INT,
    `nadere_omschrijving` TEXT,
    `sitiuatieschets` TEXT
) ENGINE=InnoDB;

CREATE TABLE `zorgmelding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `betreft_natuurlijk_persoon_id` INT,
    `nadere_omschrijving` TEXT,
    `omschrijving` TEXT,
    `terugkoppeling_gewenst` BOOLEAN,
    `verzoek_enum_id` INT,
    `zorgmeldingsoort` INT
) ENGINE=InnoDB;

ALTER TABLE `zorgmelding` ADD CONSTRAINT fk_zorgmelding_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_mdwrkr` ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (`zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_zk_dcmnt` ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY (`onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `kp_zrgmldng_mdwrkr` ADD CONSTRAINT fk_kp_zrgmldng_mdwrkr_1 FOREIGN KEY (`zorgmelding_id`) REFERENCES `zorgmelding` (`aanvraag_of_melding_id`);
-- zorgmelding (many-to-many junction, Connector_ID: 11796)

ALTER TABLE `kp_zrgmldng_mdwrkr` ADD CONSTRAINT fk_kp_zrgmldng_mdwrkr_2 FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- medewerker (many-to-many junction, Connector_ID: 11796)

ALTER TABLE `kp_zrgmldng_ntrljkprsn` ADD CONSTRAINT fk_kp_zrgmldng_ntrljkprsn_1 FOREIGN KEY (`zorgmelding_id`) REFERENCES `zorgmelding` (`aanvraag_of_melding_id`);
-- zorgmelding (many-to-many junction, Connector_ID: 11798)

ALTER TABLE `kp_zrgmldng_ntrljkprsn` ADD CONSTRAINT fk_kp_zrgmldng_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11798)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (`heeft_betrekking_op_andere_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (`is_deelzaak_van_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY (`is_gevoerd_door_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zaak_id`) REFERENCES `zaak` (`zaak_id`);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE `onderwerp` ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY (`hoofdonderwerp_onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_melder FOREIGN KEY (`melder_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- melder (1..* to 0..1, Connector_ID: 11165)

ALTER TABLE `document` ADD CONSTRAINT fk_document_heeft_documenten FOREIGN KEY (`heeft_documenten_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- heeft_documenten (0..1 to 0..*, Connector_ID: 11166)

ALTER TABLE `zaak` ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE `zorgmelding` ADD CONSTRAINT fk_zorgmelding_betreft FOREIGN KEY (`betreft_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- betreft (0..* to 1, Connector_ID: 11797)

ALTER TABLE `zorgelijke_situatie` ADD CONSTRAINT fk_zorgelijke_situatie_naar_aanleiding_van FOREIGN KEY (`naar_aanleiding_van_zorgmelding_id`) REFERENCES `zorgmelding` (`aanvraag_of_melding_id`);
-- naar_aanleiding_van (1 to 1..*, Connector_ID: 11800)

ALTER TABLE `incident` ADD CONSTRAINT fk_incident_berust_op FOREIGN KEY (`berust_op_zorgelijke_situatie_id`) REFERENCES `zorgelijke_situatie` (`zorgelijke_situatie_id`);
-- berust_op (1 to 0..*, Connector_ID: 11801)

ALTER TABLE `leefgebied` ADD CONSTRAINT fk_leefgebied_toelichting FOREIGN KEY (`toelichting_zorgelijke_situatie_id`) REFERENCES `zorgelijke_situatie` (`zorgelijke_situatie_id`);
-- toelichting (1 to 0..*, Connector_ID: 11802)

ALTER TABLE `informering` ADD CONSTRAINT fk_informering_informering FOREIGN KEY (`informering_incident_id`) REFERENCES `incident` (`incident_id`);
-- informering (1 to 0..*, Connector_ID: 11803)

ALTER TABLE `informering` ADD CONSTRAINT fk_informering_informering_2 FOREIGN KEY (`informering_natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- informering (0..* to 1, Connector_ID: 11804)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY (`behandelaar_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

ALTER TABLE `leefgebied` ADD CONSTRAINT fk_leefgebied_leefgebied_omschrijving_enum_id FOREIGN KEY (`leefgebied_omschrijving_enum_id`) REFERENCES `enum_leefgebied_enum` (`enum_leefgebied_enum_id`);
-- leefgebied_omschrijving_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `zorgmelding` ADD CONSTRAINT fk_zorgmelding_verzoek_enum_id FOREIGN KEY (`verzoek_enum_id`) REFERENCES `enum_verzoeksoort_enum` (`enum_verzoeksoort_enum_id`);
-- verzoek_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `incident` ADD CONSTRAINT fk_incident_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_incidenttype_enum` (`enum_incidenttype_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

