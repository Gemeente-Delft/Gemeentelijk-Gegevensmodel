CREATE TABLE [ontbinding_huwelijk_geregistreerd_partnerschap] (
    [ontbinding_huwelijk_geregistreerd_partnerschap_id] INT PRIMARY KEY,
    [buitenlandse_plaats_einde] NVARCHAR(40),
    [buitenlandse_regio_einde] NVARCHAR(35),
    [datum_einde] DATE,
    [gemeente_einde] NVARCHAR(80),
    [land_of_gebied_einde] NVARCHAR(255),
    [omschrijving_locatie_einde] NVARCHAR(40),
    [reden_einde] NVARCHAR(255)
);

CREATE TABLE [openbare_ruimte] (
    [openbare_ruimte_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATETIME2,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [huisnummerrange_even_en_oneven_nummers] NVARCHAR(11),
    [huisnummerrange_even_nummers] NVARCHAR(11),
    [huisnummerrange_oneven_nummers] NVARCHAR(11),
    [identificatie] NVARCHAR(MAX),
    [label_naam] NVARCHAR(80),
    [naam_openbareruimte] NVARCHAR(80),
    [status] NVARCHAR(255),
    [straatcode] NVARCHAR(80),
    [straatnaam] NVARCHAR(24),
    [type_openbareruimte] NVARCHAR(255),
    [versie] INT,
    [wegsegment] GEOMETRY
);

CREATE TABLE [sluiting_of_aangaan_huwelijk_of_geregistreerd_partnerschap] (
    [sluiting_of_aangaan_huwelijk_of_geregistreerd_partnerschap_id] INT PRIMARY KEY,
    [buitenlandse_plaats_aanvang] NVARCHAR(40),
    [buitenlandse_regio_aanvang] NVARCHAR(35),
    [datum_aanvang] DATE,
    [gemeente_aanvang] NVARCHAR(80),
    [land_of_gebied_aanvang] NVARCHAR(255),
    [omschrijving_locatie_aanvang] NVARCHAR(40)
);

CREATE TABLE [nummeraanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [einde_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [ligt_aan_openbare_ruimte_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [huishouden] (
    [huishouden_id] INT PRIMARY KEY,
    [heeft_als_adres_nummeraanduiding_id] INT,
    [soort] NVARCHAR(255)
);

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
    [maakt_onderdeel_uit_van_huishouden_id] INT,
    [nationaliteit] NVARCHAR(100),
    [overlijdensplaats] NVARCHAR(200),
    [voorletters_aanschrijving] NVARCHAR(20),
    [voornamen] NVARCHAR(200),
    [voornamen_aanschrijving] NVARCHAR(200),
    [voorvoegsel_geslachtsnaam] NVARCHAR(80)
);

CREATE TABLE [client] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [maakt_onderdeel_uit_van_huishouden_id] INT,
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [ingeschreven_persoon] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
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
    [heeft_als_adres_nummeraanduiding_id] INT,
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

ALTER TABLE [client] ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_heeft_als_adres FOREIGN KEY ([heeft_als_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_adres (0..* to 0..1, Connector_ID: 11129)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_maakt_onderdeel_uit_van FOREIGN KEY ([maakt_onderdeel_uit_van_huishouden_id]) REFERENCES [huishouden] ([huishouden_id]);
-- maakt_onderdeel_uit_van (1..* to 0..1, Connector_ID: 11726)

ALTER TABLE [huishouden] ADD CONSTRAINT fk_huishouden_heeft_als_adres FOREIGN KEY ([heeft_als_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_adres (0..* to 1, Connector_ID: 11729)

ALTER TABLE [client] ADD CONSTRAINT fk_client_maakt_onderdeel_uit_van FOREIGN KEY ([maakt_onderdeel_uit_van_huishouden_id]) REFERENCES [huishouden] ([huishouden_id]);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11740)

