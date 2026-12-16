CREATE TABLE [archiefstuk] (
    [archiefstuk_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [inventarisnummer] NVARCHAR(20),
    [omvang] NVARCHAR(40),
    [openbaarheidsbeperking] BIT,
    [trefwoorden] NVARCHAR(200),
    [uiterlijke_vorm] NVARCHAR(40)
);

CREATE TABLE [bezoeker] (
    [bezoeker_id] INT PRIMARY KEY
);

CREATE TABLE [aanvraag] (
    [aanvraag_id] INT PRIMARY KEY,
    [datumtijd] DATETIME2,
    [doet_bezoeker_id] INT
);

CREATE TABLE [kp_anvrg_archfstk] (
    [kp_anvrg_archfstk_id] INT PRIMARY KEY,
    [aanvraag_id] INT,
    [archiefstuk_id] INT
);

ALTER TABLE [kp_anvrg_archfstk] ADD CONSTRAINT fk_kp_anvrg_archfstk_1 FOREIGN KEY ([aanvraag_id]) REFERENCES [aanvraag] ([aanvraag_id]);
-- aanvraag (many-to-many junction, Connector_ID: 12117)

ALTER TABLE [kp_anvrg_archfstk] ADD CONSTRAINT fk_kp_anvrg_archfstk_2 FOREIGN KEY ([archiefstuk_id]) REFERENCES [archiefstuk] ([archiefstuk_id]);
-- archiefstuk (many-to-many junction, Connector_ID: 12117)

ALTER TABLE [aanvraag] ADD CONSTRAINT fk_aanvraag_doet FOREIGN KEY ([doet_bezoeker_id]) REFERENCES [bezoeker] ([bezoeker_id]);
-- doet (1 to 0..*, Connector_ID: 12116)

