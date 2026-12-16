CREATE TABLE [buurt] (
    [buurt_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [code] NVARCHAR(2),
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [is_object_id] INT,
    [ligt_in_openbare_ruimte_id] INT,
    [naam] NVARCHAR(40),
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [inrichtingselement] (
    [inrichtingselement_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_inrichtingselement] DATE,
    [datum_einde_geldigheid_inrichtingselement] DATE,
    [geometrie_inrichtingselement] GEOMETRY,
    [identificatie_inrichtingselement] NVARCHAR(255),
    [is_object_id] INT,
    [lod0_geometrie_inrichtingselement] GEOMETRY,
    [plus_type_inrichtingselement] NVARCHAR(255),
    [relatieve_hoogteligging_inrichtingselement] INT,
    [status_inrichtingselement] NVARCHAR(255),
    [type_inrichtingselement] NVARCHAR(255)
);

CREATE TABLE [kadastraal_perceel] (
    [object_id] INT PRIMARY KEY,
    [aanduiding_soort_grootte] NVARCHAR(255),
    [begrenzing_perceel] GEOMETRY,
    [grootte_perceel] DECIMAL(10,2),
    [indicatie_deelperceel] BIT,
    [is_object_id] INT,
    [omschrijving_deelperceel] NVARCHAR(20),
    [plaatscoordinaten_perceel] GEOMETRY
);

CREATE TABLE [kadastrale_onroerende_zaak] (
    [object_id] INT PRIMARY KEY,
    [appartementsrechtvolgnummer] INT,
    [begrenzing] GEOMETRY,
    [cultuurcode_onbebouwd] NVARCHAR(255),
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [gerelateerd_kadastrale_onroerende_zaak_id] INT,
    [identificatie] NVARCHAR(250),
    [is_object_id] INT,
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

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
);

CREATE TABLE [kunstwerkdeel] (
    [kunstwerkdeel_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_kunstwerkdeel] DATE,
    [datum_einde_geldigheid_kunstwerkdeel] DATE,
    [geometrie_kunstwerkdeel] NVARCHAR(255),
    [identificatie_kunstwerkdeel] NVARCHAR(255),
    [is_object_id] INT,
    [lod0_geometrie_kunstwerkdeel] GEOMETRY,
    [lod1_geometrie_kunstwerkdeel] GEOMETRY,
    [lod2_geometrie_kunstwerkdeel] GEOMETRY,
    [lod3_geometrie_kunstwerkdeel] GEOMETRY,
    [relatieve_hoogteligging_kunstwerkdeel] INT,
    [status_kunstwerkdeel] NVARCHAR(255)
);

CREATE TABLE [ligplaats] (
    [ligplaats_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [is_object_id] INT,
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
    [indicatie_economisch_actief] BIT,
    [is_functionaris_van_natuurlijk_persoon_id] INT,
    [is_object_id] INT,
    [kvk_nummer] NVARCHAR(8),
    [rechtsvorm] NVARCHAR(100),
    [rsin] NVARCHAR(10),
    [statutaire_naam] NVARCHAR(100),
    [telefoonnummer] NVARCHAR(20),
    [url] NVARCHAR(100)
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
    [is_object_id] INT,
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
    [is_object_id] INT,
    [kvk_nummer] NVARCHAR(8),
    [nnpid] INT,
    [rechtsvorm] NVARCHAR(255),
    [rsin_nummer] NVARCHAR(8),
    [statutaire_naam] NVARCHAR(500),
    [statutaire_zetel] NVARCHAR(40),
    [website_url] NVARCHAR(200)
);

CREATE TABLE [object] (
    [object_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [domein] NVARCHAR(200),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(50),
    [indicatie_risico] BIT,
    [is_vaartuig_id] INT,
    [is_voertuig_id] INT,
    [kadastrale_aanduiding] NVARCHAR(30),
    [naam] NVARCHAR(200),
    [objecttype] NVARCHAR(3),
    [toelichting] NVARCHAR(MAX)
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
    [is_object_id] INT,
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
    [geconstateerd] BIT,
    [geometrie_bovenaanzicht] GEOMETRY,
    [geometrie_maaiveld] GEOMETRY,
    [geometrie_punt] GEOMETRY,
    [hoogste_bouwlaag] INT,
    [identificatie] NVARCHAR(MAX),
    [is_object_id] INT,
    [laagste_bouwlaag] INT,
    [oorspronkelijk_bouwjaar] INT,
    [oppervlakte] INT,
    [relatieve_hoogteligging] INT,
    [status] NVARCHAR(255),
    [status_voortgang_bouw] NVARCHAR(255),
    [versie] INT,
    [zonder_verblijfsobject_ligt_in_buurt_id] INT
);

CREATE TABLE [standplaats] (
    [standplaats_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [is_object_id] INT,
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [vaartuig] (
    [vaartuig_id] INT PRIMARY KEY,
    [breedte] INT,
    [hoogte] INT,
    [kleur] NVARCHAR(20),
    [lengte] INT,
    [naam_vaartuig] NVARCHAR(250),
    [registratienummer] NVARCHAR(80)
);

CREATE TABLE [voertuig] (
    [voertuig_id] INT PRIMARY KEY,
    [kenteken] NVARCHAR(12),
    [kleur] NVARCHAR(200),
    [land] NVARCHAR(200),
    [merk] NVARCHAR(200),
    [type] NVARCHAR(200)
);

CREATE TABLE [waterdeel] (
    [waterdeel_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_waterdeel] DATE,
    [datum_einde_geldigheid_waterdeel] DATE,
    [geometrie_waterdeel] GEOMETRY,
    [identificatie_waterdeel] NVARCHAR(255),
    [is_object_id] INT,
    [plus_type_waterdeel] NVARCHAR(255),
    [relatieve_hoogteligging_waterdeel] INT,
    [status_waterdeel] NVARCHAR(255),
    [type_waterdeel] NVARCHAR(255)
);

ALTER TABLE [kadastraal_perceel] ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY ([object_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gen_object FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- Generalization to object

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY ([is_functionaris_van_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11030)

ALTER TABLE [kunstwerkdeel] ADD CONSTRAINT fk_kunstwerkdeel_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11033)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11035)

ALTER TABLE [kadastraal_perceel] ADD CONSTRAINT fk_kadastraal_perceel_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11038)

ALTER TABLE [waterdeel] ADD CONSTRAINT fk_waterdeel_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11039)

ALTER TABLE [inrichtingselement] ADD CONSTRAINT fk_inrichtingselement_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11043)

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11044)

ALTER TABLE [maatschappelijke_activiteit] ADD CONSTRAINT fk_maatschappelijke_activiteit_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11045)

ALTER TABLE [standplaats] ADD CONSTRAINT fk_standplaats_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11100)

ALTER TABLE [pand] ADD CONSTRAINT fk_pand_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11103)

ALTER TABLE [openbare_ruimte] ADD CONSTRAINT fk_openbare_ruimte_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11108)

ALTER TABLE [ligplaats] ADD CONSTRAINT fk_ligplaats_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11117)

ALTER TABLE [pand] ADD CONSTRAINT fk_pand_zonder_verblijfsobject_ligt_in FOREIGN KEY ([zonder_verblijfsobject_ligt_in_buurt_id]) REFERENCES [buurt] ([buurt_id]);
-- zonder_verblijfsobject_ligt_in (0..* to 0..1, Connector_ID: 11122)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY ([ligt_in_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11124)

ALTER TABLE [object] ADD CONSTRAINT fk_object_is FOREIGN KEY ([is_voertuig_id]) REFERENCES [voertuig] ([voertuig_id]);
-- IS (0..1 to 0..1, Connector_ID: 12191)

ALTER TABLE [object] ADD CONSTRAINT fk_object_is_2 FOREIGN KEY ([is_vaartuig_id]) REFERENCES [vaartuig] ([vaartuig_id]);
-- IS (0..1 to 0..1, Connector_ID: 12237)

