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

CREATE TABLE [omgevingsvergunning] (
    [omgevingsvergunning_id] INT PRIMARY KEY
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

CREATE TABLE [grondbeheerder] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [uitvoerder_graafwerkzaamheden] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geleverd_via_leverancier_id] INT,
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [opbreking] (
    [opbreking_id] INT PRIMARY KEY,
    [maakt_uitvoerder_graafwerkzaamheden_id] INT
);

CREATE TABLE [moor_melding] (
    [moor_melding_id] INT PRIMARY KEY,
    [adresaanduiding] NVARCHAR(255),
    [betreft_opbreking_id] INT,
    [datum_aanmelding] DATETIME2,
    [datum_goedkeuring] DATETIME2,
    [doet_uitvoerder_graafwerkzaamheden_id] INT,
    [eindtijd] DATETIME2,
    [goedgekeurd] BIT,
    [herstelwerkzaamheden_vereist] BIT,
    [omschrijving_herstelwerkzaamheden] NVARCHAR(MAX),
    [publiceren] BIT,
    [starttijd] DATETIME2,
    [verplicht_tot_omgevingsvergunning_id] INT,
    [wegbeheerder] NVARCHAR(80)
);

CREATE TABLE [proces_verbaal_moor_melding] (
    [proces_verbaal_moor_melding_id] INT PRIMARY KEY,
    [betreft_moor_melding_id] INT,
    [datum] DATETIME2,
    [goedkeuring] BIT,
    [heeft_document_id] INT,
    [opmerkingen] NVARCHAR(MAX),
    [verleent_medewerker_id] INT
);

ALTER TABLE [grondbeheerder] ADD CONSTRAINT fk_grondbeheerder_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [uitvoerder_graafwerkzaamheden] ADD CONSTRAINT fk_uitvoerder_graafwerkzaamheden_gen_grondbeheerder FOREIGN KEY ([rechtspersoon_id]) REFERENCES [grondbeheerder] ([rechtspersoon_id]);
-- Generalization to grondbeheerder

ALTER TABLE [uitvoerder_graafwerkzaamheden] ADD CONSTRAINT fk_uitvoerder_graafwerkzaamheden_gen_leverancier FOREIGN KEY ([rechtspersoon_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- Generalization to leverancier

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY ([geleverd_via_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE [proces_verbaal_moor_melding] ADD CONSTRAINT fk_proces_verbaal_moor_melding_verleent FOREIGN KEY ([verleent_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- verleent (1 to 0..*, Connector_ID: 11512)

ALTER TABLE [proces_verbaal_moor_melding] ADD CONSTRAINT fk_proces_verbaal_moor_melding_heeft FOREIGN KEY ([heeft_document_id]) REFERENCES [document] ([document_id]);
-- heeft (0..* to 0..1, Connector_ID: 11513)

ALTER TABLE [opbreking] ADD CONSTRAINT fk_opbreking_maakt FOREIGN KEY ([maakt_uitvoerder_graafwerkzaamheden_id]) REFERENCES [uitvoerder_graafwerkzaamheden] ([rechtspersoon_id]);
-- maakt (1.. to 0..*, Connector_ID: 11514)

ALTER TABLE [moor_melding] ADD CONSTRAINT fk_moor_melding_doet FOREIGN KEY ([doet_uitvoerder_graafwerkzaamheden_id]) REFERENCES [uitvoerder_graafwerkzaamheden] ([rechtspersoon_id]);
-- doet (1 to 0..*, Connector_ID: 11516)

ALTER TABLE [moor_melding] ADD CONSTRAINT fk_moor_melding_verplicht_tot FOREIGN KEY ([verplicht_tot_omgevingsvergunning_id]) REFERENCES [omgevingsvergunning] ([omgevingsvergunning_id]);
-- verplicht_tot (0..* to 0..1, Connector_ID: 11517)

ALTER TABLE [moor_melding] ADD CONSTRAINT fk_moor_melding_betreft FOREIGN KEY ([betreft_opbreking_id]) REFERENCES [opbreking] ([opbreking_id]);
-- betreft (0..1 to 1, Connector_ID: 11518)

ALTER TABLE [proces_verbaal_moor_melding] ADD CONSTRAINT fk_proces_verbaal_moor_melding_betreft FOREIGN KEY ([betreft_moor_melding_id]) REFERENCES [moor_melding] ([moor_melding_id]);
-- betreft (1 to 0..*, Connector_ID: 11519)

