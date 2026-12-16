CREATE TABLE `beperkingscategorie` (
    `beperkingscategorie_id` INT PRIMARY KEY,
    `code` VARCHAR(8),
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `beperkingscoresoort` (
    `beperkingscoresoort_id` INT PRIMARY KEY,
    `vraag` VARCHAR(200),
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `beschikking` (
    `beschikking_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `commentaar` VARCHAR(200),
    `datum_afgifte` DATE,
    `grondslagen` INT,
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `beperkingscore` (
    `beperkingscore_id` INT PRIMARY KEY,
    `beperking_id` INT,
    `commentaar` VARCHAR(200),
    `is_een_beperkingscoresoort_id` INT,
    `score` INT,
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `beperking` (
    `beperking_id` INT PRIMARY KEY,
    `categorie` INT,
    `commentaar` INT,
    `duur` INT,
    `is_een_beperkingscategorie_id` INT,
    `is_gebaseerd_op_beschikking_id` INT,
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

ALTER TABLE `beperkingscore` ADD CONSTRAINT fk_beperkingscore_is_een FOREIGN KEY (`is_een_beperkingscoresoort_id`) REFERENCES `beperkingscoresoort` (`beperkingscoresoort_id`);
-- is_een (0..* to 0..1, Connector_ID: 12001)

ALTER TABLE `beperkingscore` ADD CONSTRAINT fk_beperkingscore_beperking FOREIGN KEY (`beperking_id`) REFERENCES `beperking` (`beperking_id`);
-- unnamed (0..1 to 0..*, Connector_ID: 12002)

ALTER TABLE `beperking` ADD CONSTRAINT fk_beperking_is_gebaseerd_op FOREIGN KEY (`is_gebaseerd_op_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- is_gebaseerd_op (0..* to 0..1, Connector_ID: 12003)

ALTER TABLE `beperking` ADD CONSTRAINT fk_beperking_is_een FOREIGN KEY (`is_een_beperkingscategorie_id`) REFERENCES `beperkingscategorie` (`beperkingscategorie_id`);
-- is_een (0..* to 0..1, Connector_ID: 12004)

