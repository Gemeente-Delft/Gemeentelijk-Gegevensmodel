CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `dakloosheid` (
    `dakloosheid_id` INT PRIMARY KEY,
    `datum_eind` DATE,
    `datum_start` DATE,
    `gemeente_oorsprong` VARCHAR(200),
    `heeft_client_id` INT,
    `toestemming_gemeentelijk_briefadres` BOOLEAN,
    `toestemming_nachtopvang` BOOLEAN
) ENGINE=InnoDB;

ALTER TABLE `dakloosheid` ADD CONSTRAINT fk_dakloosheid_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (1 to 0..*, Connector_ID: 12013)

