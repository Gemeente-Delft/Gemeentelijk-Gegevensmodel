CREATE TABLE `document` (
    `document_id` INT PRIMARY KEY,
    `datum_creatie_document` DATE,
    `datum_ontvangstdocument` DATE,
    `datum_verzending_document` DATE,
    `document_auteur` VARCHAR(200),
    `document_beschrijving` VARCHAR(1000),
    `document_identificatie` VARCHAR(40),
    `document_titel` VARCHAR(200),
    `vertrouwelijk_aanduiding` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `omgevingsvergunning` (
    `omgevingsvergunning_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `rechtspersoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(149),
    `adres_correspondentie` VARCHAR(100),
    `emailadres` VARCHAR(80),
    `faxnummer` VARCHAR(20),
    `identificatie` VARCHAR(17),
    `kvk_nummer` VARCHAR(20),
    `naam` VARCHAR(200),
    `rechtsvorm` VARCHAR(100),
    `rekeningnummer` VARCHAR(34),
    `telefoonnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `grondbeheerder` (
    `rechtspersoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `uitvoerder_graafwerkzaamheden` (
    `rechtspersoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geleverd_via_leverancier_id` INT,
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `opbreking` (
    `opbreking_id` INT PRIMARY KEY,
    `maakt_uitvoerder_graafwerkzaamheden_id` INT
) ENGINE=InnoDB;

CREATE TABLE `moor_melding` (
    `moor_melding_id` INT PRIMARY KEY,
    `adresaanduiding` VARCHAR(255),
    `betreft_opbreking_id` INT,
    `datum_aanmelding` DATETIME,
    `datum_goedkeuring` DATETIME,
    `doet_uitvoerder_graafwerkzaamheden_id` INT,
    `eindtijd` DATETIME,
    `goedgekeurd` BOOLEAN,
    `herstelwerkzaamheden_vereist` BOOLEAN,
    `omschrijving_herstelwerkzaamheden` TEXT,
    `publiceren` BOOLEAN,
    `starttijd` DATETIME,
    `verplicht_tot_omgevingsvergunning_id` INT,
    `wegbeheerder` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `proces_verbaal_moor_melding` (
    `proces_verbaal_moor_melding_id` INT PRIMARY KEY,
    `betreft_moor_melding_id` INT,
    `datum` DATETIME,
    `goedkeuring` BOOLEAN,
    `heeft_document_id` INT,
    `opmerkingen` TEXT,
    `verleent_medewerker_id` INT
) ENGINE=InnoDB;

ALTER TABLE `grondbeheerder` ADD CONSTRAINT fk_grondbeheerder_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `uitvoerder_graafwerkzaamheden` ADD CONSTRAINT fk_uitvoerder_graafwerkzaamheden_gen_grondbeheerder FOREIGN KEY (`rechtspersoon_id`) REFERENCES `grondbeheerder` (`rechtspersoon_id`);
-- Generalization to grondbeheerder

ALTER TABLE `uitvoerder_graafwerkzaamheden` ADD CONSTRAINT fk_uitvoerder_graafwerkzaamheden_gen_leverancier FOREIGN KEY (`rechtspersoon_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- Generalization to leverancier

ALTER TABLE `leverancier` ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `medewerker` ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (`geleverd_via_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE `proces_verbaal_moor_melding` ADD CONSTRAINT fk_proces_verbaal_moor_melding_verleent FOREIGN KEY (`verleent_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- verleent (1 to 0..*, Connector_ID: 11512)

ALTER TABLE `proces_verbaal_moor_melding` ADD CONSTRAINT fk_proces_verbaal_moor_melding_heeft FOREIGN KEY (`heeft_document_id`) REFERENCES `document` (`document_id`);
-- heeft (0..* to 0..1, Connector_ID: 11513)

ALTER TABLE `opbreking` ADD CONSTRAINT fk_opbreking_maakt FOREIGN KEY (`maakt_uitvoerder_graafwerkzaamheden_id`) REFERENCES `uitvoerder_graafwerkzaamheden` (`rechtspersoon_id`);
-- maakt (1.. to 0..*, Connector_ID: 11514)

ALTER TABLE `moor_melding` ADD CONSTRAINT fk_moor_melding_doet FOREIGN KEY (`doet_uitvoerder_graafwerkzaamheden_id`) REFERENCES `uitvoerder_graafwerkzaamheden` (`rechtspersoon_id`);
-- doet (1 to 0..*, Connector_ID: 11516)

ALTER TABLE `moor_melding` ADD CONSTRAINT fk_moor_melding_verplicht_tot FOREIGN KEY (`verplicht_tot_omgevingsvergunning_id`) REFERENCES `omgevingsvergunning` (`omgevingsvergunning_id`);
-- verplicht_tot (0..* to 0..1, Connector_ID: 11517)

ALTER TABLE `moor_melding` ADD CONSTRAINT fk_moor_melding_betreft FOREIGN KEY (`betreft_opbreking_id`) REFERENCES `opbreking` (`opbreking_id`);
-- betreft (0..1 to 1, Connector_ID: 11518)

ALTER TABLE `proces_verbaal_moor_melding` ADD CONSTRAINT fk_proces_verbaal_moor_melding_betreft FOREIGN KEY (`betreft_moor_melding_id`) REFERENCES `moor_melding` (`moor_melding_id`);
-- betreft (1 to 0..*, Connector_ID: 11519)

