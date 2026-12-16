CREATE TABLE [component_soort] (
    [component_soort_id] INT PRIMARY KEY,
    [componentcode] NVARCHAR(50),
    [kolom] NVARCHAR(50),
    [kolomcode] NVARCHAR(50),
    [omschrijving] NVARCHAR(MAX),
    [regeling] NVARCHAR(100),
    [regelingcode] NVARCHAR(50)
);

CREATE TABLE [inkomensvoorzieningsoort] (
    [inkomensvoorzieningsoort_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [regeling] NVARCHAR(200),
    [regelingscode] NVARCHAR(20),
    [vergoeding] NVARCHAR(200),
    [vergoedingscode] NVARCHAR(20),
    [wet] NVARCHAR(255)
);

CREATE TABLE [regelingsoort] (
    [regelingsoort_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [uitkerings_run] (
    [uitkerings_run_id] INT PRIMARY KEY,
    [datum_run] DATE,
    [frequentie] NVARCHAR(20),
    [periode_run] NVARCHAR(20),
    [soort_run] NVARCHAR(50)
);

CREATE TABLE [inkomensvoorziening] (
    [inkomensvoorziening_id] INT PRIMARY KEY,
    [administratieve_einddatum] DATE,
    [administratieve_startdatum] DATE,
    [bedrag] DECIMAL(10,2),
    [betalingsmomentcode] NVARCHAR(4),
    [code] NVARCHAR(4),
    [datum_toekenning] DATE,
    [eenmalig] BIT,
    [einddatum] DATE,
    [groep] NVARCHAR(100),
    [indicatie_blokkering] BIT,
    [indicatie_studietoeslag] BIT,
    [indicatie_uitkering_splitsen] BIT,
    [indicatie_uitkeringsspecificatie] BIT,
    [ingangsdatum] DATE,
    [is_soort_voorziening_inkomensvoorzieningsoort_id] INT,
    [toekenningsdatum] DATE,
    [versterkkingsvorm] NVARCHAR(200),
    [verwerkt_tot_en_met_datum] DATE
);

CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [heeft_voorziening_inkomensvoorziening_id] INT,
    [is_partner_van_inkomensvoorziening_id] INT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [component] (
    [component_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [begindatum_betrekkingop] DATE,
    [debet_credit] NVARCHAR(50),
    [eindatum_betrekkingop] DATE,
    [groep] NVARCHAR(50),
    [groepcode] NVARCHAR(20),
    [grootboekcode] NVARCHAR(50),
    [grootboekomschrijving] NVARCHAR(100),
    [heeft_uitkerings_run_id] INT,
    [is_opgebouwd_uit_inkomensvoorziening_id] INT,
    [is_van_soort_component_soort_id] INT,
    [kostenplaats] NVARCHAR(50),
    [omschrijving] NVARCHAR(100),
    [rekening_nummer] NVARCHAR(50),
    [toelichting] NVARCHAR(50)
);

CREATE TABLE [kp_clnt_inkmnsvrznng] (
    [kp_clnt_inkmnsvrznng_id] INT PRIMARY KEY,
    [client_id] INT,
    [inkomensvoorziening_id] INT
);

CREATE TABLE [regeling] (
    [regeling_id] INT PRIMARY KEY,
    [einddatum] DATE,
    [heeft_regeling_client_id] INT,
    [is_regelingsoort_regelingsoort_id] INT,
    [omschrijving] NVARCHAR(MAX),
    [startdatum] DATE,
    [toekenningsdatum] DATE
);

ALTER TABLE [kp_clnt_inkmnsvrznng] ADD CONSTRAINT fk_kp_clnt_inkmnsvrznng_1 FOREIGN KEY ([client_id]) REFERENCES [client] ([client_id]);
-- client (many-to-many junction, Connector_ID: 11880)

ALTER TABLE [kp_clnt_inkmnsvrznng] ADD CONSTRAINT fk_kp_clnt_inkmnsvrznng_2 FOREIGN KEY ([inkomensvoorziening_id]) REFERENCES [inkomensvoorziening] ([inkomensvoorziening_id]);
-- inkomensvoorziening (many-to-many junction, Connector_ID: 11880)

ALTER TABLE [regeling] ADD CONSTRAINT fk_regeling_heeft_regeling FOREIGN KEY ([heeft_regeling_client_id]) REFERENCES [client] ([client_id]);
-- heeft_regeling (1 to 0..*, Connector_ID: 11874)

ALTER TABLE [regeling] ADD CONSTRAINT fk_regeling_is_regelingsoort FOREIGN KEY ([is_regelingsoort_regelingsoort_id]) REFERENCES [regelingsoort] ([regelingsoort_id]);
-- is_regelingsoort (0..* to 1, Connector_ID: 11876)

ALTER TABLE [client] ADD CONSTRAINT fk_client_heeft_voorziening FOREIGN KEY ([heeft_voorziening_inkomensvoorziening_id]) REFERENCES [inkomensvoorziening] ([inkomensvoorziening_id]);
-- heeft_voorziening (1 to 1, Connector_ID: 11877)

ALTER TABLE [inkomensvoorziening] ADD CONSTRAINT fk_inkomensvoorziening_is_soort_voorziening FOREIGN KEY ([is_soort_voorziening_inkomensvoorzieningsoort_id]) REFERENCES [inkomensvoorzieningsoort] ([inkomensvoorzieningsoort_id]);
-- is_soort_voorziening (1 to 0..*, Connector_ID: 11878)

ALTER TABLE [client] ADD CONSTRAINT fk_client_is_partner_van FOREIGN KEY ([is_partner_van_inkomensvoorziening_id]) REFERENCES [inkomensvoorziening] ([inkomensvoorziening_id]);
-- is_partner_van (0 to 1, Connector_ID: 11882)

ALTER TABLE [component] ADD CONSTRAINT fk_component_is_opgebouwd_uit FOREIGN KEY ([is_opgebouwd_uit_inkomensvoorziening_id]) REFERENCES [inkomensvoorziening] ([inkomensvoorziening_id]);
-- is_opgebouwd_uit (1 to 1..*, Connector_ID: 11887)

ALTER TABLE [component] ADD CONSTRAINT fk_component_heeft FOREIGN KEY ([heeft_uitkerings_run_id]) REFERENCES [uitkerings_run] ([uitkerings_run_id]);
-- heeft (1..* to 1, Connector_ID: 11888)

ALTER TABLE [component] ADD CONSTRAINT fk_component_is_van_soort FOREIGN KEY ([is_van_soort_component_soort_id]) REFERENCES [component_soort] ([component_soort_id]);
-- is_van_soort (1..* to 1, Connector_ID: 11889)

