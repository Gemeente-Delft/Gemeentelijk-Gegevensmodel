CREATE TABLE `activiteit` (
    `activiteit_id` INT PRIMARY KEY,
    `bovenliggende_activiteit_activiteit_id` INT,
    `gerelateerde_activiteit_activiteit_id` INT,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `beperkingsgebied` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `doel_verzoek_enum` (
    `doel_verzoek_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `doel_verzoek_enum` (`doel_verzoek_enum_id`, value) VALUES
    (1, 'AANVULLEN'),
    (2, 'INITIEREN'),
    (3, 'INTREKKEN'),
    (4, 'VOOROVERLEG');

CREATE TABLE `functie` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `gebiedsaanwijzing` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `initiatiefnemer` (
    `initiatiefnemer_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `juridische_regel` (
    `juridische_regel_id` INT PRIMARY KEY,
    `datum_bekend` DATE,
    `datum_einde_geldigheid` DATE,
    `datum_in_werking` DATE,
    `datum_start` DATE,
    `is_opgenomen_in_regeltekst_id` INT,
    `omschrijving` TEXT,
    `regeltekst` VARCHAR(200),
    `thema` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_actvtt_lct` (
    `kp_actvtt_lct_id` INT PRIMARY KEY,
    `activiteit_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_gbdsnwjzng_lct` (
    `kp_gbdsnwjzng_lct_id` INT PRIMARY KEY,
    `gebiedsaanwijzing_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_actvtt` (
    `kp_jrdsch_rgl_actvtt_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `activiteit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_jrdsch_rgl_lct` (
    `kp_jrdsch_rgl_lct_id` INT PRIMARY KEY,
    `juridische_regel_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rgltkst_lct` (
    `kp_rgltkst_lct_id` INT PRIMARY KEY,
    `regeltekst_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tpsbr_rgl_jrdsch_rgl` (
    `kp_tpsbr_rgl_jrdsch_rgl_id` INT PRIMARY KEY,
    `toepasbare_regel_id` INT,
    `juridische_regel_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_tpsbr_rgl_lct` (
    `kp_tpsbr_rgl_lct_id` INT PRIMARY KEY,
    `toepasbare_regel_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vrzk_actvtt` (
    `kp_vrzk_actvtt_id` INT PRIMARY KEY,
    `verzoek_id` INT,
    `activiteit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vrzk_lct` (
    `kp_vrzk_lct_id` INT PRIMARY KEY,
    `verzoek_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `hoogte` INT,
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `regeltekst` (
    `regeltekst_id` INT PRIMARY KEY,
    `identificatie` VARCHAR(200),
    `is_gerelateerd_regeltekst_id` INT,
    `omschrijving` TEXT,
    `tekst` TEXT,
    `werkingsgebied_regeltekst_id` INT
) ENGINE=InnoDB;

CREATE TABLE `toepasbare_regel` (
    `toepasbare_regel_id` INT PRIMARY KEY,
    `betreft_activiteit_id` INT,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `domein` VARCHAR(2048),
    `naam` VARCHAR(200),
    `omschrijving` TEXT,
    `soort_aansluitpunt` VARCHAR(200),
    `toestemming` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `type_verzoek_enum` (
    `type_verzoek_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `type_verzoek_enum` (`type_verzoek_enum_id`, value) VALUES
    (1, 'AANVRAAG_MAATWERKVOORSCHRIFT'),
    (2, 'AANVRAAG_TOESTEMMING_GELIJKWAARDIGE_MAATREGEL'),
    (3, 'AANVRAAG_VERGUNNING'),
    (4, 'INFORMATIE'),
    (5, 'INFORMATIE_ONGEWOON_VOORVAL'),
    (6, 'MELDING'),
    (7, 'MELDING_GELIJKWAARDIGE_MAATREGEL');

CREATE TABLE `uitvoerende_instantie` (
    `uitvoerende_instantie_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `verzoek` (
    `verzoek_id` INT PRIMARY KEY,
    `akkoordverklaring` BOOLEAN,
    `ambtshalve` BOOLEAN,
    `behandelaar_uitvoerende_instantie_id` INT,
    `betreft_eerder_verzoek_verzoek_id` INT,
    `datum_indiening` DATE,
    `doel_enum_id` INT,
    `heeft_als_verantwoordelijke_initiatiefnemer_id` INT,
    `naam` VARCHAR(200),
    `referentie_aanvrager` VARCHAR(200),
    `toelichting_later_aan_te_leveren_informatie` TEXT,
    `toelichting_niet_aan_te_leveren_informatie` TEXT,
    `toelichting_verzoek` TEXT,
    `type_enum_id` INT,
    `verzoeknummer` VARCHAR(80),
    `volgnummer` VARCHAR(80)
) ENGINE=InnoDB;

ALTER TABLE `beperkingsgebied` ADD CONSTRAINT fk_beperkingsgebied_gen_gebiedsaanwijzing FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- Generalization to gebiedsaanwijzing

ALTER TABLE `functie` ADD CONSTRAINT fk_functie_gen_gebiedsaanwijzing FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- Generalization to gebiedsaanwijzing

ALTER TABLE `kp_tpsbr_rgl_lct` ADD CONSTRAINT fk_kp_tpsbr_rgl_lct_1 FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- toepasbare_regel (many-to-many junction, Connector_ID: 11441)

ALTER TABLE `kp_tpsbr_rgl_lct` ADD CONSTRAINT fk_kp_tpsbr_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11441)

ALTER TABLE `kp_tpsbr_rgl_jrdsch_rgl` ADD CONSTRAINT fk_kp_tpsbr_rgl_jrdsch_rgl_1 FOREIGN KEY (`toepasbare_regel_id`) REFERENCES `toepasbare_regel` (`toepasbare_regel_id`);
-- toepasbare_regel (many-to-many junction, Connector_ID: 11455)

ALTER TABLE `kp_tpsbr_rgl_jrdsch_rgl` ADD CONSTRAINT fk_kp_tpsbr_rgl_jrdsch_rgl_2 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11455)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_gbdsnwjzng_lct` ADD CONSTRAINT fk_kp_gbdsnwjzng_lct_1 FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- gebiedsaanwijzing (many-to-many junction, Connector_ID: 11462)

ALTER TABLE `kp_gbdsnwjzng_lct` ADD CONSTRAINT fk_kp_gbdsnwjzng_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11462)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_2 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_1 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_1 FOREIGN KEY (`regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- regeltekst (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `kp_vrzk_lct` ADD CONSTRAINT fk_kp_vrzk_lct_1 FOREIGN KEY (`verzoek_id`) REFERENCES `verzoek` (`verzoek_id`);
-- verzoek (many-to-many junction, Connector_ID: 11480)

ALTER TABLE `kp_vrzk_lct` ADD CONSTRAINT fk_kp_vrzk_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11480)

ALTER TABLE `kp_vrzk_actvtt` ADD CONSTRAINT fk_kp_vrzk_actvtt_1 FOREIGN KEY (`verzoek_id`) REFERENCES `verzoek` (`verzoek_id`);
-- verzoek (many-to-many junction, Connector_ID: 11481)

ALTER TABLE `kp_vrzk_actvtt` ADD CONSTRAINT fk_kp_vrzk_actvtt_2 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11481)

ALTER TABLE `toepasbare_regel` ADD CONSTRAINT fk_toepasbare_regel_betreft FOREIGN KEY (`betreft_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- betreft (0..* to 1, Connector_ID: 11467)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_bovenliggende_activiteit FOREIGN KEY (`bovenliggende_activiteit_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- bovenliggende_activiteit (1 to 0..1, Connector_ID: 11469)

ALTER TABLE `activiteit` ADD CONSTRAINT fk_activiteit_gerelateerde_activiteit FOREIGN KEY (`gerelateerde_activiteit_activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- gerelateerde_activiteit (1 to 0..1, Connector_ID: 11470)

ALTER TABLE `juridische_regel` ADD CONSTRAINT fk_juridische_regel_is_opgenomen_in FOREIGN KEY (`is_opgenomen_in_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- is_opgenomen_in (1..* to 1, Connector_ID: 11471)

ALTER TABLE `regeltekst` ADD CONSTRAINT fk_regeltekst_is_gerelateerd FOREIGN KEY (`is_gerelateerd_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- is_gerelateerd (0..1 to 0..*, Connector_ID: 11473)

ALTER TABLE `regeltekst` ADD CONSTRAINT fk_regeltekst_werkingsgebied FOREIGN KEY (`werkingsgebied_regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- werkingsgebied (0..1 to 0..*, Connector_ID: 11475)

ALTER TABLE `verzoek` ADD CONSTRAINT fk_verzoek_betreft_eerder_verzoek FOREIGN KEY (`betreft_eerder_verzoek_verzoek_id`) REFERENCES `verzoek` (`verzoek_id`);
-- betreft_eerder_verzoek (0..1 to 0..*, Connector_ID: 11478)

ALTER TABLE `verzoek` ADD CONSTRAINT fk_verzoek_behandelaar FOREIGN KEY (`behandelaar_uitvoerende_instantie_id`) REFERENCES `uitvoerende_instantie` (`uitvoerende_instantie_id`);
-- behandelaar (0..* to 0..1, Connector_ID: 11483)

ALTER TABLE `verzoek` ADD CONSTRAINT fk_verzoek_heeft_als_verantwoordelijke FOREIGN KEY (`heeft_als_verantwoordelijke_initiatiefnemer_id`) REFERENCES `initiatiefnemer` (`initiatiefnemer_id`);
-- heeft_als_verantwoordelijke (1 to 1..*, Connector_ID: 11493)

ALTER TABLE `verzoek` ADD CONSTRAINT fk_verzoek_doel_enum_id FOREIGN KEY (`doel_enum_id`) REFERENCES `doel_verzoek_enum` (`doel_verzoek_enum_id`);
-- doel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verzoek` ADD CONSTRAINT fk_verzoek_type_enum_id FOREIGN KEY (`type_enum_id`) REFERENCES `doel_verzoek_enum` (`doel_verzoek_enum_id`);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

