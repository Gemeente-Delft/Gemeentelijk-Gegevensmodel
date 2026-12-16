CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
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

CREATE TABLE [categorie] (
    [categorie_id] INT PRIMARY KEY,
    [code] INT,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [containertype] (
    [containertype_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [fractie] (
    [fractie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [locatie] (
    [locatie_id] INT PRIMARY KEY,
    [adresaanduiding] NVARCHAR(255),
    [locatiecode] NVARCHAR(40),
    [locatie_punt] GEOMETRY
);

CREATE TABLE [melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [24uurs] BIT,
    [betreft_containertype_id] INT,
    [betreft_fractie_id] INT,
    [betreft_locatie_id] INT,
    [datumtijd] DATETIME2,
    [hoofdcategorie_categorie_id] INT,
    [illegaal] BIT,
    [meldingnummer] NVARCHAR(40),
    [omschrijving] NVARCHAR(MAX),
    [subcategorie_categorie_id] INT
);

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_betreft FOREIGN KEY ([betreft_locatie_id]) REFERENCES [locatie] ([locatie_id]);
-- betreft (0..* to 1, Connector_ID: 11609)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_betreft_2 FOREIGN KEY ([betreft_fractie_id]) REFERENCES [fractie] ([fractie_id]);
-- betreft (0..* to 0..1, Connector_ID: 11615)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_betreft_3 FOREIGN KEY ([betreft_containertype_id]) REFERENCES [containertype] ([containertype_id]);
-- betreft (0..* to 0..1, Connector_ID: 11616)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_subcategorie FOREIGN KEY ([subcategorie_categorie_id]) REFERENCES [categorie] ([categorie_id]);
-- subcategorie (0..* to 1, Connector_ID: 11623)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_hoofdcategorie FOREIGN KEY ([hoofdcategorie_categorie_id]) REFERENCES [categorie] ([categorie_id]);
-- hoofdcategorie (0..* to 1, Connector_ID: 11624)

