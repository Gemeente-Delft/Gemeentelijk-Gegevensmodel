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

CREATE TABLE [beoordelingsoort_enum] (
    [beoordelingsoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [beoordelingsoort_enum] ([beoordelingsoort_enum_id], value) VALUES
    (1, 'NIET_OKE'),
    (2, 'NIET_RELEVANT'),
    (3, 'OKE');

CREATE TABLE [boa] (
    [boa_id] INT PRIMARY KEY
);

CREATE TABLE [object] (
    [object_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [domein] NVARCHAR(200),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(50),
    [indicatie_risico] BIT,
    [kadastrale_aanduiding] NVARCHAR(30),
    [naam] NVARCHAR(200),
    [objecttype] NVARCHAR(3),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [combibon] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [sanctie] NVARCHAR(250)
);

CREATE TABLE [fietsregistratie] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [gelabeld] BIT,
    [verwijderd] BIT
);

CREATE TABLE [waarneming] (
    [aanvraag_of_melding_id] INT PRIMARY KEY
);

CREATE TABLE [vth_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [activiteit] NVARCHAR(80),
    [beoordeling_enum_id] INT,
    [datum_seponering] DATE,
    [datumtijd_tot] DATETIME2,
    [geseponeerd] BIT,
    [locatie] GEOMETRY,
    [organisatieonderdeel] NVARCHAR(80),
    [overtredingscode] NVARCHAR(20),
    [overtredingsgroep] NVARCHAR(200),
    [referentienummer] NVARCHAR(80),
    [resultaat] NVARCHAR(80),
    [soort_vth_melding] NVARCHAR(80),
    [status] NVARCHAR(40),
    [straatnaam] NVARCHAR(250),
    [taaktype] NVARCHAR(80),
    [verbalisant_boa_id] INT,
    [zaaknummer] NVARCHAR(20)
);

CREATE TABLE [foto] (
    [foto_id] INT PRIMARY KEY,
    [bestandsgrootte] INT,
    [bestandsnaam] NVARCHAR(200),
    [bestandstype] NVARCHAR(80),
    [datumtijd] DATETIME2,
    [heeft_vth_melding_id] INT,
    [locatie] GEOMETRY,
    [pixels_x] INT,
    [pixels_y] INT
);

CREATE TABLE [kp_vth_mldng_objct] (
    [kp_vth_mldng_objct_id] INT PRIMARY KEY,
    [vth_melding_id] INT,
    [object_id] INT
);

ALTER TABLE [combibon] ADD CONSTRAINT fk_combibon_gen_vth_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [vth_melding] ([aanvraag_of_melding_id]);
-- Generalization to vth_melding

ALTER TABLE [fietsregistratie] ADD CONSTRAINT fk_fietsregistratie_gen_vth_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [vth_melding] ([aanvraag_of_melding_id]);
-- Generalization to vth_melding

ALTER TABLE [vth_melding] ADD CONSTRAINT fk_vth_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [waarneming] ADD CONSTRAINT fk_waarneming_gen_vth_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [vth_melding] ([aanvraag_of_melding_id]);
-- Generalization to vth_melding

ALTER TABLE [kp_vth_mldng_objct] ADD CONSTRAINT fk_kp_vth_mldng_objct_1 FOREIGN KEY ([vth_melding_id]) REFERENCES [vth_melding] ([aanvraag_of_melding_id]);
-- vth_melding (many-to-many junction, Connector_ID: 12230)

ALTER TABLE [kp_vth_mldng_objct] ADD CONSTRAINT fk_kp_vth_mldng_objct_2 FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- object (many-to-many junction, Connector_ID: 12230)

ALTER TABLE [foto] ADD CONSTRAINT fk_foto_heeft FOREIGN KEY ([heeft_vth_melding_id]) REFERENCES [vth_melding] ([aanvraag_of_melding_id]);
-- heeft (0..1 to 0..*, Connector_ID: 12231)

ALTER TABLE [vth_melding] ADD CONSTRAINT fk_vth_melding_verbalisant FOREIGN KEY ([verbalisant_boa_id]) REFERENCES [boa] ([boa_id]);
-- verbalisant (1 to 0..*, Connector_ID: 12259)

ALTER TABLE [vth_melding] ADD CONSTRAINT fk_vth_melding_beoordeling_enum_id FOREIGN KEY ([beoordeling_enum_id]) REFERENCES [beoordelingsoort_enum] ([beoordelingsoort_enum_id]);
-- beoordeling_enum_id (1 to 1, Connector_ID: enum_ref)

