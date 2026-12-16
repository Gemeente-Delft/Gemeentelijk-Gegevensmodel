CREATE TABLE [buurt] (
    [buurt_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [code] NVARCHAR(2),
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [ligt_in_wijk_id] INT,
    [naam] NVARCHAR(40),
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [gemeente] (
    [gemeente_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [gemeentecode] NVARCHAR(4),
    [gemeentenaam] NVARCHAR(80),
    [gemeentenaam_nen] NVARCHAR(24),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [versie] INT
);

CREATE TABLE [kp_gmnt_is_ovrggn_in] (
    [kp_gmnt_is_ovrggn_in_id] INT PRIMARY KEY,
    [is_overgegaan_in_1_id] INT,
    [is_overgegaan_in_2_id] INT
);

CREATE TABLE [wijk] (
    [wijk_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [ligt_in_woonplaats_id] INT,
    [status] NVARCHAR(255),
    [versie] INT,
    [wijkcode] NVARCHAR(2),
    [wijknaam] NVARCHAR(40)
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
    [ligt_in_gemeente_id] INT,
    [status] NVARCHAR(255),
    [tijdstip_actief] DATETIME2,
    [tijdstip_registratie] DATETIME2,
    [versie] INT,
    [voorkomen] DATE,
    [woonplaatsnaam] NVARCHAR(80),
    [woonplaatsnaam_nen] NVARCHAR(24)
);

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY ([is_overgegaan_in_1_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY ([is_overgegaan_in_2_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [wijk] ADD CONSTRAINT fk_wijk_ligt_in FOREIGN KEY ([ligt_in_woonplaats_id]) REFERENCES [woonplaats] ([woonplaats_id]);
-- ligt_in (1..* to 1, Connector_ID: 11097)

ALTER TABLE [woonplaats] ADD CONSTRAINT fk_woonplaats_ligt_in FOREIGN KEY ([ligt_in_gemeente_id]) REFERENCES [gemeente] ([gemeente_id]);
-- ligt_in (1..* to 1.., Connector_ID: 11120)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY ([ligt_in_wijk_id]) REFERENCES [wijk] ([wijk_id]);
-- ligt_in (1..* to 1, Connector_ID: 11126)

