CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [dakloosheid] (
    [dakloosheid_id] INT PRIMARY KEY,
    [datum_eind] DATE,
    [datum_start] DATE,
    [gemeente_oorsprong] NVARCHAR(200),
    [heeft_client_id] INT,
    [toestemming_gemeentelijk_briefadres] BIT,
    [toestemming_nachtopvang] BIT
);

ALTER TABLE [dakloosheid] ADD CONSTRAINT fk_dakloosheid_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (1 to 0..*, Connector_ID: 12013)

