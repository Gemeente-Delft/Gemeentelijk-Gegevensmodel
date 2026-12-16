CREATE TABLE [functie] (
    [functie_id] INT PRIMARY KEY,
    [code] NVARCHAR(50),
    [leidinggevend] BIT,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [schaal] INT,
    [taken] NVARCHAR(MAX),
    [werkomgeving] NVARCHAR(255)
);

CREATE TABLE [opdrachtgever] (
    [opdrachtgever_id] INT PRIMARY KEY,
    [clustercode] NVARCHAR(20),
    [cluster_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX),
    [uitgevoerd_door_functie_id] INT
);

CREATE TABLE [opdrachtnemer] (
    [opdrachtnemer_id] INT PRIMARY KEY,
    [clustercode] NVARCHAR(20),
    [clustercode_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(80),
    [uitgevoerd_door_functie_id] INT
);

ALTER TABLE [opdrachtnemer] ADD CONSTRAINT fk_opdrachtnemer_uitgevoerd_door FOREIGN KEY ([uitgevoerd_door_functie_id]) REFERENCES [functie] ([functie_id]);
-- uitgevoerd_door (0..* to 1, Connector_ID: 11265)

ALTER TABLE [opdrachtgever] ADD CONSTRAINT fk_opdrachtgever_uitgevoerd_door FOREIGN KEY ([uitgevoerd_door_functie_id]) REFERENCES [functie] ([functie_id]);
-- uitgevoerd_door (0..* to 1, Connector_ID: 11267)

