CREATE TABLE `pip` (
    `pip_id` INT PRIMARY KEY,
    `dagtekening_initiele_pip` DATE,
    `dagtekening_pip` DATE,
    `email_contact_persoon` TEXT,
    `indicator_mag_opleiding_afmaken` BOOLEAN,
    `naam_contact_persoon` TEXT
) ENGINE=InnoDB;

CREATE TABLE `leerroute` (
    `leerroute_id` INT PRIMARY KEY,
    `afgesproken_in_pip_id` INT,
    `examen_a2` BOOLEAN,
    `geen_leerbaarheidstoets_zb` BOOLEAN,
    `geschatte_intensiteit_b1_route` VARCHAR(255),
    `indicator_alfabetisering` VARCHAR(255),
    `indicator_mag_opleiding_afmaken` BOOLEAN,
    `indicator_toestemming_examen_a2` VARCHAR(255),
    `leerroute_type` VARCHAR(255),
    `niveau` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `b1_route` (
    `b1_route_id` INT PRIMARY KEY,
    `aantal_gratis_examenpogingen_tegoed` INT,
    `examen_datum` DATE,
    `gevolgde_uren_participatie_taalles` INT,
    `onderdeel_van_leerroute_id` INT,
    `reden_geen_resultaat` TEXT,
    `resultaat` INT
) ENGINE=InnoDB;

ALTER TABLE `leerroute` ADD CONSTRAINT fk_leerroute_afgesproken_in FOREIGN KEY (`afgesproken_in_pip_id`) REFERENCES `pip` (`pip_id`);
-- afgesproken_in (0..1 to 1, Connector_ID: 11926)

ALTER TABLE `b1_route` ADD CONSTRAINT fk_b1_route_onderdeel_van FOREIGN KEY (`onderdeel_van_leerroute_id`) REFERENCES `leerroute` (`leerroute_id`);
-- onderdeel_van (0..1 to 1, Connector_ID: 11945)

