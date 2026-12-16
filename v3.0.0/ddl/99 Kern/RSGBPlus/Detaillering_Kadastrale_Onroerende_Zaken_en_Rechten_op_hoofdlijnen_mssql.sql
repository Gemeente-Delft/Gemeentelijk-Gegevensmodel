CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [appartementsrecht] (
    [kadastrale_onroerende_zaak_id] INT PRIMARY KEY
);

CREATE TABLE [appartementsrechtsplitsing] (
    [appartementsrechtsplitsing_id] INT PRIMARY KEY,
    [ddentificatie_appartementsrechtsplitsing] NVARCHAR(250),
    [type_splitsing] NVARCHAR(255)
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

CREATE TABLE [kadastrale_onroerende_zaak_aantekening] (
    [kadastrale_onroerende_zaak_aantekening_id] INT PRIMARY KEY,
    [aard_aantekening_kadastraal_object] NVARCHAR(255),
    [beschrijving_aantekening_kadastraal_object] NVARCHAR(24),
    [datum_begin_aantekening_kadastraal_object] DATE,
    [datum_einde_aantekening_kadastraal_object] DATE,
    [heeft_betrekking_op_kadastrale_onroerende_zaak_id] INT,
    [kadaster_identificatie_aantekening] NVARCHAR(255)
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

CREATE TABLE [kp_zkljkrcht_tnmstllng] (
    [kp_zkljkrcht_tnmstllng_id] INT PRIMARY KEY,
    [zakelijk_recht_id] INT,
    [tenaamstelling_id] INT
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

CREATE TABLE [tenaamstelling] (
    [tenaamstelling_id] INT PRIMARY KEY,
    [aandeel_in_recht] NVARCHAR(255),
    [burgerlijke_staat_ten_tijde_van_verkrijging] NVARCHAR(255),
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [exploitantcode] NVARCHAR(255),
    [heeft_betrekking_op_zakelijk_recht_id] INT,
    [heeft_rechtspersoon_id] INT,
    [identificatie_tenaamstelling] NVARCHAR(255),
    [verklaring_inzake_derden_bescherming] NVARCHAR(100),
    [verkregen_namens_samenwerkingsverband] NVARCHAR(255)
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

CREATE TABLE [zekerheidsrecht] (
    [zekerheidsrecht_id] INT PRIMARY KEY,
    [aandeel_in_betrokken_recht] NVARCHAR(255),
    [bezwaart_tenaamstelling_id] INT,
    [datum_einde_recht] DATE,
    [datum_ingang_recht] DATE,
    [identificatie_zekerheidsrecht] NVARCHAR(255),
    [omschrijving_betrokken_recht] NVARCHAR(255),
    [rust_op_kadastrale_onroerende_zaak_id] INT,
    [type_zekerheidsrecht] NVARCHAR(255)
);

ALTER TABLE [appartementsrecht] ADD CONSTRAINT fk_appartementsrecht_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [kadastraal_perceel] ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_zkljkrcht_tnmstllng] ADD CONSTRAINT fk_kp_zkljkrcht_tnmstllng_1 FOREIGN KEY ([zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- zakelijk_recht (many-to-many junction, Connector_ID: 10909)

ALTER TABLE [kp_zkljkrcht_tnmstllng] ADD CONSTRAINT fk_kp_zkljkrcht_tnmstllng_2 FOREIGN KEY ([tenaamstelling_id]) REFERENCES [tenaamstelling] ([tenaamstelling_id]);
-- tenaamstelling (many-to-many junction, Connector_ID: 10909)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY ([is_belast_met_zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE [zekerheidsrecht] ADD CONSTRAINT fk_zekerheidsrecht_bezwaart FOREIGN KEY ([bezwaart_tenaamstelling_id]) REFERENCES [tenaamstelling] ([tenaamstelling_id]);
-- bezwaart (0..* to 0..1, Connector_ID: 10910)

ALTER TABLE [tenaamstelling] ADD CONSTRAINT fk_tenaamstelling_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 10911)

ALTER TABLE [tenaamstelling] ADD CONSTRAINT fk_tenaamstelling_heeft FOREIGN KEY ([heeft_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 10912)

ALTER TABLE [kadastrale_onroerende_zaak_aantekening] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_aantekening_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 10953)

ALTER TABLE [zekerheidsrecht] ADD CONSTRAINT fk_zekerheidsrecht_rust_op FOREIGN KEY ([rust_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- rust_op (0..* to 0..1, Connector_ID: 10954)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY ([rust_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

