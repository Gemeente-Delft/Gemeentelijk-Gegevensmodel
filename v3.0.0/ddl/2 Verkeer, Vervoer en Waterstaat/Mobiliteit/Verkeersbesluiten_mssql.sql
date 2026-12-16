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

CREATE TABLE [verkeersbesluit] (
    [verkeersbesluit_id] INT PRIMARY KEY,
    [datum_besluit] DATE,
    [datum_einde] DATETIME2,
    [datum_start] DATETIME2,
    [huisnummer] NVARCHAR(40),
    [is_vastgelegd_in_document_id] INT,
    [postcode] NVARCHAR(6),
    [referentienummer] NVARCHAR(80),
    [straat] NVARCHAR(200),
    [titel] NVARCHAR(250)
);

ALTER TABLE [verkeersbesluit] ADD CONSTRAINT fk_verkeersbesluit_is_vastgelegd_in FOREIGN KEY ([is_vastgelegd_in_document_id]) REFERENCES [document] ([document_id]);
-- is_vastgelegd_in (1 to 1, Connector_ID: 12217)

