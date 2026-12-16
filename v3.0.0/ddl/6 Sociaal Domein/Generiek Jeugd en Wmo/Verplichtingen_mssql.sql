CREATE TABLE [beschikte_voorziening] (
    [beschikte_voorziening_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [datum_einde] DATE,
    [datum_einde_oorspronkelijk] DATE,
    [datum_start] DATE,
    [eenheid] NVARCHAR(255),
    [frequentie] NVARCHAR(255),
    [leveringsvorm] NVARCHAR(255),
    [omvang] INT,
    [reden_einde] NVARCHAR(100),
    [status] NVARCHAR(50),
    [wet] NVARCHAR(255)
);

CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [hoofdrekening] (
    [hoofdrekening_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(8),
    [omschrijving] NVARCHAR(200),
    [pia_hoofcategorie_omschrijving] NVARCHAR(80),
    [pia_hoofdcategorie_code] NVARCHAR(20),
    [subcode] NVARCHAR(20),
    [subcode_omschrijving] NVARCHAR(80),
    [valt_binnen_hoofdrekening_id] INT
);

CREATE TABLE [inkooporder] (
    [inkooporder_id] INT PRIMARY KEY,
    [artikelcode] NVARCHAR(80),
    [betaling_meerdere_jaren] BIT,
    [betreft] NVARCHAR(40),
    [datum_einde] DATE,
    [datum_ingediend] DATE,
    [datum_start] DATE,
    [gerelateerd_inkooporder_id] INT,
    [goederencode] NVARCHAR(80),
    [omschrijving] NVARCHAR(140),
    [oorspronkelijk_inkooporder_id] INT,
    [ordernummer] NVARCHAR(8),
    [saldo] DECIMAL(10,2),
    [totaal_netto_bedrag] DECIMAL(10,2),
    [wijze_van_aanbesteden] NVARCHAR(40)
);

CREATE TABLE [kostenplaats] (
    [kostenplaats_id] INT PRIMARY KEY,
    [btw_code] NVARCHAR(40),
    [btw_omschrijving] NVARCHAR(80),
    [indicatie_hulpkostenplaats] BIT,
    [kostenplaatssoort_code] NVARCHAR(20),
    [kostenplaatssoort_omschrijving] NVARCHAR(80),
    [kostenplaatstype_code] NVARCHAR(20),
    [kostenplaatstype_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
    [agb_code] NVARCHAR(40),
    [leverancierscode] NVARCHAR(8),
    [naam] NVARCHAR(200),
    [soort_leverancier] NVARCHAR(80),
    [soort_leverancier_code] NVARCHAR(8)
);

CREATE TABLE [aom_aanvraag_wmo_jeugd] (
    [aom_aanvraag_wmo_jeugd_id] INT PRIMARY KEY,
    [client_reactie] NVARCHAR(100),
    [datum_beschikking] DATE,
    [datum_eerste_afspraak] DATE,
    [datum_einde] DATE,
    [datum_plan_vastgesteld] DATE,
    [datum_start_aanvraag] DATE,
    [deskundigheid] NVARCHAR(50),
    [doorloopmethodiek] NVARCHAR(50),
    [heeft_client_id] INT,
    [maximale_doorlooptijd] NVARCHAR(20),
    [reden_afsluiting] NVARCHAR(50)
);

CREATE TABLE [kp_inkprdr_hfdrknng] (
    [kp_inkprdr_hfdrknng_id] INT PRIMARY KEY,
    [inkooporder_id] INT,
    [hoofdrekening_id] INT
);

CREATE TABLE [kp_hfdrknng_kstnplts] (
    [kp_hfdrknng_kstnplts_id] INT PRIMARY KEY,
    [hoofdrekening_id] INT,
    [kostenplaats_id] INT
);

CREATE TABLE [kp_kstnplts_inkprdr] (
    [kp_kstnplts_inkprdr_id] INT PRIMARY KEY,
    [kostenplaats_id] INT,
    [inkooporder_id] INT
);

CREATE TABLE [verplichting_wmo_jeugd] (
    [inkooporder_id] INT PRIMARY KEY,
    [aom_aanvraag_wmo_jeugd_id] INT,
    [beschikte_voorziening_id] INT,
    [budgetsoort] INT,
    [budgetsoortgroep] INT,
    [einddatumgepland] DATE,
    [feitelijke_einddatum] DATE,
    [heeft_client_id] INT,
    [jaar] INT,
    [periodiciteit] INT,
    [verplichtingsoort] INT,
    [verplichting_aan_leverancier_id] INT
);

ALTER TABLE [verplichting_wmo_jeugd] ADD CONSTRAINT fk_verplichting_wmo_jeugd_gen_inkooporder FOREIGN KEY ([inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- Generalization to inkooporder

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY ([inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [kp_inkprdr_hfdrknng] ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_1 FOREIGN KEY ([inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- inkooporder (many-to-many junction, Connector_ID: 11287)

ALTER TABLE [kp_inkprdr_hfdrknng] ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_2 FOREIGN KEY ([hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- hoofdrekening (many-to-many junction, Connector_ID: 11287)

ALTER TABLE [kp_hfdrknng_kstnplts] ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_1 FOREIGN KEY ([hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- hoofdrekening (many-to-many junction, Connector_ID: 11293)

ALTER TABLE [kp_hfdrknng_kstnplts] ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_2 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11293)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY ([oorspronkelijk_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY ([gerelateerd_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE [hoofdrekening] ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY ([valt_binnen_hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE [verplichting_wmo_jeugd] ADD CONSTRAINT fk_verplichting_wmo_jeugd_verplichting_aan FOREIGN KEY ([verplichting_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- verplichting_aan (1 to 0..1, Connector_ID: 11966)

ALTER TABLE [verplichting_wmo_jeugd] ADD CONSTRAINT fk_verplichting_wmo_jeugd_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (1 to 0..1, Connector_ID: 11967)

ALTER TABLE [verplichting_wmo_jeugd] ADD CONSTRAINT fk_verplichting_wmo_jeugd_beschikte_voorziening FOREIGN KEY ([beschikte_voorziening_id]) REFERENCES [beschikte_voorziening] ([beschikte_voorziening_id]);
-- unnamed (1 to 0..1, Connector_ID: 11988)

ALTER TABLE [verplichting_wmo_jeugd] ADD CONSTRAINT fk_verplichting_wmo_jeugd_aom_aanvraag_wmo_jeugd FOREIGN KEY ([aom_aanvraag_wmo_jeugd_id]) REFERENCES [aom_aanvraag_wmo_jeugd] ([aom_aanvraag_wmo_jeugd_id]);
-- unnamed (1 to 0..1, Connector_ID: 12008)

ALTER TABLE [aom_aanvraag_wmo_jeugd] ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (0..* to 1, Connector_ID: 12010)

