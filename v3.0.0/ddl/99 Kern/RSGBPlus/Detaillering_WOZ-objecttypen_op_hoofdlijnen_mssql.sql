CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [appartementsrecht] (
    [kadastrale_onroerende_zaak_id] INT PRIMARY KEY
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

CREATE TABLE [kadastraal_perceel] (
    [kadastrale_onroerende_zaak_id] INT PRIMARY KEY,
    [aanduiding_soort_grootte] NVARCHAR(255),
    [begrenzing_perceel] GEOMETRY,
    [grootte_perceel] DECIMAL(10,2),
    [indicatie_deelperceel] BIT,
    [omschrijving_deelperceel] NVARCHAR(20),
    [plaatscoordinaten_perceel] GEOMETRY
);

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

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
);

CREATE TABLE [kp_vrbljfsbjct_pnd] (
    [kp_vrbljfsbjct_pnd_id] INT PRIMARY KEY,
    [verblijfsobject_id] INT,
    [pand_id] INT
);

CREATE TABLE [kp_woz_objct_kdstrlnrrndzk] (
    [kp_woz_objct_kdstrlnrrndzk_id] INT PRIMARY KEY,
    [woz_object_id] INT,
    [kadastrale_onroerende_zaak_id] INT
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
    [ligt_aan_openbare_ruimte_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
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

CREATE TABLE [overig_benoemd_terrein] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [gebruiksdoel_overig_benoemd_terrein] NVARCHAR(255),
    [heeft_als_officieel_adres_overige_adresseerbaar_object_aanduiding_id] INT,
    [overig_benoemd_terrein_identificatie] NVARCHAR(255)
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
    [parttime_werkzame_mannen] INT,
    [parttime_werkzame_vrouwen] INT,
    [toevoeging_adres] NVARCHAR(100),
    [totaal_werkzame_personen] INT,
    [verkorte_naam] NVARCHAR(45),
    [vestigingsnummer] NVARCHAR(12)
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

CREATE TABLE [zakelijk_recht] (
    [zakelijk_recht_id] INT PRIMARY KEY,
    [aard_zakelijk_recht] NVARCHAR(255),
    [datum_einde_recht] DATE,
    [datum_ingang_recht] DATE,
    [identificatie_zakelijk_recht] NVARCHAR(255),
    [is_belast_met_zakelijk_recht_id] INT,
    [rust_op_kadastrale_onroerende_zaak_id] INT,
    [toelichting_bewaarder] NVARCHAR(100)
);

ALTER TABLE [ligplaats] ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [standplaats] ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [verblijfsobject] ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [appartementsrecht] ADD CONSTRAINT fk_appartementsrecht_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [kadastraal_perceel] ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [overig_benoemd_terrein] ADD CONSTRAINT fk_overig_benoemd_terrein_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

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

ALTER TABLE [kp_woz_objct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_woz_objct_kdstrlnrrndzk_1 FOREIGN KEY ([woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- woz_object (many-to-many junction, Connector_ID: 10951)

ALTER TABLE [kp_woz_objct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_woz_objct_kdstrlnrrndzk_2 FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10951)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_vrbljfsbjct_pnd] ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_1 FOREIGN KEY ([verblijfsobject_id]) REFERENCES [verblijfsobject] ([adresseerbaar_object_id]);
-- verblijfsobject (many-to-many junction, Connector_ID: 11105)

ALTER TABLE [kp_vrbljfsbjct_pnd] ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_2 FOREIGN KEY ([pand_id]) REFERENCES [pand] ([pand_id]);
-- pand (many-to-many junction, Connector_ID: 11105)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY ([is_belast_met_zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE [woz_waarde] ADD CONSTRAINT fk_woz_waarde_is_voor FOREIGN KEY ([is_voor_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- is_voor (0..* to 1, Connector_ID: 10902)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_is_onderdeel_van FOREIGN KEY ([is_onderdeel_van_woz_object_id]) REFERENCES [woz_object] ([woz_object_id]);
-- is_onderdeel_van (1..* to 1, Connector_ID: 10903)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft FOREIGN KEY ([heeft_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 10921)

ALTER TABLE [overig_gebouwd_object] ADD CONSTRAINT fk_overig_gebouwd_object_heeft_als_officieel_adres FOREIGN KEY ([heeft_als_officieel_adres_overige_adresseerbaar_object_aanduiding_id]) REFERENCES [overige_adresseerbaar_object_aanduiding] ([nummeraanduiding_id]);
-- heeft_als_officieel_adres (0..1 to 0..1, Connector_ID: 10923)

ALTER TABLE [overig_benoemd_terrein] ADD CONSTRAINT fk_overig_benoemd_terrein_heeft_als_officieel_adres FOREIGN KEY ([heeft_als_officieel_adres_overige_adresseerbaar_object_aanduiding_id]) REFERENCES [overige_adresseerbaar_object_aanduiding] ([nummeraanduiding_id]);
-- heeft_als_officieel_adres (0..1 to 1, Connector_ID: 10932)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY ([rust_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_bestaat_uit FOREIGN KEY ([bestaat_uit_pand_id]) REFERENCES [pand] ([pand_id]);
-- bestaat_uit (0..* to 0..1, Connector_ID: 11104)

ALTER TABLE [woz_object] ADD CONSTRAINT fk_woz_object_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 0..1, Connector_ID: 11109)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY ([heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY ([heeft_nevenlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE [woz_deelobject] ADD CONSTRAINT fk_woz_deelobject_bestaat_uit_2 FOREIGN KEY ([bestaat_uit_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- bestaat_uit (1..* to 0..1, Connector_ID: 11114)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_heeft_als_adres FOREIGN KEY ([heeft_als_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_adres (0..* to 0..1, Connector_ID: 11129)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY ([heeft_als_locatie_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

