CREATE TABLE `archiefcategorie` (
    `archiefcategorie_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(20),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `nadere_toegang` (
    `nadere_toegang_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `ordeningsschema` (
    `ordeningsschema_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `text` TEXT
) ENGINE=InnoDB;

CREATE TABLE `periode` (
    `periode_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `omschrijving` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `rechthebbende` (
    `rechthebbende_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `index` (
    `index_id` INT PRIMARY KEY,
    `indexnaam` VARCHAR(80),
    `indexwaarde` VARCHAR(80),
    `wordt_beschreven_nadere_toegang_id` INT
) ENGINE=InnoDB;

CREATE TABLE `archief` (
    `archief_id` INT PRIMARY KEY,
    `archiefnummer` VARCHAR(20),
    `heeft_rechthebbende_id` INT,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `openbaarheidsbeperking` INT
) ENGINE=InnoDB;

CREATE TABLE `indeling` (
    `indeling_id` INT PRIMARY KEY,
    `hoort_bij_archief_id` INT,
    `indelingsoort` VARCHAR(20),
    `naam` VARCHAR(80),
    `nummer` VARCHAR(20),
    `omschrijving` TEXT,
    `valt_binnen_indeling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_archf_archfctgr` (
    `kp_archf_archfctgr_id` INT PRIMARY KEY,
    `archief_id` INT,
    `archiefcategorie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_archf_prd` (
    `kp_archf_prd_id` INT PRIMARY KEY,
    `archief_id` INT,
    `periode_id` INT
) ENGINE=InnoDB;

CREATE TABLE `archiefstuk` (
    `archiefstuk_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `heeft_nadere_toegang_id` INT,
    `inventarisnummer` VARCHAR(20),
    `is_onderdeel_van_archief_id` INT,
    `omvang` VARCHAR(40),
    `openbaarheidsbeperking` BOOLEAN,
    `trefwoorden` VARCHAR(200),
    `uiterlijke_vorm` VARCHAR(40),
    `valt_binnen_indeling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_archfstk_ordnngsschm` (
    `kp_archfstk_ordnngsschm_id` INT PRIMARY KEY,
    `archiefstuk_id` INT,
    `ordeningsschema_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_archfstk_prd` (
    `kp_archfstk_prd_id` INT PRIMARY KEY,
    `archiefstuk_id` INT,
    `periode_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_archfstk_prd` ADD CONSTRAINT fk_kp_archfstk_prd_1 FOREIGN KEY (`archiefstuk_id`) REFERENCES `archiefstuk` (`archiefstuk_id`);
-- archiefstuk (many-to-many junction, Connector_ID: 12103)

ALTER TABLE `kp_archfstk_prd` ADD CONSTRAINT fk_kp_archfstk_prd_2 FOREIGN KEY (`periode_id`) REFERENCES `periode` (`periode_id`);
-- periode (many-to-many junction, Connector_ID: 12103)

ALTER TABLE `kp_archfstk_ordnngsschm` ADD CONSTRAINT fk_kp_archfstk_ordnngsschm_1 FOREIGN KEY (`archiefstuk_id`) REFERENCES `archiefstuk` (`archiefstuk_id`);
-- archiefstuk (many-to-many junction, Connector_ID: 12105)

ALTER TABLE `kp_archfstk_ordnngsschm` ADD CONSTRAINT fk_kp_archfstk_ordnngsschm_2 FOREIGN KEY (`ordeningsschema_id`) REFERENCES `ordeningsschema` (`ordeningsschema_id`);
-- ordeningsschema (many-to-many junction, Connector_ID: 12105)

ALTER TABLE `kp_archf_prd` ADD CONSTRAINT fk_kp_archf_prd_1 FOREIGN KEY (`archief_id`) REFERENCES `archief` (`archief_id`);
-- archief (many-to-many junction, Connector_ID: 12113)

ALTER TABLE `kp_archf_prd` ADD CONSTRAINT fk_kp_archf_prd_2 FOREIGN KEY (`periode_id`) REFERENCES `periode` (`periode_id`);
-- periode (many-to-many junction, Connector_ID: 12113)

ALTER TABLE `kp_archf_archfctgr` ADD CONSTRAINT fk_kp_archf_archfctgr_1 FOREIGN KEY (`archief_id`) REFERENCES `archief` (`archief_id`);
-- archief (many-to-many junction, Connector_ID: 12115)

ALTER TABLE `kp_archf_archfctgr` ADD CONSTRAINT fk_kp_archf_archfctgr_2 FOREIGN KEY (`archiefcategorie_id`) REFERENCES `archiefcategorie` (`archiefcategorie_id`);
-- archiefcategorie (many-to-many junction, Connector_ID: 12115)

ALTER TABLE `index` ADD CONSTRAINT fk_index_wordt_beschreven FOREIGN KEY (`wordt_beschreven_nadere_toegang_id`) REFERENCES `nadere_toegang` (`nadere_toegang_id`);
-- wordt_beschreven (1 to 1..*, Connector_ID: 12096)

ALTER TABLE `indeling` ADD CONSTRAINT fk_indeling_valt_binnen FOREIGN KEY (`valt_binnen_indeling_id`) REFERENCES `indeling` (`indeling_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 12097)

ALTER TABLE `archiefstuk` ADD CONSTRAINT fk_archiefstuk_valt_binnen FOREIGN KEY (`valt_binnen_indeling_id`) REFERENCES `indeling` (`indeling_id`);
-- valt_binnen (0..1 to 0..*, Connector_ID: 12102)

ALTER TABLE `archiefstuk` ADD CONSTRAINT fk_archiefstuk_heeft FOREIGN KEY (`heeft_nadere_toegang_id`) REFERENCES `nadere_toegang` (`nadere_toegang_id`);
-- heeft (1 to 0..1, Connector_ID: 12104)

ALTER TABLE `indeling` ADD CONSTRAINT fk_indeling_hoort_bij FOREIGN KEY (`hoort_bij_archief_id`) REFERENCES `archief` (`archief_id`);
-- hoort_bij (0..* to 1, Connector_ID: 12111)

ALTER TABLE `archiefstuk` ADD CONSTRAINT fk_archiefstuk_is_onderdeel_van FOREIGN KEY (`is_onderdeel_van_archief_id`) REFERENCES `archief` (`archief_id`);
-- is_onderdeel_van (0..* to 1, Connector_ID: 12112)

ALTER TABLE `archief` ADD CONSTRAINT fk_archief_heeft FOREIGN KEY (`heeft_rechthebbende_id`) REFERENCES `rechthebbende` (`rechthebbende_id`);
-- heeft (0..* to 0..1, Connector_ID: 12114)

