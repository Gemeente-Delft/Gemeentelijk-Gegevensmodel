CREATE TABLE [aanduiding_eigenaar_gebruiker_enum] (
    [aanduiding_eigenaar_gebruiker_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [aanduiding_eigenaar_gebruiker_enum] ([aanduiding_eigenaar_gebruiker_enum_id], value) VALUES
    (1, 'EIGENAAR'),
    (2, 'EIGENAAR_GEBRUIKER'),
    (3, 'GEBRUIKER'),
    (4, 'LEEG'),
    (5, 'MEDEBELANGHEBBENDE'),
    (6, 'ONBEKEND');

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

CREATE TABLE [kadastrale_onroerende_zaak] (
    [kadastrale_onroerende_zaak_id] INT PRIMARY KEY,
    [appartementsrechtvolgnummer] INT,
    [begrenzing] GEOMETRY,
    [cultuurcode_onbebouwd] NVARCHAR(255),
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [gerelateerd_kadastrale_onroerende_zaak_id] INT,
    [identificatie] NVARCHAR(250),
    [kadastrale_gemeente] NVARCHAR(20),
    [kadastrale_gemeentecode] NVARCHAR(20),
    [koopjaar] INT,
    [koopsom] DECIMAL(10,2),
    [land_inrichting_rente_bedrag] DECIMAL(10,2),
    [land_inrichting_rente_eindejaar] INT,
    [ligging] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(1000),
    [oppervlakte] INT,
    [perceelnummer] INT,
    [sectie] NVARCHAR(2),
    [valutacode] NVARCHAR(255)
);

CREATE TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] (
    [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id] INT PRIMARY KEY,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id] INT,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id] INT
);

CREATE TABLE [kp_woz_objct_kdstrlnrrndzk] (
    [kp_woz_objct_kdstrlnrrndzk_id] INT PRIMARY KEY,
    [woz_object_id] INT,
    [kadastrale_onroerende_zaak_id] INT
);

CREATE TABLE [locatieaanduiding_woz_object] (
    [locatieaanduiding_woz_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [heeft_woz_object_id] INT,
    [locatie_omschrijving] NVARCHAR(100),
    [primair_enum_id] INT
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
    [ligt_aan_openbare_ruimte_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT,
    [verwijst_naar_locatieaanduiding_woz_object_id] INT
);

CREATE TABLE [openbare_ruimte] (
    [openbare_ruimte_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATETIME2,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd_enum_id] INT,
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

CREATE TABLE [pand] (
    [pand_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [bruto_inhoud_pand] INT,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATETIME2,
    [documentnummer] NVARCHAR(MAX),
    [eind_geldigheid] DATE,
    [geconstateerd_enum_id] INT,
    [geometrie_bovenaanzicht] GEOMETRY,
    [geometrie_maaiveld] GEOMETRY,
    [geometrie_punt] GEOMETRY,
    [hoogste_bouwlaag] INT,
    [identificatie] NVARCHAR(MAX),
    [laagste_bouwlaag] INT,
    [oorspronkelijk_bouwjaar] INT,
    [oppervlakte] INT,
    [relatieve_hoogteligging] INT,
    [status] NVARCHAR(255),
    [status_voortgang_bouw] NVARCHAR(255),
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

CREATE TABLE [soort_woz_object] (
    [soort_woz_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_soort_objectcode] DATE,
    [datum_einde_geldigheid_soort_objectcode] DATE,
    [naam_soort_objectcode] NVARCHAR(255),
    [opmerkingen_soort_objectcode] NVARCHAR(255),
    [soortobjectcode] INT
);

CREATE TABLE [woz_belang] (
    [woz_belang_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [eigenaar_gebruiker_enum_id] INT,
    [heeft_rechtspersoon_id] INT,
    [heeft_woz_object_id] INT
);

CREATE TABLE [woz_deelobject] (
    [woz_deelobject_id] INT PRIMARY KEY,
    [bestaat_uit_adresseerbaar_object_id] INT,
    [bestaat_uit_pand_id] INT,
    [code_woz_deelobject] NVARCHAR(255),
    [datum_begin_geldigheid_deelobject] DATE,
    [datum_einde_geldigheid_deelobject] DATE,
    [is_onderdeel_van_woz_object_id] INT,
    [status_woz_deelobject] NVARCHAR(255),
    [woz_deelobject_nummer] INT
);

CREATE TABLE [woz_object] (
    [woz_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_woz_object] DATE,
    [datum_einde_geldigheid_woz_object] DATE,
    [datum_waardepeiling] DATE,
    [gebruikscode] NVARCHAR(255),
    [geometrie_woz_object] GEOMETRY,
    [grondoppervlakte] BIGINT,
    [ligt_aan_openbare_ruimte_id] INT,
    [soortobjectcode] NVARCHAR(255),
    [status_woz_object] NVARCHAR(255),
    [vastgestelde_waarde] BIGINT,
    [woz_objectnummer] NVARCHAR(12)
);

CREATE TABLE [woz_waarde] (
    [woz_waarde_id] INT PRIMARY KEY,
    [datum_peiling_toestand] DATE,
    [datum_waardepeiling] DATE,
    [is_voor_woz_object_id] INT,
    [status_beschikking] NVARCHAR(255),
    [vastgestelde_waarde] BIGINT
);

ALTER TABLE [kp_woz_objct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_woz_objct_kdstrlnrrndzk_1 FOREIGN KEY ([woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- woz_object (many-to-many junction, Connector_ID: 10951)

ALTER TABLE [kp_woz_objct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_woz_objct_kdstrlnrrndzk_2 FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10951)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [woz_waarde] ADD CONSTRAINT fk_woz_waarde_is_voor FOREIGN KEY ([is_voor_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- is_voor (0..* to 1, Connector_ID: 10902)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_is_onderdeel_van FOREIGN KEY ([is_onderdeel_van_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- is_onderdeel_van (1..* to 1, Connector_ID: 10903)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_bestaat_uit FOREIGN KEY ([bestaat_uit_pand_id]) REFERENCES [pand] ([pand_id]);
-- bestaat_uit (0..* to 0..1, Connector_ID: 11104)

ALTER TABLE [woz_object] ADD CONSTRAINT fk_woz_object_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 0..1, Connector_ID: 11109)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_bestaat_uit_2 FOREIGN KEY ([bestaat_uit_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- bestaat_uit (1..* to 0..1, Connector_ID: 11114)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE [woz_belang] ADD CONSTRAINT fk_woz_belang_heeft FOREIGN KEY ([heeft_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- heeft (1 to 1..*, Connector_ID: 11324)

ALTER TABLE [woz_belang] ADD CONSTRAINT fk_woz_belang_heeft_2 FOREIGN KEY ([heeft_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- heeft (1 to 1..*, Connector_ID: 11325)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_verwijst_naar FOREIGN KEY ([verwijst_naar_locatieaanduiding_woz_object_id]) REFERENCES [locatieaanduiding_woz_object] ([locatieaanduiding_woz_object_id]);
-- verwijst_naar (0..1 to 1, Connector_ID: 11353)

ALTER TABLE [locatieaanduiding_woz_object] ADD CONSTRAINT fk_locatieaanduiding_woz_object_heeft FOREIGN KEY ([heeft_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- heeft (1 to 1, Connector_ID: 11354)

ALTER TABLE [locatieaanduiding_woz_object] ADD CONSTRAINT fk_locatieaanduiding_woz_object_primair_enum_id FOREIGN KEY ([primair_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- primair_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [woz_belang] ADD CONSTRAINT fk_woz_belang_eigenaar_gebruiker_enum_id FOREIGN KEY ([eigenaar_gebruiker_enum_id]) REFERENCES [aanduiding_eigenaar_gebruiker_enum] ([aanduiding_eigenaar_gebruiker_enum_id]);
-- eigenaar_gebruiker_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY ([geconstateerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [openbare_ruimte] ADD CONSTRAINT fk_openbare_ruimte_geconstateerd_enum_id FOREIGN KEY ([geconstateerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [pand] ADD CONSTRAINT fk_pand_geconstateerd_enum_id FOREIGN KEY ([geconstateerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

