CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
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

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
);

CREATE TABLE [ligplaats] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [maatschappelijke_activiteit] (
    [maatschappelijke_activiteit_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_correspondentie] NVARCHAR(100),
    [datum_aanvang] DATE,
    [datum_einde_geldig] DATE,
    [datum_faillisement] DATE,
    [heeft_als_eigenaar_rechtspersoon_id] INT,
    [indicatie_economisch_actief] BIT,
    [is_functionaris_van_natuurlijk_persoon_id] INT,
    [kvk_nummer] NVARCHAR(8),
    [rechtsvorm] NVARCHAR(100),
    [rsin] NVARCHAR(10),
    [statutaire_naam] NVARCHAR(100),
    [telefoonnummer] NVARCHAR(20),
    [url] NVARCHAR(100)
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
    [heeft_als_nevenadres_adresseerbaar_object_id] INT,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [ligt_in_woonplaats_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [overige_adresseerbaar_object_aanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [identificatiecode] NVARCHAR(255)
);

CREATE TABLE [overig_gebouwd_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [bouwjaar] INT,
    [heeft_als_officieel_adres_overige_adresseerbaar_object_aanduiding_id] INT,
    [indicatie_planobject] BIT,
    [overig_gebouwd_object_identificatie] NVARCHAR(255)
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

CREATE TABLE [reisdocument] (
    [reisdocument_id] INT PRIMARY KEY,
    [aanduiding_inhouding_vermissing] NVARCHAR(255),
    [autoriteit_van_afgifte] NVARCHAR(255),
    [datum_einde_geldigheid_document] DATE,
    [datum_ingang_document] DATE,
    [datum_inhouding_of_vermissing] DATE,
    [datum_uitgifte] DATE,
    [is_verstrekt_aan_ingeschreven_persoon_id] INT,
    [reisdocumentnummer] NVARCHAR(9),
    [soort] NVARCHAR(255)
);

CREATE TABLE [standplaats] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [verblijfsobject] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [aantal_kamers] INT,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [gebruiksdoel] NVARCHAR(255),
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [hoogste_bouwlaag] INT,
    [identificatie] NVARCHAR(MAX),
    [laagste_bouwlaag] INT,
    [ontsluiting_verdieping] NVARCHAR(255),
    [oppervlakte] INT,
    [soort_woonobject] NVARCHAR(255),
    [status] NVARCHAR(255),
    [toegang_bouwlaag] INT,
    [versie] INT
);

CREATE TABLE [vestiging] (
    [vestiging_id] INT PRIMARY KEY,
    [commerciele_vestiging] BIT,
    [datum_aanvang] DATE,
    [datum_einde] DATE,
    [datum_voortzetting] DATE,
    [fulltime_werkzame_mannen] INT,
    [fulltime_werkzame_vrouwen] INT,
    [handelsnaam] NVARCHAR(625),
    [heeft_als_locatie_adres_nummeraanduiding_id] INT,
    [heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id] INT,
    [heeft_nevenlocatie_in_of_op_adresseerbaar_object_id] INT,
    [heeft_niet_natuurlijk_persoon_id] INT,
    [is_hoofdvestiging_van_maatschappelijke_activiteit_id] INT,
    [parttime_werkzame_mannen] INT,
    [parttime_werkzame_vrouwen] INT,
    [toevoeging_adres] NVARCHAR(100),
    [totaal_werkzame_personen] INT,
    [uitoefening_van_activiteiten_maatschappelijke_activiteit_id] INT,
    [verkorte_naam] NVARCHAR(45),
    [vestigingsnummer] NVARCHAR(12)
);

CREATE TABLE [woonplaats] (
    [woonplaats_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [eind_registratie] DATETIME2,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [status] NVARCHAR(255),
    [tijdstip_actief] DATETIME2,
    [tijdstip_registratie] DATETIME2,
    [versie] INT,
    [voorkomen] DATE,
    [woonplaatsnaam] NVARCHAR(80),
    [woonplaatsnaam_nen] NVARCHAR(24)
);

ALTER TABLE [ligplaats] ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [standplaats] ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [verblijfsobject] ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [overig_gebouwd_object] ADD CONSTRAINT fk_overig_gebouwd_object_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [overige_adresseerbaar_object_aanduiding] ADD CONSTRAINT fk_overige_adresseerbaar_object_aanduiding_gen_nummeraanduiding FOREIGN KEY ([nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- Generalization to nummeraanduiding

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft FOREIGN KEY ([heeft_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 10921)

ALTER TABLE [overig_gebouwd_object] ADD CONSTRAINT fk_overig_gebouwd_object_heeft_als_officieel_adres FOREIGN KEY ([heeft_als_officieel_adres_overige_adresseerbaar_object_aanduiding_id]) REFERENCES [overige_adresseerbaar_object_aanduiding] ([nummeraanduiding_id]);
-- heeft_als_officieel_adres (0..1 to 0..1, Connector_ID: 10923)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_is_hoofdvestiging_van FOREIGN KEY ([is_hoofdvestiging_van_maatschappelijke_activiteit_id]) REFERENCES [maatschappelijke_activiteit] ([maatschappelijke_activiteit_id]);
-- is_hoofdvestiging_van (0..1 to 0..1, Connector_ID: 10939)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_uitoefening_van_activiteiten FOREIGN KEY ([uitoefening_van_activiteiten_maatschappelijke_activiteit_id]) REFERENCES [maatschappelijke_activiteit] ([maatschappelijke_activiteit_id]);
-- uitoefening_van_activiteiten (0..* to 1, Connector_ID: 10940)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_heeft_als_eigenaar FOREIGN KEY ([heeft_als_eigenaar_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- heeft_als_eigenaar (0..1 to 1, Connector_ID: 10941)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY ([is_functionaris_van_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE [reisdocument] ADD CONSTRAINT fk_reisdocument_is_verstrekt_aan FOREIGN KEY ([is_verstrekt_aan_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- is_verstrekt_aan (1 to 0..*, Connector_ID: 10947)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY ([heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY ([heeft_nevenlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_heeft_als_adres FOREIGN KEY ([heeft_als_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_adres (0..* to 0..1, Connector_ID: 11129)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY ([ligt_in_woonplaats_id]) REFERENCES [woonplaats] ([woonplaats_id]);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY ([heeft_als_locatie_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

