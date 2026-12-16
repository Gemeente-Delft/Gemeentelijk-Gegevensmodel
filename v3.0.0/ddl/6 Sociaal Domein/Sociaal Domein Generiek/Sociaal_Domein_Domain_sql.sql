CREATE TABLE `huishouden` (
    `huishouden_id` INT PRIMARY KEY,
    `soort` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `relatiesoort` (
    `relatiesoort_id` INT PRIMARY KEY,
    `omschrijving` VARCHAR(500)
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `maakt_onderdeel_uit_van_huishouden_id` INT,
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `relatie` (
    `relatie_id` INT PRIMARY KEY,
    `is_soort_relatiesoort_id` INT,
    `relatiesoort` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_clnt_rlt` (
    `kp_clnt_rlt_id` INT PRIMARY KEY,
    `client_id` INT,
    `relatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rlt_hshdn` (
    `kp_rlt_hshdn_id` INT PRIMARY KEY,
    `relatie_id` INT,
    `huishouden_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_rlt_hshdn` ADD CONSTRAINT fk_kp_rlt_hshdn_1 FOREIGN KEY (`relatie_id`) REFERENCES `relatie` (`relatie_id`);
-- relatie (many-to-many junction, Connector_ID: 11727)

ALTER TABLE `kp_rlt_hshdn` ADD CONSTRAINT fk_kp_rlt_hshdn_2 FOREIGN KEY (`huishouden_id`) REFERENCES `huishouden` (`huishouden_id`);
-- huishouden (many-to-many junction, Connector_ID: 11727)

ALTER TABLE `kp_clnt_rlt` ADD CONSTRAINT fk_kp_clnt_rlt_1 FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
-- client (many-to-many junction, Connector_ID: 11741)

ALTER TABLE `kp_clnt_rlt` ADD CONSTRAINT fk_kp_clnt_rlt_2 FOREIGN KEY (`relatie_id`) REFERENCES `relatie` (`relatie_id`);
-- relatie (many-to-many junction, Connector_ID: 11741)

ALTER TABLE `relatie` ADD CONSTRAINT fk_relatie_is_soort FOREIGN KEY (`is_soort_relatiesoort_id`) REFERENCES `relatiesoort` (`relatiesoort_id`);
-- is_soort (0..* to 1, Connector_ID: 11720)

ALTER TABLE `client` ADD CONSTRAINT fk_client_maakt_onderdeel_uit_van FOREIGN KEY (`maakt_onderdeel_uit_van_huishouden_id`) REFERENCES `huishouden` (`huishouden_id`);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11740)

