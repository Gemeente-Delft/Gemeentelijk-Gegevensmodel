CREATE TABLE [afspraakstatus] (
    [afspraakstatus_id] INT PRIMARY KEY,
    [status] NVARCHAR(40)
);

CREATE TABLE [formuliersoort] (
    [formuliersoort_id] INT PRIMARY KEY,
    [ingebruik] BIT,
    [naam] NVARCHAR(80),
    [onderwerp] NVARCHAR(80)
);

CREATE TABLE [onderwerp] (
    [onderwerp_id] INT PRIMARY KEY,
    [hoofdonderwerp_onderwerp_id] INT,
    [is_actief] BIT,
    [naam] NVARCHAR(80),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [product_of_dienst] (
    [product_of_dienst_id] INT PRIMARY KEY,
    [afhandeltijd] INT,
    [ingebruik] BIT,
    [naam] NVARCHAR(80)
);

CREATE TABLE [telefoononderwerp] (
    [telefoononderwerp_id] INT PRIMARY KEY,
    [onderwerp] NVARCHAR(40)
);

CREATE TABLE [telefoonstatus] (
    [telefoonstatus_id] INT PRIMARY KEY,
    [contact_connection_state] NVARCHAR(20),
    [status] NVARCHAR(20)
);

CREATE TABLE [formuliersoortveld] (
    [formuliersoortveld_id] INT PRIMARY KEY,
    [heeft_velden_formuliersoort_id] INT,
    [helptekst] NVARCHAR(MAX),
    [is_verplicht] BIT,
    [label] NVARCHAR(80),
    [max_lengte] INT,
    [veldnaam] NVARCHAR(40),
    [veldtype] NVARCHAR(40)
);

CREATE TABLE [telefoontje] (
    [telefoontje_id] INT PRIMARY KEY,
    [afhandeltijd_na_gesprek] INT,
    [delta_isdn_connectie] INT,
    [eindtijd] DATETIME2,
    [heeft_telefoononderwerp_id] INT,
    [heeft_telefoonstatus_id] INT,
    [starttijd] DATETIME2,
    [totale_on_hold_tijd] INT,
    [totale_spreektijd] INT,
    [totale_tijdsduur] INT,
    [totale_wachttijd] INT,
    [track_id] NVARCHAR(20)
);

CREATE TABLE [klantcontact] (
    [klantcontact_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_telefoononderwerp_id] INT,
    [kanaal] NVARCHAR(20),
    [mondt_uit_in_telefoontje_id] INT,
    [notitie] NVARCHAR(MAX),
    [soort] NVARCHAR(255),
    [starttijd] DATETIME2,
    [tijdsduur] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_totaal] INT
);

CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [aanvraag_met_formuliersoort_id] INT,
    [afgehandeld] BIT,
    [categorie] NVARCHAR(200),
    [categoriecode] NVARCHAR(80),
    [datum_aanmaak] DATE,
    [datum_afhandeling] DATE,
    [datum_begin_status] DATE,
    [datum_eerste_reactie] DATETIME2,
    [datum_einde_status] DATE,
    [datum_norm_afhandeling] DATETIME2,
    [hoofdcategorie] NVARCHAR(80),
    [hoofdcategoriecode] NVARCHAR(80),
    [identificatie] NVARCHAR(40),
    [indicatie_hoge_prioriteit] BIT,
    [kanaal] NVARCHAR(80),
    [kan_leiden_tot_klantcontact_id] INT,
    [onderwerp] NVARCHAR(200),
    [onderwerpcode] NVARCHAR(80),
    [resultaat] NVARCHAR(80),
    [soort] NVARCHAR(80),
    [status] NVARCHAR(80),
    [statuscode] NVARCHAR(80),
    [status_volgorde] NVARCHAR(80),
    [subcategorie] NVARCHAR(200),
    [subcategoriecode] NVARCHAR(80)
);

CREATE TABLE [balieafspraak] (
    [balieafspraak_id] INT PRIMARY KEY,
    [eindtijd_gepland] DATETIME2,
    [heeft_afspraakstatus_id] INT,
    [mondt_uit_in_klantcontact_id] INT,
    [notitie] NVARCHAR(MAX),
    [starttijd_gepland] DATETIME2,
    [tijd_aangemaakt] DATETIME2,
    [tijdsduur_gepland] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_na_start_afspraak] INT,
    [wachttijd_totaal] INT,
    [wachttijd_voor_start_afspraak] INT,
    [werkelijke_tijdsduur] INT
);

CREATE TABLE [kp_klntcntct_prdctfdnst] (
    [kp_klntcntct_prdctfdnst_id] INT PRIMARY KEY,
    [klantcontact_id] INT,
    [product_of_dienst_id] INT
);

CREATE TABLE [aanvraagdata] (
    [aanvraagdata_id] INT PRIMARY KEY,
    [data] NVARCHAR(MAX),
    [heeft_data_aanvraag_of_melding_id] INT,
    [is_conform_formuliersoortveld_id] INT,
    [veld] NVARCHAR(40)
);

CREATE TABLE [kp_anvrgfmldng_ondrwrp] (
    [kp_anvrgfmldng_ondrwrp_id] INT PRIMARY KEY,
    [aanvraag_of_melding_id] INT,
    [onderwerp_id] INT
);

CREATE TABLE [kp_blfsprk_prdctfdnst] (
    [kp_blfsprk_prdctfdnst_id] INT PRIMARY KEY,
    [balieafspraak_id] INT,
    [product_of_dienst_id] INT
);

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY ([klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY ([product_of_dienst_id]) REFERENCES [product_of_dienst] ([product_of_dienst_id]);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_blfsprk_prdctfdnst] ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY ([balieafspraak_id]) REFERENCES [balieafspraak] ([balieafspraak_id]);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE [kp_blfsprk_prdctfdnst] ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY ([product_of_dienst_id]) REFERENCES [product_of_dienst] ([product_of_dienst_id]);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY ([onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY ([mondt_uit_in_telefoontje_id]) REFERENCES [telefoontje] ([telefoontje_id]);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE [telefoontje] ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY ([heeft_telefoonstatus_id]) REFERENCES [telefoonstatus] ([telefoonstatus_id]);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE [telefoontje] ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY ([heeft_telefoononderwerp_id]) REFERENCES [telefoononderwerp] ([telefoononderwerp_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY ([heeft_telefoononderwerp_id]) REFERENCES [telefoononderwerp] ([telefoononderwerp_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE [onderwerp] ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY ([hoofdonderwerp_onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE [formuliersoortveld] ADD CONSTRAINT fk_formuliersoortveld_heeft_velden FOREIGN KEY ([heeft_velden_formuliersoort_id]) REFERENCES [formuliersoort] ([formuliersoort_id]);
-- heeft_velden (1 to 0..*, Connector_ID: 11156)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY ([mondt_uit_in_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY ([heeft_afspraakstatus_id]) REFERENCES [afspraakstatus] ([afspraakstatus_id]);
-- heeft (0..* to 1, Connector_ID: 11163)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_aanvraag_met FOREIGN KEY ([aanvraag_met_formuliersoort_id]) REFERENCES [formuliersoort] ([formuliersoort_id]);
-- aanvraag_met (0..* to 0..1, Connector_ID: 11167)

ALTER TABLE [aanvraagdata] ADD CONSTRAINT fk_aanvraagdata_heeft_data FOREIGN KEY ([heeft_data_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- heeft_data (1 to 0..*, Connector_ID: 11170)

ALTER TABLE [aanvraagdata] ADD CONSTRAINT fk_aanvraagdata_is_conform FOREIGN KEY ([is_conform_formuliersoortveld_id]) REFERENCES [formuliersoortveld] ([formuliersoortveld_id]);
-- is_conform (0..* to 1, Connector_ID: 11171)

