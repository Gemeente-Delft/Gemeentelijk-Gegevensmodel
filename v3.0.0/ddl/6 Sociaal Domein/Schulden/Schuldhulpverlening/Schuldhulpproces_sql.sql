CREATE TABLE `aanmelding` (
    `aanmelding_id` INT PRIMARY KEY,
    `crisisinterventie` BOOLEAN,
    `einddatum` DATE,
    `resulteert_in_intake_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `begeleiding` (
    `begeleiding_id` INT PRIMARY KEY,
    `bevat_schuldhulptraject_id` INT,
    `einddatum` DATE,
    `resulteert_in_intake_id` INT,
    `resulteert_in_nazorg_id` INT,
    `resulteert_in_schuldregeling_id` INT,
    `resulteert_in_stabilisatie_id` INT,
    `soort_enum_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `crisisinterventie` (
    `crisisinterventie_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `kan_hebben_schuldhulptraject_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `enum_begeleidingssoort_enum` (
    `enum_begeleidingssoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_begeleidingssoort_enum` (`enum_begeleidingssoort_enum_id`, value) VALUES
    (1, 'BESCHERMINGSBEWIND'),
    (2, 'BUDGETBEGELEIDING'),
    (3, 'BUDGETBEHEER'),
    (4, 'BUDGETCOACHING'),
    (5, 'LANGE_TERMIJN_BEGELEIDING_DFD_');

CREATE TABLE `enum_oplossingssoort_enum` (
    `enum_oplossingssoort_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_oplossingssoort_enum` (`enum_oplossingssoort_enum_id`, value) VALUES
    (1, '0_AANBOD'),
    (2, 'BETALINGSREGELING'),
    (3, 'HERFINANCIERING'),
    (4, 'SANERINGSKREDIET'),
    (5, 'SCHULDBEMIDDELING');

CREATE TABLE `enum_uitstroomreden_enum` (
    `enum_uitstroomreden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_uitstroomreden_enum` (`enum_uitstroomreden_enum_id`, value) VALUES
    (1, 'AFGEROND'),
    (2, 'INGETROKKEN'),
    (3, 'NIETVERSCHENEN'),
    (4, 'NIET_PASSEND'),
    (5, 'OVERIG'),
    (6, 'OVERLEDEN'),
    (7, 'VERHUISD'),
    (8, 'VOLDOET_NIET'),
    (9, 'ZELF');

CREATE TABLE `gemeente` (
    `gemeente_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd` BOOLEAN,
    `gemeentecode` VARCHAR(4),
    `gemeentenaam` VARCHAR(80),
    `gemeentenaam_nen` VARCHAR(24),
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `informatie_en_advies` (
    `informatie_en_advies_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `intake` (
    `intake_id` INT PRIMARY KEY,
    `beschikkingsdatum` DATE,
    `beschikkingssoort` VARCHAR(255),
    `einddatum` DATE,
    `resulteert_in_informatie_en_advies_id` INT,
    `resulteert_in__stabilisatie_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `kp_gmnt_is_ovrggn_in` (
    `kp_gmnt_is_ovrggn_in_id` INT PRIMARY KEY,
    `is_overgegaan_in_1_id` INT,
    `is_overgegaan_in_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_schldhlprgnst_schldhlptrjct` (
    `kp_schldhlprgnst_schldhlptrjct_id` INT PRIMARY KEY,
    `schuldhulporganisatie_id` INT,
    `schuldhulptraject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `leefsituatie` (
    `leefsituatie_id` INT PRIMARY KEY,
    `datum_geldig_tot` DATE,
    `datum_geldig_vanaf` DATE,
    `heeft_financiele_situatie_client_id` INT
) ENGINE=InnoDB;

CREATE TABLE `moratorium` (
    `moratorium_id` INT PRIMARY KEY,
    `datum_aanvraag` DATE,
    `datum_goedkeuring` DATE,
    `einddatum` DATE,
    `kan_hebben_schuldhulptraject_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `nazorg` (
    `nazorg_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `oplossing` (
    `oplossing_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `resulteert_in_nazorg_id` INT,
    `soort_enum_id` INT,
    `startdatum` DATE,
    `vtlb` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `plan_van_aanpak` (
    `plan_van_aanpak_id` INT PRIMARY KEY,
    `datum_afronding` DATE
) ENGINE=InnoDB;

CREATE TABLE `schuldhulporganisatie` (
    `schuldhulporganisatie_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `schuldhulptraject` (
    `schuldhulptraject_id` INT PRIMARY KEY,
    `bevat_aanmelding_id` INT,
    `bevat_informatie_en_advies_id` INT,
    `bevat_intake_id` INT,
    `bevat_nazorg_id` INT,
    `bevat_oplossing_id` INT,
    `bevat_schuldregeling_id` INT,
    `bevat_stabilisatie_id` INT,
    `einddatum` DATE,
    `heeft_plan_van_aanpak_id` INT,
    `heeft_traject_client_id` INT,
    `omschrijving` TEXT,
    `onder_verantwoordelijkheid_van_gemeente_id` INT,
    `startdatum` DATE,
    `toekenningsdatum` DATE,
    `totaal_schuldbedrag_bij_aanvang_schuld` DECIMAL(10,2),
    `uitstroom_uitstroom_id` INT
) ENGINE=InnoDB;

CREATE TABLE `schuldregeling` (
    `schuldregeling_id` INT PRIMARY KEY,
    `afgewezen` DATE,
    `datum` DATE,
    `datum_verzoek_dwangakkoord` DATE,
    `dwangakkoord` BOOLEAN,
    `ingetrokken` DATE,
    `resulteert_in_oplossing_id` INT,
    `toegekend` DATE
) ENGINE=InnoDB;

CREATE TABLE `stabilisatie` (
    `stabilisatie_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `resulteert_in_schuldregeling_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `uitstroom` (
    `uitstroom_id` INT PRIMARY KEY,
    `datum` DATE,
    `datum_beeindigingsbeschikking` DATE,
    `omschrijving` TEXT,
    `reden_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `voorlopige_voorziening` (
    `voorlopige_voorziening_id` INT PRIMARY KEY,
    `einddatum` DATE,
    `heeft_schuldhulptraject_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `wsnp_traject` (
    `wsnp_traject_id` INT PRIMARY KEY,
    `datum_goedkeuring` DATE,
    `datum_verzoek` DATE,
    `einddatum` DATE,
    `heeft_leefsituatie_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY (`is_overgegaan_in_1_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY (`is_overgegaan_in_2_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `kp_schldhlprgnst_schldhlptrjct` ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_1 FOREIGN KEY (`schuldhulporganisatie_id`) REFERENCES `schuldhulporganisatie` (`schuldhulporganisatie_id`);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11761)

ALTER TABLE `kp_schldhlprgnst_schldhlptrjct` ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_2 FOREIGN KEY (`schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- schuldhulptraject (many-to-many junction, Connector_ID: 11761)

ALTER TABLE `stabilisatie` ADD CONSTRAINT fk_stabilisatie_resulteert_in FOREIGN KEY (`resulteert_in_schuldregeling_id`) REFERENCES `schuldregeling` (`schuldregeling_id`);
-- resulteert_in (1 to 0..1, Connector_ID: 11753)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat FOREIGN KEY (`bevat_stabilisatie_id`) REFERENCES `stabilisatie` (`stabilisatie_id`);
-- bevat (1 to 0..1, Connector_ID: 11754)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_uitstroom FOREIGN KEY (`uitstroom_uitstroom_id`) REFERENCES `uitstroom` (`uitstroom_id`);
-- uitstroom (1 to 0..1, Connector_ID: 11755)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_onder_verantwoordelijkheid_van FOREIGN KEY (`onder_verantwoordelijkheid_van_gemeente_id`) REFERENCES `gemeente` (`gemeente_id`);
-- onder_verantwoordelijkheid_van (0..* to 1, Connector_ID: 11756)

ALTER TABLE `voorlopige_voorziening` ADD CONSTRAINT fk_voorlopige_voorziening_heeft FOREIGN KEY (`heeft_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- heeft (1 to 0..*, Connector_ID: 11757)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_2 FOREIGN KEY (`bevat_schuldregeling_id`) REFERENCES `schuldregeling` (`schuldregeling_id`);
-- bevat (1 to 0..1, Connector_ID: 11758)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_heeft_traject FOREIGN KEY (`heeft_traject_client_id`) REFERENCES `client` (`client_id`);
-- heeft_traject (0..* to 1..2, Connector_ID: 11759)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_heeft FOREIGN KEY (`heeft_plan_van_aanpak_id`) REFERENCES `plan_van_aanpak` (`plan_van_aanpak_id`);
-- heeft (1 to 0..1, Connector_ID: 11766)

ALTER TABLE `schuldregeling` ADD CONSTRAINT fk_schuldregeling_resulteert_in FOREIGN KEY (`resulteert_in_oplossing_id`) REFERENCES `oplossing` (`oplossing_id`);
-- resulteert_in (1 to 0..1, Connector_ID: 11769)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_3 FOREIGN KEY (`bevat_oplossing_id`) REFERENCES `oplossing` (`oplossing_id`);
-- bevat (1 to 0..1, Connector_ID: 11770)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_4 FOREIGN KEY (`bevat_nazorg_id`) REFERENCES `nazorg` (`nazorg_id`);
-- bevat (1 to 0..1, Connector_ID: 11772)

ALTER TABLE `oplossing` ADD CONSTRAINT fk_oplossing_resulteert_in FOREIGN KEY (`resulteert_in_nazorg_id`) REFERENCES `nazorg` (`nazorg_id`);
-- resulteert_in (0..1 to 0..1, Connector_ID: 11773)

ALTER TABLE `moratorium` ADD CONSTRAINT fk_moratorium_kan_hebben FOREIGN KEY (`kan_hebben_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- kan_hebben (1 to 0..*, Connector_ID: 11774)

ALTER TABLE `leefsituatie` ADD CONSTRAINT fk_leefsituatie_heeft_financiele_situatie FOREIGN KEY (`heeft_financiele_situatie_client_id`) REFERENCES `client` (`client_id`);
-- heeft_financiele_situatie (1 to 0..*, Connector_ID: 11775)

ALTER TABLE `wsnp_traject` ADD CONSTRAINT fk_wsnp_traject_heeft FOREIGN KEY (`heeft_leefsituatie_id`) REFERENCES `leefsituatie` (`leefsituatie_id`);
-- heeft (0..* to 1, Connector_ID: 11776)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_5 FOREIGN KEY (`bevat_intake_id`) REFERENCES `intake` (`intake_id`);
-- bevat (1 to 0..1, Connector_ID: 11780)

ALTER TABLE `intake` ADD CONSTRAINT fk_intake_resulteert_in_ FOREIGN KEY (`resulteert_in__stabilisatie_id`) REFERENCES `stabilisatie` (`stabilisatie_id`);
-- resulteert_in_ (1 to 0..1, Connector_ID: 11781)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_6 FOREIGN KEY (`bevat_informatie_en_advies_id`) REFERENCES `informatie_en_advies` (`informatie_en_advies_id`);
-- bevat (1 to 0..1, Connector_ID: 11783)

ALTER TABLE `intake` ADD CONSTRAINT fk_intake_resulteert_in FOREIGN KEY (`resulteert_in_informatie_en_advies_id`) REFERENCES `informatie_en_advies` (`informatie_en_advies_id`);
-- resulteert_in (0..1 to 0..1, Connector_ID: 11784)

ALTER TABLE `crisisinterventie` ADD CONSTRAINT fk_crisisinterventie_kan_hebben FOREIGN KEY (`kan_hebben_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- kan_hebben (1 to 0..*, Connector_ID: 11785)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_resulteert_in FOREIGN KEY (`resulteert_in_schuldregeling_id`) REFERENCES `schuldregeling` (`schuldregeling_id`);
-- resulteert_in (0..1 to 0..*, Connector_ID: 11788)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_resulteert_in_2 FOREIGN KEY (`resulteert_in_intake_id`) REFERENCES `intake` (`intake_id`);
-- resulteert_in (0..1 to 0..*, Connector_ID: 11789)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_bevat FOREIGN KEY (`bevat_schuldhulptraject_id`) REFERENCES `schuldhulptraject` (`schuldhulptraject_id`);
-- bevat (1 to 0..*, Connector_ID: 11790)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_resulteert_in_3 FOREIGN KEY (`resulteert_in_stabilisatie_id`) REFERENCES `stabilisatie` (`stabilisatie_id`);
-- resulteert_in (0..1 to 0..*, Connector_ID: 11791)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_resulteert_in_4 FOREIGN KEY (`resulteert_in_nazorg_id`) REFERENCES `nazorg` (`nazorg_id`);
-- resulteert_in (0..1 to 0..1, Connector_ID: 11792)

ALTER TABLE `schuldhulptraject` ADD CONSTRAINT fk_schuldhulptraject_bevat_7 FOREIGN KEY (`bevat_aanmelding_id`) REFERENCES `aanmelding` (`aanmelding_id`);
-- bevat (1 to 0..1, Connector_ID: 11794)

ALTER TABLE `aanmelding` ADD CONSTRAINT fk_aanmelding_resulteert_in FOREIGN KEY (`resulteert_in_intake_id`) REFERENCES `intake` (`intake_id`);
-- resulteert_in (1 to 0..1, Connector_ID: 11795)

ALTER TABLE `begeleiding` ADD CONSTRAINT fk_begeleiding_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_begeleidingssoort_enum` (`enum_begeleidingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `oplossing` ADD CONSTRAINT fk_oplossing_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `enum_oplossingssoort_enum` (`enum_oplossingssoort_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `uitstroom` ADD CONSTRAINT fk_uitstroom_reden_enum_id FOREIGN KEY (`reden_enum_id`) REFERENCES `enum_uitstroomreden_enum` (`enum_uitstroomreden_enum_id`);
-- reden_enum_id (1 to 1, Connector_ID: enum_ref)

