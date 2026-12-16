CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [appartementsrecht] (
    [kadastrale_onroerende_zaak_id] INT PRIMARY KEY
);

CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [vertrouwelijk_aanduiding] NVARCHAR(20)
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

CREATE TABLE [kadastrale_mutatie] (
    [kadastrale_mutatie_id] INT PRIMARY KEY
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

CREATE TABLE [kp_kdstrlmtt_kdstrlnrrndzk] (
    [kp_kdstrlmtt_kdstrlnrrndzk_id] INT PRIMARY KEY,
    [kadastrale_mutatie_id] INT,
    [kadastrale_onroerende_zaak_id] INT
);

CREATE TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] (
    [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id] INT PRIMARY KEY,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id] INT,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id] INT
);

CREATE TABLE [kp_rchtsprsn_kdstrlmtt] (
    [kp_rchtsprsn_kdstrlmtt_id] INT PRIMARY KEY,
    [rechtspersoon_id] INT,
    [kadastrale_mutatie_id] INT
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

CREATE TABLE [zakelijk_recht] (
    [zakelijk_recht_id] INT PRIMARY KEY,
    [aard_zakelijk_recht] NVARCHAR(255),
    [datum_einde_recht] DATE,
    [datum_ingang_recht] DATE,
    [heeft_betrekking_op_kadastrale_mutatie_id] INT,
    [identificatie_zakelijk_recht] NVARCHAR(255),
    [is_belast_met_zakelijk_recht_id] INT,
    [rust_op_kadastrale_onroerende_zaak_id] INT,
    [toelichting_bewaarder] NVARCHAR(100)
);

ALTER TABLE [appartementsrecht] ADD CONSTRAINT fk_appartementsrecht_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [kadastraal_perceel] ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_rchtsprsn_kdstrlmtt] ADD CONSTRAINT fk_kp_rchtsprsn_kdstrlmtt_1 FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- rechtspersoon (many-to-many junction, Connector_ID: 11527)

ALTER TABLE [kp_rchtsprsn_kdstrlmtt] ADD CONSTRAINT fk_kp_rchtsprsn_kdstrlmtt_2 FOREIGN KEY ([kadastrale_mutatie_id]) REFERENCES [kadastrale_mutatie] ([kadastrale_mutatie_id]);
-- kadastrale_mutatie (many-to-many junction, Connector_ID: 11527)

ALTER TABLE [kp_kdstrlmtt_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_kdstrlmtt_kdstrlnrrndzk_1 FOREIGN KEY ([kadastrale_mutatie_id]) REFERENCES [kadastrale_mutatie] ([kadastrale_mutatie_id]);
-- kadastrale_mutatie (many-to-many junction, Connector_ID: 11528)

ALTER TABLE [kp_kdstrlmtt_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_kdstrlmtt_kdstrlnrrndzk_2 FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11528)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY ([is_belast_met_zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE [kadastrale_onroerende_zaak_aantekening] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_aantekening_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 10953)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY ([rust_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_kadastrale_mutatie_id]) REFERENCES [kadastrale_mutatie] ([kadastrale_mutatie_id]);
-- heeft_betrekking_op (1 to 0..*, Connector_ID: 11529)

