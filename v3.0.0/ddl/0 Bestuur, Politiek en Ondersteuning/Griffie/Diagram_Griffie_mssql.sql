CREATE TABLE [deelnemersrol_enum] (
    [deelnemersrol_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [deelnemersrol_enum] ([deelnemersrol_enum_id], value) VALUES
    (1, 'INSPREKER'),
    (2, 'OVERIG'),
    (3, 'PORTEFEUILLEHOUDER'),
    (4, 'RAADSLID'),
    (5, 'STATENLID'),
    (6, 'VICE_VOORZITTER'),
    (7, 'VOORZITTER');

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

CREATE TABLE [ingezetene] (
    [ingezetene_id] INT PRIMARY KEY,
    [aanduiding_europees_kiesrecht] BIT,
    [aanduiding_uitgesloten_kiesrecht] BIT,
    [datum_verkrijging_verblijfstitel] DATE,
    [datum_verlies_verblijfstitel] DATE,
    [indicatie_blokkering] NVARCHAR(1),
    [indicatie_curateleregister] NVARCHAR(1),
    [indicatie_gezag_minderjarige] NVARCHAR(1)
);

CREATE TABLE [raadscommissie] (
    [raadscommissie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(250)
);

CREATE TABLE [raadsstuk] (
    [raadsstuk_id] INT PRIMARY KEY,
    [besloten] BIT,
    [datum_expiratie] DATETIME2,
    [datum_publicatie] DATETIME2,
    [datum_registratie] DATETIME2,
    [document_id] INT,
    [type_raadsstuk] NVARCHAR(80)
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

CREATE TABLE [stemmingsresultaattype_enum] (
    [stemmingsresultaattype_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [stemmingsresultaattype_enum] ([stemmingsresultaattype_enum_id], value) VALUES
    (1, 'GELIJK'),
    (2, 'TEGEN'),
    (3, 'VOOR');

CREATE TABLE [stemmingstype_enum] (
    [stemmingstype_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [stemmingstype_enum] ([stemmingstype_enum_id], value) VALUES
    (1, 'HOOFDELIJK'),
    (2, 'REGULIER'),
    (3, 'SCHRIFTELIJK');

CREATE TABLE [collegelid] (
    [ingezetene_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(250),
    [datum_aanstelling] DATE,
    [datum_uittreding] DATE,
    [fractie] NVARCHAR(250),
    [portefeuille] NVARCHAR(200),
    [titel] NVARCHAR(80),
    [voornaam] NVARCHAR(250)
);

CREATE TABLE [vergadering] (
    [vergadering_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_raadscommissie_id] INT,
    [heeft_verslag_raadsstuk_id] INT,
    [locatie] NVARCHAR(250),
    [starttijd] DATETIME2,
    [titel] NVARCHAR(250)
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

CREATE TABLE [kp_rdsstk_vrgdrng] (
    [kp_rdsstk_vrgdrng_id] INT PRIMARY KEY,
    [raadsstuk_id] INT,
    [vergadering_id] INT
);

CREATE TABLE [video_opname] (
    [video_opname_id] INT PRIMARY KEY,
    [bestandsgrootte] INT,
    [betreft_vergadering_id] INT,
    [datumtijd] DATETIME2,
    [lengte] INT,
    [videoformaat] NVARCHAR(80)
);

CREATE TABLE [aanwezige_deelnemer] (
    [aanwezige_deelnemer_id] INT PRIMARY KEY,
    [aanvang_aanwezigheid] DATETIME2,
    [einde_aanwezigheid] DATETIME2,
    [is_collegelid_id] INT,
    [is_natuurlijk_persoon_id] INT,
    [naam] NVARCHAR(250),
    [rol_enum_id] INT,
    [vergadering_id] INT,
    [vertegenwoordigt_organisatie] NVARCHAR(250)
);

CREATE TABLE [agendapunt] (
    [agendapunt_id] INT PRIMARY KEY,
    [betreft_video_opname_id] INT,
    [heeft_vergadering_id] INT,
    [nummer] INT,
    [omschrijving] NVARCHAR(MAX),
    [titel] NVARCHAR(250)
);

CREATE TABLE [raadslid] (
    [ingezetene_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(250),
    [datum_aanstelling] DATE,
    [datum_uittreding] DATE,
    [fractie] NVARCHAR(250),
    [is_aanwezige_deelnemer_id] INT,
    [titel] NVARCHAR(80),
    [voornaam] NVARCHAR(250)
);

CREATE TABLE [kp_rdsstk_agndpnt] (
    [kp_rdsstk_agndpnt_id] INT PRIMARY KEY,
    [raadsstuk_id] INT,
    [agendapunt_id] INT
);

CREATE TABLE [stemming] (
    [stemming_id] INT PRIMARY KEY,
    [betreft_raadsstuk_id] INT,
    [hoort_bij_agendapunt_id] INT,
    [resultaat_enum_id] INT,
    [stemmingstype_enum_id] INT
);

CREATE TABLE [indiener] (
    [indiener_id] INT PRIMARY KEY,
    [is_collegelid_id] INT,
    [is_raadslid_id] INT,
    [is_rechtspersoon_id] INT,
    [naam] NVARCHAR(250),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [kp_rdsld_rdscmmss] (
    [kp_rdsld_rdscmmss_id] INT PRIMARY KEY,
    [raadslid_id] INT,
    [raadscommissie_id] INT
);

CREATE TABLE [kp_indnr_rdsstk] (
    [kp_indnr_rdsstk_id] INT PRIMARY KEY,
    [indiener_id] INT,
    [raadsstuk_id] INT
);

ALTER TABLE [collegelid] ADD CONSTRAINT fk_collegelid_gen_ingezetene FOREIGN KEY ([ingezetene_id]) REFERENCES [ingezetene] ([ingezetene_id]);
-- Generalization to ingezetene

ALTER TABLE [raadslid] ADD CONSTRAINT fk_raadslid_gen_ingezetene FOREIGN KEY ([ingezetene_id]) REFERENCES [ingezetene] ([ingezetene_id]);
-- Generalization to ingezetene

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_rdsstk_vrgdrng] ADD CONSTRAINT fk_kp_rdsstk_vrgdrng_1 FOREIGN KEY ([raadsstuk_id]) REFERENCES [raadsstuk] ([raadsstuk_id]);
-- raadsstuk (many-to-many junction, Connector_ID: 12270)

ALTER TABLE [kp_rdsstk_vrgdrng] ADD CONSTRAINT fk_kp_rdsstk_vrgdrng_2 FOREIGN KEY ([vergadering_id]) REFERENCES [vergadering] ([vergadering_id]);
-- vergadering (many-to-many junction, Connector_ID: 12270)

ALTER TABLE [kp_rdsld_rdscmmss] ADD CONSTRAINT fk_kp_rdsld_rdscmmss_1 FOREIGN KEY ([raadslid_id]) REFERENCES [raadslid] ([ingezetene_id]);
-- raadslid (many-to-many junction, Connector_ID: 12273)

ALTER TABLE [kp_rdsld_rdscmmss] ADD CONSTRAINT fk_kp_rdsld_rdscmmss_2 FOREIGN KEY ([raadscommissie_id]) REFERENCES [raadscommissie] ([raadscommissie_id]);
-- raadscommissie (many-to-many junction, Connector_ID: 12273)

ALTER TABLE [kp_indnr_rdsstk] ADD CONSTRAINT fk_kp_indnr_rdsstk_1 FOREIGN KEY ([indiener_id]) REFERENCES [indiener] ([indiener_id]);
-- indiener (many-to-many junction, Connector_ID: 12277)

ALTER TABLE [kp_indnr_rdsstk] ADD CONSTRAINT fk_kp_indnr_rdsstk_2 FOREIGN KEY ([raadsstuk_id]) REFERENCES [raadsstuk] ([raadsstuk_id]);
-- raadsstuk (many-to-many junction, Connector_ID: 12277)

ALTER TABLE [kp_rdsstk_agndpnt] ADD CONSTRAINT fk_kp_rdsstk_agndpnt_1 FOREIGN KEY ([raadsstuk_id]) REFERENCES [raadsstuk] ([raadsstuk_id]);
-- raadsstuk (many-to-many junction, Connector_ID: 12284)

ALTER TABLE [kp_rdsstk_agndpnt] ADD CONSTRAINT fk_kp_rdsstk_agndpnt_2 FOREIGN KEY ([agendapunt_id]) REFERENCES [agendapunt] ([agendapunt_id]);
-- agendapunt (many-to-many junction, Connector_ID: 12284)

ALTER TABLE [video_opname] ADD CONSTRAINT fk_video_opname_betreft FOREIGN KEY ([betreft_vergadering_id]) REFERENCES [vergadering] ([vergadering_id]);
-- betreft (1 to 0..*, Connector_ID: 12266)

ALTER TABLE [stemming] ADD CONSTRAINT fk_stemming_betreft FOREIGN KEY ([betreft_raadsstuk_id]) REFERENCES [raadsstuk] ([raadsstuk_id]);
-- betreft (0..1 to 1, Connector_ID: 12267)

ALTER TABLE [vergadering] ADD CONSTRAINT fk_vergadering_heeft_verslag FOREIGN KEY ([heeft_verslag_raadsstuk_id]) REFERENCES [raadsstuk] ([raadsstuk_id]);
-- heeft_verslag (0..1 to 0..1, Connector_ID: 12268)

ALTER TABLE [raadsstuk] ADD CONSTRAINT fk_raadsstuk_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- unnamed (None to None, Connector_ID: 12271)

ALTER TABLE [vergadering] ADD CONSTRAINT fk_vergadering_heeft FOREIGN KEY ([heeft_raadscommissie_id]) REFERENCES [raadscommissie] ([raadscommissie_id]);
-- heeft (0..1 to 0..*, Connector_ID: 12274)

ALTER TABLE [indiener] ADD CONSTRAINT fk_indiener_is FOREIGN KEY ([is_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- IS (0..1 to 0..1, Connector_ID: 12276)

ALTER TABLE [indiener] ADD CONSTRAINT fk_indiener_is_2 FOREIGN KEY ([is_raadslid_id]) REFERENCES [raadslid] ([ingezetene_id]);
-- IS (0..1 to 0..1, Connector_ID: 12278)

ALTER TABLE [indiener] ADD CONSTRAINT fk_indiener_is_3 FOREIGN KEY ([is_collegelid_id]) REFERENCES [collegelid] ([ingezetene_id]);
-- IS (0..1 to 0..1, Connector_ID: 12280)

ALTER TABLE [agendapunt] ADD CONSTRAINT fk_agendapunt_betreft FOREIGN KEY ([betreft_video_opname_id]) REFERENCES [video_opname] ([video_opname_id]);
-- betreft (0..1 to 0..*, Connector_ID: 12283)

ALTER TABLE [agendapunt] ADD CONSTRAINT fk_agendapunt_heeft FOREIGN KEY ([heeft_vergadering_id]) REFERENCES [vergadering] ([vergadering_id]);
-- heeft (1 to 0..*, Connector_ID: 12285)

ALTER TABLE [stemming] ADD CONSTRAINT fk_stemming_hoort_bij FOREIGN KEY ([hoort_bij_agendapunt_id]) REFERENCES [agendapunt] ([agendapunt_id]);
-- hoort_bij (0..* to 0..1, Connector_ID: 12286)

ALTER TABLE [raadslid] ADD CONSTRAINT fk_raadslid_is FOREIGN KEY ([is_aanwezige_deelnemer_id]) REFERENCES [aanwezige_deelnemer] ([aanwezige_deelnemer_id]);
-- IS (0..1 to 0..1, Connector_ID: 12287)

ALTER TABLE [aanwezige_deelnemer] ADD CONSTRAINT fk_aanwezige_deelnemer_vergadering FOREIGN KEY ([vergadering_id]) REFERENCES [vergadering] ([vergadering_id]);
-- unnamed (1 to 0..*, Connector_ID: 12288)

ALTER TABLE [aanwezige_deelnemer] ADD CONSTRAINT fk_aanwezige_deelnemer_is FOREIGN KEY ([is_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- IS (0..1 to 0..1, Connector_ID: 12289)

ALTER TABLE [aanwezige_deelnemer] ADD CONSTRAINT fk_aanwezige_deelnemer_is_2 FOREIGN KEY ([is_collegelid_id]) REFERENCES [collegelid] ([ingezetene_id]);
-- IS (0..1 to 0..1, Connector_ID: 12290)

ALTER TABLE [aanwezige_deelnemer] ADD CONSTRAINT fk_aanwezige_deelnemer_rol_enum_id FOREIGN KEY ([rol_enum_id]) REFERENCES [deelnemersrol_enum] ([deelnemersrol_enum_id]);
-- rol_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [stemming] ADD CONSTRAINT fk_stemming_resultaat_enum_id FOREIGN KEY ([resultaat_enum_id]) REFERENCES [stemmingsresultaattype_enum] ([stemmingsresultaattype_enum_id]);
-- resultaat_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [stemming] ADD CONSTRAINT fk_stemming_stemmingstype_enum_id FOREIGN KEY ([stemmingstype_enum_id]) REFERENCES [stemmingstype_enum] ([stemmingstype_enum_id]);
-- stemmingstype_enum_id (1 to 1, Connector_ID: enum_ref)

