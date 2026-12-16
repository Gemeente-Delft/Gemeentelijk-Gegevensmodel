CREATE TABLE `functiehuis` (
    `functiehuis_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `datum_ontstaan` DATE,
    `datum_opheffing` DATE,
    `emailadres` VARCHAR(254),
    `faxnummer` VARCHAR(20),
    `formatie` VARCHAR(255),
    `is_deel_van_organisatorische_eenheid_id` INT,
    `naam` VARCHAR(50),
    `naam_verkort` VARCHAR(25),
    `omschrijving` VARCHAR(80),
    `organisatie_identificatie` VARCHAR(24),
    `telefoonnummer` VARCHAR(20),
    `toelichting` VARCHAR(1000)
) ENGINE=InnoDB;

CREATE TABLE `werknemer` (
    `werknemer_id` INT PRIMARY KEY,
    `geboortedatum` DATE,
    `naam` VARCHAR(80),
    `voornaam` VARCHAR(40),
    `woonplaats` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `norm_profiel` (
    `norm_profiel_id` INT PRIMARY KEY,
    `code` VARCHAR(10),
    `omschrijving` VARCHAR(100),
    `onderdeel_van_functiehuis_id` INT,
    `schaal` INT
) ENGINE=InnoDB;

CREATE TABLE `organisatorische_eenheid_hr` (
    `organisatorische_eenheid_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `type` VARCHAR(255)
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

CREATE TABLE `formatieplaats` (
    `formatieplaats_id` INT PRIMARY KEY,
    `datum_begin` DATE,
    `datum_einde` DATE,
    `onderdeel_van_organisatorische_eenheid_hr_id` INT,
    `uren_per_week` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `rol` (
    `rol_id` INT PRIMARY KEY,
    `datum_begin` DATE,
    `datum_einde` DATE,
    `hoort_bij_organisatorische_eenheid_hr_id` INT,
    `omschrijving` VARCHAR(50),
    `rolsoort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `aanstellingscontract` (
    `aanstellingscontract_id` INT PRIMARY KEY,
    `aanstellingssoort` VARCHAR(255),
    `conform_functie_functie_id` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_aanstellingscontract_werknemer_id` INT,
    `uren_per_week` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `kp_frmtplts_fnct` (
    `kp_frmtplts_fnct_id` INT PRIMARY KEY,
    `formatieplaats_id` INT,
    `functie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_wrknmr_rol` (
    `kp_wrknmr_rol_id` INT PRIMARY KEY,
    `werknemer_id` INT,
    `rol_id` INT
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

CREATE TABLE `kp_anstllngscntrct_orgnstrschnhdhr` (
    `kp_anstllngscntrct_orgnstrschnhdhr_id` INT PRIMARY KEY,
    `aanstellingscontract_id` INT,
    `organisatorische_eenheid_hr_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_frmtplts_anstllngscntrct` (
    `kp_frmtplts_anstllngscntrct_id` INT PRIMARY KEY,
    `formatieplaats_id` INT,
    `aanstellingscontract_id` INT
) ENGINE=InnoDB;

ALTER TABLE `organisatorische_eenheid_hr` ADD CONSTRAINT fk_organisatorische_eenheid_hr_gen_organisatorische_eenheid FOREIGN KEY (`organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- Generalization to organisatorische_eenheid

ALTER TABLE `kp_wrknmr_rol` ADD CONSTRAINT fk_kp_wrknmr_rol_1 FOREIGN KEY (`werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- werknemer (many-to-many junction, Connector_ID: 11231)

ALTER TABLE `kp_wrknmr_rol` ADD CONSTRAINT fk_kp_wrknmr_rol_2 FOREIGN KEY (`rol_id`) REFERENCES `rol` (`rol_id`);
-- rol (many-to-many junction, Connector_ID: 11231)

ALTER TABLE `kp_frmtplts_fnct` ADD CONSTRAINT fk_kp_frmtplts_fnct_1 FOREIGN KEY (`formatieplaats_id`) REFERENCES `formatieplaats` (`formatieplaats_id`);
-- formatieplaats (many-to-many junction, Connector_ID: 11250)

ALTER TABLE `kp_frmtplts_fnct` ADD CONSTRAINT fk_kp_frmtplts_fnct_2 FOREIGN KEY (`functie_id`) REFERENCES `functie` (`functie_id`);
-- functie (many-to-many junction, Connector_ID: 11250)

ALTER TABLE `kp_frmtplts_anstllngscntrct` ADD CONSTRAINT fk_kp_frmtplts_anstllngscntrct_1 FOREIGN KEY (`formatieplaats_id`) REFERENCES `formatieplaats` (`formatieplaats_id`);
-- formatieplaats (many-to-many junction, Connector_ID: 11254)

ALTER TABLE `kp_frmtplts_anstllngscntrct` ADD CONSTRAINT fk_kp_frmtplts_anstllngscntrct_2 FOREIGN KEY (`aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11254)

ALTER TABLE `kp_anstllngscntrct_orgnstrschnhdhr` ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_1 FOREIGN KEY (`aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11260)

ALTER TABLE `kp_anstllngscntrct_orgnstrschnhdhr` ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_2 FOREIGN KEY (`organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- organisatorische_eenheid_hr (many-to-many junction, Connector_ID: 11260)

ALTER TABLE `organisatorische_eenheid` ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (`is_deel_van_organisatorische_eenheid_id`) REFERENCES `organisatorische_eenheid` (`organisatorische_eenheid_id`);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE `rol` ADD CONSTRAINT fk_rol_hoort_bij FOREIGN KEY (`hoort_bij_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- hoort_bij (0..* to 0..1, Connector_ID: 11235)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_inzet_bij FOREIGN KEY (`inzet_bij_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- inzet_bij (0..* to 1, Connector_ID: 11240)

ALTER TABLE `norm_profiel` ADD CONSTRAINT fk_norm_profiel_onderdeel_van FOREIGN KEY (`onderdeel_van_functiehuis_id`) REFERENCES `functiehuis` (`functiehuis_id`);
-- onderdeel_van (1..* to 1, Connector_ID: 11246)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_inzet_voor_functie FOREIGN KEY (`inzet_voor_functie_functie_id`) REFERENCES `functie` (`functie_id`);
-- inzet_voor_functie (0..* to 1, Connector_ID: 11247)

ALTER TABLE `functie` ADD CONSTRAINT fk_functie_gebaseerd_op FOREIGN KEY (`gebaseerd_op_norm_profiel_id`) REFERENCES `norm_profiel` (`norm_profiel_id`);
-- gebaseerd_op (0..* to 0..1, Connector_ID: 11249)

ALTER TABLE `formatieplaats` ADD CONSTRAINT fk_formatieplaats_onderdeel_van FOREIGN KEY (`onderdeel_van_organisatorische_eenheid_hr_id`) REFERENCES `organisatorische_eenheid_hr` (`organisatorische_eenheid_id`);
-- onderdeel_van (0..* to 1, Connector_ID: 11251)

ALTER TABLE `inzet` ADD CONSTRAINT fk_inzet_heeft_inzet FOREIGN KEY (`heeft_inzet_aanstellingscontract_id`) REFERENCES `aanstellingscontract` (`aanstellingscontract_id`);
-- heeft_inzet (1 to 0..*, Connector_ID: 11255)

ALTER TABLE `aanstellingscontract` ADD CONSTRAINT fk_aanstellingscontract_heeft_aanstellingscontract FOREIGN KEY (`heeft_aanstellingscontract_werknemer_id`) REFERENCES `werknemer` (`werknemer_id`);
-- heeft_aanstellingscontract (1 to 1..*, Connector_ID: 11256)

ALTER TABLE `aanstellingscontract` ADD CONSTRAINT fk_aanstellingscontract_conform_functie FOREIGN KEY (`conform_functie_functie_id`) REFERENCES `functie` (`functie_id`);
-- conform_functie (0..* to 0..1, Connector_ID: 11259)

