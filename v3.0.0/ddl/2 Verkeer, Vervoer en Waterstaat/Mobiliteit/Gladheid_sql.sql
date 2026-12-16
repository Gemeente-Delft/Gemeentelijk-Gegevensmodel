CREATE TABLE `strooidag` (
    `strooidag_id` INT PRIMARY KEY,
    `datum` DATE,
    `maximumtemperatuur` DECIMAL(18,6),
    `minimumtemperatuur` DECIMAL(18,6),
    `tijd_maximumtemperatuur` TIME,
    `tijd_minimumtemperatuur` TIME
) ENGINE=InnoDB;

CREATE TABLE `strooiroute` (
    `strooiroute_id` INT PRIMARY KEY,
    `route` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `strooiroute_uitvoering` (
    `strooiroute_uitvoering_id` INT PRIMARY KEY,
    `gepland_einde` DATETIME,
    `gepland_start` DATETIME,
    `route` GEOMETRY,
    `uitvoering_op_strooidag_id` INT,
    `volgens_strooiroute_id` INT,
    `werkelijk_einde` DATETIME,
    `werkelijke_start` DATETIME
) ENGINE=InnoDB;

ALTER TABLE `strooiroute_uitvoering` ADD CONSTRAINT fk_strooiroute_uitvoering_volgens FOREIGN KEY (`volgens_strooiroute_id`) REFERENCES `strooiroute` (`strooiroute_id`);
-- volgens (0..* to 1, Connector_ID: 12218)

ALTER TABLE `strooiroute_uitvoering` ADD CONSTRAINT fk_strooiroute_uitvoering_uitvoering_op FOREIGN KEY (`uitvoering_op_strooidag_id`) REFERENCES `strooidag` (`strooidag_id`);
-- uitvoering_op (0..* to 0..1, Connector_ID: 12219)

