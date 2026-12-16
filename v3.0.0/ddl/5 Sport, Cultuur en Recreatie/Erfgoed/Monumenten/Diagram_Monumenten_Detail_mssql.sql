CREATE TABLE [ambacht] (
    [ambacht_id] INT PRIMARY KEY,
    [ambachtsoort] NVARCHAR(300),
    [jaar_ambacht_tot] INT,
    [jaar_ambacht_vanaf] INT
);

CREATE TABLE [bouwactiviteit] (
    [bouwactiviteit_id] INT PRIMARY KEY,
    [bouwjaarklasse] NVARCHAR(80),
    [bouwjaar_tot] INT,
    [bouwjaar_van] INT,
    [indicatie] NVARCHAR(8),
    [omschrijving] NVARCHAR(300)
);

CREATE TABLE [bouwstijl] (
    [bouwstijl_id] INT PRIMARY KEY,
    [hoofdstijl] NVARCHAR(200),
    [substijl] NVARCHAR(200),
    [toelichting] NVARCHAR(MAX),
    [zuiverheid] NVARCHAR(200)
);

CREATE TABLE [bouwtype] (
    [bouwtype_id] INT PRIMARY KEY,
    [hoofdcategorie] NVARCHAR(200),
    [subcategorie] NVARCHAR(200),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [oorspronkelijke_functie] (
    [oorspronkelijke_functie_id] INT PRIMARY KEY,
    [functie] NVARCHAR(200),
    [functiesoort] NVARCHAR(200),
    [hoofdcategorie] NVARCHAR(200),
    [hoofdfunctie] BIT,
    [subcategorie] NVARCHAR(200),
    [toelichting] NVARCHAR(MAX),
    [verbijzondering] NVARCHAR(200)
);

CREATE TABLE [type_monument_enum] (
    [type_monument_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [type_monument_enum] ([type_monument_enum_id], value) VALUES
    (1, 'GEMEENTELIJKMONUMENT'),
    (2, 'RIJKSMONUMENT');

CREATE TABLE [beschermde_status] (
    [beschermde_status_id] INT PRIMARY KEY,
    [bronnen] NVARCHAR(400),
    [complex] NVARCHAR(200),
    [datum_inschrijving_register] DATE,
    [gemeentelijk_monument_code] NVARCHAR(80),
    [gezichtscode] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [opmerkingen] NVARCHAR(MAX),
    [rijksmonumentcode] NVARCHAR(80),
    [type_enum_id] INT
);

CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [documentatie_beschermde_status_id] INT,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [foto] (
    [foto_id] INT PRIMARY KEY,
    [bestandsgrootte] INT,
    [bestandsnaam] NVARCHAR(200),
    [bestandstype] NVARCHAR(80),
    [datumtijd] DATETIME2,
    [locatie] GEOMETRY,
    [monument_fotos_beschermde_status_id] INT,
    [pixels_x] INT,
    [pixels_y] INT
);

CREATE TABLE [kp_bschrmd_stts_ambcht] (
    [kp_bschrmd_stts_ambcht_id] INT PRIMARY KEY,
    [beschermde_status_id] INT,
    [ambacht_id] INT
);

CREATE TABLE [kp_bschrmd_stts_bwctvtt] (
    [kp_bschrmd_stts_bwctvtt_id] INT PRIMARY KEY,
    [beschermde_status_id] INT,
    [bouwactiviteit_id] INT
);

CREATE TABLE [kp_bschrmd_stts_bwstjl] (
    [kp_bschrmd_stts_bwstjl_id] INT PRIMARY KEY,
    [beschermde_status_id] INT,
    [bouwstijl_id] INT
);

CREATE TABLE [kp_bschrmd_stts_bwtyp] (
    [kp_bschrmd_stts_bwtyp_id] INT PRIMARY KEY,
    [beschermde_status_id] INT,
    [bouwtype_id] INT
);

CREATE TABLE [kp_bschrmd_stts_orsprnkljkfnct] (
    [kp_bschrmd_stts_orsprnkljkfnct_id] INT PRIMARY KEY,
    [beschermde_status_id] INT,
    [oorspronkelijke_functie_id] INT
);

ALTER TABLE [kp_bschrmd_stts_orsprnkljkfnct] ADD CONSTRAINT fk_kp_bschrmd_stts_orsprnkljkfnct_1 FOREIGN KEY ([beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- beschermde_status (many-to-many junction, Connector_ID: 12073)

ALTER TABLE [kp_bschrmd_stts_orsprnkljkfnct] ADD CONSTRAINT fk_kp_bschrmd_stts_orsprnkljkfnct_2 FOREIGN KEY ([oorspronkelijke_functie_id]) REFERENCES [oorspronkelijke_functie] ([oorspronkelijke_functie_id]);
-- oorspronkelijke_functie (many-to-many junction, Connector_ID: 12073)

ALTER TABLE [kp_bschrmd_stts_bwtyp] ADD CONSTRAINT fk_kp_bschrmd_stts_bwtyp_1 FOREIGN KEY ([beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- beschermde_status (many-to-many junction, Connector_ID: 12075)

ALTER TABLE [kp_bschrmd_stts_bwtyp] ADD CONSTRAINT fk_kp_bschrmd_stts_bwtyp_2 FOREIGN KEY ([bouwtype_id]) REFERENCES [bouwtype] ([bouwtype_id]);
-- bouwtype (many-to-many junction, Connector_ID: 12075)

ALTER TABLE [kp_bschrmd_stts_bwctvtt] ADD CONSTRAINT fk_kp_bschrmd_stts_bwctvtt_1 FOREIGN KEY ([beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- beschermde_status (many-to-many junction, Connector_ID: 12077)

ALTER TABLE [kp_bschrmd_stts_bwctvtt] ADD CONSTRAINT fk_kp_bschrmd_stts_bwctvtt_2 FOREIGN KEY ([bouwactiviteit_id]) REFERENCES [bouwactiviteit] ([bouwactiviteit_id]);
-- bouwactiviteit (many-to-many junction, Connector_ID: 12077)

ALTER TABLE [kp_bschrmd_stts_bwstjl] ADD CONSTRAINT fk_kp_bschrmd_stts_bwstjl_1 FOREIGN KEY ([beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- beschermde_status (many-to-many junction, Connector_ID: 12081)

ALTER TABLE [kp_bschrmd_stts_bwstjl] ADD CONSTRAINT fk_kp_bschrmd_stts_bwstjl_2 FOREIGN KEY ([bouwstijl_id]) REFERENCES [bouwstijl] ([bouwstijl_id]);
-- bouwstijl (many-to-many junction, Connector_ID: 12081)

ALTER TABLE [kp_bschrmd_stts_ambcht] ADD CONSTRAINT fk_kp_bschrmd_stts_ambcht_1 FOREIGN KEY ([beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- beschermde_status (many-to-many junction, Connector_ID: 12082)

ALTER TABLE [kp_bschrmd_stts_ambcht] ADD CONSTRAINT fk_kp_bschrmd_stts_ambcht_2 FOREIGN KEY ([ambacht_id]) REFERENCES [ambacht] ([ambacht_id]);
-- ambacht (many-to-many junction, Connector_ID: 12082)

ALTER TABLE [document] ADD CONSTRAINT fk_document_documentatie FOREIGN KEY ([documentatie_beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- documentatie (0..1 to 0..*, Connector_ID: 10894)

ALTER TABLE [foto] ADD CONSTRAINT fk_foto_monument_fotos FOREIGN KEY ([monument_fotos_beschermde_status_id]) REFERENCES [beschermde_status] ([beschermde_status_id]);
-- monument_fotos (1 to 0..*, Connector_ID: 12080)

ALTER TABLE [beschermde_status] ADD CONSTRAINT fk_beschermde_status_type_enum_id FOREIGN KEY ([type_enum_id]) REFERENCES [type_monument_enum] ([type_monument_enum_id]);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

