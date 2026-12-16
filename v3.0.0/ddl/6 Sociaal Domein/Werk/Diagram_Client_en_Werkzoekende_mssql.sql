CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [clientbegeleider] (
    [clientbegeleider_id] INT PRIMARY KEY,
    [begeleiderscode] NVARCHAR(20)
);

CREATE TABLE [doelgroep] (
    [doelgroep_id] INT PRIMARY KEY,
    [naam] NVARCHAR(MAX),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [werkzoekende] (
    [client_id] INT PRIMARY KEY,
    [datum_aanvang_werkzoekende] DATE,
    [datum_einde_werkzoekende] DATE
);

CREATE TABLE [kp_clntbgldr_clnt] (
    [kp_clntbgldr_clnt_id] INT PRIMARY KEY,
    [clientbegeleider_id] INT,
    [client_id] INT
);

CREATE TABLE [kp_clnt_dlgrp] (
    [kp_clnt_dlgrp_id] INT PRIMARY KEY,
    [client_id] INT,
    [doelgroep_id] INT
);

ALTER TABLE [werkzoekende] ADD CONSTRAINT fk_werkzoekende_gen_client FOREIGN KEY ([client_id]) REFERENCES [client] ([client_id]);
-- Generalization to client

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY ([clientbegeleider_id]) REFERENCES [clientbegeleider] ([clientbegeleider_id]);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY ([client_id]) REFERENCES [client] ([client_id]);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [kp_clnt_dlgrp] ADD CONSTRAINT fk_kp_clnt_dlgrp_1 FOREIGN KEY ([client_id]) REFERENCES [client] ([client_id]);
-- client (many-to-many junction, Connector_ID: 11742)

ALTER TABLE [kp_clnt_dlgrp] ADD CONSTRAINT fk_kp_clnt_dlgrp_2 FOREIGN KEY ([doelgroep_id]) REFERENCES [doelgroep] ([doelgroep_id]);
-- doelgroep (many-to-many junction, Connector_ID: 11742)

