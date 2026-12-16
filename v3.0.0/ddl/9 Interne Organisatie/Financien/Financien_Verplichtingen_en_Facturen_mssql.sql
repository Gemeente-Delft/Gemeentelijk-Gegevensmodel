CREATE TABLE [activasoort] (
    [activasoort_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [vertrouwelijk_aanduiding] NVARCHAR(20)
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
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [activa] (
    [activa_id] INT PRIMARY KEY,
    [is_soort_activasoort_id] INT,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [kp_hfdrknng_kstnplts] (
    [kp_hfdrknng_kstnplts_id] INT PRIMARY KEY,
    [hoofdrekening_id] INT,
    [kostenplaats_id] INT
);

CREATE TABLE [contract] (
    [contract_id] INT PRIMARY KEY,
    [autorisatiegroep] NVARCHAR(200),
    [beschrijving] NVARCHAR(MAX),
    [bovenliggend_contract_id] INT,
    [categorie] NVARCHAR(80),
    [classificatie] NVARCHAR(80),
    [contractant_leverancier_id] INT,
    [contract_revisie] INT,
    [datum_creatie] DATE,
    [datum_einde] DATE,
    [datum_start] DATE,
    [groep] NVARCHAR(80),
    [intern_contract_id] NVARCHAR(40),
    [intern_contract_revisie] INT,
    [opmerkingen] NVARCHAR(MAX),
    [status] NVARCHAR(80),
    [type] NVARCHAR(80),
    [vastlegging_als_contract_document_id] INT,
    [voorwaarde] NVARCHAR(80),
    [zoekwoorden] NVARCHAR(300)
);

CREATE TABLE [kp_hfdrknng_actv] (
    [kp_hfdrknng_actv_id] INT PRIMARY KEY,
    [hoofdrekening_id] INT,
    [activa_id] INT
);

CREATE TABLE [inkooporder] (
    [inkooporder_id] INT PRIMARY KEY,
    [artikelcode] NVARCHAR(80),
    [betaling_meerdere_jaren] BIT,
    [betreft] NVARCHAR(40),
    [betreft_contract_id] INT,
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
    [verplichting_aan_leverancier_id] INT,
    [wijze_van_aanbesteden] NVARCHAR(40)
);

CREATE TABLE [factuur] (
    [factuur_id] INT PRIMARY KEY,
    [betaalbaar_per] DATE,
    [betaaltermijn] INT,
    [code] NVARCHAR(40),
    [crediteur_leverancier_id] INT,
    [datum_factuur] DATE,
    [factuurbedrag_btw] DECIMAL(10,2),
    [factuurbedrag_exclusief_btw] DECIMAL(10,2),
    [factuurstatus] NVARCHAR(MAX),
    [geaccordeerd_op] DATE,
    [gedekt_via_inkooporder_id] INT,
    [geexporteerd_op] DATE,
    [omschrijving] NVARCHAR(200),
    [schrijft_op_kostenplaats_id] INT
);

CREATE TABLE [inkooporderregel] (
    [inkooporderregel_id] INT PRIMARY KEY,
    [aantal] DECIMAL(10,2),
    [artikelcode] NVARCHAR(80),
    [bedrag_btw] DECIMAL(10,2),
    [bedrag_ex_btw] DECIMAL(10,2),
    [btw_percentage] DECIMAL(5,2),
    [datum_levering] DATE,
    [eenheid] NVARCHAR(20),
    [heeft_inkooporder_id] INT,
    [heeft_kostenplaats_id] INT,
    [omschrijving] NVARCHAR(200),
    [prijs_per_eenheid] DECIMAL(10,2),
    [regelnummer] INT,
    [status] NVARCHAR(80),
    [wordt_geschreven_op_hoofdrekening_id] INT
);

CREATE TABLE [kp_inkprdr_hfdrknng] (
    [kp_inkprdr_hfdrknng_id] INT PRIMARY KEY,
    [inkooporder_id] INT,
    [hoofdrekening_id] INT
);

CREATE TABLE [kp_kstnplts_inkprdr] (
    [kp_kstnplts_inkprdr_id] INT PRIMARY KEY,
    [kostenplaats_id] INT,
    [inkooporder_id] INT
);

CREATE TABLE [factuurregel] (
    [factuurregel_id] INT PRIMARY KEY,
    [aantal] INT,
    [bedrag_btw] DECIMAL(10,2),
    [bedrag_ex_btw] DECIMAL(10,2),
    [betreft_inkooporderregel_id] INT,
    [btw_percentage] INT,
    [heeft_factuur_id] INT,
    [nummer] INT,
    [omschrijving] NVARCHAR(80)
);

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

ALTER TABLE [kp_hfdrknng_actv] ADD CONSTRAINT fk_kp_hfdrknng_actv_1 FOREIGN KEY ([hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- hoofdrekening (many-to-many junction, Connector_ID: 11320)

ALTER TABLE [kp_hfdrknng_actv] ADD CONSTRAINT fk_kp_hfdrknng_actv_2 FOREIGN KEY ([activa_id]) REFERENCES [activa] ([activa_id]);
-- activa (many-to-many junction, Connector_ID: 11320)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY ([vastlegging_als_contract_document_id]) REFERENCES [document] ([document_id]);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_contractant FOREIGN KEY ([contractant_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY ([bovenliggend_contract_id]) REFERENCES [contract] ([contract_id]);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY ([oorspronkelijk_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY ([gerelateerd_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY ([betreft_contract_id]) REFERENCES [contract] ([contract_id]);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY ([verplichting_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

ALTER TABLE [hoofdrekening] ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY ([valt_binnen_hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE [factuur] ADD CONSTRAINT fk_factuur_crediteur FOREIGN KEY ([crediteur_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- crediteur (0..* to 0..1, Connector_ID: 11295)

ALTER TABLE [factuurregel] ADD CONSTRAINT fk_factuurregel_heeft FOREIGN KEY ([heeft_factuur_id]) REFERENCES [factuur] ([factuur_id]);
-- heeft (1 to 1..*, Connector_ID: 11296)

ALTER TABLE [factuur] ADD CONSTRAINT fk_factuur_gedekt_via FOREIGN KEY ([gedekt_via_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- gedekt_via (0..* to 0..1, Connector_ID: 11297)

ALTER TABLE [factuur] ADD CONSTRAINT fk_factuur_schrijft_op FOREIGN KEY ([schrijft_op_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- schrijft_op (0..* to 0..1, Connector_ID: 11298)

ALTER TABLE [activa] ADD CONSTRAINT fk_activa_is_soort FOREIGN KEY ([is_soort_activasoort_id]) REFERENCES [activasoort] ([activasoort_id]);
-- is_soort (0..* to 1, Connector_ID: 11321)

ALTER TABLE [inkooporderregel] ADD CONSTRAINT fk_inkooporderregel_heeft FOREIGN KEY ([heeft_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- heeft (1 to 1..*, Connector_ID: 12321)

ALTER TABLE [inkooporderregel] ADD CONSTRAINT fk_inkooporderregel_wordt_geschreven_op FOREIGN KEY ([wordt_geschreven_op_hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- wordt_geschreven_op (0..* to 0..1, Connector_ID: 12322)

ALTER TABLE [inkooporderregel] ADD CONSTRAINT fk_inkooporderregel_heeft_2 FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 0..1, Connector_ID: 12323)

ALTER TABLE [factuurregel] ADD CONSTRAINT fk_factuurregel_betreft FOREIGN KEY ([betreft_inkooporderregel_id]) REFERENCES [inkooporderregel] ([inkooporderregel_id]);
-- betreft (0..* to 0..1, Connector_ID: 12324)

