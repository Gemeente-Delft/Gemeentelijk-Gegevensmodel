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

CREATE TABLE [subsidieprogramma] (
    [subsidieprogramma_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [programmabegroting] DECIMAL(10,2)
);

CREATE TABLE [mutatie] (
    [mutatie_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [datum] DATE,
    [heeft_betrekking_op_kostenplaats_id] INT
);

CREATE TABLE [subsidiecomponent] (
    [subsidiecomponent_id] INT PRIMARY KEY,
    [gereserveerd_bedrag] DECIMAL(10,2),
    [heeft_kostenplaats_id] INT,
    [toegekend_bedrag] DECIMAL(10,2)
);

CREATE TABLE [subsidie] (
    [subsidie_id] INT PRIMARY KEY,
    [accountantscontrole] BIT,
    [co_financiering] DECIMAL(10,2),
    [datum_behandeltermijn] DATE,
    [datum_bewaartermijn] DATE,
    [datum_einde] DATE,
    [datum_start] DATE,
    [datum_subsidievaststelling] DATE,
    [datum_verzending_eindeafrekening] DATE,
    [deadline_indiening] DATE,
    [doelstelling] NVARCHAR(200),
    [gaat_over_subsidieprogramma_id] INT,
    [gerealiseerde_projectkosten] DECIMAL(10,2),
    [heeft_kostenplaats_id] INT,
    [hoogte_subsidie] DECIMAL(10,2),
    [niveau] NVARCHAR(255),
    [onderwerp] NVARCHAR(200),
    [ontvangen_bedrag] DECIMAL(10,2),
    [opmerkingen] NVARCHAR(MAX),
    [opmerkingen_voorschotten] NVARCHAR(MAX),
    [prestatiesubsidie] BIT,
    [social_return_bedrag] DECIMAL(10,2),
    [social_return_nagekomen] BIT,
    [social_return_verplichting] BIT,
    [status] NVARCHAR(80),
    [subsidiebedrag] DECIMAL(10,2),
    [subsidiesoort] NVARCHAR(80),
    [subsidievaststelling_bedrag] DECIMAL(10,2),
    [uitgaande_subsidie] BIT,
    [verantwoorden_op] DATE
);

CREATE TABLE [betaalmoment] (
    [betaalmoment_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [datum] DATE,
    [heeft_subsidiecomponent_id] INT,
    [voorschot] BIT
);

ALTER TABLE [mutatie] ADD CONSTRAINT fk_mutatie_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 11271)

ALTER TABLE [subsidiecomponent] ADD CONSTRAINT fk_subsidiecomponent_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 1, Connector_ID: 11379)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_gaat_over FOREIGN KEY ([gaat_over_subsidieprogramma_id]) REFERENCES [subsidieprogramma] ([subsidieprogramma_id]);
-- gaat_over (0..1 to 1..*, Connector_ID: 11381)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 0..1, Connector_ID: 11388)

ALTER TABLE [betaalmoment] ADD CONSTRAINT fk_betaalmoment_heeft FOREIGN KEY ([heeft_subsidiecomponent_id]) REFERENCES [subsidiecomponent] ([subsidiecomponent_id]);
-- heeft (1 to 1..*, Connector_ID: 11396)

