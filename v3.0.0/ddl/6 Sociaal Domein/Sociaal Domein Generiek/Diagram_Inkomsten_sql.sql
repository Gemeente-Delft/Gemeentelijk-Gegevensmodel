CREATE TABLE `draagkrachtregime` (
    `draagkrachtregime_id` INT PRIMARY KEY,
    `initiele_draagkracht` DECIMAL(10,2),
    `naam` TEXT,
    `peildatum` DATE,
    `resterende_draagkracht` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `inkomstencomponent` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `bijgevoegd_bewijs` BOOLEAN,
    `boekingsdatum` DATE,
    `bruto_netto` VARCHAR(255),
    `inkomsten` DECIMAL(10,2),
    `inkomstencomponenttype` VARCHAR(255),
    `link_naar_bewijs` TEXT,
    `peilmoment` DATE,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `kostencomponent` (
    `kostencomponent_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `onderhoudsplicht` (
    `onderhoudsplicht_id` INT PRIMARY KEY,
    `bijdrage` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `onderhoudsplichttype` VARCHAR(255),
    `peilmoment` DATE,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `vrijlating_inkomsten` (
    `vrijlating_inkomsten_id` INT PRIMARY KEY,
    `doelgroep` VARCHAR(255),
    `medisch` BOOLEAN,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `soort_vrijlating` VARCHAR(255),
    `vrijgelaten_bedrag` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `draagkracht` (
    `draagkracht_id` INT PRIMARY KEY,
    `draagkracht_heeft_draagkrachtregime_draagkrachtregime_id` INT,
    `einddatum` DATE,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `alimentatie` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `bedrag_aan_andere_rekeningen` DECIMAL(10,2),
    `bedrag_in_convenant` BOOLEAN,
    `bijdrage_ex_partner_andere_rekeningen` BOOLEAN,
    `inkomstensoort_alimentatie` VARCHAR(255),
    `juiste_bedrag_betaald_door_ex_partner` BOOLEAN,
    `lbio_ingeschakeld` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `ander_inkomen` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `beschrijving_ander_inkomen` TEXT,
    `categorie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `dertiende_maand_eindejaarsuitkering` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `eigen_bedrijf` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `aantal_uren_per_week_besteed_aan_werk` INT,
    `ingeschreven_bij_kvk` BOOLEAN,
    `recht_op_zelfstandigenaftrek` BOOLEAN,
    `soort_bedrijf` TEXT,
    `toestemming_gemeente_parttime_ondernemen` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `heffingskorting` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `algemene_heffingskorting` BOOLEAN,
    `inkomensafhankelijke_combinatiekorting` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `hobby` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `aantal_uren_per_week_besteed_aan_hobby` INT,
    `beschrijving_hobby` TEXT
) ENGINE=InnoDB;

CREATE TABLE `inkomstenverhouding` (
    `inkomstenverhouding_id` INT PRIMARY KEY,
    `categorie_inkomsten` VARCHAR(255),
    `inkmstnvrhdng_bevat_prmr_inkmstncmpnnt_primair_inkmstncmpnnt_id` INT,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `inkomstenvermindering` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `loonbeslag` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `maaltijdvergoeding` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `onkostenvergoeding` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `primair_inkomstencomponent` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `reiskostenvergoeding` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `secundair_inkomstencomponent` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `studiefinanciering` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `daadwerkelijk_genoten` BOOLEAN,
    `inkomstensoort_studiefinanciering` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vakantiegeld` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `vergoeding` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `vergoeding_in_natura` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `verlaging_door_boete` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `verlaging_door_maatregel` (
    `inkomstencomponent_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `beslag_op_inkomen` (
    `kostencomponent_id` INT PRIMARY KEY,
    `soort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `eigen_bijdrage` (
    `kostencomponent_id` INT PRIMARY KEY,
    `soort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `reiskosten_naar_het_werk` (
    `kostencomponent_id` INT PRIMARY KEY,
    `soort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `te_betalen_alimentatie` (
    `kostencomponent_id` INT PRIMARY KEY,
    `soort` TEXT
) ENGINE=InnoDB;

CREATE TABLE `onderhoudsverhouding` (
    `onderhoudsverhouding_id` INT PRIMARY KEY,
    `onderhoudsverhoudingtype` TEXT,
    `onderhoudsverhouding_bevat_onderhoudsplicht_onderhoudsplicht_id` INT,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `betaald_werk` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `arbeidscontract` BOOLEAN,
    `begindatum_contract` DATE,
    `btld_werk_hft_drtnd_maand_endjrstkrng_drtnd_maand_endjrstkrng_id` INT,
    `betaald_werk_heeft_heffingskorting_heffingskorting_id` INT,
    `betaald_werk_heeft_loonbeslag_loonbeslag_id` INT,
    `betaald_werk_heeft_maaltijdvergoeding_maaltijdvergoeding_id` INT,
    `betaald_werk_heeft_onkostenvergoeding_onkostenvergoeding_id` INT,
    `betaald_werk_heeft_reiskostenvergoeding_reiskostenvergoeding_id` INT,
    `betaald_werk_heeft_vakantiegeld_vakantiegeld_id` INT,
    `einddatum_contract` DATE,
    `inkomstensoort_betaald_werk` VARCHAR(255),
    `inkomsten_uit_ikb_regeling` BOOLEAN,
    `loondienst` BOOLEAN,
    `loonheffingsnummer` INT,
    `periodiciteit_uitbetaling_loon` VARCHAR(255),
    `soort_contract` VARCHAR(255),
    `urenvermindering` INT
) ENGINE=InnoDB;

CREATE TABLE `pensioen` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `beslag_op_pensioen` BOOLEAN,
    `inkomstensoort_pensioen` VARCHAR(255),
    `loonheffingskorting` BOOLEAN,
    `pensioen_heeft_loonbeslag_loonbeslag_id` INT,
    `pensioen_heeft_vakantiegeld_vakantiegeld_id` INT,
    `periodiciteit_uitbetaling_pensioen` VARCHAR(255),
    `uitbetaling_vakantiegeld_pensioen` TEXT
) ENGINE=InnoDB;

CREATE TABLE `stage` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `maaltijdvergoeding` BOOLEAN,
    `onkostenvergoeding` BOOLEAN,
    `periodiciteit_uitbetaling_loon` VARCHAR(255),
    `reiskostenvergoeding` BOOLEAN,
    `stage_heeft_maaltijdvergoeding_maaltijdvergoeding_id` INT,
    `stage_heeft_onkostenvergoeding_onkostenvergoeding_id` INT,
    `stage_heeft_reiskostenvergoeding_reiskostenvergoeding_id` INT,
    `stage_heeft_vergoeding_in_natura_vergoeding_in_natura_id` INT,
    `vergoeding_in_natura` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `uitkering` (
    `inkomstencomponent_id` INT PRIMARY KEY,
    `beslag_op_uitkering` BOOLEAN,
    `inkomstensoort_uitkering` VARCHAR(255),
    `loonheffingskorting` BOOLEAN,
    `periodiciteit_uitbetaling_uitkering` VARCHAR(255),
    `toeslag_op_uitkering` BOOLEAN,
    `uitkering_heeft_loonbeslag_loonbeslag_id` INT,
    `uitkering_heeft_vakantiegeld_vakantiegeld_id` INT,
    `uitkering_heeft_verlaging_door_boete_verlaging_door_boete_id` INT,
    `utkrng_heeft_vrlgng_door_maatregel_verlaging_door_maatregel_id` INT,
    `uitkering_verlaagd_door_boete` BOOLEAN,
    `uitkering_verlaagd_door_maatregel` BOOLEAN,
    `vakantiegeld_jaarlijks_ontvangen` BOOLEAN
) ENGINE=InnoDB;

ALTER TABLE `alimentatie` ADD CONSTRAINT fk_alimentatie_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `ander_inkomen` ADD CONSTRAINT fk_ander_inkomen_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `beslag_op_inkomen` ADD CONSTRAINT fk_beslag_op_inkomen_gen_kostencomponent FOREIGN KEY (`kostencomponent_id`) REFERENCES `kostencomponent` (`kostencomponent_id`);
-- Generalization to kostencomponent

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `dertiende_maand_eindejaarsuitkering` ADD CONSTRAINT fk_dertiende_maand_endjrstkrng_gen_secundair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `secundair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE `eigen_bedrijf` ADD CONSTRAINT fk_eigen_bedrijf_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `eigen_bijdrage` ADD CONSTRAINT fk_eigen_bijdrage_gen_kostencomponent FOREIGN KEY (`kostencomponent_id`) REFERENCES `kostencomponent` (`kostencomponent_id`);
-- Generalization to kostencomponent

ALTER TABLE `heffingskorting` ADD CONSTRAINT fk_heffingskorting_gen_secundair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `secundair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE `hobby` ADD CONSTRAINT fk_hobby_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `inkomstenvermindering` ADD CONSTRAINT fk_inkomstenvermindering_gen_secundair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `secundair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE `loonbeslag` ADD CONSTRAINT fk_loonbeslag_gen_inkomstenvermindering FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `inkomstenvermindering` (`inkomstencomponent_id`);
-- Generalization to inkomstenvermindering

ALTER TABLE `maaltijdvergoeding` ADD CONSTRAINT fk_maaltijdvergoeding_gen_vergoeding FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `vergoeding` (`inkomstencomponent_id`);
-- Generalization to vergoeding

ALTER TABLE `onkostenvergoeding` ADD CONSTRAINT fk_onkostenvergoeding_gen_vergoeding FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `vergoeding` (`inkomstencomponent_id`);
-- Generalization to vergoeding

ALTER TABLE `pensioen` ADD CONSTRAINT fk_pensioen_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `primair_inkomstencomponent` ADD CONSTRAINT fk_primair_inkomstencomponent_gen_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to inkomstencomponent

ALTER TABLE `reiskosten_naar_het_werk` ADD CONSTRAINT fk_reiskosten_naar_het_werk_gen_kostencomponent FOREIGN KEY (`kostencomponent_id`) REFERENCES `kostencomponent` (`kostencomponent_id`);
-- Generalization to kostencomponent

ALTER TABLE `reiskostenvergoeding` ADD CONSTRAINT fk_reiskostenvergoeding_gen_vergoeding FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `vergoeding` (`inkomstencomponent_id`);
-- Generalization to vergoeding

ALTER TABLE `secundair_inkomstencomponent` ADD CONSTRAINT fk_secundair_inkomstencomponent_gen_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to inkomstencomponent

ALTER TABLE `stage` ADD CONSTRAINT fk_stage_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `studiefinanciering` ADD CONSTRAINT fk_studiefinanciering_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `te_betalen_alimentatie` ADD CONSTRAINT fk_te_betalen_alimentatie_gen_kostencomponent FOREIGN KEY (`kostencomponent_id`) REFERENCES `kostencomponent` (`kostencomponent_id`);
-- Generalization to kostencomponent

ALTER TABLE `uitkering` ADD CONSTRAINT fk_uitkering_gen_primair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to primair_inkomstencomponent

ALTER TABLE `vakantiegeld` ADD CONSTRAINT fk_vakantiegeld_gen_secundair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `secundair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE `vergoeding` ADD CONSTRAINT fk_vergoeding_gen_secundair_inkomstencomponent FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `secundair_inkomstencomponent` (`inkomstencomponent_id`);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE `vergoeding_in_natura` ADD CONSTRAINT fk_vergoeding_in_natura_gen_vergoeding FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `vergoeding` (`inkomstencomponent_id`);
-- Generalization to vergoeding

ALTER TABLE `verlaging_door_boete` ADD CONSTRAINT fk_verlaging_door_boete_gen_inkomstenvermindering FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `inkomstenvermindering` (`inkomstencomponent_id`);
-- Generalization to inkomstenvermindering

ALTER TABLE `verlaging_door_maatregel` ADD CONSTRAINT fk_verlaging_door_maatregel_gen_inkomstenvermindering FOREIGN KEY (`inkomstencomponent_id`) REFERENCES `inkomstenvermindering` (`inkomstencomponent_id`);
-- Generalization to inkomstenvermindering

ALTER TABLE `uitkering` ADD CONSTRAINT fk_uitkering_uitkering_heeft_verlaging_door_boete FOREIGN KEY (`uitkering_heeft_verlaging_door_boete_verlaging_door_boete_id`) REFERENCES `verlaging_door_boete` (`inkomstencomponent_id`);
-- uitkering_heeft_verlaging_door_boete (0..* to 1..1, Connector_ID: 11675)

ALTER TABLE `uitkering` ADD CONSTRAINT fk_uitkering_uitkering_heeft_vakantiegeld FOREIGN KEY (`uitkering_heeft_vakantiegeld_vakantiegeld_id`) REFERENCES `vakantiegeld` (`inkomstencomponent_id`);
-- uitkering_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11676)

ALTER TABLE `uitkering` ADD CONSTRAINT fk_uitkering_uitkering_heeft_verlaging_door_maatregel FOREIGN KEY (`utkrng_heeft_vrlgng_door_maatregel_verlaging_door_maatregel_id`) REFERENCES `verlaging_door_maatregel` (`inkomstencomponent_id`);
-- uitkering_heeft_verlaging_door_maatregel (0..* to 1..1, Connector_ID: 11677)

ALTER TABLE `stage` ADD CONSTRAINT fk_stage_stage_heeft_vergoeding_in_natura FOREIGN KEY (`stage_heeft_vergoeding_in_natura_vergoeding_in_natura_id`) REFERENCES `vergoeding_in_natura` (`inkomstencomponent_id`);
-- stage_heeft_vergoeding_in_natura (0..* to 1..1, Connector_ID: 11681)

ALTER TABLE `stage` ADD CONSTRAINT fk_stage_stage_heeft_reiskostenvergoeding FOREIGN KEY (`stage_heeft_reiskostenvergoeding_reiskostenvergoeding_id`) REFERENCES `reiskostenvergoeding` (`inkomstencomponent_id`);
-- stage_heeft_reiskostenvergoeding (0..* to 1..1, Connector_ID: 11684)

ALTER TABLE `pensioen` ADD CONSTRAINT fk_pensioen_pensioen_heeft_vakantiegeld FOREIGN KEY (`pensioen_heeft_vakantiegeld_vakantiegeld_id`) REFERENCES `vakantiegeld` (`inkomstencomponent_id`);
-- pensioen_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11688)

ALTER TABLE `stage` ADD CONSTRAINT fk_stage_stage_heeft_onkostenvergoeding FOREIGN KEY (`stage_heeft_onkostenvergoeding_onkostenvergoeding_id`) REFERENCES `onkostenvergoeding` (`inkomstencomponent_id`);
-- stage_heeft_onkostenvergoeding (0..* to 1..1, Connector_ID: 11690)

ALTER TABLE `onderhoudsverhouding` ADD CONSTRAINT fk_ondrhdsvrhdng_onderhoudsverhouding_bevat_onderhoudsplicht FOREIGN KEY (`onderhoudsverhouding_bevat_onderhoudsplicht_onderhoudsplicht_id`) REFERENCES `onderhoudsplicht` (`onderhoudsplicht_id`);
-- onderhoudsverhouding_bevat_onderhoudsplicht (0..* to 1..1, Connector_ID: 11692)

ALTER TABLE `stage` ADD CONSTRAINT fk_stage_stage_heeft_maaltijdvergoeding FOREIGN KEY (`stage_heeft_maaltijdvergoeding_maaltijdvergoeding_id`) REFERENCES `maaltijdvergoeding` (`inkomstencomponent_id`);
-- stage_heeft_maaltijdvergoeding (0..* to 1..1, Connector_ID: 11693)

ALTER TABLE `uitkering` ADD CONSTRAINT fk_uitkering_uitkering_heeft_loonbeslag FOREIGN KEY (`uitkering_heeft_loonbeslag_loonbeslag_id`) REFERENCES `loonbeslag` (`inkomstencomponent_id`);
-- uitkering_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11695)

ALTER TABLE `pensioen` ADD CONSTRAINT fk_pensioen_pensioen_heeft_loonbeslag FOREIGN KEY (`pensioen_heeft_loonbeslag_loonbeslag_id`) REFERENCES `loonbeslag` (`inkomstencomponent_id`);
-- pensioen_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11696)

ALTER TABLE `inkomstenverhouding` ADD CONSTRAINT fk_inkmstnvrhdng_inkmstnvrhdng_bevat_primair_inkomstencomponent FOREIGN KEY (`inkmstnvrhdng_bevat_prmr_inkmstncmpnnt_primair_inkmstncmpnnt_id`) REFERENCES `primair_inkomstencomponent` (`inkomstencomponent_id`);
-- inkomstenverhouding_bevat_primair_inkomstencomponent (1..* to 0..1, Connector_ID: 11699)

ALTER TABLE `draagkracht` ADD CONSTRAINT fk_draagkracht_draagkracht_heeft_draagkrachtregime FOREIGN KEY (`draagkracht_heeft_draagkrachtregime_draagkrachtregime_id`) REFERENCES `draagkrachtregime` (`draagkrachtregime_id`);
-- draagkracht_heeft_draagkrachtregime (1..* to 1..1, Connector_ID: 11704)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_maaltijdvergoeding FOREIGN KEY (`betaald_werk_heeft_maaltijdvergoeding_maaltijdvergoeding_id`) REFERENCES `maaltijdvergoeding` (`inkomstencomponent_id`);
-- betaald_werk_heeft_maaltijdvergoeding (0..* to 1..1, Connector_ID: 11706)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_dertiende_maand_endjrstkrng FOREIGN KEY (`btld_werk_hft_drtnd_maand_endjrstkrng_drtnd_maand_endjrstkrng_id`) REFERENCES `dertiende_maand_eindejaarsuitkering` (`inkomstencomponent_id`);
-- betaald_werk_heeft_dertiende_maand_eindejaarsuitkering (0..* to 1..1, Connector_ID: 11707)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_reiskostenvergoeding FOREIGN KEY (`betaald_werk_heeft_reiskostenvergoeding_reiskostenvergoeding_id`) REFERENCES `reiskostenvergoeding` (`inkomstencomponent_id`);
-- betaald_werk_heeft_reiskostenvergoeding (0..* to 1..1, Connector_ID: 11708)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_onkostenvergoeding FOREIGN KEY (`betaald_werk_heeft_onkostenvergoeding_onkostenvergoeding_id`) REFERENCES `onkostenvergoeding` (`inkomstencomponent_id`);
-- betaald_werk_heeft_onkostenvergoeding (0..* to 1..1, Connector_ID: 11709)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_loonbeslag FOREIGN KEY (`betaald_werk_heeft_loonbeslag_loonbeslag_id`) REFERENCES `loonbeslag` (`inkomstencomponent_id`);
-- betaald_werk_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11710)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_heffingskorting FOREIGN KEY (`betaald_werk_heeft_heffingskorting_heffingskorting_id`) REFERENCES `heffingskorting` (`inkomstencomponent_id`);
-- betaald_werk_heeft_heffingskorting (0..* to 1..1, Connector_ID: 11711)

ALTER TABLE `betaald_werk` ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_vakantiegeld FOREIGN KEY (`betaald_werk_heeft_vakantiegeld_vakantiegeld_id`) REFERENCES `vakantiegeld` (`inkomstencomponent_id`);
-- betaald_werk_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11712)

