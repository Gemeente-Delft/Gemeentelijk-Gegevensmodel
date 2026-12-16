CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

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
    [heeft_als_nevenadres_adresseerbaar_object_id] INT,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [overige_adresseerbaar_object_aanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [identificatiecode] NVARCHAR(255)
);

ALTER TABLE [overige_adresseerbaar_object_aanduiding] ADD CONSTRAINT fk_overige_adresseerbaar_object_aanduiding_gen_nummeraanduiding FOREIGN KEY ([nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- Generalization to nummeraanduiding

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

