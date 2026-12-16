CREATE TABLE [kast] (
    [kast_id] INT PRIMARY KEY,
    [aantal_deuren] INT,
    [aantal_sloten] INT,
    [bag_code] NVARCHAR(36),
    [boven_of_ondergronds] NVARCHAR(255),
    [breedte] INT,
    [deurindeling] NVARCHAR(MAX),
    [ean_code] NVARCHAR(MAX),
    [hoogte] INT,
    [inbelgegevens] NVARCHAR(MAX),
    [jaar_onderhoud_uitgevoerd] INT,
    [kastinrichting] NVARCHAR(MAX),
    [laptopaansluiting] BIT,
    [lengte] INT,
    [mag_beplakt_worden] BIT,
    [meternummer] INT,
    [modelnaam] NVARCHAR(255),
    [oppervlaktebehandeling] NVARCHAR(255),
    [positie_deur] NVARCHAR(MAX),
    [productiejaar] INT,
    [richtingen] NVARCHAR(255),
    [serienummer] NVARCHAR(MAX),
    [sleutelnummer] NVARCHAR(MAX),
    [soort_kast] NVARCHAR(255),
    [telecomadres] NVARCHAR(36),
    [type_afwerking] NVARCHAR(255),
    [type_slot] NVARCHAR(255),
    [verfoppervlakte] INT
);

CREATE TABLE [kp_snsr_hft_dl] (
    [kp_snsr_hft_dl_id] INT PRIMARY KEY,
    [heeft_deel_1_id] INT,
    [heeft_deel_2_id] INT
);

CREATE TABLE [paal] (
    [paal_id] INT PRIMARY KEY,
    [botsklasse] NVARCHAR(255),
    [botsvriendelijk] BIT,
    [jaar_onderhoud_uitgevoerd] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [masttopdiameter] INT,
    [materiaal] NVARCHAR(255),
    [oppervlaktebehandeling] NVARCHAR(255),
    [soort_paal] NVARCHAR(255),
    [typenummer] NVARCHAR(MAX)
);

CREATE TABLE [sensor] (
    [sensor_id] INT PRIMARY KEY,
    [afstand_tussen_drager_en_maaiveld] INT,
    [breedte] INT,
    [hoogte] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [modelnaam] NVARCHAR(255),
    [productiejaar] INT,
    [serienummer] NVARCHAR(MAX),
    [soort_sensor] NVARCHAR(255),
    [type_bevestiging] NVARCHAR(255),
    [verplaatsbaar] BIT,
    [voltage] INT
);

CREATE TABLE [verkeerstelling] (
    [verkeerstelling_id] INT PRIMARY KEY,
    [aantal] INT,
    [gegenereerd_door_sensor_id] INT,
    [tijd_tot] DATETIME2,
    [tijd_vanaf] DATETIME2
);

CREATE TABLE [v_log_info] (
    [v_log_info_id] INT PRIMARY KEY,
    [detectie_verkeer] INT,
    [eindegroen] BIT,
    [gegenereerd_door_kast_id] INT,
    [gegenereerd_door_paal_id] INT,
    [gegenereerd_door_sensor_id] INT,
    [snelheid] INT,
    [startgroen] BIT,
    [tijdstip] DATETIME2,
    [verkeer_wil_groen] BIT,
    [wachttijd] INT
);

ALTER TABLE [kp_snsr_hft_dl] ADD CONSTRAINT fk_kp_snsr_hft_dl_1 FOREIGN KEY ([heeft_deel_1_id]) REFERENCES [sensor] ([sensor_id]);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE [kp_snsr_hft_dl] ADD CONSTRAINT fk_kp_snsr_hft_dl_2 FOREIGN KEY ([heeft_deel_2_id]) REFERENCES [sensor] ([sensor_id]);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE [v_log_info] ADD CONSTRAINT fk_v_log_info_gegenereerd_door FOREIGN KEY ([gegenereerd_door_kast_id]) REFERENCES [kast] ([kast_id]);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12213)

ALTER TABLE [v_log_info] ADD CONSTRAINT fk_v_log_info_gegenereerd_door_2 FOREIGN KEY ([gegenereerd_door_paal_id]) REFERENCES [paal] ([paal_id]);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12214)

ALTER TABLE [v_log_info] ADD CONSTRAINT fk_v_log_info_gegenereerd_door_3 FOREIGN KEY ([gegenereerd_door_sensor_id]) REFERENCES [sensor] ([sensor_id]);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12215)

ALTER TABLE [verkeerstelling] ADD CONSTRAINT fk_verkeerstelling_gegenereerd_door FOREIGN KEY ([gegenereerd_door_sensor_id]) REFERENCES [sensor] ([sensor_id]);
-- gegenereerd_door (1 to 0..*, Connector_ID: 12216)

