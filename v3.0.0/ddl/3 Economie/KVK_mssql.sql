CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [boolean_enum] (
    [boolean_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [boolean_enum] ([boolean_enum_id], value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
);

CREATE TABLE [maatschappelijke_activiteit] (
    [maatschappelijke_activiteit_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_correspondentie] NVARCHAR(100),
    [datum_aanvang] DATE,
    [datum_einde_geldig] DATE,
    [datum_faillisement] DATE,
    [heeft_als_eigenaar_rechtspersoon_id] INT,
    [indicatie_economisch_actief_enum_id] INT,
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
    [indicatie_afscherming_persoonsgegevens_enum_id] INT,
    [indicatie_overleden_enum_id] INT,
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
    [ingeschreven_enum_id] INT,
    [in_oprichting_enum_id] INT,
    [kvk_nummer] NVARCHAR(8),
    [nnpid] INT,
    [rechtsvorm_enum_id] INT,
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
    [geconstateerd_enum_id] INT,
    [geometrie] GEOMETRY,
    [heeft_als_nevenadres_adresseerbaar_object_id] INT,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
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

CREATE TABLE [sbi_activiteit] (
    [sbi_activiteit_id] INT PRIMARY KEY,
    [datum_einde_sbi_activiteit] DATE,
    [datum_ingang_sbi_activiteit] DATE,
    [hoofdniveau] NVARCHAR(60),
    [hoofdniveau_omschrijving] NVARCHAR(100),
    [naam_activiteit] NVARCHAR(60),
    [sbi_code] NVARCHAR(10),
    [sbi_groep] NVARCHAR(10),
    [sbi_groep_omschrijving] NVARCHAR(100)
);

CREATE TABLE [sbi_activiteit_vestiging] (
    [sbi_activiteit_vestiging_id] INT PRIMARY KEY,
    [indicatie_hoofdactiviteit] NVARCHAR(100),
    [sbi_code] NVARCHAR(50),
    [vestiging_id] INT
);

CREATE TABLE [soort_rechtsvorm_enum] (
    [soort_rechtsvorm_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [soort_rechtsvorm_enum] ([soort_rechtsvorm_enum_id], value) VALUES
    (1, 'BESLOTEN_VENNOOTSCHAP'),
    (2, 'COMMANDITAIRE_VENNOOTSCHAP'),
    (3, 'COOPERATIE_EUROPEES_ECONOMISCHE_SAMENWERKING'),
    (4, 'EUROPESE_COOPERATIEVE_VENNOOTSCHAP'),
    (5, 'EUROPESE_NAAMLOZE_VENNOOTSCHAP'),
    (6, 'KAPITAALVENNOOTSCHAP_BINNEN_EER'),
    (7, 'KAPITAALVENNOOTSCHAP_BUITEN_EER'),
    (8, 'KERKELIJKE_ORGANISATIE'),
    (9, 'LEEG'),
    (10, 'MAATSCHAP'),
    (11, 'NAAMLOZE_VENNOOTSCHAP'),
    (12, 'ONBEKEND'),
    (13, 'ONDERLINGE_WAARBORG_MAATSCHAPPIJ'),
    (14, 'OVERIGE_BUITENLANDSE_RECHTSPERSOON_VENNOOTSCHAP'),
    (15, 'OVERIG_PRIVAATRECHTELIJKE_RECHTSPERSOON'),
    (16, 'PUBLIEKRECHTELIJKE_RECHTSPERSOON'),
    (17, 'REDERIJ'),
    (18, 'STICHTING'),
    (19, 'VENNOOTSCHAP_ONDER_FIRMA'),
    (20, 'VERENIGING'),
    (21, 'VERENIGING_VAN_EIGENAARS');

CREATE TABLE [vestiging] (
    [vestiging_id] INT PRIMARY KEY,
    [commerciele_vestiging_enum_id] INT,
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

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [sbi_activiteit_vestiging] ADD CONSTRAINT fk_sbi_activiteit_vestiging_vestiging FOREIGN KEY ([vestiging_id]) REFERENCES [vestiging] ([vestiging_id]);
-- unnamed (1 to 1..*, Connector_ID: 10907)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft FOREIGN KEY ([heeft_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 10921)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_is_hoofdvestiging_van FOREIGN KEY ([is_hoofdvestiging_van_maatschappelijke_activiteit_id]) REFERENCES [maatschappelijke_activiteit] ([maatschappelijke_activiteit_id]);
-- is_hoofdvestiging_van (0..1 to 0..1, Connector_ID: 10939)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_uitoefening_van_activiteiten FOREIGN KEY ([uitoefening_van_activiteiten_maatschappelijke_activiteit_id]) REFERENCES [maatschappelijke_activiteit] ([maatschappelijke_activiteit_id]);
-- uitoefening_van_activiteiten (0..* to 1, Connector_ID: 10940)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_heeft_als_eigenaar FOREIGN KEY ([heeft_als_eigenaar_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- heeft_als_eigenaar (0..1 to 1, Connector_ID: 10941)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY ([is_functionaris_van_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY ([heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY ([heeft_nevenlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY ([heeft_als_locatie_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY ([geconstateerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_indicatie_economisch_actief_enum_id FOREIGN KEY ([indicatie_economisch_actief_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_economisch_actief_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_persoonsgegevens_enum_id FOREIGN KEY ([indicatie_afscherming_persoonsgegevens_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY ([indicatie_overleden_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_ingeschreven_enum_id FOREIGN KEY ([ingeschreven_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- ingeschreven_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_in_oprichting_enum_id FOREIGN KEY ([in_oprichting_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- in_oprichting_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_rechtsvorm_enum_id FOREIGN KEY ([rechtsvorm_enum_id]) REFERENCES [soort_rechtsvorm_enum] ([soort_rechtsvorm_enum_id]);
-- rechtsvorm_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_commerciele_vestiging_enum_id FOREIGN KEY ([commerciele_vestiging_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- commerciele_vestiging_enum_id (1 to 1, Connector_ID: enum_ref)

