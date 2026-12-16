CREATE TABLE [documenttype] (
    [documenttype_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_documenttype] CHAR(8),
    [datum_einde_geldigheid_documenttype] CHAR(8),
    [document_categorie] NVARCHAR(80),
    [documenttype_omschrijving] NVARCHAR(80),
    [documenttype_omschrijving_generiek] NVARCHAR(80),
    [documenttype_trefwoord] NVARCHAR(30)
);

CREATE TABLE [identificatiekenmerk] (
    [identificatiekenmerk_id] INT PRIMARY KEY,
    [kenmerk] NVARCHAR(20)
);

CREATE TABLE [rechtspersoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(149),
    [adres_correspondentie] NVARCHAR(100),
    [emailadres] NVARCHAR(80),
    [faxnummer] NVARCHAR(20),
    [identificatie] NVARCHAR(17),
    [kvk_nummer] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [rechtsvorm] NVARCHAR(100),
    [rekeningnummer] NVARCHAR(34),
    [telefoonnummer] NVARCHAR(20)
);

CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [heeft_kenmerk_identificatiekenmerk_id] INT,
    [is_van_documenttype_id] INT,
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [bezoeker] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [aanduiding_naamgebruik] NVARCHAR(50),
    [aanhef_aanschrijving] NVARCHAR(50),
    [academische_titel] NVARCHAR(80),
    [achternaam] NVARCHAR(100),
    [adellijke_titel_of_predikaat] NVARCHAR(255),
    [anummer] NVARCHAR(20),
    [bijzonder_nederlanderschap] NVARCHAR(50),
    [burgerservicenummer] NVARCHAR(9),
    [datum_geboorte] CHAR(8),
    [datum_overlijden] CHAR(8),
    [geboorteland] NVARCHAR(255),
    [geboorteplaats] NVARCHAR(200),
    [geslachtsaanduiding] NVARCHAR(1),
    [geslachtsnaam] NVARCHAR(200),
    [geslachtsnaam_aanschrijving] NVARCHAR(200),
    [handlichting] NVARCHAR(50),
    [indicatie_afscherming_persoonsgegevens] BIT,
    [indicatie_overleden] BIT,
    [land_overlijden] NVARCHAR(255),
    [nationaliteit] NVARCHAR(100),
    [overlijdensplaats] NVARCHAR(200),
    [voorletters_aanschrijving] NVARCHAR(20),
    [voornamen] NVARCHAR(200),
    [voornamen_aanschrijving] NVARCHAR(200),
    [voorvoegsel_geslachtsnaam] NVARCHAR(80)
);

CREATE TABLE [rechthebbende] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [uitgever] (
    [rechtspersoon_id] INT PRIMARY KEY
);

ALTER TABLE [bezoeker] ADD CONSTRAINT fk_bezoeker_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [rechthebbende] ADD CONSTRAINT fk_rechthebbende_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [uitgever] ADD CONSTRAINT fk_uitgever_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [document] ADD CONSTRAINT fk_document_is_van FOREIGN KEY ([is_van_documenttype_id]) REFERENCES [documenttype] ([documenttype_id]);
-- is_van (0..* to 1, Connector_ID: 11059)

ALTER TABLE [document] ADD CONSTRAINT fk_document_heeft_kenmerk FOREIGN KEY ([heeft_kenmerk_identificatiekenmerk_id]) REFERENCES [identificatiekenmerk] ([identificatiekenmerk_id]);
-- heeft_kenmerk (0..* to 1, Connector_ID: 11060)

