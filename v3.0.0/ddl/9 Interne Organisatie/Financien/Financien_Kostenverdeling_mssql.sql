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

CREATE TABLE [verdeelsleutel] (
    [verdeelsleutel_id] INT PRIMARY KEY,
    [eenheid] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [verdeelkenmerk] (
    [verdeelkenmerk_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [heeft_verdeelkenmerk_kostenplaats_id] INT,
    [van_verdeelsleutel_verdeelsleutel_id] INT,
    [waarde] DECIMAL(12,4)
);

CREATE TABLE [verdeelregel] (
    [verdeelregel_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [omschrijving] NVARCHAR(MAX),
    [verdeelt_kosten_van_kostenplaats_id] INT,
    [volgens_verdeelsleutel_verdeelsleutel_id] INT
);

ALTER TABLE [verdeelkenmerk] ADD CONSTRAINT fk_verdeelkenmerk_heeft_verdeelkenmerk FOREIGN KEY ([heeft_verdeelkenmerk_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft_verdeelkenmerk (1 to 0..*, Connector_ID: 12316)

ALTER TABLE [verdeelkenmerk] ADD CONSTRAINT fk_verdeelkenmerk_van_verdeelsleutel FOREIGN KEY ([van_verdeelsleutel_verdeelsleutel_id]) REFERENCES [verdeelsleutel] ([verdeelsleutel_id]);
-- van_verdeelsleutel (0..* to 1, Connector_ID: 12317)

ALTER TABLE [verdeelregel] ADD CONSTRAINT fk_verdeelregel_verdeelt_kosten_van FOREIGN KEY ([verdeelt_kosten_van_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- verdeelt_kosten_van (0..* to 1, Connector_ID: 12318)

ALTER TABLE [verdeelregel] ADD CONSTRAINT fk_verdeelregel_volgens_verdeelsleutel FOREIGN KEY ([volgens_verdeelsleutel_verdeelsleutel_id]) REFERENCES [verdeelsleutel] ([verdeelsleutel_id]);
-- volgens_verdeelsleutel (0..* to 1, Connector_ID: 12319)

