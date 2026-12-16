CREATE TABLE `activiteit` (
    `activiteit_id` INT PRIMARY KEY,
    `bovenliggende_activiteit_activiteit_id` INT,
    `gerelateerde_activiteit_activiteit_id` INT,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `gebiedsaanwijzing` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `locatie` (
    `locatie_id` INT PRIMARY KEY,
    `hoogte` INT,
    `naam` VARCHAR(200),
    `nen3610_id` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `norm` (
    `norm_id` INT PRIMARY KEY,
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

CREATE TABLE `beperkingsgebied` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `functie` (
    `gebiedsaanwijzing_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200)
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

CREATE TABLE `normwaarde` (
    `normwaarde_id` INT PRIMARY KEY,
    `bevat_norm_id` INT,
    `kwalitatieve_waarde` VARCHAR(80),
    `kwantitatieve_waarde_eenheid` VARCHAR(80),
    `kwantitatieve_waarde_omvang` DECIMAL(18,6)
) ENGINE=InnoDB;

CREATE TABLE `omgevingsnorm` (
    `norm_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `omgevingsnorm_groep` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `omgevingswaarde` (
    `norm_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `omgevingswaarde_groep` VARCHAR(200)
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

CREATE TABLE `kp_rgltkst_lct` (
    `kp_rgltkst_lct_id` INT PRIMARY KEY,
    `regeltekst_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_nrmwrd_lct` (
    `kp_nrmwrd_lct_id` INT PRIMARY KEY,
    `normwaarde_id` INT,
    `locatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `instructieregel` (
    `juridische_regel_id` INT PRIMARY KEY,
    `instructieregel_instrument` VARCHAR(200),
    `instructieregel_taakuitoefening` VARCHAR(200)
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

CREATE TABLE `omgevingswaarderegel` (
    `juridische_regel_id` INT PRIMARY KEY,
    `groep` VARCHAR(200),
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `regel_voor_iedereen` (
    `juridische_regel_id` INT PRIMARY KEY,
    `activiteit_regel_kwalificatie` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_instrctrgl_gbdsnwjzng` (
    `kp_instrctrgl_gbdsnwjzng_id` INT PRIMARY KEY,
    `instructieregel_id` INT,
    `gebiedsaanwijzing_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_omgvngswrdrgl_omgvngsnrm` (
    `kp_omgvngswrdrgl_omgvngsnrm_id` INT PRIMARY KEY,
    `omgevingswaarderegel_id` INT,
    `omgevingsnorm_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_omgvngswrdrgl_omgvngswrd` (
    `kp_omgvngswrdrgl_omgvngswrd_id` INT PRIMARY KEY,
    `omgevingswaarderegel_id` INT,
    `omgevingswaarde_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rgl_vr_idrn_actvtt` (
    `kp_rgl_vr_idrn_actvtt_id` INT PRIMARY KEY,
    `regel_voor_iedereen_id` INT,
    `activiteit_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rgl_vr_idrn_gbdsnwjzng` (
    `kp_rgl_vr_idrn_gbdsnwjzng_id` INT PRIMARY KEY,
    `regel_voor_iedereen_id` INT,
    `gebiedsaanwijzing_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_rgl_vr_idrn_omgvngsnrm` (
    `kp_rgl_vr_idrn_omgvngsnrm_id` INT PRIMARY KEY,
    `regel_voor_iedereen_id` INT,
    `omgevingsnorm_id` INT
) ENGINE=InnoDB;

ALTER TABLE `beperkingsgebied` ADD CONSTRAINT fk_beperkingsgebied_gen_gebiedsaanwijzing FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- Generalization to gebiedsaanwijzing

ALTER TABLE `functie` ADD CONSTRAINT fk_functie_gen_gebiedsaanwijzing FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- Generalization to gebiedsaanwijzing

ALTER TABLE `instructieregel` ADD CONSTRAINT fk_instructieregel_gen_juridische_regel FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- Generalization to juridische_regel

ALTER TABLE `omgevingsnorm` ADD CONSTRAINT fk_omgevingsnorm_gen_norm FOREIGN KEY (`norm_id`) REFERENCES `norm` (`norm_id`);
-- Generalization to norm

ALTER TABLE `omgevingswaarde` ADD CONSTRAINT fk_omgevingswaarde_gen_norm FOREIGN KEY (`norm_id`) REFERENCES `norm` (`norm_id`);
-- Generalization to norm

ALTER TABLE `omgevingswaarderegel` ADD CONSTRAINT fk_omgevingswaarderegel_gen_juridische_regel FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- Generalization to juridische_regel

ALTER TABLE `regel_voor_iedereen` ADD CONSTRAINT fk_regel_voor_iedereen_gen_juridische_regel FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- Generalization to juridische_regel

ALTER TABLE `kp_omgvngswrdrgl_omgvngswrd` ADD CONSTRAINT fk_kp_omgvngswrdrgl_omgvngswrd_1 FOREIGN KEY (`omgevingswaarderegel_id`) REFERENCES `omgevingswaarderegel` (`juridische_regel_id`);
-- omgevingswaarderegel (many-to-many junction, Connector_ID: 11448)

ALTER TABLE `kp_omgvngswrdrgl_omgvngswrd` ADD CONSTRAINT fk_kp_omgvngswrdrgl_omgvngswrd_2 FOREIGN KEY (`omgevingswaarde_id`) REFERENCES `omgevingswaarde` (`norm_id`);
-- omgevingswaarde (many-to-many junction, Connector_ID: 11448)

ALTER TABLE `kp_omgvngswrdrgl_omgvngsnrm` ADD CONSTRAINT fk_kp_omgvngswrdrgl_omgvngsnrm_1 FOREIGN KEY (`omgevingswaarderegel_id`) REFERENCES `omgevingswaarderegel` (`juridische_regel_id`);
-- omgevingswaarderegel (many-to-many junction, Connector_ID: 11450)

ALTER TABLE `kp_omgvngswrdrgl_omgvngsnrm` ADD CONSTRAINT fk_kp_omgvngswrdrgl_omgvngsnrm_2 FOREIGN KEY (`omgevingsnorm_id`) REFERENCES `omgevingsnorm` (`norm_id`);
-- omgevingsnorm (many-to-many junction, Connector_ID: 11450)

ALTER TABLE `kp_rgl_vr_idrn_omgvngsnrm` ADD CONSTRAINT fk_kp_rgl_vr_idrn_omgvngsnrm_1 FOREIGN KEY (`regel_voor_iedereen_id`) REFERENCES `regel_voor_iedereen` (`juridische_regel_id`);
-- regel_voor_iedereen (many-to-many junction, Connector_ID: 11451)

ALTER TABLE `kp_rgl_vr_idrn_omgvngsnrm` ADD CONSTRAINT fk_kp_rgl_vr_idrn_omgvngsnrm_2 FOREIGN KEY (`omgevingsnorm_id`) REFERENCES `omgevingsnorm` (`norm_id`);
-- omgevingsnorm (many-to-many junction, Connector_ID: 11451)

ALTER TABLE `kp_nrmwrd_lct` ADD CONSTRAINT fk_kp_nrmwrd_lct_1 FOREIGN KEY (`normwaarde_id`) REFERENCES `normwaarde` (`normwaarde_id`);
-- normwaarde (many-to-many junction, Connector_ID: 11453)

ALTER TABLE `kp_nrmwrd_lct` ADD CONSTRAINT fk_kp_nrmwrd_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11453)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_jrdsch_rgl_lct` ADD CONSTRAINT fk_kp_jrdsch_rgl_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11456)

ALTER TABLE `kp_rgl_vr_idrn_gbdsnwjzng` ADD CONSTRAINT fk_kp_rgl_vr_idrn_gbdsnwjzng_1 FOREIGN KEY (`regel_voor_iedereen_id`) REFERENCES `regel_voor_iedereen` (`juridische_regel_id`);
-- regel_voor_iedereen (many-to-many junction, Connector_ID: 11460)

ALTER TABLE `kp_rgl_vr_idrn_gbdsnwjzng` ADD CONSTRAINT fk_kp_rgl_vr_idrn_gbdsnwjzng_2 FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- gebiedsaanwijzing (many-to-many junction, Connector_ID: 11460)

ALTER TABLE `kp_instrctrgl_gbdsnwjzng` ADD CONSTRAINT fk_kp_instrctrgl_gbdsnwjzng_1 FOREIGN KEY (`instructieregel_id`) REFERENCES `instructieregel` (`juridische_regel_id`);
-- instructieregel (many-to-many junction, Connector_ID: 11461)

ALTER TABLE `kp_instrctrgl_gbdsnwjzng` ADD CONSTRAINT fk_kp_instrctrgl_gbdsnwjzng_2 FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- gebiedsaanwijzing (many-to-many junction, Connector_ID: 11461)

ALTER TABLE `kp_gbdsnwjzng_lct` ADD CONSTRAINT fk_kp_gbdsnwjzng_lct_1 FOREIGN KEY (`gebiedsaanwijzing_id`) REFERENCES `gebiedsaanwijzing` (`gebiedsaanwijzing_id`);
-- gebiedsaanwijzing (many-to-many junction, Connector_ID: 11462)

ALTER TABLE `kp_gbdsnwjzng_lct` ADD CONSTRAINT fk_kp_gbdsnwjzng_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11462)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_1 FOREIGN KEY (`juridische_regel_id`) REFERENCES `juridische_regel` (`juridische_regel_id`);
-- juridische_regel (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_jrdsch_rgl_actvtt` ADD CONSTRAINT fk_kp_jrdsch_rgl_actvtt_2 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11465)

ALTER TABLE `kp_rgl_vr_idrn_actvtt` ADD CONSTRAINT fk_kp_rgl_vr_idrn_actvtt_1 FOREIGN KEY (`regel_voor_iedereen_id`) REFERENCES `regel_voor_iedereen` (`juridische_regel_id`);
-- regel_voor_iedereen (many-to-many junction, Connector_ID: 11466)

ALTER TABLE `kp_rgl_vr_idrn_actvtt` ADD CONSTRAINT fk_kp_rgl_vr_idrn_actvtt_2 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11466)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_1 FOREIGN KEY (`activiteit_id`) REFERENCES `activiteit` (`activiteit_id`);
-- activiteit (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `kp_actvtt_lct` ADD CONSTRAINT fk_kp_actvtt_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11468)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_1 FOREIGN KEY (`regeltekst_id`) REFERENCES `regeltekst` (`regeltekst_id`);
-- regeltekst (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `kp_rgltkst_lct` ADD CONSTRAINT fk_kp_rgltkst_lct_2 FOREIGN KEY (`locatie_id`) REFERENCES `locatie` (`locatie_id`);
-- locatie (many-to-many junction, Connector_ID: 11472)

ALTER TABLE `normwaarde` ADD CONSTRAINT fk_normwaarde_bevat FOREIGN KEY (`bevat_norm_id`) REFERENCES `norm` (`norm_id`);
-- bevat (1 to 1..*, Connector_ID: 11454)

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

