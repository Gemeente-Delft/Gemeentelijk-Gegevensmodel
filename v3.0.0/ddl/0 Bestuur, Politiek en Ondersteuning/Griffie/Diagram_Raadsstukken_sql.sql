CREATE TABLE `categorie` (
    `categorie_id` INT PRIMARY KEY,
    `naam` VARCHAR(250)
) ENGINE=InnoDB;

CREATE TABLE `dossier` (
    `dossier_id` INT PRIMARY KEY,
    `naam` VARCHAR(250)
) ENGINE=InnoDB;

CREATE TABLE `programma` (
    `programma_id` INT PRIMARY KEY,
    `naam` VARCHAR(250)
) ENGINE=InnoDB;

CREATE TABLE `taakveld` (
    `taakveld_id` INT PRIMARY KEY,
    `naam` VARCHAR(250)
) ENGINE=InnoDB;

CREATE TABLE `raadsstuk` (
    `raadsstuk_id` INT PRIMARY KEY,
    `besloten` BOOLEAN,
    `datum_expiratie` DATETIME,
    `datum_publicatie` DATETIME,
    `datum_registratie` DATETIME,
    `heeft_categorie_id` INT,
    `heeft_taakveld_id` INT,
    `type_raadsstuk` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `kp_dssr_rdsstk` (
    `kp_dssr_rdsstk_id` INT PRIMARY KEY,
    `dossier_id` INT,
    `raadsstuk_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rdsstk_prgrmm` (
    `kp_rdsstk_prgrmm_id` INT PRIMARY KEY,
    `raadsstuk_id` INT,
    `programma_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_rdsstk_prgrmm` ADD CONSTRAINT fk_kp_rdsstk_prgrmm_1 FOREIGN KEY (`raadsstuk_id`) REFERENCES `raadsstuk` (`raadsstuk_id`);
-- raadsstuk (many-to-many junction, Connector_ID: 12275)

ALTER TABLE `kp_rdsstk_prgrmm` ADD CONSTRAINT fk_kp_rdsstk_prgrmm_2 FOREIGN KEY (`programma_id`) REFERENCES `programma` (`programma_id`);
-- programma (many-to-many junction, Connector_ID: 12275)

ALTER TABLE `kp_dssr_rdsstk` ADD CONSTRAINT fk_kp_dssr_rdsstk_1 FOREIGN KEY (`dossier_id`) REFERENCES `dossier` (`dossier_id`);
-- dossier (many-to-many junction, Connector_ID: 12279)

ALTER TABLE `kp_dssr_rdsstk` ADD CONSTRAINT fk_kp_dssr_rdsstk_2 FOREIGN KEY (`raadsstuk_id`) REFERENCES `raadsstuk` (`raadsstuk_id`);
-- raadsstuk (many-to-many junction, Connector_ID: 12279)

ALTER TABLE `raadsstuk` ADD CONSTRAINT fk_raadsstuk_heeft FOREIGN KEY (`heeft_taakveld_id`) REFERENCES `taakveld` (`taakveld_id`);
-- heeft (0..* to 0..1, Connector_ID: 12269)

ALTER TABLE `raadsstuk` ADD CONSTRAINT fk_raadsstuk_heeft_2 FOREIGN KEY (`heeft_categorie_id`) REFERENCES `categorie` (`categorie_id`);
-- heeft (0..1 to 0..*, Connector_ID: 12282)

