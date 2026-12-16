CREATE TABLE [depot] (
    [depot_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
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

CREATE TABLE [uitgever] (
    [uitgever_id] INT PRIMARY KEY
);

CREATE TABLE [stelling] (
    [stelling_id] INT PRIMARY KEY,
    [heeft_depot_id] INT,
    [stellingnummer] NVARCHAR(20)
);

CREATE TABLE [kast] (
    [kast_id] INT PRIMARY KEY,
    [heeft_stelling_id] INT,
    [kastnummer] NVARCHAR(20)
);

CREATE TABLE [plank] (
    [plank_id] INT PRIMARY KEY,
    [heeft_kast_id] INT,
    [planknummer] NVARCHAR(20)
);

CREATE TABLE [vindplaats] (
    [vindplaats_id] INT PRIMARY KEY,
    [is_te_vinden_in_depot_id] INT,
    [is_te_vinden_in_kast_id] INT,
    [is_te_vinden_in_plank_id] INT,
    [is_te_vinden_in_stelling_id] INT
);

CREATE TABLE [archiefstuk] (
    [document_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [heeft_uitgever_id] INT,
    [heeft_vindplaats_id] INT,
    [inventarisnummer] NVARCHAR(20),
    [omvang] NVARCHAR(40),
    [openbaarheidsbeperking] BIT,
    [trefwoorden] NVARCHAR(200),
    [uiterlijke_vorm] NVARCHAR(40)
);

CREATE TABLE [digitaal_bestand] (
    [digitaal_bestand_id] INT PRIMARY KEY,
    [blob] VARBINARY(MAX),
    [heeft_archiefstuk_id] INT,
    [mimetype] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_gen_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- Generalization to document

ALTER TABLE [vindplaats] ADD CONSTRAINT fk_vindplaats_is_te_vinden_in FOREIGN KEY ([is_te_vinden_in_stelling_id]) REFERENCES [stelling] ([stelling_id]);
-- is_te_vinden_in (0..* to 0..1, Connector_ID: 12090)

ALTER TABLE [vindplaats] ADD CONSTRAINT fk_vindplaats_is_te_vinden_in_2 FOREIGN KEY ([is_te_vinden_in_plank_id]) REFERENCES [plank] ([plank_id]);
-- is_te_vinden_in (0..* to 1, Connector_ID: 12092)

ALTER TABLE [kast] ADD CONSTRAINT fk_kast_heeft FOREIGN KEY ([heeft_stelling_id]) REFERENCES [stelling] ([stelling_id]);
-- heeft (1 to 0..*, Connector_ID: 12093)

ALTER TABLE [vindplaats] ADD CONSTRAINT fk_vindplaats_is_te_vinden_in_3 FOREIGN KEY ([is_te_vinden_in_kast_id]) REFERENCES [kast] ([kast_id]);
-- is_te_vinden_in (0..* to 1, Connector_ID: 12094)

ALTER TABLE [plank] ADD CONSTRAINT fk_plank_heeft FOREIGN KEY ([heeft_kast_id]) REFERENCES [kast] ([kast_id]);
-- heeft (0..1 to 0..*, Connector_ID: 12095)

ALTER TABLE [vindplaats] ADD CONSTRAINT fk_vindplaats_is_te_vinden_in_4 FOREIGN KEY ([is_te_vinden_in_depot_id]) REFERENCES [depot] ([depot_id]);
-- is_te_vinden_in (0..* to 1, Connector_ID: 12098)

ALTER TABLE [stelling] ADD CONSTRAINT fk_stelling_heeft FOREIGN KEY ([heeft_depot_id]) REFERENCES [depot] ([depot_id]);
-- heeft (1 to 0..*, Connector_ID: 12099)

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_heeft FOREIGN KEY ([heeft_vindplaats_id]) REFERENCES [vindplaats] ([vindplaats_id]);
-- heeft (0..* to 1, Connector_ID: 12106)

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_heeft_2 FOREIGN KEY ([heeft_uitgever_id]) REFERENCES [uitgever] ([uitgever_id]);
-- heeft (0..* to 0..1, Connector_ID: 12107)

ALTER TABLE [digitaal_bestand] ADD CONSTRAINT fk_digitaal_bestand_heeft FOREIGN KEY ([heeft_archiefstuk_id]) REFERENCES [archiefstuk] ([document_id]);
-- heeft (1 to 0..*, Connector_ID: 12108)

