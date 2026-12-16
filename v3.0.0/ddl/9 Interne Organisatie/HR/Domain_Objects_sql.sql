CREATE TABLE `aanstellingscontract` (
    `aanstellingscontract_id` INT PRIMARY KEY,
    `aanstellingssoort` VARCHAR(255),
    `conform_functie_functie_id` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_aanstellingscontract_werknemer_id` INT,
    `uren_per_week` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `beoordeling` (
    `beoordeling_id` INT PRIMARY KEY,
    `beoordeeld_door_werknemer_id` INT,
    `beoordeling_van_werknemer_id` INT,
    `datum` DATE,
    `omschrijving` TEXT,
    `oordeel` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `declaratie` (
    `declaratie_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `betreft` VARCHAR(80),
    `datum_declaratie` DATE,
    `datum_indiening` DATE,
    `dient_in_werknemer_id` INT,
    `omschrijving` TEXT,
    `soort_declaratie_declaratiesoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `declaratiesoort` (
    `declaratiesoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `disciplinaire_maatregel` (
    `disciplinaire_maatregel_id` INT PRIMARY KEY,
    `datum_geconstateerd` DATE,
    `datum_opgelegd` DATE,
    `heeft_maatregel_werknemer_id` INT,
    `omschrijving` TEXT,
    `reden` TEXT,
    `soort_maatregel_soort_disciplinaire_maatregel_id` INT
) ENGINE=InnoDB;

CREATE TABLE `formatieplaats` (
    `formatieplaats_id` INT PRIMARY KEY,
    `datum_begin` DATE,
    `datum_einde` DATE,
    `onderdeel_van_organisatorische_eenheid_hr_id` INT,
    `uren_per_week` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `functie` (
    `functie_id` INT PRIMARY KEY,
    `code` VARCHAR(50),
    `gebaseerd_op_norm_profiel_id` INT,
    `leidinggevend` BOOLEAN,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `schaal` INT,
    `taken` TEXT,
    `werkomgeving` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `functiehuis` (
    `functiehuis_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `genoten_opleiding` (
    `genoten_opleiding_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `datum_toewijzing` DATE,
    `heeft_genoten_werknemer_id` INT,
    `prijs` DECIMAL(10,2),
    `soort_opleiding_opleiding_id` INT,
    `verrekenen` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `geweldsincident` (
    `geweldsincident_id` INT PRIMARY KEY,
    `agressiesoort` VARCHAR(255),
    `datum` DATE,
    `omschrijving` TEXT,
    `veroorzaker` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `individueel_keuzebudget` (
    `individueel_keuzebudget_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datum_einde` DATE,
    `datum_start` DATE,
    `datum_toekenning` DATE,
    `heeft_individueel_keuzebudget_werknemer_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inzet` (
    `inzet_id` INT PRIMARY KEY,
    `bestemming` VARCHAR(255),
    `datum_begin` DATE,
    `datum_einde` DATE,
    `heeft_inzet_aanstellingscontract_id` INT,
    `inzet_bij_organisatorische_eenheid_hr_id` INT,
    `inzet_voor_functie_functie_id` INT,
    `percentage` DECIMAL(5,2),
    `schaal` INT,
    `uren` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `keuzebudget_besteding` (
    `keuzebudget_besteding_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `besteding_individueel_keuzebudget_id` INT,
    `datum` DATE,
    `soort_besteding_keuzebudget_bestedingsoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `keuzebudget_bestedingsoort` (
    `keuzebudget_bestedingsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_anstllngscntrct_orgnstrschnhdhr` (
    `kp_anstllngscntrct_orgnstrschnhdhr_id` INT PRIMARY KEY,
    `aanstellingscontract_id` INT,
    `organisatorische_eenheid_hr_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_anstllngscntrct_vstgngvnzkbhndlndrgnst` (
    `kp_anstllngscntrct_vstgngvnzkbhndlndrgnst_id` INT PRIMARY KEY,
    `aanstellingscontract_id` INT,
    `vestiging_van_zaakbehandelende_organisatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_frmtplts_anstllngscntrct` (
    `kp_frmtplts_anstllngscntrct_id` INT PRIMARY KEY,
    `formatieplaats_id` INT,
    `aanstellingscontract_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_frmtplts_fnct` (
    `kp_frmtplts_fnct_id` INT PRIMARY KEY,
    `formatieplaats_id` INT,
    `functie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_opldng_ondrwjsnsttt` (
    `kp_opldng_ondrwjsnsttt_id` INT PRIMARY KEY,
    `opleiding_id` INT,
    `onderwijsinstituut_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_wrknmr_gwldsncdnt` (
    `kp_wrknmr_gwldsncdnt_id` INT PRIMARY KEY,
    `werknemer_id` INT,
    `geweldsincident_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_wrknmr_rol` (
    `kp_wrknmr_rol_id` INT PRIMARY KEY,
    `werknemer_id` INT,
    `rol_id` INT
) ENGINE=InnoDB;

CREATE TABLE `norm_profiel` (
    `norm_profiel_id` INT PRIMARY KEY,
    `code` VARCHAR(10),
    `omschrijving` VARCHAR(100),
    `onderdeel_van_functiehuis_id` INT,
    `schaal` INT
) ENGINE=InnoDB;

CREATE TABLE `onderwijsinstituut` (
    `onderwijsinstituut_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `opleiding` (
    `opleiding_id` INT PRIMARY KEY,
    `instituut` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `prijs` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `is_deel_van_organisatorische_eenheid_id` INT,
    `is_gehuisvest_in_vestiging_van_zaakbehandelende_organisatie_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid_hr` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `type` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `relatie` (
    `relatie_id` INT PRIMARY KEY,
    `is_kind_van_werknemer_id` INT
) ENGINE=InnoDB;

CREATE TABLE `rol` (
    `rol_id` INT PRIMARY KEY,
    `datum_begin` DATE,
    `datum_einde` DATE,
    `hoort_bij_organisatorische_eenheid_hr_id` INT,
    `omschrijving` VARCHAR(50),
    `rolsoort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `soort_disciplinaire_maatregel` (
    `soort_disciplinaire_maatregel_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `verlof` (
    `verlof_id` INT PRIMARY KEY,
    `datum_aanvraag` DATE,
    `datumtijd_einde` DATETIME,
    `datumtijd_start` DATETIME,
    `datum_toekenning` DATE,
    `goedgekeurd` BOOLEAN,
    `heeft_verlof_werknemer_id` INT,
    `verlofsoort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `verzuim` (
    `verzuim_id` INT PRIMARY KEY,
    `datumtijd_einde` DATETIME,
    `datumtijd_start` DATETIME,
    `heeft_verzuim_werknemer_id` INT,
    `percentage_arbeidsongeschiktheid` DECIMAL(5,2),
    `reden_einde` VARCHAR(255),
    `verzuimsoort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vestiging_van_zaakbehandelende_organisatie` (
    `vestiging_van_zaakbehandelende_organisatie_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `werknemer` (
    `werknemer_id` INT PRIMARY KEY,
    `geboortedatum` DATE,
    `is_partner_van_relatie_id` INT,
    `naam` VARCHAR(80),
    `voornaam` VARCHAR(40),
    `woonplaats` VARCHAR(50)
) ENGINE=InnoDB;

ALTER TABLE `organisatorische_eenheid_hr` ADD CONSTRAINT fk_organisatorische_eenheid_hr_gen_organisatorische_eenheid FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- Generalization to organisatorische_eenheid

ALTER TABLE `kp_wrknmr_rol` ADD CONSTRAINT fk_kp_wrknmr_rol_1 FOREIGN KEY (`werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- werknemer (many-to-many junction, Connector_ID: 11231)

ALTER TABLE `kp_wrknmr_rol` ADD CONSTRAINT fk_kp_wrknmr_rol_2 FOREIGN KEY (`rol_id`) REFERENCES `rol` (`rol_id`);
-- rol (many-to-many junction, Connector_ID: 11231)

ALTER TABLE `kp_opldng_ondrwjsnsttt` ADD CONSTRAINT fk_kp_opldng_ondrwjsnsttt_1 FOREIGN KEY (`opleiding_id`) REFERENCES `opleiding` (`opleiding_id`);
-- opleiding (many-to-many junction, Connector_ID: 11237)

ALTER TABLE `kp_opldng_ondrwjsnsttt` ADD CONSTRAINT fk_kp_opldng_ondrwjsnsttt_2 FOREIGN KEY (`onderwijsinstituut_id`) REFERENCES `onderwijsinstituut` (`onderwijsinstituut_id`);
-- onderwijsinstituut (many-to-many junction, Connector_ID: 11237)

ALTER TABLE `kp_wrknmr_gwldsncdnt` ADD CONSTRAINT fk_kp_wrknmr_gwldsncdnt_1 FOREIGN KEY (`werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- werknemer (many-to-many junction, Connector_ID: 11243)

ALTER TABLE `kp_wrknmr_gwldsncdnt` ADD CONSTRAINT fk_kp_wrknmr_gwldsncdnt_2 FOREIGN KEY (`geweldsincident_id`) REFERENCES `geweldsincident` (`geweldsincident_id`);
-- geweldsincident (many-to-many junction, Connector_ID: 11243)

ALTER TABLE `kp_frmtplts_fnct` ADD CONSTRAINT fk_kp_frmtplts_fnct_1 FOREIGN KEY (`formatieplaats_id`) REFERENCES `formatieplaats` (`formatieplaats_id`);
-- formatieplaats (many-to-many junction, Connector_ID: 11250)

ALTER TABLE `kp_frmtplts_fnct` ADD CONSTRAINT fk_kp_frmtplts_fnct_2 FOREIGN KEY (`functie_id`) REFERENCES `functie` (`functie_id`);
-- functie (many-to-many junction, Connector_ID: 11250)

ALTER TABLE `kp_frmtplts_anstllngscntrct` ADD CONSTRAINT fk_kp_frmtplts_anstllngscntrct_1 FOREIGN KEY (`formatieplaats_id`) REFERENCES `formatieplaats` (`formatieplaats_id`);
-- formatieplaats (many-to-many junction, Connector_ID: 11254)

ALTER TABLE `kp_frmtplts_anstllngscntrct` ADD CONSTRAINT fk_kp_frmtplts_anstllngscntrct_2 FOREIGN KEY (`aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11254)

ALTER TABLE `kp_anstllngscntrct_vstgngvnzkbhndlndrgnst` ADD CONSTRAINT fk_kp_anstllngscntrct_vstgngvnzkbhndlndrgnst_1 FOREIGN KEY (`aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11258)

ALTER TABLE `kp_anstllngscntrct_vstgngvnzkbhndlndrgnst` ADD CONSTRAINT fk_kp_anstllngscntrct_vstgngvnzkbhndlndrgnst_2 FOREIGN KEY (`vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- vestiging_van_zaakbehandelende_organisatie (many-to-many junction, Connector_ID: 11258)

ALTER TABLE `kp_anstllngscntrct_orgnstrschnhdhr` ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_1 FOREIGN KEY (`aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11260)

ALTER TABLE `kp_anstllngscntrct_orgnstrschnhdhr` ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_2 FOREIGN KEY (`organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid_hr (many-to-many junction, Connector_ID: 11260)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_gehuisvest_in FOREIGN KEY (`is_gehuisvest_in_vestiging_van_zaakbehandelende_organisatie_id`) REFERENCES `vestiging_van_zaakbehandelende_organisatie` (`vestiging_van_zaakbehandelende_organisatie_id`);
-- is_gehuisvest_in (1..* to 1, Connector_ID: 11029)

ALTER TABLE `verzuim` ADD CONSTRAINT fk_verzuim_heeft_verzuim FOREIGN KEY (`heeft_verzuim_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_verzuim (1 to 0..*, Connector_ID: 11220)

ALTER TABLE `verlof` ADD CONSTRAINT fk_verlof_heeft_verlof FOREIGN KEY (`heeft_verlof_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_verlof (1 to 0..*, Connector_ID: 11222)

ALTER TABLE `werknemer` ADD CONSTRAINT fk_werknemer_is_partner_van FOREIGN KEY (`is_partner_van_relatie_id`) REFERENCES `relatie` (`relatie_id`);
-- is_partner_van (1 to 0..1, Connector_ID: 11232)

ALTER TABLE `relatie` ADD CONSTRAINT fk_relatie_is_kind_van FOREIGN KEY (`is_kind_van_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- is_kind_van (0..* to 1, Connector_ID: 11233)

ALTER TABLE `rol` ADD CONSTRAINT fk_rol_hoort_bij FOREIGN KEY (`hoort_bij_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- hoort_bij (0..* to 0..1, Connector_ID: 11235)

ALTER TABLE `keuzebudget_besteding` ADD CONSTRAINT fk_keuzebudget_besteding_soort_besteding FOREIGN KEY (`soort_besteding_keuzebudget_bestedingsoort_id`) REFERENCES `keuzebudget_bestedingsoort` (`keuzebudget_bestedingsoort_id`);
-- soort_besteding (0..* to 1, Connector_ID: 11239)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_inzet_bij FOREIGN KEY (`inzet_bij_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- inzet_bij (0..* to 1, Connector_ID: 11240)

ALTER TABLE `keuzebudget_besteding` ADD CONSTRAINT fk_keuzebudget_besteding_besteding FOREIGN KEY (`besteding_individueel_keuzebudget_id`) REFERENCES `individueel_keuzebudget` (`individueel_keuzebudget_id`);
-- besteding (1 to 0..*, Connector_ID: 11241)

ALTER TABLE `individueel_keuzebudget` ADD CONSTRAINT fk_individueel_keuzebudget_heeft_individueel_keuzebudget FOREIGN KEY (`heeft_individueel_keuzebudget_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_individueel_keuzebudget (0..* to 1, Connector_ID: 11242)

ALTER TABLE `genoten_opleiding` ADD CONSTRAINT fk_genoten_opleiding_heeft_genoten FOREIGN KEY (`heeft_genoten_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_genoten (1 to 0..*, Connector_ID: 11244)

ALTER TABLE `genoten_opleiding` ADD CONSTRAINT fk_genoten_opleiding_soort_opleiding FOREIGN KEY (`soort_opleiding_opleiding_id`) REFERENCES `opleiding` (`opleiding_id`);
-- soort_opleiding (0..* to 1, Connector_ID: 11245)

ALTER TABLE `norm_profiel` ADD CONSTRAINT fk_norm_profiel_onderdeel_van FOREIGN KEY (`onderdeel_van_functiehuis_id`) REFERENCES `functiehuis` (`functiehuis_id`);
-- onderdeel_van (1..* to 1, Connector_ID: 11246)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_inzet_voor_functie FOREIGN KEY (`inzet_voor_functie_functie_id`) REFERENCES `functie` (`functie_id`);
-- inzet_voor_functie (0..* to 1, Connector_ID: 11247)

ALTER TABLE `functie` ADD CONSTRAINT fk_functie_gebaseerd_op FOREIGN KEY (`gebaseerd_op_norm_profiel_id`) REFERENCES `norm_profiel` (`norm_profiel_id`);
-- gebaseerd_op (0..* to 0..1, Connector_ID: 11249)

ALTER TABLE `formatieplaats` ADD CONSTRAINT fk_formatieplaats_onderdeel_van FOREIGN KEY (`onderdeel_van_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- onderdeel_van (0..* to 1, Connector_ID: 11251)

ALTER TABLE `disciplinaire_maatregel` ADD CONSTRAINT fk_disciplinaire_maatregel_heeft_maatregel FOREIGN KEY (`heeft_maatregel_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_maatregel (1 to 0..*, Connector_ID: 11252)

ALTER TABLE `disciplinaire_maatregel` ADD CONSTRAINT fk_disciplinaire_maatregel_soort_maatregel FOREIGN KEY (`soort_maatregel_soort_disciplinaire_maatregel_id`) REFERENCES `soort_disciplinaire_maatregel` (`soort_disciplinaire_maatregel_id`);
-- soort_maatregel (0..* to 1, Connector_ID: 11253)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_heeft_inzet FOREIGN KEY (`heeft_inzet_aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- heeft_inzet (1 to 0..*, Connector_ID: 11255)

ALTER TABLE `aanstellingscontract` ADD CONSTRAINT fk_aanstellingscontract_heeft_aanstellingscontract FOREIGN KEY (`heeft_aanstellingscontract_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_aanstellingscontract (1 to 1..*, Connector_ID: 11256)

ALTER TABLE `aanstellingscontract` ADD CONSTRAINT fk_aanstellingscontract_conform_functie FOREIGN KEY (`conform_functie_functie_id`) REFERENCES `functie` (`functie_id`);
-- conform_functie (0..* to 0..1, Connector_ID: 11259)

ALTER TABLE `declaratie` ADD CONSTRAINT fk_declaratie_dient_in FOREIGN KEY (`dient_in_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- dient_in (1 to 0..*, Connector_ID: 11261)

ALTER TABLE `declaratie` ADD CONSTRAINT fk_declaratie_soort_declaratie FOREIGN KEY (`soort_declaratie_declaratiesoort_id`) REFERENCES `declaratiesoort` (`declaratiesoort_id`);
-- soort_declaratie (0..* to 1, Connector_ID: 11262)

ALTER TABLE `beoordeling` ADD CONSTRAINT fk_beoordeling_beoordeling_van FOREIGN KEY (`beoordeling_van_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- beoordeling_van (1 to 0..*, Connector_ID: 11263)

ALTER TABLE `beoordeling` ADD CONSTRAINT fk_beoordeling_beoordeeld_door FOREIGN KEY (`beoordeeld_door_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- beoordeeld_door (1 to 0..*, Connector_ID: 11264)

