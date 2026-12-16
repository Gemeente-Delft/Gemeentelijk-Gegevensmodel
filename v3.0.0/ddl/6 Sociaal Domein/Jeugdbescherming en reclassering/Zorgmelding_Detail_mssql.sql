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

CREATE TABLE [zorgmelding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [nadere_omschrijving] NVARCHAR(MAX),
    [omschrijving] NVARCHAR(MAX),
    [terugkoppeling_gewenst] BIT,
    [verzoek] NVARCHAR(255),
    [zorgmeldingsoort] INT
);

CREATE TABLE [zorgelijke_situatie] (
    [zorgelijke_situatie_id] INT PRIMARY KEY,
    [naar_aanleiding_van_zorgmelding_id] INT,
    [nadere_omschrijving] NVARCHAR(MAX),
    [sitiuatieschets] NVARCHAR(MAX)
);

CREATE TABLE [incident] (
    [incident_id] INT PRIMARY KEY,
    [berust_op_zorgelijke_situatie_id] INT,
    [datum_tijd_tot] DATETIME2,
    [datumtijd_vanaf] DATETIME2,
    [locatie] GEOMETRY,
    [omschrijving] NVARCHAR(MAX),
    [soort] NVARCHAR(255),
    [toelichting] NVARCHAR(MAX)
);

ALTER TABLE [zorgmelding] ADD CONSTRAINT fk_zorgmelding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [zorgelijke_situatie] ADD CONSTRAINT fk_zorgelijke_situatie_naar_aanleiding_van FOREIGN KEY ([naar_aanleiding_van_zorgmelding_id]) REFERENCES [zorgmelding] ([aanvraag_of_melding_id]);
-- naar_aanleiding_van (1 to 1..*, Connector_ID: 11800)

ALTER TABLE [incident] ADD CONSTRAINT fk_incident_berust_op FOREIGN KEY ([berust_op_zorgelijke_situatie_id]) REFERENCES [zorgelijke_situatie] ([zorgelijke_situatie_id]);
-- berust_op (1 to 0..*, Connector_ID: 11801)

