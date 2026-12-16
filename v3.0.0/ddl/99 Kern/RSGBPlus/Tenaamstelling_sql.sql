CREATE TABLE `aantekening` (
    `aantekening_id` INT PRIMARY KEY,
    `aard` VARCHAR(100),
    `begrenzing` GEOMETRY,
    `betreft_gedeelte_van_perceel` BOOLEAN,
    `datum_einde` DATE,
    `datum_einde_recht` DATE,
    `identificatie` VARCHAR(100),
    `omschrijving` VARCHAR(200),
    `tenaamstelling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `tenaamstelling` (
    `tenaamstelling_id` INT PRIMARY KEY,
    `aandeel_in_recht` VARCHAR(255),
    `burgerlijke_staat_ten_tijde_van_verkrijging` VARCHAR(255),
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `exploitantcode` VARCHAR(255),
    `identificatie_tenaamstelling` VARCHAR(255),
    `verklaring_inzake_derden_bescherming` VARCHAR(100),
    `verkregen_namens_samenwerkingsverband` VARCHAR(255)
) ENGINE=InnoDB;

ALTER TABLE `aantekening` ADD CONSTRAINT fk_aantekening_tenaamstelling FOREIGN KEY (`tenaamstelling_id`) REFERENCES `tenaamstelling` (`tenaamstelling_id`);
-- unnamed (1 to 0..*, Connector_ID: 10974)

