CREATE TABLE [aantal_gehinderden_enum] (
    [aantal_gehinderden_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [aantal_gehinderden_enum] ([aantal_gehinderden_enum_id], value) VALUES
    (1, '100_000_TOT_1_000_000'),
    (2, '10_000_TOT_100_000'),
    (3, '1_000_TOT_10_000'),
    (4, 'MEER_DAN_1_000_000'),
    (5, 'MINDER_DAN_1000');

CREATE TABLE [hindercategorie_enum] (
    [hindercategorie_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [hindercategorie_enum] ([hindercategorie_enum_id], value) VALUES
    (1, 'A'),
    (2, 'B'),
    (3, 'C'),
    (4, 'D'),
    (5, 'E');

CREATE TABLE [hinderklasse_enum] (
    [hinderklasse_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [hinderklasse_enum] ([hinderklasse_enum_id], value) VALUES
    (1, 'KLASSE_0_GEEN_HINDER'),
    (2, 'KLASSE_1_KLEINE_HINDER'),
    (3, 'KLASSE_2_MATIGE_HINDER'),
    (4, 'KLASSE_3_GROTE_HINDER'),
    (5, 'KLASSE_4_ZEER_GROTE_HINDER');

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [stremmingstatus_enum] (
    [stremmingstatus_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [stremmingstatus_enum] ([stremmingstatus_enum_id], value) VALUES
    (1, 'AANGEMELD'),
    (2, 'AFGEROND'),
    (3, 'GEPULBLICEERD'),
    (4, 'IN_UITVOERING'),
    (5, 'PLAN_AFHANDELEN');

CREATE TABLE [wegdeel] (
    [wegdeel_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_wegdeel] DATE,
    [datum_einde_geldigheid_wegdeel] DATE,
    [functie_wegdeel] NVARCHAR(255),
    [fysiek_voorkomen_wegdeel] NVARCHAR(255),
    [geometrie_wegdeel] GEOMETRY,
    [identificatie_wegdeel] NVARCHAR(255),
    [kruinlijngeometrie_wegdeel] GEOMETRY,
    [lod0_geometrie_wegdeel] GEOMETRY,
    [plus_functie_wegdeel] NVARCHAR(255),
    [plus_fysiek_voorkomen_wegdeel] NVARCHAR(255),
    [relatieve_hoogteligging_wegdeel] INT,
    [status_wegdeel] NVARCHAR(255),
    [wegdeel_op_talud] BIT
);

CREATE TABLE [stremming] (
    [stremming_id] INT PRIMARY KEY,
    [aantalgehinderden_enum_id] INT,
    [datum_aanmelding] DATETIME2,
    [datum_einde] DATETIME2,
    [datum_start] DATETIME2,
    [datum_wijziging] DATETIME2,
    [delen_toegestaan] BIT,
    [geschikt_voor_publicatie] BIT,
    [gewijzigd_door_medewerker_id] INT,
    [hinderklasse_enum_id] INT,
    [ingevoerd_door_medewerker_id] INT,
    [locatie] GEOMETRY,
    [naam] NVARCHAR(250),
    [status_enum_id] INT
);

CREATE TABLE [kp_strmmng_wgdl] (
    [kp_strmmng_wgdl_id] INT PRIMARY KEY,
    [stremming_id] INT,
    [wegdeel_id] INT
);

ALTER TABLE [kp_strmmng_wgdl] ADD CONSTRAINT fk_kp_strmmng_wgdl_1 FOREIGN KEY ([stremming_id]) REFERENCES [stremming] ([stremming_id]);
-- stremming (many-to-many junction, Connector_ID: 12222)

ALTER TABLE [kp_strmmng_wgdl] ADD CONSTRAINT fk_kp_strmmng_wgdl_2 FOREIGN KEY ([wegdeel_id]) REFERENCES [wegdeel] ([wegdeel_id]);
-- wegdeel (many-to-many junction, Connector_ID: 12222)

ALTER TABLE [stremming] ADD CONSTRAINT fk_stremming_gewijzigd_door FOREIGN KEY ([gewijzigd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- gewijzigd_door (0..1 to 0..*, Connector_ID: 12220)

ALTER TABLE [stremming] ADD CONSTRAINT fk_stremming_ingevoerd_door FOREIGN KEY ([ingevoerd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- ingevoerd_door (1 to 0..*, Connector_ID: 12221)

ALTER TABLE [stremming] ADD CONSTRAINT fk_stremming_aantalgehinderden_enum_id FOREIGN KEY ([aantalgehinderden_enum_id]) REFERENCES [aantal_gehinderden_enum] ([aantal_gehinderden_enum_id]);
-- aantalgehinderden_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [stremming] ADD CONSTRAINT fk_stremming_hinderklasse_enum_id FOREIGN KEY ([hinderklasse_enum_id]) REFERENCES [hinderklasse_enum] ([hinderklasse_enum_id]);
-- hinderklasse_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [stremming] ADD CONSTRAINT fk_stremming_status_enum_id FOREIGN KEY ([status_enum_id]) REFERENCES [stremmingstatus_enum] ([stremmingstatus_enum_id]);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

