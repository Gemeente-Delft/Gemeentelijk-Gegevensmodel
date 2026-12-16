CREATE TABLE [areaal] (
    [areaal_id] INT PRIMARY KEY,
    [geometrie] GEOMETRY
);

CREATE TABLE [schouwronde] (
    [schouwronde_id] INT PRIMARY KEY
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
    [status] NVARCHAR(255),
    [versie] INT,
    [wijkcode] NVARCHAR(2),
    [wijknaam] NVARCHAR(40)
);

CREATE TABLE [kp_arl_schwrnd] (
    [kp_arl_schwrnd_id] INT PRIMARY KEY,
    [areaal_id] INT,
    [schouwronde_id] INT
);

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

CREATE TABLE [kp_arl_wjk] (
    [kp_arl_wjk_id] INT PRIMARY KEY,
    [areaal_id] INT,
    [wijk_id] INT
);

CREATE TABLE [kp_arl_brt] (
    [kp_arl_brt_id] INT PRIMARY KEY,
    [areaal_id] INT,
    [buurt_id] INT
);

ALTER TABLE [kp_arl_schwrnd] ADD CONSTRAINT fk_kp_arl_schwrnd_1 FOREIGN KEY ([areaal_id]) REFERENCES [areaal] ([areaal_id]);
-- areaal (many-to-many junction, Connector_ID: 11534)

ALTER TABLE [kp_arl_schwrnd] ADD CONSTRAINT fk_kp_arl_schwrnd_2 FOREIGN KEY ([schouwronde_id]) REFERENCES [schouwronde] ([schouwronde_id]);
-- schouwronde (many-to-many junction, Connector_ID: 11534)

ALTER TABLE [kp_arl_wjk] ADD CONSTRAINT fk_kp_arl_wjk_1 FOREIGN KEY ([areaal_id]) REFERENCES [areaal] ([areaal_id]);
-- areaal (many-to-many junction, Connector_ID: 11537)

ALTER TABLE [kp_arl_wjk] ADD CONSTRAINT fk_kp_arl_wjk_2 FOREIGN KEY ([wijk_id]) REFERENCES [wijk] ([wijk_id]);
-- wijk (many-to-many junction, Connector_ID: 11537)

ALTER TABLE [kp_arl_brt] ADD CONSTRAINT fk_kp_arl_brt_1 FOREIGN KEY ([areaal_id]) REFERENCES [areaal] ([areaal_id]);
-- areaal (many-to-many junction, Connector_ID: 11538)

ALTER TABLE [kp_arl_brt] ADD CONSTRAINT fk_kp_arl_brt_2 FOREIGN KEY ([buurt_id]) REFERENCES [buurt] ([buurt_id]);
-- buurt (many-to-many junction, Connector_ID: 11538)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY ([ligt_in_wijk_id]) REFERENCES [wijk] ([wijk_id]);
-- ligt_in (1..* to 1, Connector_ID: 11126)

