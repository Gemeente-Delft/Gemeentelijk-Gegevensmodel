CREATE TABLE `diensten_aanvraag` (
    `diensten_aanvraag_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `levenssituatie_levenssituatie` (
    `levenssituatie_levenssituatie_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `reden_afwijkende_startdatum` (
    `reden_afwijkende_startdatum_id` INT PRIMARY KEY,
    `reden_afwijkende_startdatum_type` VARCHAR(255),
    `reden_afwijking_aanwezig` VARCHAR(255),
    `reden_niet_eerder_aanvragen` TEXT
) ENGINE=InnoDB;

CREATE TABLE `diensten_aanvraag_levensonderhoud` (
    `diensten_aanvraag_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `reden_aanvraag` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `diensttype` TEXT,
    `gewenste_ingangsdatum` DATE,
    `is_reden_tot_levenssituatie_levenssituatie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `andere_reden_afwijkende_startdatum` (
    `reden_afwijkende_startdatum_id` INT PRIMARY KEY,
    `omschrijving_bijzondere_reden` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opname_instelling` (
    `reden_afwijkende_startdatum_id` INT PRIMARY KEY,
    `einddatum_opname` DATE,
    `startdatum_opname` DATE
) ENGINE=InnoDB;

CREATE TABLE `wachten_beslissing_instantie` (
    `reden_afwijkende_startdatum_id` INT PRIMARY KEY,
    `ontvangstdatum_beslissing_instantie` DATE
) ENGINE=InnoDB;

CREATE TABLE `wachten_digi_d` (
    `reden_afwijkende_startdatum_id` INT PRIMARY KEY,
    `aanvraagdatum_digi_d` DATE
) ENGINE=InnoDB;

CREATE TABLE `ingang_bijstandsuitkering` (
    `ingang_bijstandsuitkering_id` INT PRIMARY KEY,
    `afwijkende_ingangsdatum` DATE,
    `bevat_diensten_aanvraag_levensonderhoud_id` INT,
    `bevat_reden_afwijkende_startdatum_id` INT,
    `datum_melding_bij_gemeente` DATE,
    `gewenste_startdatum_uitkering` DATE,
    `na_melding_gemeente_digitaal_verwezen` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `andere_reden_verzoek` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `opgave_financiële_ondersteuning` TEXT,
    `specificatie_geldtekort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `gestopte_bijstanduitkering` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `reden_einde_bijstandsuitkering` VARCHAR(255),
    `situatie_gewijzigd` VARCHAR(255),
    `specificatie_reden_einde_bijstand` TEXT,
    `specificatie_wijziging_situatie` TEXT
) ENGINE=InnoDB;

CREATE TABLE `gestopte_detentie` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `duur_detentie` TEXT,
    `einddatum_detentie` DATE,
    `soort_uitkering_voor_detentie` TEXT,
    `specificatie_uitkering_voor_detentie` TEXT,
    `uitkering_voor_detentie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `gestopte_of_verlaagde_alimentatie` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `einddatum_alimentatie` DATE,
    `lbio_ingeschakeld` VARCHAR(255),
    `nabestaandeuitkering_aangevraagd` VARCHAR(255),
    `opgave_financiële_ondersteuning` VARCHAR(255),
    `reden_einde_of_verlaagde_alimentatie` TEXT
) ENGINE=InnoDB;

CREATE TABLE `gestopte_studiefinanciering` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `einddatum_studiefinanciering` DATE,
    `specificatie_studiefinanciering` TEXT
) ENGINE=InnoDB;

CREATE TABLE `gestopte_uitkering` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `einddatum_uitkering` DATE,
    `einde_uitkering_in_bezwaar` VARCHAR(255),
    `gedeeltelijk_arbeidsongeschikt_na_50e` VARCHAR(255),
    `ingangsdatum_wga_binnen_periode` VARCHAR(255),
    `ioaw_uitkering_ontvangen` VARCHAR(255),
    `minder_dan35_ao` VARCHAR(255),
    `reden_einde_uitkering` VARCHAR(255),
    `specificatie_andere_uitkering` TEXT,
    `specificatie_reden_einde_uitkering` TEXT,
    `startdatum_ww_of_wga_uitkering` DATE,
    `uitkering` VARCHAR(255),
    `werkloosperiode` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `gestopt_betaald_werk` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `afwijsreden_ww_aanvraag` VARCHAR(255),
    `bedrijfsadres` TEXT,
    `bedrijfstelefoonnummer` VARCHAR(10),
    `contractperiode` VARCHAR(255),
    `laatste_salarisdatum` DATE,
    `minimaal_26_weken_van_36_gewerkt` VARCHAR(255),
    `naam_bedrijf` TEXT,
    `ontslagbrief_ontvangen` VARCHAR(255),
    `ontslagvergoeding_ontvangen` VARCHAR(255),
    `reden_einde_werk` VARCHAR(255),
    `specificatie_reden_einde_werk` TEXT,
    `wettelijke_stappen_gezet` VARCHAR(255),
    `ww_uitkering_aangevraagd` VARCHAR(255),
    `ziektewet_uitkering_aangevraagd` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `gestopt_of_verkocht_eigen_bedrijf` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `datum_gestopt_met_eigen_bedrijf` DATE,
    `kvk_inschrijfnummer` VARCHAR(8),
    `reden_eigen_bedrijfs_gestopt` VARCHAR(255),
    `uitgeschreven_bij_kamer_van_koophandel` VARCHAR(255),
    `verkoopbedrag` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `kp_dnstn_anvrg_rdn_anvrg` (
    `kp_dnstn_anvrg_rdn_anvrg_id` INT PRIMARY KEY,
    `diensten_aanvraag_id` INT,
    `reden_aanvraag_id` INT
) ENGINE=InnoDB;

CREATE TABLE `overleden_partner` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `meer_dan_45_arbeidsongeschikt` VARCHAR(255),
    `nabestaandeuitkering_aangevraagd` VARCHAR(255),
    `reden_anw_afgewezen` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `reden_aanvraag_levensonderhoud` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `onvoldoende_inkomen` VARCHAR(255),
    `reden` VARCHAR(255),
    `verblijfstatus` VARCHAR(255),
    `wijziging_gezin` VARCHAR(255),
    `zelfstandige` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `verbroken_relatie` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `afspraak_onderhoudsbijdrage_gemaakt` VARCHAR(255),
    `datum_relatie_verbroken` DATE,
    `geregistreerde_partner` VARCHAR(255),
    `opgave_financiële_ondersteuning` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vertrek_uit_asielzoekerscentrum` (
    `reden_aanvraag_id` INT PRIMARY KEY,
    `bedrag_weekgeld_coa` DECIMAL(10,2),
    `einddatum_weekgeld_coa` DATE,
    `ingangsdatum_huurcontract` DATE,
    `weekgeld_coa` VARCHAR(255),
    `weekgeld_coa_stopt` VARCHAR(255)
) ENGINE=InnoDB;

ALTER TABLE `andere_reden_afwijkende_startdatum` ADD CONSTRAINT fk_andere_reden_afwjknd_strtdtm_gen_reden_afwijkende_startdatum FOREIGN KEY (`reden_afwijkende_startdatum_id`) REFERENCES `reden_afwijkende_startdatum` (`reden_afwijkende_startdatum_id`);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE `andere_reden_verzoek` ADD CONSTRAINT fk_andere_reden_verzoek_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `diensten_aanvraag_levensonderhoud` ADD CONSTRAINT fk_diensten_aanvraag_levensonderhoud_gen_diensten_aanvraag FOREIGN KEY (`diensten_aanvraag_id`) REFERENCES `diensten_aanvraag` (`diensten_aanvraag_id`);
-- Generalization to diensten_aanvraag

ALTER TABLE `gestopt_betaald_werk` ADD CONSTRAINT fk_gestopt_betaald_werk_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopt_of_verkocht_eigen_bedrijf` ADD CONSTRAINT fk_gestopt_of_vrkcht_eigen_bedrijf_gen_reden_aanvraag_lvnsndrhd FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopte_bijstanduitkering` ADD CONSTRAINT fk_gestopte_bijstanduitkering_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopte_detentie` ADD CONSTRAINT fk_gestopte_detentie_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopte_of_verlaagde_alimentatie` ADD CONSTRAINT fk_gestopte_of_verlaagde_almntt_gen_reden_aanvraag_lvnsndrhd FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopte_studiefinanciering` ADD CONSTRAINT fk_gestopte_stdfnncrng_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `gestopte_uitkering` ADD CONSTRAINT fk_gestopte_uitkering_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `opname_instelling` ADD CONSTRAINT fk_opname_instelling_gen_reden_afwijkende_startdatum FOREIGN KEY (`reden_afwijkende_startdatum_id`) REFERENCES `reden_afwijkende_startdatum` (`reden_afwijkende_startdatum_id`);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE `overleden_partner` ADD CONSTRAINT fk_overleden_partner_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `reden_aanvraag_levensonderhoud` ADD CONSTRAINT fk_reden_aanvraag_levensonderhoud_gen_reden_aanvraag FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag

ALTER TABLE `verbroken_relatie` ADD CONSTRAINT fk_verbroken_relatie_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `vertrek_uit_asielzoekerscentrum` ADD CONSTRAINT fk_vertrek_uit_aslzkrscntrm_gen_reden_aanvraag_levensonderhoud FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag_levensonderhoud` (`reden_aanvraag_id`);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE `wachten_beslissing_instantie` ADD CONSTRAINT fk_wachten_beslissing_instantie_gen_reden_afwijkende_startdatum FOREIGN KEY (`reden_afwijkende_startdatum_id`) REFERENCES `reden_afwijkende_startdatum` (`reden_afwijkende_startdatum_id`);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE `wachten_digi_d` ADD CONSTRAINT fk_wachten_digi_d_gen_reden_afwijkende_startdatum FOREIGN KEY (`reden_afwijkende_startdatum_id`) REFERENCES `reden_afwijkende_startdatum` (`reden_afwijkende_startdatum_id`);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE `kp_dnstn_anvrg_rdn_anvrg` ADD CONSTRAINT fk_kp_dnstn_anvrg_rdn_anvrg_1 FOREIGN KEY (`diensten_aanvraag_id`) REFERENCES `diensten_aanvraag` (`diensten_aanvraag_id`);
-- diensten_aanvraag (many-to-many junction, Connector_ID: 11865)

ALTER TABLE `kp_dnstn_anvrg_rdn_anvrg` ADD CONSTRAINT fk_kp_dnstn_anvrg_rdn_anvrg_2 FOREIGN KEY (`reden_aanvraag_id`) REFERENCES `reden_aanvraag` (`reden_aanvraag_id`);
-- reden_aanvraag (many-to-many junction, Connector_ID: 11865)

ALTER TABLE `reden_aanvraag` ADD CONSTRAINT fk_reden_aanvraag_is_reden_tot FOREIGN KEY (`is_reden_tot_levenssituatie_levenssituatie_id`) REFERENCES `levenssituatie_levenssituatie` (`levenssituatie_levenssituatie_id`);
-- is_reden_tot (0..1 to 0..*, Connector_ID: 11854)

ALTER TABLE `ingang_bijstandsuitkering` ADD CONSTRAINT fk_ingang_bijstandsuitkering_bevat FOREIGN KEY (`bevat_reden_afwijkende_startdatum_id`) REFERENCES `reden_afwijkende_startdatum` (`reden_afwijkende_startdatum_id`);
-- bevat (0..1 to 0..1, Connector_ID: 11855)

ALTER TABLE `ingang_bijstandsuitkering` ADD CONSTRAINT fk_ingang_bijstandsuitkering_bevat_2 FOREIGN KEY (`bevat_diensten_aanvraag_levensonderhoud_id`) REFERENCES `diensten_aanvraag_levensonderhoud` (`diensten_aanvraag_id`);
-- bevat (0..* to 1, Connector_ID: 11863)

