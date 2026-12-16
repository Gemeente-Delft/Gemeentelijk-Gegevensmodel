CREATE TABLE [huishouden] (
    [huishouden_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_huishouden] CHAR(8),
    [datum_einde_geldigheid_huishouden] CHAR(8),
    [huishoudengrootte] INT,
    [huishoudennummer] BIGINT,
    [huishoudensoort] INT
);

CREATE TABLE [ingezetene] (
    [ingezetene_id] INT PRIMARY KEY,
    [aanduiding_europees_kiesrecht] BIT,
    [aanduiding_uitgesloten_kiesrecht] BIT,
    [datum_verkrijging_verblijfstitel] DATE,
    [datum_verlies_verblijfstitel] DATE,
    [indicatie_blokkering] NVARCHAR(1),
    [indicatie_curateleregister] NVARCHAR(1),
    [indicatie_gezag_minderjarige] NVARCHAR(1)
);

CREATE TABLE [object] (
    [object_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [domein] NVARCHAR(200),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(50),
    [indicatie_risico] BIT,
    [is_huishouden_id] INT,
    [is_ingezetene_id] INT,
    [kadastrale_aanduiding] NVARCHAR(30),
    [naam] NVARCHAR(200),
    [objecttype] NVARCHAR(3),
    [toelichting] NVARCHAR(MAX)
);

ALTER TABLE [object] ADD CONSTRAINT fk_object_is FOREIGN KEY ([is_ingezetene_id]) REFERENCES [ingezetene] ([ingezetene_id]);
-- IS (0..1 to 1, Connector_ID: 11037)

ALTER TABLE [object] ADD CONSTRAINT fk_object_is_2 FOREIGN KEY ([is_huishouden_id]) REFERENCES [huishouden] ([huishouden_id]);
-- IS (0..1 to 1, Connector_ID: 11042)

