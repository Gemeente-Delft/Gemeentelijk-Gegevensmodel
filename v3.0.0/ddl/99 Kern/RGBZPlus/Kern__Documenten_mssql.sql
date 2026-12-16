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

CREATE TABLE [samengesteld_document] (
    [document_id] INT PRIMARY KEY
);

CREATE TABLE [enkelvoudig_document] (
    [document_id] INT PRIMARY KEY,
    [bestandsnaam] NVARCHAR(255),
    [document_formaat] NVARCHAR(10),
    [document_inhoud] NVARCHAR(255),
    [document_link] NVARCHAR(200),
    [document_status] NVARCHAR(20),
    [document_taal] NVARCHAR(20),
    [document_versie] NVARCHAR(5),
    [omvat_samengesteld_document_id] INT
);

ALTER TABLE [enkelvoudig_document] ADD CONSTRAINT fk_enkelvoudig_document_gen_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- Generalization to document

ALTER TABLE [samengesteld_document] ADD CONSTRAINT fk_samengesteld_document_gen_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- Generalization to document

ALTER TABLE [enkelvoudig_document] ADD CONSTRAINT fk_enkelvoudig_document_omvat FOREIGN KEY ([omvat_samengesteld_document_id]) REFERENCES [samengesteld_document] ([document_id]);
-- omvat (0..1 to 2..*, Connector_ID: 11056)

