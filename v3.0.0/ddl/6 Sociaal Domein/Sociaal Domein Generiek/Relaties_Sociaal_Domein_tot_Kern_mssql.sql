CREATE TABLE [asielstatushouder] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [digi_d_aangevraagd_enum_id] INT,
    [emailadres_verblijf_azc] NVARCHAR(40),
    [is_gekoppeld_aan] NVARCHAR(40),
    [land_rijbewijs] NVARCHAR(50),
    [rijbewijs_enum_id] INT,
    [telefoonnummer_verblijf_azc] NVARCHAR(10)
);

CREATE TABLE [boolean_enum] (
    [boolean_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [boolean_enum] ([boolean_enum_id], value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE [client] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend_enum_id] INT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [clientbegeleider] (
    [medewerker_id] INT PRIMARY KEY,
    [begeleiderscode] NVARCHAR(20),
    [maakt_onderdeel_uit_van_team_id] INT
);

CREATE TABLE [doelgroep_enum] (
    [doelgroep_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [doelgroep_enum] ([doelgroep_enum_id], value) VALUES
    (1, 'ASIELSTATUSHOUDER'),
    (2, 'GEESTELIJK_BEDIENAAR'),
    (3, 'GEZINSHERENIGER'),
    (4, 'GEZINSHERENIGER_MET_ASIELSTATUSHOUDER'),
    (5, 'GEZINSVORMER'),
    (6, 'GEZINSVORMER_MET_ASIELSTATUSHOUDER'),
    (7, 'OVERIG');

CREATE TABLE [gezinsmigrant_en_overige_migrant] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [inburgeraar] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [doelgroep] INT,
    [gedetailleerde_doelgroep_enum_id] INT
);

CREATE TABLE [ingeschreven_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_herkomst] NVARCHAR(1),
    [anummer] NVARCHAR(20),
    [beschrijving_locatie] NVARCHAR(200),
    [buitenlands_reisdocument] NVARCHAR(80),
    [burgerlijke_staat] INT,
    [datum_begin_geldigheid_verblijfplaats] DATE,
    [datum_einde_geldigheid_verblijfsplaats] DATE,
    [datum_inschrijving_gemeente] DATE,
    [datum_opschorting_bijhouding] DATE,
    [datum_vertrek_uit_nederland] CHAR(8),
    [datum_vestiging_nederland] CHAR(8),
    [gemeente_van_inschrijving] NVARCHAR(80),
    [gezinsrelatie] NVARCHAR(255),
    [indicatie_geheim_enum_id] INT,
    [ingezetene_enum_id] INT,
    [land_waarnaar_vertrokken] NVARCHAR(255),
    [land_waarvandaan_ingeschreven] NVARCHAR(255),
    [ouder1] NVARCHAR(40),
    [ouder2] NVARCHAR(40),
    [ouder_1_ingeschreven_persoon_id] INT,
    [ouder_2_ingeschreven_persoon_id] INT,
    [partner_id] NVARCHAR(40),
    [reden_einde_bewoning] NVARCHAR(200),
    [reden_opschorting_bijhouding] NVARCHAR(200),
    [signalering_reisdocument_enum_id] INT,
    [verblijfstitel] NVARCHAR(255)
);

CREATE TABLE [kp_clntbgldr_clnt] (
    [kp_clntbgldr_clnt_id] INT PRIMARY KEY,
    [clientbegeleider_id] INT,
    [client_id] INT
);

CREATE TABLE [kp_clnt_rlt] (
    [kp_clnt_rlt_id] INT PRIMARY KEY,
    [client_id] INT,
    [relatie_id] INT
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [agb_code] NVARCHAR(40),
    [leverancierscode] NVARCHAR(8),
    [naam] NVARCHAR(200),
    [soort_leverancier] NVARCHAR(80),
    [soort_leverancier_code] NVARCHAR(8)
);

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [aanduiding_naamgebruik] NVARCHAR(50),
    [aanhef_aanschrijving] NVARCHAR(50),
    [academische_titel] NVARCHAR(80),
    [achternaam] NVARCHAR(100),
    [adellijke_titel_of_predikaat] NVARCHAR(255),
    [anummer] NVARCHAR(20),
    [bijzonder_nederlanderschap] NVARCHAR(50),
    [burgerservicenummer] NVARCHAR(9),
    [datum_geboorte] CHAR(8),
    [datum_overlijden] CHAR(8),
    [geboorteland] NVARCHAR(255),
    [geboorteplaats] NVARCHAR(200),
    [geslachtsaanduiding] NVARCHAR(1),
    [geslachtsnaam] NVARCHAR(200),
    [geslachtsnaam_aanschrijving] NVARCHAR(200),
    [handlichting] NVARCHAR(50),
    [indicatie_afscherming_persoonsgegevens_enum_id] INT,
    [indicatie_overleden_enum_id] INT,
    [land_overlijden] NVARCHAR(255),
    [nationaliteit] NVARCHAR(100),
    [overlijdensplaats] NVARCHAR(200),
    [voorletters_aanschrijving] NVARCHAR(20),
    [voornamen] NVARCHAR(200),
    [voornamen_aanschrijving] NVARCHAR(200),
    [voorvoegsel_geslachtsnaam] NVARCHAR(80)
);

CREATE TABLE [rechtspersoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(149),
    [adres_correspondentie] NVARCHAR(100),
    [emailadres] NVARCHAR(80),
    [faxnummer] NVARCHAR(20),
    [identificatie] NVARCHAR(17),
    [kvk_nummer] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [rechtsvorm] NVARCHAR(100),
    [rekeningnummer] NVARCHAR(34),
    [telefoonnummer] NVARCHAR(20)
);

CREATE TABLE [relatie] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [relatiesoort] INT
);

CREATE TABLE [team] (
    [team_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [vreemdeling] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [sociaal_referent] NVARCHAR(10),
    [v_nummer] NVARCHAR(10)
);

ALTER TABLE [asielstatushouder] ADD CONSTRAINT fk_asielstatushouder_gen_inburgeraar FOREIGN KEY ([rechtspersoon_id]) REFERENCES [inburgeraar] ([rechtspersoon_id]);
-- Generalization to inburgeraar

ALTER TABLE [gezinsmigrant_en_overige_migrant] ADD CONSTRAINT fk_gezinsmigrant_en_overige_migrant_gen_inburgeraar FOREIGN KEY ([rechtspersoon_id]) REFERENCES [inburgeraar] ([rechtspersoon_id]);
-- Generalization to inburgeraar

ALTER TABLE [inburgeraar] ADD CONSTRAINT fk_inburgeraar_gen_vreemdeling FOREIGN KEY ([rechtspersoon_id]) REFERENCES [vreemdeling] ([rechtspersoon_id]);
-- Generalization to vreemdeling

ALTER TABLE [vreemdeling] ADD CONSTRAINT fk_vreemdeling_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [client] ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [clientbegeleider] ADD CONSTRAINT fk_clientbegeleider_gen_medewerker FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- Generalization to medewerker

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [relatie] ADD CONSTRAINT fk_relatie_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY ([clientbegeleider_id]) REFERENCES [clientbegeleider] ([medewerker_id]);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY ([client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [kp_clnt_rlt] ADD CONSTRAINT fk_kp_clnt_rlt_1 FOREIGN KEY ([client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- client (many-to-many junction, Connector_ID: 11741)

ALTER TABLE [kp_clnt_rlt] ADD CONSTRAINT fk_kp_clnt_rlt_2 FOREIGN KEY ([relatie_id]) REFERENCES [relatie] ([rechtspersoon_id]);
-- relatie (many-to-many junction, Connector_ID: 11741)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [clientbegeleider] ADD CONSTRAINT fk_clientbegeleider_maakt_onderdeel_uit_van FOREIGN KEY ([maakt_onderdeel_uit_van_team_id]) REFERENCES [team] ([team_id]);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11970)

ALTER TABLE [asielstatushouder] ADD CONSTRAINT fk_asielstatushouder_digi_d_aangevraagd_enum_id FOREIGN KEY ([digi_d_aangevraagd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- digi_d_aangevraagd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [asielstatushouder] ADD CONSTRAINT fk_asielstatushouder_rijbewijs_enum_id FOREIGN KEY ([rijbewijs_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- rijbewijs_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [inburgeraar] ADD CONSTRAINT fk_inburgeraar_gedetailleerde_doelgroep_enum_id FOREIGN KEY ([gedetailleerde_doelgroep_enum_id]) REFERENCES [doelgroep_enum] ([doelgroep_enum_id]);
-- gedetailleerde_doelgroep_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [client] ADD CONSTRAINT fk_client_gezagsdrager_gekend_enum_id FOREIGN KEY ([gezagsdrager_gekend_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- gezagsdrager_gekend_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_indicatie_geheim_enum_id FOREIGN KEY ([indicatie_geheim_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_geheim_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ingezetene_enum_id FOREIGN KEY ([ingezetene_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- ingezetene_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_signalering_reisdocument_enum_id FOREIGN KEY ([signalering_reisdocument_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- signalering_reisdocument_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_persoonsgegevens_enum_id FOREIGN KEY ([indicatie_afscherming_persoonsgegevens_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY ([indicatie_overleden_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

