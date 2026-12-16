CREATE TABLE `behandelsoort` (
    `behandelsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `bijzonderheidsoort` (
    `bijzonderheidsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `caseaanmelding` (
    `caseaanmelding_id` INT PRIMARY KEY,
    `datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `clientbegeleider` (
    `clientbegeleider_id` INT PRIMARY KEY,
    `begeleiderscode` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `doelstellingsoort` (
    `doelstellingsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `leefgebied` (
    `leefgebied_id` INT PRIMARY KEY,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `relatie` (
    `relatie_id` INT PRIMARY KEY,
    `relatiesoort` INT
) ENGINE=InnoDB;

CREATE TABLE `scoresoort` (
    `scoresoort_id` INT PRIMARY KEY,
    `niveau` INT
) ENGINE=InnoDB;

CREATE TABLE `sociaalteam_dossiersoort` (
    `sociaalteam_dossiersoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `zelfredzaamheidmatrix` (
    `zelfredzaamheidmatrix_id` INT PRIMARY KEY,
    `datum_einde_geldigheid` DATE,
    `datum_start_geldigheid` DATE,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_clntbgldr_clnt` (
    `kp_clntbgldr_clnt_id` INT PRIMARY KEY,
    `clientbegeleider_id` INT,
    `client_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_clnt_rlt` (
    `kp_clnt_rlt_id` INT PRIMARY KEY,
    `client_id` INT,
    `relatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `score` (
    `score_id` INT PRIMARY KEY,
    `datum` DATE,
    `heeft_client_id` INT,
    `hoogte_score_scoresoort_id` INT,
    `score_bij_leeggebied_leefgebied_id` INT
) ENGINE=InnoDB;

CREATE TABLE `sociaal_team_dossier` (
    `sociaal_team_dossier_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `datum_vaststelling` DATE,
    `heeft_aanmelding_caseaanmelding_id` INT,
    `heeft_clientbegeleider_id` INT,
    `heeft_client_id` INT,
    `heeft_soort_sociaalteam_dossiersoort_id` INT,
    `omschrijving` TEXT,
    `status` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `kp_zlfrdzmhdmtrx_lfgbd` (
    `kp_zlfrdzmhdmtrx_lfgbd_id` INT PRIMARY KEY,
    `zelfredzaamheidmatrix_id` INT,
    `leefgebied_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zlfrdzmhdmtrx_scrsrt` (
    `kp_zlfrdzmhdmtrx_scrsrt_id` INT PRIMARY KEY,
    `zelfredzaamheidmatrix_id` INT,
    `scoresoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `behandeling` (
    `behandeling_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_behandeling_sociaal_team_dossier_id` INT,
    `is_van_soort_behandelsoort_id` INT,
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `bijzonderheid` (
    `bijzonderheid_id` INT PRIMARY KEY,
    `heeft_bijzonderheid_sociaal_team_dossier_id` INT,
    `is_van_soort_bijzonderheidsoort_id` INT,
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `doelstelling` (
    `doelstelling_id` INT PRIMARY KEY,
    `heeft_doelstelling_sociaal_team_dossier_id` INT,
    `is_van_soort_doelstellingsoort_id` INT,
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_scltmdssr_rlt` (
    `kp_scltmdssr_rlt_id` INT PRIMARY KEY,
    `sociaal_team_dossier_id` INT,
    `relatie_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_scltmdssr_rlt` ADD CONSTRAINT fk_kp_scltmdssr_rlt_1 FOREIGN KEY (`sociaal_team_dossier_id`) REFERENCES `sociaal_team_dossier` (`sociaal_team_dossier_id`);
-- sociaal_team_dossier (many-to-many junction, Connector_ID: 11719)

ALTER TABLE `kp_scltmdssr_rlt` ADD CONSTRAINT fk_kp_scltmdssr_rlt_2 FOREIGN KEY (`relatie_id`) REFERENCES `relatie` (`relatie_id`);
-- relatie (many-to-many junction, Connector_ID: 11719)

ALTER TABLE `kp_clntbgldr_clnt` ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY (`clientbegeleider_id`) REFERENCES `clientbegeleider` (`clientbegeleider_id`);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE `kp_clntbgldr_clnt` ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE `kp_clnt_rlt` ADD CONSTRAINT fk_kp_clnt_rlt_1 FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
-- client (many-to-many junction, Connector_ID: 11741)

ALTER TABLE `kp_clnt_rlt` ADD CONSTRAINT fk_kp_clnt_rlt_2 FOREIGN KEY (`relatie_id`) REFERENCES `relatie` (`relatie_id`);
-- relatie (many-to-many junction, Connector_ID: 11741)

ALTER TABLE `kp_zlfrdzmhdmtrx_scrsrt` ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_scrsrt_1 FOREIGN KEY (`zelfredzaamheidmatrix_id`) REFERENCES `zelfredzaamheidmatrix` (`zelfredzaamheidmatrix_id`);
-- zelfredzaamheidmatrix (many-to-many junction, Connector_ID: 11974)

ALTER TABLE `kp_zlfrdzmhdmtrx_scrsrt` ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_scrsrt_2 FOREIGN KEY (`scoresoort_id`) REFERENCES `scoresoort` (`scoresoort_id`);
-- scoresoort (many-to-many junction, Connector_ID: 11974)

ALTER TABLE `kp_zlfrdzmhdmtrx_lfgbd` ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_lfgbd_1 FOREIGN KEY (`zelfredzaamheidmatrix_id`) REFERENCES `zelfredzaamheidmatrix` (`zelfredzaamheidmatrix_id`);
-- zelfredzaamheidmatrix (many-to-many junction, Connector_ID: 11981)

ALTER TABLE `kp_zlfrdzmhdmtrx_lfgbd` ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_lfgbd_2 FOREIGN KEY (`leefgebied_id`) REFERENCES `leefgebied` (`leefgebied_id`);
-- leefgebied (many-to-many junction, Connector_ID: 11981)

ALTER TABLE `sociaal_team_dossier` ADD CONSTRAINT fk_sociaal_team_dossier_heeft_soort FOREIGN KEY (`heeft_soort_sociaalteam_dossiersoort_id`) REFERENCES `sociaalteam_dossiersoort` (`sociaalteam_dossiersoort_id`);
-- heeft_soort (0..* to 1, Connector_ID: 11656)

ALTER TABLE `doelstelling` ADD CONSTRAINT fk_doelstelling_heeft_doelstelling FOREIGN KEY (`heeft_doelstelling_sociaal_team_dossier_id`) REFERENCES `sociaal_team_dossier` (`sociaal_team_dossier_id`);
-- heeft_doelstelling (1 to 0..*, Connector_ID: 11657)

ALTER TABLE `doelstelling` ADD CONSTRAINT fk_doelstelling_is_van_soort FOREIGN KEY (`is_van_soort_doelstellingsoort_id`) REFERENCES `doelstellingsoort` (`doelstellingsoort_id`);
-- is_van_soort (0..* to 1, Connector_ID: 11658)

ALTER TABLE `sociaal_team_dossier` ADD CONSTRAINT fk_sociaal_team_dossier_heeft_aanmelding FOREIGN KEY (`heeft_aanmelding_caseaanmelding_id`) REFERENCES `caseaanmelding` (`caseaanmelding_id`);
-- heeft_aanmelding (0..1 to 0..1, Connector_ID: 11659)

ALTER TABLE `bijzonderheid` ADD CONSTRAINT fk_bijzonderheid_heeft_bijzonderheid FOREIGN KEY (`heeft_bijzonderheid_sociaal_team_dossier_id`) REFERENCES `sociaal_team_dossier` (`sociaal_team_dossier_id`);
-- heeft_bijzonderheid (1 to 0..*, Connector_ID: 11660)

ALTER TABLE `bijzonderheid` ADD CONSTRAINT fk_bijzonderheid_is_van_soort FOREIGN KEY (`is_van_soort_bijzonderheidsoort_id`) REFERENCES `bijzonderheidsoort` (`bijzonderheidsoort_id`);
-- is_van_soort (0..* to 1, Connector_ID: 11661)

ALTER TABLE `behandeling` ADD CONSTRAINT fk_behandeling_heeft_behandeling FOREIGN KEY (`heeft_behandeling_sociaal_team_dossier_id`) REFERENCES `sociaal_team_dossier` (`sociaal_team_dossier_id`);
-- heeft_behandeling (1 to 0..*, Connector_ID: 11662)

ALTER TABLE `behandeling` ADD CONSTRAINT fk_behandeling_is_van_soort FOREIGN KEY (`is_van_soort_behandelsoort_id`) REFERENCES `behandelsoort` (`behandelsoort_id`);
-- is_van_soort (0..* to 1, Connector_ID: 11663)

ALTER TABLE `sociaal_team_dossier` ADD CONSTRAINT fk_sociaal_team_dossier_heeft FOREIGN KEY (`heeft_clientbegeleider_id`) REFERENCES `clientbegeleider` (`clientbegeleider_id`);
-- heeft (1 to 0..*, Connector_ID: 11734)

ALTER TABLE `sociaal_team_dossier` ADD CONSTRAINT fk_sociaal_team_dossier_heeft_2 FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (1 to 0..*, Connector_ID: 11737)

ALTER TABLE `score` ADD CONSTRAINT fk_score_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (1 to 0..*, Connector_ID: 11975)

ALTER TABLE `score` ADD CONSTRAINT fk_score_hoogte_score FOREIGN KEY (`hoogte_score_scoresoort_id`) REFERENCES `scoresoort` (`scoresoort_id`);
-- hoogte_score (0..* to 1, Connector_ID: 11976)

ALTER TABLE `score` ADD CONSTRAINT fk_score_score_bij_leeggebied FOREIGN KEY (`score_bij_leeggebied_leefgebied_id`) REFERENCES `leefgebied` (`leefgebied_id`);
-- score_bij_leeggebied (0..* to 1, Connector_ID: 11982)

