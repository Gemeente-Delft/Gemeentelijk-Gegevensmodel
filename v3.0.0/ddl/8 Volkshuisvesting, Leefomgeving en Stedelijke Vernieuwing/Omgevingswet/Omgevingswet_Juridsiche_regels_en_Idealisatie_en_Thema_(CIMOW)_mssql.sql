CREATE TABLE [idealisatie] (
    [idealisatie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [regeltekst] (
    [regeltekst_id] INT PRIMARY KEY,
    [identificatie] NVARCHAR(200),
    [is_gerelateerd_regeltekst_id] INT,
    [omschrijving] NVARCHAR(MAX),
    [tekst] NVARCHAR(MAX),
    [werkingsgebied_regeltekst_id] INT
);

CREATE TABLE [thema] (
    [thema_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [subthema_thema_id] INT
);

CREATE TABLE [juridische_regel] (
    [juridische_regel_id] INT PRIMARY KEY,
    [datum_bekend] DATE,
    [datum_einde_geldigheid] DATE,
    [datum_in_werking] DATE,
    [datum_start] DATE,
    [is_opgenomen_in_regeltekst_id] INT,
    [omschrijving] NVARCHAR(MAX),
    [regeltekst] NVARCHAR(200),
    [thema] NVARCHAR(200)
);

CREATE TABLE [kp_rgltkst_idlst] (
    [kp_rgltkst_idlst_id] INT PRIMARY KEY,
    [regeltekst_id] INT,
    [idealisatie_id] INT
);

CREATE TABLE [kp_rgltkst_thm] (
    [kp_rgltkst_thm_id] INT PRIMARY KEY,
    [regeltekst_id] INT,
    [thema_id] INT
);

CREATE TABLE [kp_jrdsch_rgl_idlst] (
    [kp_jrdsch_rgl_idlst_id] INT PRIMARY KEY,
    [juridische_regel_id] INT,
    [idealisatie_id] INT
);

CREATE TABLE [kp_jrdsch_rgl_thm] (
    [kp_jrdsch_rgl_thm_id] INT PRIMARY KEY,
    [juridische_regel_id] INT,
    [thema_id] INT
);

ALTER TABLE [kp_jrdsch_rgl_thm] ADD CONSTRAINT fk_kp_jrdsch_rgl_thm_1 FOREIGN KEY ([juridische_regel_id]) REFERENCES [juridische_regel] ([juridische_regel_id]);
-- juridische_regel (many-to-many junction, Connector_ID: 11457)

ALTER TABLE [kp_jrdsch_rgl_thm] ADD CONSTRAINT fk_kp_jrdsch_rgl_thm_2 FOREIGN KEY ([thema_id]) REFERENCES [thema] ([thema_id]);
-- thema (many-to-many junction, Connector_ID: 11457)

ALTER TABLE [kp_jrdsch_rgl_idlst] ADD CONSTRAINT fk_kp_jrdsch_rgl_idlst_1 FOREIGN KEY ([juridische_regel_id]) REFERENCES [juridische_regel] ([juridische_regel_id]);
-- juridische_regel (many-to-many junction, Connector_ID: 11459)

ALTER TABLE [kp_jrdsch_rgl_idlst] ADD CONSTRAINT fk_kp_jrdsch_rgl_idlst_2 FOREIGN KEY ([idealisatie_id]) REFERENCES [idealisatie] ([idealisatie_id]);
-- idealisatie (many-to-many junction, Connector_ID: 11459)

ALTER TABLE [kp_rgltkst_idlst] ADD CONSTRAINT fk_kp_rgltkst_idlst_1 FOREIGN KEY ([regeltekst_id]) REFERENCES [regeltekst] ([regeltekst_id]);
-- regeltekst (many-to-many junction, Connector_ID: 11474)

ALTER TABLE [kp_rgltkst_idlst] ADD CONSTRAINT fk_kp_rgltkst_idlst_2 FOREIGN KEY ([idealisatie_id]) REFERENCES [idealisatie] ([idealisatie_id]);
-- idealisatie (many-to-many junction, Connector_ID: 11474)

ALTER TABLE [kp_rgltkst_thm] ADD CONSTRAINT fk_kp_rgltkst_thm_1 FOREIGN KEY ([regeltekst_id]) REFERENCES [regeltekst] ([regeltekst_id]);
-- regeltekst (many-to-many junction, Connector_ID: 11476)

ALTER TABLE [kp_rgltkst_thm] ADD CONSTRAINT fk_kp_rgltkst_thm_2 FOREIGN KEY ([thema_id]) REFERENCES [thema] ([thema_id]);
-- thema (many-to-many junction, Connector_ID: 11476)

ALTER TABLE [thema] ADD CONSTRAINT fk_thema_subthema FOREIGN KEY ([subthema_thema_id]) REFERENCES [thema] ([thema_id]);
-- subthema (0..1 to 0..*, Connector_ID: 11445)

ALTER TABLE [juridische_regel] ADD CONSTRAINT fk_juridische_regel_is_opgenomen_in FOREIGN KEY ([is_opgenomen_in_regeltekst_id]) REFERENCES [regeltekst] ([regeltekst_id]);
-- is_opgenomen_in (1..* to 1, Connector_ID: 11471)

ALTER TABLE [regeltekst] ADD CONSTRAINT fk_regeltekst_is_gerelateerd FOREIGN KEY ([is_gerelateerd_regeltekst_id]) REFERENCES [regeltekst] ([regeltekst_id]);
-- is_gerelateerd (0..1 to 0..*, Connector_ID: 11473)

ALTER TABLE [regeltekst] ADD CONSTRAINT fk_regeltekst_werkingsgebied FOREIGN KEY ([werkingsgebied_regeltekst_id]) REFERENCES [regeltekst] ([regeltekst_id]);
-- werkingsgebied (0..1 to 0..*, Connector_ID: 11475)

