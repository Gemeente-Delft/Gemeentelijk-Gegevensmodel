CREATE TABLE [nummeraanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [einde_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [adresaanduiding] (
    [adresaanduiding_id] INT PRIMARY KEY,
    [bagid] NVARCHAR(255),
    [gemeentenaam] NVARCHAR(80),
    [huisletter] INT,
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [postcode] NVARCHAR(6),
    [straatnaam] NVARCHAR(200),
    [verwijst_naar_nummeraanduiding_id] INT
);

ALTER TABLE [adresaanduiding] ADD CONSTRAINT fk_adresaanduiding_verwijst_naar FOREIGN KEY ([verwijst_naar_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- verwijst_naar (0..1 to 0..1, Connector_ID: 11128)

