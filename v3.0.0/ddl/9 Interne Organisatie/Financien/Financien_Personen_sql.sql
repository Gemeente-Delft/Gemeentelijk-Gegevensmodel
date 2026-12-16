CREATE TABLE `functie` (
    `functie_id` INT PRIMARY KEY,
    `code` VARCHAR(50),
    `leidinggevend` BOOLEAN,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `schaal` INT,
    `taken` TEXT,
    `werkomgeving` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `opdrachtgever` (
    `opdrachtgever_id` INT PRIMARY KEY,
    `clustercode` VARCHAR(20),
    `cluster_omschrijving` VARCHAR(80),
    `naam` VARCHAR(80),
    `nummer` VARCHAR(20),
    `omschrijving` TEXT,
    `uitgevoerd_door_functie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `opdrachtnemer` (
    `opdrachtnemer_id` INT PRIMARY KEY,
    `clustercode` VARCHAR(20),
    `clustercode_omschrijving` VARCHAR(80),
    `naam` VARCHAR(80),
    `nummer` VARCHAR(20),
    `omschrijving` VARCHAR(80),
    `uitgevoerd_door_functie_id` INT
) ENGINE=InnoDB;

ALTER TABLE `opdrachtnemer` ADD CONSTRAINT fk_opdrachtnemer_uitgevoerd_door FOREIGN KEY (`uitgevoerd_door_functie_id`) REFERENCES `functie` (`functie_id`);
-- uitgevoerd_door (0..* to 1, Connector_ID: 11265)

ALTER TABLE `opdrachtgever` ADD CONSTRAINT fk_opdrachtgever_uitgevoerd_door FOREIGN KEY (`uitgevoerd_door_functie_id`) REFERENCES `functie` (`functie_id`);
-- uitgevoerd_door (0..* to 1, Connector_ID: 11267)

