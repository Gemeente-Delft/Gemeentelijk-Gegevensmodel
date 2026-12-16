CREATE TABLE [adres_buitenland] (
    [adres_buitenland_id] INT PRIMARY KEY,
    [adresregel_buitenland1] NVARCHAR(50),
    [adresregel_buitenland2] NVARCHAR(50),
    [adresregel_buitenland3] NVARCHAR(50),
    [datum_aanvang_adres_buitenland] DATE,
    [datum_inschrijving_gemeente] DATE,
    [datum_vestiging_nederland] DATE,
    [gemeente_van_inschrijving] NVARCHAR(100),
    [land_adres_buitenland] NVARCHAR(50),
    [land_waarvandaan_ingeschreven] NVARCHAR(50),
    [omschrijving_van_de_aangifte_adreshouding] NVARCHAR(100)
);

CREATE TABLE [huishouden] (
    [huishouden_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_huishouden] CHAR(8),
    [datum_einde_geldigheid_huishouden] CHAR(8),
    [huishoudengrootte] INT,
    [huishoudennummer] BIGINT,
    [huishoudensoort] INT
);

CREATE TABLE [verblijfstitel] (
    [verblijfstitel_id] INT PRIMARY KEY,
    [aanduiding_verblijfstitel] NVARCHAR(30),
    [datum_begin_geldigheid_verblijfstitel] DATE,
    [datum_begin] DATE,
    [datum_einde] DATE,
    [datum_opname] DATE,
    [verblijfstitel_code] NVARCHAR(30)
);

CREATE TABLE [rechtspersoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(149),
    [adres_correspondentie] NVARCHAR(100),
    [emailadres] NVARCHAR(80),
    [faxnummer] NVARCHAR(20),
    [heeft_adres_buitenland_id] INT,
    [identificatie] NVARCHAR(17),
    [kvk_nummer] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [rechtsvorm] NVARCHAR(100),
    [rekeningnummer] NVARCHAR(34),
    [telefoonnummer] NVARCHAR(20)
);

CREATE TABLE [ingeschreven_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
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
    [heeft_huishouden_id] INT,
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

CREATE TABLE [ingezetene] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [aanduiding_europees_kiesrecht] BIT,
    [aanduiding_uitgesloten_kiesrecht] BIT,
    [datum_verkrijging_verblijfstitel] DATE,
    [datum_verlies_verblijfstitel] DATE,
    [heeft_verblijfstitel_id] INT,
    [indicatie_blokkering] NVARCHAR(1),
    [indicatie_curateleregister] NVARCHAR(1),
    [indicatie_gezag_minderjarige] NVARCHAR(1)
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

CREATE TABLE [niet_natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [datum_aanvang] DATE,
    [datumeinde] DATE,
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

CREATE TABLE [nationaliteit] (
    [nationaliteit_id] INT PRIMARY KEY,
    [buitenlandse_nationaliteit] BIT,
    [datum_einde_geldigheid] DATE,
    [datum_ingang_geldigheid] DATE,
    [datum_opnamen] DATE,
    [datum_verlies_nationaliteit] DATE,
    [heeft_natuurlijk_persoon_id] INT,
    [nationaliteitcode] NVARCHAR(5),
    [omschrijving] NVARCHAR(80),
    [reden_verkrijging_nl_nationaliteit] NVARCHAR(100),
    [reden_verlies_nl_nationaliteit] NVARCHAR(100)
);

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
);

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [ingezetene] ADD CONSTRAINT fk_ingezetene_gen_ingeschreven_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [ingezetene] ADD CONSTRAINT fk_ingezetene_heeft FOREIGN KEY ([heeft_verblijfstitel_id]) REFERENCES [verblijfstitel] ([verblijfstitel_id]);
-- heeft (0..* to 0..1, Connector_ID: 10945)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_heeft FOREIGN KEY ([heeft_huishouden_id]) REFERENCES [huishouden] ([huishouden_id]);
-- heeft (0..1 to 1..*, Connector_ID: 10963)

ALTER TABLE [nationaliteit] ADD CONSTRAINT fk_nationaliteit_heeft FOREIGN KEY ([heeft_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- heeft (1 to 1..*, Connector_ID: 10971)

ALTER TABLE [rechtspersoon] ADD CONSTRAINT fk_rechtspersoon_heeft FOREIGN KEY ([heeft_adres_buitenland_id]) REFERENCES [adres_buitenland] ([adres_buitenland_id]);
-- heeft (1 to 0..1, Connector_ID: 10973)

