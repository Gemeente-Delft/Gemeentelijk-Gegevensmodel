CREATE TABLE `containertype` (
    `containertype_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `fractie` (
    `fractie_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `prijsafspraak` (
    `prijsafspraak_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `titel` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `routesoort_enum` (
    `routesoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `routesoort_enum` (`routesoort_enum_id`, value) VALUES
    (1, 'GROFVUIL'),
    (2, 'HOT_SPOT_LOCATIES'),
    (3, 'HUIS_AAN_HUIS'),
    (4, 'ILLEGALE_DUMPING'),
    (5, 'VANGNETREGELING');

CREATE TABLE `vuilniswagen` (
    `vuilniswagen_id` INT PRIMARY KEY,
    `code` VARCHAR(40),
    `kenteken` VARCHAR(8),
    `type` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `prijsregel` (
    `prijsregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `betreft_fractie_id` INT,
    `credit` BOOLEAN,
    `heeft_prijsafspraak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `route` (
    `route_id` INT PRIMARY KEY,
    `geometrie` GEOMETRY,
    `ophalen_fractie_id` INT,
    `routecode` VARCHAR(40),
    `routesoort_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vlnswgn_cntnrtyp` (
    `kp_vlnswgn_cntnrtyp_id` INT PRIMARY KEY,
    `vuilniswagen_id` INT,
    `containertype_id` INT
) ENGINE=InnoDB;

CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `adresaanduiding` VARCHAR(255),
    `gaat_langs_route_id` INT,
    `locatiecode` VARCHAR(40),
    `locatie_punt` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `rit` (
    `rit_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `ritcode` VARCHAR(40),
    `starttijd` DATETIME,
    `uitgevoerd_met_vuilniswagen_id` INT,
    `volgens_route_id` INT
) ENGINE=InnoDB;

CREATE TABLE `container` (
    `container_id` INT PRIMARY KEY,
    `containercode` VARCHAR(40),
    `geschikt_voor_fractie_id` INT,
    `heeft_locatie_id` INT,
    `sensor_id` VARCHAR(40),
    `soort_containertype_id` INT
) ENGINE=InnoDB;

CREATE TABLE `ophaalmoment` (
    `ophaalmoment_id` INT PRIMARY KEY,
    `gelost_container_id` INT,
    `gestopt_op_locatie_id` INT,
    `gewichtstoename` INT,
    `heeft_rit_id` INT,
    `tijdstip` DATETIME
) ENGINE=InnoDB;

CREATE TABLE `vulgraadmeting` (
    `vulgraadmeting_id` INT PRIMARY KEY,
    `heeft_container_id` INT,
    `tijdstip` DATETIME,
    `vulgraad` INT,
    `vulling_gewicht` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_vlnswgn_cntnrtyp` ADD CONSTRAINT fk_kp_vlnswgn_cntnrtyp_1 FOREIGN KEY (`vuilniswagen_id`) REFERENCES `vuilniswagen` (`vuilniswagen_id`);
-- vuilniswagen (many-to-many junction, Connector_ID: 11617)

ALTER TABLE `kp_vlnswgn_cntnrtyp` ADD CONSTRAINT fk_kp_vlnswgn_cntnrtyp_2 FOREIGN KEY (`containertype_id`) REFERENCES `containertype` (`containertype_id`);
-- containertype (many-to-many junction, Connector_ID: 11617)

ALTER TABLE `rit` ADD CONSTRAINT fk_rit_uitgevoerd_met FOREIGN KEY (`uitgevoerd_met_vuilniswagen_id`) REFERENCES `vuilniswagen` (`vuilniswagen_id`);
-- uitgevoerd_met (0..* to 1, Connector_ID: 11600)

ALTER TABLE `rit` ADD CONSTRAINT fk_rit_volgens FOREIGN KEY (`volgens_route_id`) REFERENCES `route` (`route_id`);
-- volgens (0..* to 0..1, Connector_ID: 11601)

ALTER TABLE `prijsregel` ADD CONSTRAINT fk_prijsregel_heeft FOREIGN KEY (`heeft_prijsafspraak_id`) REFERENCES `prijsafspraak` (`prijsafspraak_id`);
-- heeft (1 to 0..*, Connector_ID: 11602)

ALTER TABLE `ophaalmoment` ADD CONSTRAINT fk_ophaalmoment_heeft FOREIGN KEY (`heeft_rit_id`) REFERENCES `rit` (`rit_id`);
-- heeft (1 to 0..*, Connector_ID: 11604)

ALTER TABLE `ophaalmoment` ADD CONSTRAINT fk_ophaalmoment_gestopt_op FOREIGN KEY (`gestopt_op_locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- gestopt_op (0..* to 1, Connector_ID: 11608)

ALTER TABLE `locatie` ADD CONSTRAINT fk_locatie_gaat_langs FOREIGN KEY (`gaat_langs_route_id`) REFERENCES `route` (`route_id`);
-- gaat_langs (0..1 to 0..*, Connector_ID: 11610)

ALTER TABLE `route` ADD CONSTRAINT fk_route_ophalen FOREIGN KEY (`ophalen_fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- ophalen (0..* to 1, Connector_ID: 11611)

ALTER TABLE `prijsregel` ADD CONSTRAINT fk_prijsregel_betreft FOREIGN KEY (`betreft_fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- betreft (1..* to 1, Connector_ID: 11614)

ALTER TABLE `ophaalmoment` ADD CONSTRAINT fk_ophaalmoment_gelost FOREIGN KEY (`gelost_container_id`) REFERENCES `container` (`container_id`);
-- gelost (0..* to 0..1, Connector_ID: 11618)

ALTER TABLE `vulgraadmeting` ADD CONSTRAINT fk_vulgraadmeting_heeft FOREIGN KEY (`heeft_container_id`) REFERENCES `container` (`container_id`);
-- heeft (1 to 0..*, Connector_ID: 11619)

ALTER TABLE `container` ADD CONSTRAINT fk_container_heeft FOREIGN KEY (`heeft_locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- heeft (0..* to 1, Connector_ID: 11620)

ALTER TABLE `container` ADD CONSTRAINT fk_container_soort FOREIGN KEY (`soort_containertype_id`) REFERENCES `containertype` (`containertype_id`);
-- soort (0..* to 0..1, Connector_ID: 11621)

ALTER TABLE `container` ADD CONSTRAINT fk_container_geschikt_voor FOREIGN KEY (`geschikt_voor_fractie_id`) REFERENCES `fractie` (`fractie_id`);
-- geschikt_voor (0..* to 1, Connector_ID: 11622)

ALTER TABLE `route` ADD CONSTRAINT fk_route_routesoort_enum_id FOREIGN KEY (`routesoort_enum_id`) REFERENCES `routesoort_enum` (`routesoort_enum_id`);
-- routesoort_enum_id (1 to 1, Connector_ID: enum_ref)

