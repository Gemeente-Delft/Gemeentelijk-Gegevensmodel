CREATE TABLE [correspondentieadres_buitenland] (
    [correspondentieadres_buitenland_id] INT PRIMARY KEY,
    [adres_buitenland1] NVARCHAR(35),
    [adres_buitenland2] NVARCHAR(35),
    [adres_buitenland3] NVARCHAR(35),
    [adres_buitenland4] NVARCHAR(35),
    [adres_buitenland5] NVARCHAR(35),
    [adres_buitenland6] NVARCHAR(35),
    [land_correspondentieadres] NVARCHAR(255)
);

CREATE TABLE [rekeningnummer] (
    [rekeningnummer_id] INT PRIMARY KEY,
    [bic] NVARCHAR(11),
    [iban] NVARCHAR(34)
);

CREATE TABLE [verblijf_buitenland] (
    [verblijf_buitenland_id] INT PRIMARY KEY,
    [adresregel_buitenland1] NVARCHAR(35),
    [adresregel_buitenland2] NVARCHAR(35),
    [adresregel_buitenland3] NVARCHAR(35),
    [adresregel_buitenland4] NVARCHAR(35),
    [adresregel_buitenland5] NVARCHAR(35),
    [adresregel_buitenland6] NVARCHAR(35),
    [land_of_gebied_verblijfadres] NVARCHAR(255)
);

CREATE TABLE [woonplaats] (
    [woonplaats_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [eind_registratie] DATETIME2,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [status] NVARCHAR(255),
    [tijdstip_actief] DATETIME2,
    [tijdstip_registratie] DATETIME2,
    [versie] INT,
    [voorkomen] DATE,
    [woonplaatsnaam] NVARCHAR(80),
    [woonplaatsnaam_nen] NVARCHAR(24)
);

CREATE TABLE [woz_object] (
    [woz_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_woz_object] DATE,
    [datum_einde_geldigheid_woz_object] DATE,
    [datum_waardepeiling] DATE,
    [gebruikscode] NVARCHAR(255),
    [geometrie_woz_object] GEOMETRY,
    [grondoppervlakte] BIGINT,
    [soortobjectcode] NVARCHAR(255),
    [status_woz_object] NVARCHAR(255),
    [vastgestelde_waarde] BIGINT,
    [woz_objectnummer] NVARCHAR(12)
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
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [ligt_in_woonplaats_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [postadres] (
    [postadres_id] INT PRIMARY KEY,
    [heeft_als_correspondentieadres_postadres_in_woonplaats_id] INT,
    [postadres_type] NVARCHAR(255),
    [postbus_of_antwoordnummer] INT,
    [postcode_postadres] NVARCHAR(6)
);

ALTER TABLE [postadres] ADD CONSTRAINT fk_postadres_heeft_als_correspondentieadres_postadres_in FOREIGN KEY ([heeft_als_correspondentieadres_postadres_in_woonplaats_id]) REFERENCES [woonplaats] ([woonplaats_id]);
-- heeft_als_correspondentieadres_postadres_in (0..* to 1, Connector_ID: 11095)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY ([ligt_in_woonplaats_id]) REFERENCES [woonplaats] ([woonplaats_id]);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

