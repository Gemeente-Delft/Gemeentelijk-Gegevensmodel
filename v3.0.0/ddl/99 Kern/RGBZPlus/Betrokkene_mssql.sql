CREATE TABLE [natuurlijk_persoon] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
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

CREATE TABLE [organisatorische_eenheid] (
    [organisatorische_eenheid_id] INT PRIMARY KEY,
    [datum_ontstaan] DATE,
    [datum_opheffing] DATE,
    [emailadres] NVARCHAR(254),
    [faxnummer] NVARCHAR(20),
    [formatie] NVARCHAR(255),
    [is_deel_van_organisatorische_eenheid_id] INT,
    [naam] NVARCHAR(50),
    [naam_verkort] NVARCHAR(25),
    [omschrijving] NVARCHAR(80),
    [organisatie_identificatie] NVARCHAR(24),
    [telefoonnummer] NVARCHAR(20),
    [toelichting] NVARCHAR(1000)
);

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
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
    [is_contactpersoon_voor_organisatorische_eenheid_id] INT,
    [is_verantwoordelijk_voor_organisatorische_eenheid_id] INT,
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [betrokkene] (
    [betrokkene_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [identificatie] NVARCHAR(50),
    [is_medewerker_id] INT,
    [is_natuurlijk_persoon_id] INT,
    [is_niet_natuurlijk_persoon_id] INT,
    [is_organisatorische_eenheid_id] INT,
    [naam] NVARCHAR(200)
);

CREATE TABLE [kp_mdwrkr_orgnstrschnhd] (
    [kp_mdwrkr_orgnstrschnhd_id] INT PRIMARY KEY,
    [medewerker_id] INT,
    [organisatorische_eenheid_id] INT
);

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY ([organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY ([is_deel_van_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY ([is_verantwoordelijk_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY ([is_contactpersoon_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY ([is_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- IS (0..1 to 1, Connector_ID: 11063)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is_2 FOREIGN KEY ([is_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- IS (0..1 to 1, Connector_ID: 11064)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is_3 FOREIGN KEY ([is_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- IS (0..1 to 1, Connector_ID: 11065)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is_4 FOREIGN KEY ([is_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- IS (0..1 to 1, Connector_ID: 11066)

