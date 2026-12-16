CREATE TABLE `afspraakstatus` (
    `afspraakstatus_id` INT PRIMARY KEY,
    `status` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `formuliersoort` (
    `formuliersoort_id` INT PRIMARY KEY,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80),
    `onderwerp` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `onderwerp` (
    `onderwerp_id` INT PRIMARY KEY,
    `hoofdonderwerp_onderwerp_id` INT,
    `is_actief` BOOLEAN,
    `naam` VARCHAR(80),
    `toelichting` TEXT
) ENGINE=InnoDB;

CREATE TABLE `product_of_dienst` (
    `product_of_dienst_id` INT PRIMARY KEY,
    `afhandeltijd` INT,
    `ingebruik` BOOLEAN,
    `naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `telefoononderwerp` (
    `telefoononderwerp_id` INT PRIMARY KEY,
    `onderwerp` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `telefoonstatus` (
    `telefoonstatus_id` INT PRIMARY KEY,
    `contact_connection_state` VARCHAR(20),
    `status` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `formuliersoortveld` (
    `formuliersoortveld_id` INT PRIMARY KEY,
    `heeft_velden_formuliersoort_id` INT,
    `helptekst` TEXT,
    `is_verplicht` BOOLEAN,
    `label` VARCHAR(80),
    `max_lengte` INT,
    `veldnaam` VARCHAR(40),
    `veldtype` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `telefoontje` (
    `telefoontje_id` INT PRIMARY KEY,
    `afhandeltijd_na_gesprek` INT,
    `delta_isdn_connectie` INT,
    `eindtijd` DATETIME,
    `heeft_telefoononderwerp_id` INT,
    `heeft_telefoonstatus_id` INT,
    `starttijd` DATETIME,
    `totale_on_hold_tijd` INT,
    `totale_spreektijd` INT,
    `totale_tijdsduur` INT,
    `totale_wachttijd` INT,
    `track_id` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `klantcontact` (
    `klantcontact_id` INT PRIMARY KEY,
    `eindtijd` DATETIME,
    `heeft_telefoononderwerp_id` INT,
    `kanaal` VARCHAR(20),
    `mondt_uit_in_telefoontje_id` INT,
    `notitie` TEXT,
    `soort` VARCHAR(255),
    `starttijd` DATETIME,
    `tijdsduur` INT,
    `toelichting` TEXT,
    `wachttijd_totaal` INT
) ENGINE=InnoDB;

CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `aanvraag_met_formuliersoort_id` INT,
    `afgehandeld` BOOLEAN,
    `categorie` VARCHAR(200),
    `categoriecode` VARCHAR(80),
    `datum_aanmaak` DATE,
    `datum_afhandeling` DATE,
    `datum_begin_status` DATE,
    `datum_eerste_reactie` DATETIME,
    `datum_einde_status` DATE,
    `datum_norm_afhandeling` DATETIME,
    `hoofdcategorie` VARCHAR(80),
    `hoofdcategoriecode` VARCHAR(80),
    `identificatie` VARCHAR(40),
    `indicatie_hoge_prioriteit` BOOLEAN,
    `kanaal` VARCHAR(80),
    `kan_leiden_tot_klantcontact_id` INT,
    `onderwerp` VARCHAR(200),
    `onderwerpcode` VARCHAR(80),
    `resultaat` VARCHAR(80),
    `soort` VARCHAR(80),
    `status` VARCHAR(80),
    `statuscode` VARCHAR(80),
    `status_volgorde` VARCHAR(80),
    `subcategorie` VARCHAR(200),
    `subcategoriecode` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `balieafspraak` (
    `balieafspraak_id` INT PRIMARY KEY,
    `eindtijd_gepland` DATETIME,
    `heeft_afspraakstatus_id` INT,
    `mondt_uit_in_klantcontact_id` INT,
    `notitie` TEXT,
    `starttijd_gepland` DATETIME,
    `tijd_aangemaakt` DATETIME,
    `tijdsduur_gepland` INT,
    `toelichting` TEXT,
    `wachttijd_na_start_afspraak` INT,
    `wachttijd_totaal` INT,
    `wachttijd_voor_start_afspraak` INT,
    `werkelijke_tijdsduur` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_klntcntct_prdctfdnst` (
    `kp_klntcntct_prdctfdnst_id` INT PRIMARY KEY,
    `klantcontact_id` INT,
    `product_of_dienst_id` INT
) ENGINE=InnoDB;

CREATE TABLE `aanvraagdata` (
    `aanvraagdata_id` INT PRIMARY KEY,
    `data` TEXT,
    `heeft_data_aanvraag_of_melding_id` INT,
    `is_conform_formuliersoortveld_id` INT,
    `veld` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `kp_anvrgfmldng_ondrwrp` (
    `kp_anvrgfmldng_ondrwrp_id` INT PRIMARY KEY,
    `aanvraag_of_melding_id` INT,
    `onderwerp_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_blfsprk_prdctfdnst` (
    `kp_blfsprk_prdctfdnst_id` INT PRIMARY KEY,
    `balieafspraak_id` INT,
    `product_of_dienst_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY (`klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_klntcntct_prdctfdnst` ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE `kp_blfsprk_prdctfdnst` ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY (`balieafspraak_id`) REFERENCES `balieafspraak` (`balieafspraak_id`);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE `kp_blfsprk_prdctfdnst` ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY (`product_of_dienst_id`) REFERENCES `product_of_dienst` (`product_of_dienst_id`);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `kp_anvrgfmldng_ondrwrp` ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY (`onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY (`mondt_uit_in_telefoontje_id`) REFERENCES `telefoontje` (`telefoontje_id`);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE `telefoontje` ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY (`heeft_telefoonstatus_id`) REFERENCES `telefoonstatus` (`telefoonstatus_id`);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE `telefoontje` ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY (`heeft_telefoononderwerp_id`) REFERENCES `telefoononderwerp` (`telefoononderwerp_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE `klantcontact` ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY (`heeft_telefoononderwerp_id`) REFERENCES `telefoononderwerp` (`telefoononderwerp_id`);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE `onderwerp` ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY (`hoofdonderwerp_onderwerp_id`) REFERENCES `onderwerp` (`onderwerp_id`);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE `formuliersoortveld` ADD CONSTRAINT fk_formuliersoortveld_heeft_velden FOREIGN KEY (`heeft_velden_formuliersoort_id`) REFERENCES `formuliersoort` (`formuliersoort_id`);
-- heeft_velden (1 to 0..*, Connector_ID: 11156)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY (`mondt_uit_in_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE `balieafspraak` ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY (`heeft_afspraakstatus_id`) REFERENCES `afspraakstatus` (`afspraakstatus_id`);
-- heeft (0..* to 1, Connector_ID: 11163)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY (`kan_leiden_tot_klantcontact_id`) REFERENCES `klantcontact` (`klantcontact_id`);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE `aanvraag_of_melding` ADD CONSTRAINT fk_aanvraag_of_melding_aanvraag_met FOREIGN KEY (`aanvraag_met_formuliersoort_id`) REFERENCES `formuliersoort` (`formuliersoort_id`);
-- aanvraag_met (0..* to 0..1, Connector_ID: 11167)

ALTER TABLE `aanvraagdata` ADD CONSTRAINT fk_aanvraagdata_heeft_data FOREIGN KEY (`heeft_data_aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- heeft_data (1 to 0..*, Connector_ID: 11170)

ALTER TABLE `aanvraagdata` ADD CONSTRAINT fk_aanvraagdata_is_conform FOREIGN KEY (`is_conform_formuliersoortveld_id`) REFERENCES `formuliersoortveld` (`formuliersoortveld_id`);
-- is_conform (0..* to 1, Connector_ID: 11171)

