CREATE TABLE [applicatie] (
    [applicatie_id] INT PRIMARY KEY,
    [applicatie_url] NVARCHAR(255),
    [beheerstatus] INT,
    [beleidsdomein] NVARCHAR(255),
    [categorie] NVARCHAR(255),
    [guid] NVARCHAR(36),
    [naam] NVARCHAR(255),
    [omschrijving] NVARCHAR(MAX),
    [packagingstatus] INT
);

CREATE TABLE [classificatie] (
    [classificatie_id] INT PRIMARY KEY,
    [bevat_persoonsgegevens] BIT,
    [gerelateerd_persoonsgegevens] NVARCHAR(200)
);

CREATE TABLE [datatype] (
    [datatype_id] INT PRIMARY KEY,
    [datum_opname] DATE,
    [definitie] NVARCHAR(MAX),
    [domein] NVARCHAR(255),
    [ea_guid] NVARCHAR(36),
    [herkomst] NVARCHAR(255),
    [kardinaliteit] NVARCHAR(40),
    [lengte] NVARCHAR(40),
    [naam] NVARCHAR(255),
    [patroon] NVARCHAR(40),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [externe_bron] (
    [externe_bron_id] INT PRIMARY KEY,
    [guid] NVARCHAR(36),
    [naam] NVARCHAR(255)
);

CREATE TABLE [generalisatie] (
    [generalisatie_id] INT PRIMARY KEY,
    [datum_opname] DATE,
    [definitie] NVARCHAR(MAX),
    [ea_guid] NVARCHAR(36),
    [herkomst] NVARCHAR(255),
    [herkomst_definitie] NVARCHAR(255),
    [indicatie_materiele_historie] BIT,
    [naam] NVARCHAR(255),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [objecttype] (
    [objecttype_id] INT PRIMARY KEY,
    [datum_opname] DATE,
    [definitie] NVARCHAR(MAX),
    [ea_guid] NVARCHAR(36),
    [generalisatie_id] INT,
    [herkomst] NVARCHAR(255),
    [herkomst_definitie] NVARCHAR(255),
    [indicatie_abstract] BIT,
    [kwaliteit] NVARCHAR(255),
    [naam] NVARCHAR(255),
    [populatie] NVARCHAR(MAX),
    [stereotype] NVARCHAR(255),
    [toelichting] NVARCHAR(MAX),
    [unieke_aanduiding] NVARCHAR(255)
);

CREATE TABLE [attribuutsoort] (
    [attribuutsoort_id] INT PRIMARY KEY,
    [authentiek] BIT,
    [bezit_objecttype_id] INT,
    [datum_opname] DATE,
    [definitie] NVARCHAR(MAX),
    [domein] NVARCHAR(80),
    [ea_guid] NVARCHAR(36),
    [heeft_datatype_id] INT,
    [herkomst] NVARCHAR(80),
    [herkomst_definitie] NVARCHAR(80),
    [identificerend] BIT,
    [indicatie_afleidbaar] BIT,
    [indicatie_materiele_historie] BIT,
    [kardinaliteit] NVARCHAR(40),
    [lengte] NVARCHAR(40),
    [mogelijk_geen_waarde] BIT,
    [naam] NVARCHAR(80),
    [patroon] NVARCHAR(40),
    [precisie] INT,
    [stereotype] NVARCHAR(40),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [gegeven] (
    [gegeven_id] INT PRIMARY KEY,
    [alias] NVARCHAR(255),
    [bevat_applicatie_id] INT,
    [ea_guid] NVARCHAR(36),
    [gedefinieerd_door_objecttype_id] INT,
    [levert_externe_bron_id] INT,
    [naam] NVARCHAR(255),
    [stereotype] NVARCHAR(255),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [relatiesoort] (
    [relatiesoort_id] INT PRIMARY KEY,
    [authentiek] BIT,
    [bezit_objecttype_id] INT,
    [datum_opname] DATE,
    [definitie] NVARCHAR(MAX),
    [ea_guid] NVARCHAR(36),
    [gerelateerd_objecttype_objecttype_id] INT,
    [herkomst] NVARCHAR(80),
    [herkomst_definitie] NVARCHAR(80),
    [indicatie_afleidbaar] BIT,
    [indicatie_materiele_historie] BIT,
    [kardinaliteit] NVARCHAR(40),
    [mogelijk_geen_waarde] BIT,
    [naam] NVARCHAR(80),
    [toelichting] NVARCHAR(MAX),
    [unidirectioneel] NVARCHAR(40)
);

CREATE TABLE [kp_ggvn_clssfct] (
    [kp_ggvn_clssfct_id] INT PRIMARY KEY,
    [gegeven_id] INT,
    [classificatie_id] INT
);

ALTER TABLE [kp_ggvn_clssfct] ADD CONSTRAINT fk_kp_ggvn_clssfct_1 FOREIGN KEY ([gegeven_id]) REFERENCES [gegeven] ([gegeven_id]);
-- gegeven (many-to-many junction, Connector_ID: 11427)

ALTER TABLE [kp_ggvn_clssfct] ADD CONSTRAINT fk_kp_ggvn_clssfct_2 FOREIGN KEY ([classificatie_id]) REFERENCES [classificatie] ([classificatie_id]);
-- classificatie (many-to-many junction, Connector_ID: 11427)

ALTER TABLE [relatiesoort] ADD CONSTRAINT fk_relatiesoort_gerelateerd_objecttype FOREIGN KEY ([gerelateerd_objecttype_objecttype_id]) REFERENCES [objecttype] ([objecttype_id]);
-- gerelateerd_objecttype (0..* to 1, Connector_ID: 11404)

ALTER TABLE [relatiesoort] ADD CONSTRAINT fk_relatiesoort_bezit FOREIGN KEY ([bezit_objecttype_id]) REFERENCES [objecttype] ([objecttype_id]);
-- bezit (1 to 0..*, Connector_ID: 11405)

ALTER TABLE [objecttype] ADD CONSTRAINT fk_objecttype_generalisatie FOREIGN KEY ([generalisatie_id]) REFERENCES [generalisatie] ([generalisatie_id]);
-- unnamed (1 to 0..1, Connector_ID: 11414)

ALTER TABLE [gegeven] ADD CONSTRAINT fk_gegeven_gedefinieerd_door FOREIGN KEY ([gedefinieerd_door_objecttype_id]) REFERENCES [objecttype] ([objecttype_id]);
-- gedefinieerd_door (0..* to 0..1, Connector_ID: 11415)

ALTER TABLE [gegeven] ADD CONSTRAINT fk_gegeven_levert FOREIGN KEY ([levert_externe_bron_id]) REFERENCES [externe_bron] ([externe_bron_id]);
-- levert (0..1 to 0..*, Connector_ID: 11417)

ALTER TABLE [attribuutsoort] ADD CONSTRAINT fk_attribuutsoort_bezit FOREIGN KEY ([bezit_objecttype_id]) REFERENCES [objecttype] ([objecttype_id]);
-- bezit (0..1 to 0..*, Connector_ID: 11428)

ALTER TABLE [attribuutsoort] ADD CONSTRAINT fk_attribuutsoort_heeft FOREIGN KEY ([heeft_datatype_id]) REFERENCES [datatype] ([datatype_id]);
-- heeft (0..* to 0..1, Connector_ID: 11429)

ALTER TABLE [gegeven] ADD CONSTRAINT fk_gegeven_bevat FOREIGN KEY ([bevat_applicatie_id]) REFERENCES [applicatie] ([applicatie_id]);
-- bevat (0..1 to 0..*, Connector_ID: 11433)

