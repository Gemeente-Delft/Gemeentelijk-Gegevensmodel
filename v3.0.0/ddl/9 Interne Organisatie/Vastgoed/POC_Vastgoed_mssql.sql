CREATE TABLE [adresaanduiding] (
    [adresaanduiding_id] INT PRIMARY KEY,
    [adres] INT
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

CREATE TABLE [kp_kdstrlnrrndzk_adrsnddng] (
    [kp_kdstrlnrrndzk_adrsnddng_id] INT PRIMARY KEY,
    [kadastrale_onroerende_zaak_id] INT,
    [adresaanduiding_id] INT
);

CREATE TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] (
    [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id] INT PRIMARY KEY,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id] INT,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id] INT
);

CREATE TABLE [kp_vstgdbjct_kdstrlnrrndzk] (
    [kp_vstgdbjct_kdstrlnrrndzk_id] INT PRIMARY KEY,
    [vastgoedobject_id] INT,
    [kadastrale_onroerende_zaak_id] INT
);

CREATE TABLE [monumenttypering_enum] (
    [monumenttypering_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [monumenttypering_enum] ([monumenttypering_enum_id], value) VALUES
    (1, 'BESCHERMD_STADSGEZICHT'),
    (2, 'DEELS_RIJKSMONUMENT'),
    (3, 'GEEN_MONUMENT'),
    (4, 'GEMEENTELIJK_MONUMENT'),
    (5, 'JA'),
    (6, 'LEEG'),
    (7, 'NEE'),
    (8, 'ONBEKEND'),
    (9, 'RIJKSMONUMENT');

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

CREATE TABLE [vastgoedobject] (
    [vastgoedobject_id] INT PRIMARY KEY,
    [aantal_etages] INT,
    [aantal_parkeerplaatsen] INT,
    [aantal_rioleringen] INT,
    [adresaanduiding] NVARCHAR(255),
    [afgekochte_erfpacht] BIT,
    [afgesproken_conditiescore] NVARCHAR(255),
    [afkoopwaarde] DECIMAL(10,2),
    [asbestrapportage_aanwezig] BIT,
    [bedrag_aankoop] DECIMAL(10,2),
    [bestemmingsplan] NVARCHAR(200),
    [boekwaarde] DECIMAL(10,2),
    [bouwjaar] INT,
    [bouwwerk] NVARCHAR(80),
    [bovenliggend_niveau] NVARCHAR(80),
    [bovenliggend_niveaucode] NVARCHAR(20),
    [bruto_vloeroppervlakte] INT,
    [co2_uitstoot] INT,
    [conditiescore] NVARCHAR(255),
    [datum_afstoten] DATE,
    [datum_berekening_oppervlak] DATE,
    [datum_eigendom] DATE,
    [datum_verkoop] DATE,
    [deelportefeuille] NVARCHAR(80),
    [energiekosten] DECIMAL(10,2),
    [energielabel] NVARCHAR(255),
    [energieverbruik] INT,
    [fiscale_waarde] DECIMAL(10,2),
    [foto] VARBINARY(MAX),
    [gearchiveerd] BIT,
    [herbouwwaarde] DECIMAL(10,2),
    [hoofdstuk] NVARCHAR(80),
    [identificatie] NVARCHAR(80),
    [jaar_laatste_renovatie] INT,
    [kostenplaats] NVARCHAR(80),
    [locatie] GEOMETRY,
    [marktwaarde] DECIMAL(10,2),
    [monument_enum_id] INT,
    [naam] NVARCHAR(80),
    [objectstatus] NVARCHAR(40),
    [objectstatuscode] NVARCHAR(40),
    [objecttype] NVARCHAR(80),
    [objecttypecode] NVARCHAR(40),
    [omschrijving] NVARCHAR(80),
    [onderhoudscategorie] NVARCHAR(80),
    [oppervlakte_kantoor] INT,
    [portefeuille] NVARCHAR(80),
    [portefeuillecode] NVARCHAR(40),
    [provincie] NVARCHAR(255),
    [toelichting] NVARCHAR(MAX),
    [verhuurbaar_vloeroppervlak] INT,
    [verkoopbaarheid] NVARCHAR(80),
    [verkoopbedrag] DECIMAL(10,2),
    [verzekerde_waarde] DECIMAL(10,2),
    [waarde_grond] DECIMAL(10,2),
    [waarde_opstal] DECIMAL(10,2),
    [wijk] NVARCHAR(255),
    [woz_waarde] DECIMAL(10,2)
);

CREATE TABLE [verhuurbaar_eenheid] (
    [verhuurbaar_eenheid_id] INT PRIMARY KEY,
    [adres] NVARCHAR(350),
    [afmeting] INT,
    [bezetting] INT,
    [datum_einde] DATE,
    [datum_start] DATE,
    [datum_werkelijk_begin] DATE,
    [datum_werkelijk_einde] DATE,
    [heeft_vastgoedobject_id] INT,
    [huurprijs] DECIMAL(10,2),
    [identificatie] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [netto_omtrek] INT,
    [netto_oppervlak] INT,
    [opmerkingen] NVARCHAR(MAX),
    [type] NVARCHAR(80)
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

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_vstgdbjct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_1 FOREIGN KEY ([vastgoedobject_id]) REFERENCES [vastgoedobject] ([vastgoedobject_id]);
-- vastgoedobject (many-to-many junction, Connector_ID: 11336)

ALTER TABLE [kp_vstgdbjct_kdstrlnrrndzk] ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_2 FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11336)

ALTER TABLE [kp_kdstrlnrrndzk_adrsnddng] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_adrsnddng_1 FOREIGN KEY ([kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11373)

ALTER TABLE [kp_kdstrlnrrndzk_adrsnddng] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_adrsnddng_2 FOREIGN KEY ([adresaanduiding_id]) REFERENCES [adresaanduiding] ([adresaanduiding_id]);
-- adresaanduiding (many-to-many junction, Connector_ID: 11373)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY ([is_belast_met_zakelijk_recht_id]) REFERENCES [zakelijk_recht] ([zakelijk_recht_id]);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE [zakelijk_recht] ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY ([rust_op_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([kadastrale_onroerende_zaak_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [verhuurbaar_eenheid] ADD CONSTRAINT fk_verhuurbaar_eenheid_heeft FOREIGN KEY ([heeft_vastgoedobject_id]) REFERENCES [vastgoedobject] ([vastgoedobject_id]);
-- heeft (1 to 0..*, Connector_ID: 11335)

ALTER TABLE [vastgoedobject] ADD CONSTRAINT fk_vastgoedobject_monument_enum_id FOREIGN KEY ([monument_enum_id]) REFERENCES [monumenttypering_enum] ([monumenttypering_enum_id]);
-- monument_enum_id (1 to 1, Connector_ID: enum_ref)

