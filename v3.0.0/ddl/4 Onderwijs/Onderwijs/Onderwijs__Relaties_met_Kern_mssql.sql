CREATE TABLE [ingeschreven_persoon] (
    [ingeschreven_persoon_id] INT PRIMARY KEY,
    [adres_herkomst] NVARCHAR(1),
    [anummer] NVARCHAR(20),
    [beschrijving_locatie] NVARCHAR(200),
    [buitenlands_reisdocument] NVARCHAR(80),
    [burgerlijke_staat] INT,
    [datum_begin_geldigheid_verblijfplaats] DATE,
    [datum_einde_geldigheid_verblijfsplaats] DATE,
    [datum_inschrijving_gemeente] DATE,
    [datum_opschorting_bijhouding] DATE,
    [datum_vertrek_uit_nederland] CHAR(8),
    [datum_vestiging_nederland] CHAR(8),
    [gemeente_van_inschrijving] NVARCHAR(80),
    [gezinsrelatie] NVARCHAR(255),
    [indicatie_geheim] BIT,
    [ingezetene] BIT,
    [land_waarnaar_vertrokken] NVARCHAR(255),
    [land_waarvandaan_ingeschreven] NVARCHAR(255),
    [ouder1] NVARCHAR(40),
    [ouder2] NVARCHAR(40),
    [ouder_1_ingeschreven_persoon_id] INT,
    [ouder_2_ingeschreven_persoon_id] INT,
    [partner_id] NVARCHAR(40),
    [reden_einde_bewoning] NVARCHAR(200),
    [reden_opschorting_bijhouding] NVARCHAR(200),
    [signalering_reisdocument] BIT,
    [verblijfstitel] NVARCHAR(255)
);

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [niet_natuurlijk_persoon] (
    [niet_natuurlijk_persoon_id] INT PRIMARY KEY,
    [datum_aanvang] DATE,
    [datum_einde] DATE,
    [datum_uitschrijving] DATE,
    [datum_voortzetting] DATE,
    [faxnummer] NVARCHAR(20),
    [ingeschreven] BIT,
    [in_oprichting] BIT,
    [kvk_nummer] NVARCHAR(8),
    [nnpid] INT,
    [rechtsvorm] NVARCHAR(255),
    [rsin_nummer] NVARCHAR(8),
    [statutaire_naam] NVARCHAR(500),
    [statutaire_zetel] NVARCHAR(40),
    [website_url] NVARCHAR(200)
);

CREATE TABLE [leerling] (
    [ingeschreven_persoon_id] INT PRIMARY KEY,
    [kwetsbare_jongere] BIT
);

CREATE TABLE [ouder_of_verzorger] (
    [ingeschreven_persoon_id] INT PRIMARY KEY
);

CREATE TABLE [leerplichtambtenaar] (
    [medewerker_id] INT PRIMARY KEY
);

CREATE TABLE [school] (
    [niet_natuurlijk_persoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200)
);

ALTER TABLE [leerplichtambtenaar] ADD CONSTRAINT fk_leerplichtambtenaar_gen_medewerker FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- Generalization to medewerker

ALTER TABLE [leerling] ADD CONSTRAINT fk_leerling_gen_ingeschreven_persoon FOREIGN KEY ([ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [ouder_of_verzorger] ADD CONSTRAINT fk_ouder_of_verzorger_gen_ingeschreven_persoon FOREIGN KEY ([ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [school] ADD CONSTRAINT fk_school_gen_niet_natuurlijk_persoon FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

