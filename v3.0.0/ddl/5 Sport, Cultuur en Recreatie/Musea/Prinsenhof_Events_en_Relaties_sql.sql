CREATE TABLE `activiteitsoort` (
    `activiteitsoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `doelgroep` (
    `doelgroep_id` INT PRIMARY KEY,
    `bestaat_uit_doelgroep_id` INT,
    `branch` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `segment` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `kostenplaats` (
    `kostenplaats_id` INT PRIMARY KEY,
    `btw_code` VARCHAR(40),
    `btw_omschrijving` VARCHAR(80),
    `indicatie_hulpkostenplaats` BOOLEAN,
    `kostenplaatssoort_code` VARCHAR(20),
    `kostenplaatssoort_omschrijving` VARCHAR(80),
    `kostenplaatstype_code` VARCHAR(20),
    `kostenplaatstype_omschrijving` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `mailing` (
    `mailing_id` INT PRIMARY KEY,
    `datum` DATE,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `programmasoort` (
    `programmasoort_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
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

CREATE TABLE `tentoonstelling` (
    `tentoonstelling_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `omschrijving` TEXT,
    `subtitel` VARCHAR(200),
    `titel` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `voorziening` (
    `voorziening_id` INT PRIMARY KEY,
    `aantal_beschikbaar` INT,
    `naam` VARCHAR(80),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `zaal` (
    `zaal_id` INT PRIMARY KEY,
    `capaciteit` INT,
    `naam` VARCHAR(80),
    `nummer` INT,
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `museumrelatie` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `relatiesoort` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `rondleiding` (
    `rondleiding_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `starttijd` DATETIME,
    `voor_tentoonstelling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tntnstllng_zl` (
    `kp_tntnstllng_zl_id` INT PRIMARY KEY,
    `tentoonstelling_id` INT,
    `zaal_id` INT
) ENGINE=InnoDB;

CREATE TABLE `productie_eenheid` (
    `productie_eenheid_id` INT PRIMARY KEY,
    `betreft_leverancier_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_mlng_msmrlt` (
    `kp_mlng_msmrlt_id` INT PRIMARY KEY,
    `mailing_id` INT,
    `museumrelatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_msmrlt_dlgrp` (
    `kp_msmrlt_dlgrp_id` INT PRIMARY KEY,
    `museumrelatie_id` INT,
    `doelgroep_id` INT
) ENGINE=InnoDB;

CREATE TABLE `programma` (
    `programma_id` INT PRIMARY KEY,
    `btw` VARCHAR(8),
    `eindtijd` DATETIME,
    `heeft_kostenplaats_id` INT,
    `locatie` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `prijs_exclusief_btw` DECIMAL(10,2),
    `publiekstaak` VARCHAR(80),
    `schoolniveau` VARCHAR(80),
    `starttijd` DATETIME,
    `voor_museumrelatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `activiteit` (
    `activiteit_id` INT PRIMARY KEY,
    `aantal_personen` INT,
    `bestaat_uit_activiteit_id` INT,
    `bestaat_uit_programma_id` INT,
    `heeft_rondleiding_id` INT,
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `van_soort_activiteitsoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_prgrmm_prgrmmsrt` (
    `kp_prgrmm_prgrmmsrt_id` INT PRIMARY KEY,
    `programma_id` INT,
    `programmasoort_id` INT
) ENGINE=InnoDB;

CREATE TABLE `reservering` (
    `reservering_id` INT PRIMARY KEY,
    `aantal` INT,
    `betreft_productie_eenheid_id` INT,
    `betreft_voorziening_id` INT,
    `betreft_zaal_id` INT,
    `btw` VARCHAR(8),
    `heeft_activiteit_id` INT,
    `tijd_tot` DATETIME,
    `tijd_vanaf` DATETIME,
    `totaalprijs` DECIMAL(10,2)
) ENGINE=InnoDB;

ALTER TABLE `museumrelatie` ADD CONSTRAINT fk_museumrelatie_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `leverancier` ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_tntnstllng_zl` ADD CONSTRAINT fk_kp_tntnstllng_zl_1 FOREIGN KEY (`tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- tentoonstelling (many-to-many junction, Connector_ID: 12031)

ALTER TABLE `kp_tntnstllng_zl` ADD CONSTRAINT fk_kp_tntnstllng_zl_2 FOREIGN KEY (`zaal_id`) REFERENCES `zaal` (`zaal_id`);
-- zaal (many-to-many junction, Connector_ID: 12031)

ALTER TABLE `kp_prgrmm_prgrmmsrt` ADD CONSTRAINT fk_kp_prgrmm_prgrmmsrt_1 FOREIGN KEY (`programma_id`) REFERENCES `programma` (`programma_id`);
-- programma (many-to-many junction, Connector_ID: 12039)

ALTER TABLE `kp_prgrmm_prgrmmsrt` ADD CONSTRAINT fk_kp_prgrmm_prgrmmsrt_2 FOREIGN KEY (`programmasoort_id`) REFERENCES `programmasoort` (`programmasoort_id`);
-- programmasoort (many-to-many junction, Connector_ID: 12039)

ALTER TABLE `kp_mlng_msmrlt` ADD CONSTRAINT fk_kp_mlng_msmrlt_1 FOREIGN KEY (`mailing_id`) REFERENCES `mailing` (`mailing_id`);
-- mailing (many-to-many junction, Connector_ID: 12052)

ALTER TABLE `kp_mlng_msmrlt` ADD CONSTRAINT fk_kp_mlng_msmrlt_2 FOREIGN KEY (`museumrelatie_id`) REFERENCES `museumrelatie` (`rechtspersoon_id`);
-- museumrelatie (many-to-many junction, Connector_ID: 12052)

ALTER TABLE `kp_msmrlt_dlgrp` ADD CONSTRAINT fk_kp_msmrlt_dlgrp_1 FOREIGN KEY (`museumrelatie_id`) REFERENCES `museumrelatie` (`rechtspersoon_id`);
-- museumrelatie (many-to-many junction, Connector_ID: 12056)

ALTER TABLE `kp_msmrlt_dlgrp` ADD CONSTRAINT fk_kp_msmrlt_dlgrp_2 FOREIGN KEY (`doelgroep_id`) REFERENCES `doelgroep` (`doelgroep_id`);
-- doelgroep (many-to-many junction, Connector_ID: 12056)

ALTER TABLE `rondleiding` ADD CONSTRAINT fk_rondleiding_voor FOREIGN KEY (`voor_tentoonstelling_id`) REFERENCES `tentoonstelling` (`tentoonstelling_id`);
-- voor (0..* to 0..1, Connector_ID: 12034)

ALTER TABLE `reservering` ADD CONSTRAINT fk_reservering_betreft FOREIGN KEY (`betreft_zaal_id`) REFERENCES `zaal` (`zaal_id`);
-- betreft (0..* to 0..1, Connector_ID: 12036)

ALTER TABLE `reservering` ADD CONSTRAINT fk_reservering_betreft_2 FOREIGN KEY (`betreft_voorziening_id`) REFERENCES `voorziening` (`voorziening_id`);
-- betreft (0..* to 0..1, Connector_ID: 12037)

ALTER TABLE `programma` ADD CONSTRAINT fk_programma_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..* to 1, Connector_ID: 12038)

ALTER TABLE `reservering` ADD CONSTRAINT fk_reservering_betreft_3 FOREIGN KEY (`betreft_productie_eenheid_id`) REFERENCES `productie_eenheid` (`productie_eenheid_id`);
-- betreft (0..* to 0..1, Connector_ID: 12040)

ALTER TABLE `productie_eenheid` ADD CONSTRAINT fk_productie_eenheid_betreft FOREIGN KEY (`betreft_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- betreft (0..* to 0..1, Connector_ID: 12041)

ALTER TABLE `programma` ADD CONSTRAINT fk_programma_voor FOREIGN KEY (`voor_museumrelatie_id`) REFERENCES `museumrelatie` (`rechtspersoon_id`);
-- voor (1 to 0..*, Connector_ID: 12047)

ALTER TABLE `doelgroep` ADD CONSTRAINT fk_doelgroep_bestaat_uit FOREIGN KEY (`bestaat_uit_doelgroep_id`) REFERENCES `doelgroep` (`doelgroep_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 12057)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_bestaat_uit FOREIGN KEY (`bestaat_uit_programma_id`) REFERENCES `programma` (`programma_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 12067)

ALTER TABLE `reservering` ADD CONSTRAINT fk_reservering_heeft FOREIGN KEY (`heeft_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- heeft (1 to 0..*, Connector_ID: 12068)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_van_soort FOREIGN KEY (`van_soort_activiteitsoort_id`) REFERENCES `activiteitsoort` (`activiteitsoort_id`);
-- van_soort (0..* to 1, Connector_ID: 12069)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_bestaat_uit_2 FOREIGN KEY (`bestaat_uit_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 12070)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_heeft FOREIGN KEY (`heeft_rondleiding_id`) REFERENCES `rondleiding` (`rondleiding_id`);
-- heeft (0..* to 0..1, Connector_ID: 12071)

