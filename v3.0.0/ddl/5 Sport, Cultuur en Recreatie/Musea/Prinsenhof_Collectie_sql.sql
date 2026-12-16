CREATE TABLE `belangtype` (
    `belangtype_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `bruikleen` (
    `bruikleen_id` INT PRIMARY KEY,
    `aanvraag_door` VARCHAR(80),
    `datum_aanvraag` DATE,
    `datum_einde` DATE,
    `datum_start` DATE,
    `toestemming_door` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `collectie` (
    `collectie_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `historisch_persoon` (
    `historisch_persoon_id` INT PRIMARY KEY,
    `beroep` VARCHAR(200),
    `datum_geboorte` DATE,
    `datum_overlijden` DATE,
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `publiek_toegankelijk` BOOLEAN,
    `woonde_op` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `incident` (
    `incident_id` INT PRIMARY KEY,
    `datum` DATE,
    `locatie` VARCHAR(300),
    `naam` VARCHAR(80),
    `omschrijving` TEXT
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

CREATE TABLE `rol` (
    `rol_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `standplaats` (
    `standplaats_id` INT PRIMARY KEY,
    `adres` VARCHAR(50),
    `beschrijving` VARCHAR(300),
    `naam_instelling` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `tentoonstelling` (
    `tentoonstelling_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `omschrijving` TEXT,
    `subtitel` VARCHAR(200),
    `titel` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `zaal` (
    `zaal_id` INT PRIMARY KEY,
    `capaciteit` INT,
    `naam` VARCHAR(80),
    `nummer` INT,
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `samensteller` (
    `medewerker_id` INT PRIMARY KEY,
    `rol` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `belanghebbende` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `datum_start` DATE,
    `datum_tot` DATE
) ENGINE=InnoDB;

CREATE TABLE `lener` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `opmerkingen` TEXT
) ENGINE=InnoDB;

CREATE TABLE `museumobject` (
    `museumobject_id` INT PRIMARY KEY,
    `afmeting` VARCHAR(300),
    `betreft_bruikleen_id` INT,
    `bezit_tot` DATE,
    `bezit_vanaf` DATE,
    `locatie_standplaats_id` INT,
    `medium` VARCHAR(300),
    `verkrijging` VARCHAR(300)
) ENGINE=InnoDB;

CREATE TABLE `kp_brkln_tntnstllng` (
    `kp_brkln_tntnstllng_id` INT PRIMARY KEY,
    `bruikleen_id` INT,
    `tentoonstelling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tntnstllng_hstrsch_prsn` (
    `kp_tntnstllng_hstrsch_prsn_id` INT PRIMARY KEY,
    `tentoonstelling_id` INT,
    `historisch_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tntnstllng_zl` (
    `kp_tntnstllng_zl_id` INT PRIMARY KEY,
    `tentoonstelling_id` INT,
    `zaal_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_smnstllr_tntnstllng` (
    `kp_smnstllr_tntnstllng_id` INT PRIMARY KEY,
    `samensteller_id` INT,
    `tentoonstelling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_lnr_brkln` (
    `kp_lnr_brkln_id` INT PRIMARY KEY,
    `lener_id` INT,
    `bruikleen_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_cllct_msmbjct` (
    `kp_cllct_msmbjct_id` INT PRIMARY KEY,
    `collectie_id` INT,
    `museumobject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_incdnt_msmbjct` (
    `kp_incdnt_msmbjct_id` INT PRIMARY KEY,
    `incident_id` INT,
    `museumobject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_msmbjct_blnghbbnd` (
    `kp_msmbjct_blnghbbnd_id` INT PRIMARY KEY,
    `museumobject_id` INT,
    `belanghebbende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_msmbjct_hstrsch_prsn` (
    `kp_msmbjct_hstrsch_prsn_id` INT PRIMARY KEY,
    `museumobject_id` INT,
    `historisch_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_msmbjct_tntnstllng` (
    `kp_msmbjct_tntnstllng_id` INT PRIMARY KEY,
    `museumobject_id` INT,
    `tentoonstelling_id` INT
) ENGINE=InnoDB;

ALTER TABLE `belanghebbende` ADD CONSTRAINT fk_belanghebbende_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `lener` ADD CONSTRAINT fk_lener_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `samensteller` ADD CONSTRAINT fk_samensteller_gen_medewerker FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- Generalization to medewerker

ALTER TABLE `kp_tntnstllng_zl` ADD CONSTRAINT fk_kp_tntnstllng_zl_1 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12031)

ALTER TABLE `kp_tntnstllng_zl` ADD CONSTRAINT fk_kp_tntnstllng_zl_2 FOREIGN KEY (`zaal_id`) REFERENCES `zaal` (`zaal_id`);
-- zaal (many-to-many junction, Connector_ID: 12031)

ALTER TABLE `kp_smnstllr_tntnstllng` ADD CONSTRAINT fk_kp_smnstllr_tntnstllng_1 FOREIGN KEY (`samensteller_id`) REFERENCES `samensteller` (`medewerker_id`);
-- samensteller (many-to-many junction, Connector_ID: 12032)

ALTER TABLE `kp_smnstllr_tntnstllng` ADD CONSTRAINT fk_kp_smnstllr_tntnstllng_2 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12032)

ALTER TABLE `kp_msmbjct_hstrsch_prsn` ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_1 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`museumobject_id`);
-- museumobject (many-to-many junction, Connector_ID: 12035)

ALTER TABLE `kp_msmbjct_hstrsch_prsn` ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_2 FOREIGN KEY (`historisch_persoon_id`) REFERENCES `historisch_persoon` (`historisch_persoon_id`);
-- historisch_persoon (many-to-many junction, Connector_ID: 12035)

ALTER TABLE `kp_msmbjct_tntnstllng` ADD CONSTRAINT fk_kp_msmbjct_tntnstllng_1 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`museumobject_id`);
-- museumobject (many-to-many junction, Connector_ID: 12050)

ALTER TABLE `kp_msmbjct_tntnstllng` ADD CONSTRAINT fk_kp_msmbjct_tntnstllng_2 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12050)

ALTER TABLE `kp_incdnt_msmbjct` ADD CONSTRAINT fk_kp_incdnt_msmbjct_1 FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`);
-- incident (many-to-many junction, Connector_ID: 12054)

ALTER TABLE `kp_incdnt_msmbjct` ADD CONSTRAINT fk_kp_incdnt_msmbjct_2 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`museumobject_id`);
-- museumobject (many-to-many junction, Connector_ID: 12054)

ALTER TABLE `kp_cllct_msmbjct` ADD CONSTRAINT fk_kp_cllct_msmbjct_1 FOREIGN KEY (`collectie_id`) REFERENCES `collectie` (`collectie_id`);
-- collectie (many-to-many junction, Connector_ID: 12058)

ALTER TABLE `kp_cllct_msmbjct` ADD CONSTRAINT fk_kp_cllct_msmbjct_2 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`museumobject_id`);
-- museumobject (many-to-many junction, Connector_ID: 12058)

ALTER TABLE `kp_lnr_brkln` ADD CONSTRAINT fk_kp_lnr_brkln_1 FOREIGN KEY (`lener_id`) REFERENCES `lener` (`rechtspersoon_id`);
-- lener (many-to-many junction, Connector_ID: 12060)

ALTER TABLE `kp_lnr_brkln` ADD CONSTRAINT fk_kp_lnr_brkln_2 FOREIGN KEY (`bruikleen_id`) REFERENCES `bruikleen` (`bruikleen_id`);
-- bruikleen (many-to-many junction, Connector_ID: 12060)

ALTER TABLE `kp_brkln_tntnstllng` ADD CONSTRAINT fk_kp_brkln_tntnstllng_1 FOREIGN KEY (`bruikleen_id`) REFERENCES `bruikleen` (`bruikleen_id`);
-- bruikleen (many-to-many junction, Connector_ID: 12061)

ALTER TABLE `kp_brkln_tntnstllng` ADD CONSTRAINT fk_kp_brkln_tntnstllng_2 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12061)

ALTER TABLE `kp_msmbjct_blnghbbnd` ADD CONSTRAINT fk_kp_msmbjct_blnghbbnd_1 FOREIGN KEY (`museumobject_id`) REFERENCES `museumobject` (`museumobject_id`);
-- museumobject (many-to-many junction, Connector_ID: 12062)

ALTER TABLE `kp_msmbjct_blnghbbnd` ADD CONSTRAINT fk_kp_msmbjct_blnghbbnd_2 FOREIGN KEY (`belanghebbende_id`) REFERENCES `belanghebbende` (`rechtspersoon_id`);
-- belanghebbende (many-to-many junction, Connector_ID: 12062)

ALTER TABLE `kp_tntnstllng_hstrsch_prsn` ADD CONSTRAINT fk_kp_tntnstllng_hstrsch_prsn_1 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12084)

ALTER TABLE `kp_tntnstllng_hstrsch_prsn` ADD CONSTRAINT fk_kp_tntnstllng_hstrsch_prsn_2 FOREIGN KEY (`historisch_persoon_id`) REFERENCES `historisch_persoon` (`historisch_persoon_id`);
-- historisch_persoon (many-to-many junction, Connector_ID: 12084)

ALTER TABLE `museumobject` ADD CONSTRAINT fk_museumobject_locatie FOREIGN KEY (`locatie_standplaats_id`) REFERENCES `standplaats` (`standplaats_id`);
-- locatie (0..* to 0..1, Connector_ID: 12049)

ALTER TABLE `museumobject` ADD CONSTRAINT fk_museumobject_betreft FOREIGN KEY (`betreft_bruikleen_id`) REFERENCES `bruikleen` (`bruikleen_id`);
-- betreft (0..* to 0..1, Connector_ID: 12059)

