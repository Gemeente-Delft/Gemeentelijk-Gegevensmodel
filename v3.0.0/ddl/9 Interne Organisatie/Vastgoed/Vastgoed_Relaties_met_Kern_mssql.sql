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

CREATE TABLE [eigenaar] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [huurder] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [pachter] (
    [rechtspersoon_id] INT PRIMARY KEY
);

ALTER TABLE [eigenaar] ADD CONSTRAINT fk_eigenaar_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [huurder] ADD CONSTRAINT fk_huurder_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [pachter] ADD CONSTRAINT fk_pachter_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

