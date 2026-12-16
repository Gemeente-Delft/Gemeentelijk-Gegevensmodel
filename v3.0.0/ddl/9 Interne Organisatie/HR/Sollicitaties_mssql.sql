CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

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

CREATE TABLE [sollicitant] (
    [sollicitant_id] INT PRIMARY KEY
);

CREATE TABLE [werknemer] (
    [werknemer_id] INT PRIMARY KEY,
    [geboortedatum] DATE,
    [naam] NVARCHAR(80),
    [personeelsdossier_document_id] INT,
    [voornaam] NVARCHAR(40),
    [woonplaats] NVARCHAR(50)
);

CREATE TABLE [vacature] (
    [vacature_id] INT PRIMARY KEY,
    [datum_gesloten] DATE,
    [datum_opengesteld] DATE,
    [deeltijd] BIT,
    [extern] BIT,
    [intern] BIT,
    [vacaturetekst_document_id] INT,
    [vacature_bij_functie_functie_id] INT,
    [vastedienst] BIT
);

CREATE TABLE [sollicitatie] (
    [sollicitatie_id] INT PRIMARY KEY,
    [datum] DATE,
    [op_vacature_vacature_id] INT,
    [solliciteert_op_functie_sollicitant_id] INT,
    [solliciteert_werknemer_id] INT
);

CREATE TABLE [sollicitatiegesprek] (
    [sollicitatiegesprek_id] INT PRIMARY KEY,
    [aangenomen] BIT,
    [datum] DATE,
    [in_kader_van_sollicitatie_id] INT,
    [opmerkingen] NVARCHAR(MAX),
    [volgend_gesprek] BIT
);

CREATE TABLE [kp_sllcttgsprk_sllctnt] (
    [kp_sllcttgsprk_sllctnt_id] INT PRIMARY KEY,
    [sollicitatiegesprek_id] INT,
    [sollicitant_id] INT
);

CREATE TABLE [kp_sllcttgsprk_wrknmr] (
    [kp_sllcttgsprk_wrknmr_id] INT PRIMARY KEY,
    [sollicitatiegesprek_id] INT,
    [werknemer_id] INT
);

ALTER TABLE [kp_sllcttgsprk_wrknmr] ADD CONSTRAINT fk_kp_sllcttgsprk_wrknmr_1 FOREIGN KEY ([sollicitatiegesprek_id]) REFERENCES [sollicitatiegesprek] ([sollicitatiegesprek_id]);
-- sollicitatiegesprek (many-to-many junction, Connector_ID: 11224)

ALTER TABLE [kp_sllcttgsprk_wrknmr] ADD CONSTRAINT fk_kp_sllcttgsprk_wrknmr_2 FOREIGN KEY ([werknemer_id]) REFERENCES [werknemer] ([werknemer_id]);
-- werknemer (many-to-many junction, Connector_ID: 11224)

ALTER TABLE [kp_sllcttgsprk_sllctnt] ADD CONSTRAINT fk_kp_sllcttgsprk_sllctnt_1 FOREIGN KEY ([sollicitatiegesprek_id]) REFERENCES [sollicitatiegesprek] ([sollicitatiegesprek_id]);
-- sollicitatiegesprek (many-to-many junction, Connector_ID: 11228)

ALTER TABLE [kp_sllcttgsprk_sllctnt] ADD CONSTRAINT fk_kp_sllcttgsprk_sllctnt_2 FOREIGN KEY ([sollicitant_id]) REFERENCES [sollicitant] ([sollicitant_id]);
-- sollicitant (many-to-many junction, Connector_ID: 11228)

ALTER TABLE [werknemer] ADD CONSTRAINT fk_werknemer_personeelsdossier FOREIGN KEY ([personeelsdossier_document_id]) REFERENCES [document] ([document_id]);
-- personeelsdossier (None to None, Connector_ID: 10886)

ALTER TABLE [vacature] ADD CONSTRAINT fk_vacature_vacaturetekst FOREIGN KEY ([vacaturetekst_document_id]) REFERENCES [document] ([document_id]);
-- vacaturetekst (None to None, Connector_ID: 10887)

ALTER TABLE [sollicitatie] ADD CONSTRAINT fk_sollicitatie_solliciteert FOREIGN KEY ([solliciteert_werknemer_id]) REFERENCES [werknemer] ([werknemer_id]);
-- solliciteert (1 to 0..*, Connector_ID: 11225)

ALTER TABLE [sollicitatiegesprek] ADD CONSTRAINT fk_sollicitatiegesprek_in_kader_van FOREIGN KEY ([in_kader_van_sollicitatie_id]) REFERENCES [sollicitatie] ([sollicitatie_id]);
-- in_kader_van (0..* to 1, Connector_ID: 11226)

ALTER TABLE [sollicitatie] ADD CONSTRAINT fk_sollicitatie_op_vacature FOREIGN KEY ([op_vacature_vacature_id]) REFERENCES [vacature] ([vacature_id]);
-- op_vacature (0..* to 1, Connector_ID: 11227)

ALTER TABLE [sollicitatie] ADD CONSTRAINT fk_sollicitatie_solliciteert_op_functie FOREIGN KEY ([solliciteert_op_functie_sollicitant_id]) REFERENCES [sollicitant] ([sollicitant_id]);
-- solliciteert_op_functie (1 to 0..*, Connector_ID: 11229)

ALTER TABLE [vacature] ADD CONSTRAINT fk_vacature_vacature_bij_functie FOREIGN KEY ([vacature_bij_functie_functie_id]) REFERENCES [functie] ([functie_id]);
-- vacature_bij_functie (0..* to 1, Connector_ID: 11248)

