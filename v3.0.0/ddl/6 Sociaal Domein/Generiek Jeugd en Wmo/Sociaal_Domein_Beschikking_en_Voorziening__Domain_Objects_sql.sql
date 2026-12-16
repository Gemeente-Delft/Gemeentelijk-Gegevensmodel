CREATE TABLE `beschikking` (
    `beschikking_id` INT PRIMARY KEY,
    `client_id` INT,
    `code` VARCHAR(20),
    `commentaar` VARCHAR(200),
    `datum_afgifte` DATE,
    `geeft_af_clientbegeleider_id` INT,
    `grondslagen` INT,
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `beschikte_voorziening` (
    `beschikte_voorziening_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `datum_einde` DATE,
    `datum_einde_oorspronkelijk` DATE,
    `datum_start` DATE,
    `eenheid_enum_id` INT,
    `frequentie_enum_id` INT,
    `heeft_leveringsvorm_id` INT,
    `heeft_voorzieningen_beschikking_id` INT,
    `is_voorziening_voorziening_id` INT,
    `leveringsvorm_enum_id` INT,
    `omvang` INT,
    `reden_einde` VARCHAR(100),
    `status` VARCHAR(50),
    `toegewezen_product_toewijzing_id` INT,
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `boolean_enum` (
    `boolean_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `boolean_enum` (`boolean_enum_id`, value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE `budgetuitputting` (
    `budgetuitputting_id` INT PRIMARY KEY,
    `betreft_pgb_toekenning_id` INT,
    `datum` DATE,
    `uitgenut_bedrag` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend_enum_id` INT,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `clientbegeleider` (
    `medewerker_id` INT PRIMARY KEY,
    `begeleiderscode` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `contract` (
    `contract_id` INT PRIMARY KEY,
    `autorisatiegroep` VARCHAR(200),
    `beschrijving` TEXT,
    `bovenliggend_contract_id` INT,
    `categorie` VARCHAR(80),
    `classificatie` VARCHAR(80),
    `contract_revisie` INT,
    `datum_creatie` DATE,
    `datum_einde` DATE,
    `datum_start` DATE,
    `groep` VARCHAR(80),
    `heeft_leverancier_id` INT,
    `intern_contract_id` VARCHAR(40),
    `intern_contract_revisie` INT,
    `opmerkingen` TEXT,
    `status` VARCHAR(80),
    `type` VARCHAR(80),
    `voorwaarde` VARCHAR(80),
    `zoekwoorden` VARCHAR(300)
) ENGINE=InnoDB;

CREATE TABLE `declaratie` (
    `declaratie_id` INT PRIMARY KEY,
    `datum_declaratie` DATE,
    `declaratie_bedrag` DECIMAL(10,2),
    `declaratie_status` INT,
    `ingediend_door_leverancier_id` INT
) ENGINE=InnoDB;

CREATE TABLE `declaratieregel` (
    `declaratieregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `betreft_client_id` INT,
    `code` VARCHAR(20),
    `datum_einde` DATE,
    `datum_start` DATE,
    `is_op_basis_van_toewijzing_id` INT,
    `is_voor_beschikking_id` INT,
    `valt_binnen_declaratie_id` INT
) ENGINE=InnoDB;

CREATE TABLE `eenheid_enum` (
    `eenheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `eenheid_enum` (`eenheid_enum_id`, value) VALUES
    (1, 'DAGDEEL_4_UUR_'),
    (2, 'ETMAAL'),
    (3, 'EURO_S'),
    (4, 'LEEG'),
    (5, 'MINUUT'),
    (6, 'ONBEKEND'),
    (7, 'STUKS_INSPANNING_'),
    (8, 'STUKS_OUTPUT_'),
    (9, 'UUR');

CREATE TABLE `enum_leveringsvorm_enum` (
    `enum_leveringsvorm_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_leveringsvorm_enum` (`enum_leveringsvorm_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'PGB'),
    (4, 'ZIN');

CREATE TABLE `frequentie_enum` (
    `frequentie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `frequentie_enum` (`frequentie_enum_id`, value) VALUES
    (1, 'BINNEN_GELDIGHEID_BESCHIKKING'),
    (2, 'LEEG'),
    (3, 'ONBEKEND'),
    (4, 'PER_4_WEKEN'),
    (5, 'PER_DAG'),
    (6, 'PER_JAAR'),
    (7, 'PER_MAAND'),
    (8, 'PER_WEEK');

CREATE TABLE `ingeschreven_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_herkomst` VARCHAR(1),
    `anummer` VARCHAR(20),
    `beschrijving_locatie` VARCHAR(200),
    `buitenlands_reisdocument` VARCHAR(80),
    `burgerlijke_staat` INT,
    `datum_begin_geldigheid_verblijfplaats` DATE,
    `datum_einde_geldigheid_verblijfsplaats` DATE,
    `datum_inschrijving_gemeente` DATE,
    `datum_opschorting_bijhouding` DATE,
    `datum_vertrek_uit_nederland` CHAR(8),
    `datum_vestiging_nederland` CHAR(8),
    `gemeente_van_inschrijving` VARCHAR(80),
    `gezinsrelatie` VARCHAR(255),
    `indicatie_geheim_enum_id` INT,
    `ingezetene_enum_id` INT,
    `land_waarnaar_vertrokken` VARCHAR(255),
    `land_waarvandaan_ingeschreven` VARCHAR(255),
    `ouder1` VARCHAR(40),
    `ouder2` VARCHAR(40),
    `ouder_1_ingeschreven_persoon_id` INT,
    `ouder_2_ingeschreven_persoon_id` INT,
    `partner_id` VARCHAR(40),
    `reden_einde_bewoning` VARCHAR(200),
    `reden_opschorting_bijhouding` VARCHAR(200),
    `signalering_reisdocument_enum_id` INT,
    `verblijfstitel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_clntbgldr_clnt` (
    `kp_clntbgldr_clnt_id` INT PRIMARY KEY,
    `clientbegeleider_id` INT,
    `client_id` INT
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `agb_code` VARCHAR(40),
    `leverancierscode` VARCHAR(8),
    `naam` VARCHAR(200),
    `soort_leverancier` VARCHAR(80),
    `soort_leverancier_code` VARCHAR(8)
) ENGINE=InnoDB;

CREATE TABLE `levering` (
    `levering_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `datum_start` DATE,
    `datum_stop` DATE,
    `eenheid_enum_id` INT,
    `frequentie_enum_id` INT,
    `geleverde_prestatie_beschikking_id` INT,
    `geleverde_zorg_toewijzing_id` INT,
    `leverde_prestatie_leverancier_id` INT,
    `omvang` INT,
    `prestatie_voor_client_id` INT,
    `stopreden` TEXT,
    `voorziening_voorziening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `leveringsvorm` (
    `leveringsvorm_id` INT PRIMARY KEY,
    `leveringsvorm_code` VARCHAR(20),
    `naam` VARCHAR(3),
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `melding_eigen_bijdrage` (
    `melding_eigen_bijdrage_id` INT PRIMARY KEY,
    `betreft_beschikking_id` INT,
    `datum_start` DATE,
    `datum_stop` DATE
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat` VARCHAR(255),
    `anummer` VARCHAR(20),
    `bijzonder_nederlanderschap` VARCHAR(50),
    `burgerservicenummer` VARCHAR(9),
    `datum_geboorte` CHAR(8),
    `datum_overlijden` CHAR(8),
    `geboorteland` VARCHAR(255),
    `geboorteplaats` VARCHAR(200),
    `geslachtsaanduiding` VARCHAR(1),
    `geslachtsnaam` VARCHAR(200),
    `geslachtsnaam_aanschrijving` VARCHAR(200),
    `handlichting` VARCHAR(50),
    `indicatie_afscherming_persoonsgegevens_enum_id` INT,
    `indicatie_overleden_enum_id` INT,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `pgb_toekenning` (
    `pgb_toekenning_id` INT PRIMARY KEY,
    `betreft_beschikte_voorziening_id` INT,
    `budget` DECIMAL(10,2),
    `datum_einde` DATE,
    `datum_toekenning` DATE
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

CREATE TABLE `soort_verwijzer_enum` (
    `soort_verwijzer_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_verwijzer_enum` (`soort_verwijzer_enum_id`, value) VALUES
    (1, 'GECERTIFICEERDE_INSTELLING'),
    (2, 'GEMEENTE'),
    (3, 'HUISARTS'),
    (4, 'JEUGDARTS'),
    (5, 'LEEG'),
    (6, 'MEDISCH_SPECIALIST'),
    (7, 'ONBEKEND'),
    (8, 'RECHTER_OFFICIER_VAN_JUSTITIE_FUNCTIONARIS_JUSTITIËLE_JEUGDINRICHTING'),
    (9, 'ZELFVERWIJZER_GEEN_VERWIJZER');

CREATE TABLE `tarief` (
    `tarief_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `bevat_contract_id` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `eenheid_enum_id` INT,
    `heeft_leverancier_id` INT,
    `heeft_voorziening_id` INT,
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `toewijzing` (
    `toewijzing_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `commentaar` TEXT,
    `datum_aanschaf` DATE,
    `datum_einde_toewijzing` DATE,
    `datum_start_toewijzing` DATE,
    `datum_toewijzing` DATE,
    `eenheid_enum_id` INT,
    `frequentie_enum_id` INT,
    `levert_voorziening_leverancier_id` INT,
    `omvang` INT,
    `reden_wijziging` INT,
    `toewijzingnummer` INT,
    `toewijzing_beschikking_id` INT,
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `verzoek_om_toewijzing` (
    `verzoek_om_toewijzing_id` INT PRIMARY KEY,
    `beschikkingsnummer` VARCHAR(40),
    `betreft_client_id` INT,
    `betreft_voorziening_id` INT,
    `commentaar` TEXT,
    `datum_einde_toewijzing` DATE,
    `datum_ingang_beschikking` DATE,
    `datum_ingang_toewijzing` DATE,
    `datum_ontvangst` DATE,
    `eenheid_enum_id` INT,
    `frequentie_enum_id` INT,
    `leidt_tot_beschikking_id` INT,
    `leverancier_leverancier_id` INT,
    `raamcontract_enum_id` INT,
    `referentie_aanbieder` VARCHAR(40),
    `soortverwijzer_enum_id` INT,
    `verwijzer` VARCHAR(200),
    `volume` INT
) ENGINE=InnoDB;

CREATE TABLE `voorziening` (
    `voorziening_id` INT PRIMARY KEY,
    `afhandelwijze` VARCHAR(200),
    `code` VARCHAR(20),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `productcode` VARCHAR(5),
    `valt_binnen_voorzieningsoort_id` INT,
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `voorzieningsoort` (
    `voorzieningsoort_id` INT PRIMARY KEY,
    `code` VARCHAR(20),
    `naam` VARCHAR(80),
    `omschrijving` TEXT,
    `productcategorie` VARCHAR(200),
    `productcategoriecode` VARCHAR(20),
    `productcode` VARCHAR(20),
    `wet_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `wet_enum` (
    `wet_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `wet_enum` (`wet_enum_id`, value) VALUES
    (1, 'ANDERE_WET'),
    (2, 'BIJZONDERE_BIJSTAND'),
    (3, 'I_O_A_W_I_O_A_Z_'),
    (4, 'JEUGDWET'),
    (5, 'LEEG'),
    (6, 'NIET_VAN_TOEPASSING'),
    (7, 'ONBEKEND'),
    (8, 'PARTICIPATIEWET_PW_I'),
    (9, 'WMO');

ALTER TABLE `client` ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- Generalization to ingeschreven_persoon

ALTER TABLE `clientbegeleider` ADD CONSTRAINT fk_clientbegeleider_gen_medewerker FOREIGN KEY (`medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- Generalization to medewerker

ALTER TABLE `leverancier` ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_clntbgldr_clnt` ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY (`clientbegeleider_id`) REFERENCES `clientbegeleider` (`medewerker_id`);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE `kp_clntbgldr_clnt` ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY (`client_id`) REFERENCES `client` (`rechtspersoon_id`);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (`bovenliggend_contract_id`) REFERENCES `contract` (`contract_id`);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE `contract` ADD CONSTRAINT fk_contract_heeft FOREIGN KEY (`heeft_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11724)

ALTER TABLE `voorziening` ADD CONSTRAINT fk_voorziening_valt_binnen FOREIGN KEY (`valt_binnen_voorzieningsoort_id`) REFERENCES `voorzieningsoort` (`voorzieningsoort_id`);
-- valt_binnen (0..* to 1, Connector_ID: 11962)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_betreft FOREIGN KEY (`betreft_client_id`) REFERENCES `client` (`rechtspersoon_id`);
-- betreft (0..* to 1, Connector_ID: 11963)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_leverancier FOREIGN KEY (`leverancier_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- leverancier (0..* to 1, Connector_ID: 11964)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_betreft_2 FOREIGN KEY (`betreft_voorziening_id`) REFERENCES `voorziening` (`voorziening_id`);
-- betreft (0..* to 1, Connector_ID: 11965)

ALTER TABLE `toewijzing` ADD CONSTRAINT fk_toewijzing_levert_voorziening FOREIGN KEY (`levert_voorziening_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- levert_voorziening (0..* to 0..1, Connector_ID: 11969)

ALTER TABLE `tarief` ADD CONSTRAINT fk_tarief_heeft FOREIGN KEY (`heeft_voorziening_id`) REFERENCES `voorziening` (`voorziening_id`);
-- heeft (1 to 1..*, Connector_ID: 11971)

ALTER TABLE `tarief` ADD CONSTRAINT fk_tarief_bevat FOREIGN KEY (`bevat_contract_id`) REFERENCES `contract` (`contract_id`);
-- bevat (1 to 0..*, Connector_ID: 11972)

ALTER TABLE `tarief` ADD CONSTRAINT fk_tarief_heeft_2 FOREIGN KEY (`heeft_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- heeft (0..* to 1, Connector_ID: 11973)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_leverde_prestatie FOREIGN KEY (`leverde_prestatie_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- leverde_prestatie (1 to 0..*, Connector_ID: 11977)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_voorziening FOREIGN KEY (`voorziening_voorziening_id`) REFERENCES `voorziening` (`voorziening_id`);
-- voorziening (0..* to 1, Connector_ID: 11978)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_geleverde_zorg FOREIGN KEY (`geleverde_zorg_toewijzing_id`) REFERENCES `toewijzing` (`toewijzing_id`);
-- geleverde_zorg (0..* to 0..1, Connector_ID: 11979)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_prestatie_voor FOREIGN KEY (`prestatie_voor_client_id`) REFERENCES `client` (`rechtspersoon_id`);
-- prestatie_voor (0..* to 0..1, Connector_ID: 11980)

ALTER TABLE `declaratieregel` ADD CONSTRAINT fk_declaratieregel_is_op_basis_van FOREIGN KEY (`is_op_basis_van_toewijzing_id`) REFERENCES `toewijzing` (`toewijzing_id`);
-- is_op_basis_van (1 to 0..*, Connector_ID: 11983)

ALTER TABLE `declaratieregel` ADD CONSTRAINT fk_declaratieregel_betreft FOREIGN KEY (`betreft_client_id`) REFERENCES `client` (`rechtspersoon_id`);
-- betreft (0..* to 1, Connector_ID: 11984)

ALTER TABLE `declaratieregel` ADD CONSTRAINT fk_declaratieregel_valt_binnen FOREIGN KEY (`valt_binnen_declaratie_id`) REFERENCES `declaratie` (`declaratie_id`);
-- valt_binnen (0..* to 1, Connector_ID: 11985)

ALTER TABLE `declaratie` ADD CONSTRAINT fk_declaratie_ingediend_door FOREIGN KEY (`ingediend_door_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- ingediend_door (0..* to 1, Connector_ID: 11986)

ALTER TABLE `budgetuitputting` ADD CONSTRAINT fk_budgetuitputting_betreft FOREIGN KEY (`betreft_pgb_toekenning_id`) REFERENCES `pgb_toekenning` (`pgb_toekenning_id`);
-- betreft (1 to 0..*, Connector_ID: 11987)

ALTER TABLE `pgb_toekenning` ADD CONSTRAINT fk_pgb_toekenning_betreft FOREIGN KEY (`betreft_beschikte_voorziening_id`) REFERENCES `beschikte_voorziening` (`beschikte_voorziening_id`);
-- betreft (0..* to 1, Connector_ID: 11989)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_heeft FOREIGN KEY (`heeft_leveringsvorm_id`) REFERENCES `leveringsvorm` (`leveringsvorm_id`);
-- heeft (0..* to 1, Connector_ID: 11990)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_toegewezen_product FOREIGN KEY (`toegewezen_product_toewijzing_id`) REFERENCES `toewijzing` (`toewijzing_id`);
-- toegewezen_product (1..* to 0..1, Connector_ID: 11991)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_is_voorziening FOREIGN KEY (`is_voorziening_voorziening_id`) REFERENCES `voorziening` (`voorziening_id`);
-- is_voorziening (0..* to 1, Connector_ID: 11992)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_leidt_tot FOREIGN KEY (`leidt_tot_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- leidt_tot (0..* to 0..1, Connector_ID: 11993)

ALTER TABLE `declaratieregel` ADD CONSTRAINT fk_declaratieregel_is_voor FOREIGN KEY (`is_voor_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- is_voor (0..* to 1, Connector_ID: 11994)

ALTER TABLE `beschikking` ADD CONSTRAINT fk_beschikking_geeft_af FOREIGN KEY (`geeft_af_clientbegeleider_id`) REFERENCES `clientbegeleider` (`medewerker_id`);
-- geeft_af (1 to 0..*, Connector_ID: 11995)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_geleverde_prestatie FOREIGN KEY (`geleverde_prestatie_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- geleverde_prestatie (0..* to 0..1, Connector_ID: 11996)

ALTER TABLE `melding_eigen_bijdrage` ADD CONSTRAINT fk_melding_eigen_bijdrage_betreft FOREIGN KEY (`betreft_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- betreft (0..* to 1, Connector_ID: 11997)

ALTER TABLE `toewijzing` ADD CONSTRAINT fk_toewijzing_toewijzing FOREIGN KEY (`toewijzing_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- toewijzing (1 to 0..*, Connector_ID: 11998)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_heeft_voorzieningen FOREIGN KEY (`heeft_voorzieningen_beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- heeft_voorzieningen (1 to 1..*, Connector_ID: 11999)

ALTER TABLE `beschikking` ADD CONSTRAINT fk_beschikking_client FOREIGN KEY (`client_id`) REFERENCES `client` (`rechtspersoon_id`);
-- unnamed (0..* to 1, Connector_ID: 12000)

ALTER TABLE `beschikking` ADD CONSTRAINT fk_beschikking_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_eenheid_enum_id FOREIGN KEY (`eenheid_enum_id`) REFERENCES `eenheid_enum` (`eenheid_enum_id`);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_frequentie_enum_id FOREIGN KEY (`frequentie_enum_id`) REFERENCES `frequentie_enum` (`frequentie_enum_id`);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_leveringsvorm_enum_id FOREIGN KEY (`leveringsvorm_enum_id`) REFERENCES `enum_leveringsvorm_enum` (`enum_leveringsvorm_enum_id`);
-- leveringsvorm_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikte_voorziening` ADD CONSTRAINT fk_beschikte_voorziening_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_eenheid_enum_id FOREIGN KEY (`eenheid_enum_id`) REFERENCES `eenheid_enum` (`eenheid_enum_id`);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `levering` ADD CONSTRAINT fk_levering_frequentie_enum_id FOREIGN KEY (`frequentie_enum_id`) REFERENCES `frequentie_enum` (`frequentie_enum_id`);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `leveringsvorm` ADD CONSTRAINT fk_leveringsvorm_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `tarief` ADD CONSTRAINT fk_tarief_eenheid_enum_id FOREIGN KEY (`eenheid_enum_id`) REFERENCES `eenheid_enum` (`eenheid_enum_id`);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `tarief` ADD CONSTRAINT fk_tarief_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `toewijzing` ADD CONSTRAINT fk_toewijzing_eenheid_enum_id FOREIGN KEY (`eenheid_enum_id`) REFERENCES `eenheid_enum` (`eenheid_enum_id`);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `toewijzing` ADD CONSTRAINT fk_toewijzing_frequentie_enum_id FOREIGN KEY (`frequentie_enum_id`) REFERENCES `frequentie_enum` (`frequentie_enum_id`);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `toewijzing` ADD CONSTRAINT fk_toewijzing_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_eenheid_enum_id FOREIGN KEY (`eenheid_enum_id`) REFERENCES `eenheid_enum` (`eenheid_enum_id`);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_frequentie_enum_id FOREIGN KEY (`frequentie_enum_id`) REFERENCES `frequentie_enum` (`frequentie_enum_id`);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_raamcontract_enum_id FOREIGN KEY (`raamcontract_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- raamcontract_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verzoek_om_toewijzing` ADD CONSTRAINT fk_verzoek_om_toewijzing_soortverwijzer_enum_id FOREIGN KEY (`soortverwijzer_enum_id`) REFERENCES `soort_verwijzer_enum` (`soort_verwijzer_enum_id`);
-- soortverwijzer_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `voorziening` ADD CONSTRAINT fk_voorziening_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `voorzieningsoort` ADD CONSTRAINT fk_voorzieningsoort_wet_enum_id FOREIGN KEY (`wet_enum_id`) REFERENCES `wet_enum` (`wet_enum_id`);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `client` ADD CONSTRAINT fk_client_gezagsdrager_gekend_enum_id FOREIGN KEY (`gezagsdrager_gekend_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- gezagsdrager_gekend_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_indicatie_geheim_enum_id FOREIGN KEY (`indicatie_geheim_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_geheim_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ingezetene_enum_id FOREIGN KEY (`ingezetene_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- ingezetene_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_signalering_reisdocument_enum_id FOREIGN KEY (`signalering_reisdocument_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- signalering_reisdocument_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_prsnsggvns_enum_id FOREIGN KEY (`indicatie_afscherming_persoonsgegevens_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY (`indicatie_overleden_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

