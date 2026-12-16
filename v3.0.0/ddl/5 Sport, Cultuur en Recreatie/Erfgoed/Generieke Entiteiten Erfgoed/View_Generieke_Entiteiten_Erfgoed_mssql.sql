CREATE TABLE [erfgoed_object] (
    [erfgoed_object_id] INT PRIMARY KEY,
    [datering_tot] INT,
    [datering_vanaf] INT,
    [omschrijving] NVARCHAR(MAX),
    [titel] NVARCHAR(80)
);

CREATE TABLE [foto] (
    [foto_id] INT PRIMARY KEY,
    [bestandsgrootte] INT,
    [bestandsnaam] NVARCHAR(200),
    [bestandstype] NVARCHAR(80),
    [datumtijd] DATETIME2,
    [locatie] GEOMETRY,
    [pixels_x] INT,
    [pixels_y] INT
);

CREATE TABLE [historische_rol] (
    [historische_rol_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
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
    [nationaliteit] NVARCHAR(100),
    [overlijdensplaats] NVARCHAR(200),
    [voorletters_aanschrijving] NVARCHAR(20),
    [voornamen] NVARCHAR(200),
    [voornamen_aanschrijving] NVARCHAR(200),
    [voorvoegsel_geslachtsnaam] NVARCHAR(80)
);

CREATE TABLE [objectclassificatie] (
    [objectclassificatie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [video_opname] (
    [video_opname_id] INT PRIMARY KEY,
    [bestandsgrootte] INT,
    [datumtijd] DATETIME2,
    [lengte] INT,
    [videoformaat] NVARCHAR(80)
);

CREATE TABLE [archiefstuk] (
    [erfgoed_object_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [inventarisnummer] NVARCHAR(20),
    [omvang] NVARCHAR(40),
    [openbaarheidsbeperking] BIT,
    [trefwoorden] NVARCHAR(200),
    [uiterlijke_vorm] NVARCHAR(40)
);

CREATE TABLE [museumobject] (
    [erfgoed_object_id] INT PRIMARY KEY,
    [afmeting] NVARCHAR(300),
    [bezit_tot] DATE,
    [bezit_vanaf] DATE,
    [medium] NVARCHAR(300),
    [verkrijging] NVARCHAR(300)
);

CREATE TABLE [kp_ft_erfgd_objct] (
    [kp_ft_erfgd_objct_id] INT PRIMARY KEY,
    [foto_id] INT,
    [erfgoed_object_id] INT
);

CREATE TABLE [auteur] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
    [datum_geboorte] DATE,
    [datum_overlijden] DATE
);

CREATE TABLE [historisch_persoon] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
    [beroep] NVARCHAR(200),
    [datum_geboorte] DATE,
    [datum_overlijden] DATE,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [publiek_toegankelijk] BIT,
    [woonde_op] NVARCHAR(50)
);

CREATE TABLE [kp_erfgd_objct_objctclssfct] (
    [kp_erfgd_objct_objctclssfct_id] INT PRIMARY KEY,
    [erfgoed_object_id] INT,
    [objectclassificatie_id] INT
);

CREATE TABLE [kp_vd_opnm_erfgd_objct] (
    [kp_vd_opnm_erfgd_objct_id] INT PRIMARY KEY,
    [video_opname_id] INT,
    [erfgoed_object_id] INT
);

CREATE TABLE [kp_hstrsch_prsn_erfgd_objct] (
    [kp_hstrsch_prsn_erfgd_objct_id] INT PRIMARY KEY,
    [historisch_persoon_id] INT,
    [erfgoed_object_id] INT
);

CREATE TABLE [kp_msmbjct_hstrsch_prsn] (
    [kp_msmbjct_hstrsch_prsn_id] INT PRIMARY KEY,
    [museumobject_id] INT,
    [historisch_persoon_id] INT
);

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_gen_erfgoed_object FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- Generalization to erfgoed_object

ALTER TABLE [auteur] ADD CONSTRAINT fk_auteur_gen_historisch_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [historisch_persoon] ([natuurlijk_persoon_id]);
-- Generalization to historisch_persoon

ALTER TABLE [historisch_persoon] ADD CONSTRAINT fk_historisch_persoon_gen_natuurlijk_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [museumobject] ADD CONSTRAINT fk_museumobject_gen_erfgoed_object FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- Generalization to erfgoed_object

ALTER TABLE [kp_msmbjct_hstrsch_prsn] ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_1 FOREIGN KEY ([museumobject_id]) REFERENCES [museumobject] ([erfgoed_object_id]);
-- museumobject (many-to-many junction, Connector_ID: 12035)

ALTER TABLE [kp_msmbjct_hstrsch_prsn] ADD CONSTRAINT fk_kp_msmbjct_hstrsch_prsn_2 FOREIGN KEY ([historisch_persoon_id]) REFERENCES [historisch_persoon] ([natuurlijk_persoon_id]);
-- historisch_persoon (many-to-many junction, Connector_ID: 12035)

ALTER TABLE [kp_hstrsch_prsn_erfgd_objct] ADD CONSTRAINT fk_kp_hstrsch_prsn_erfgd_objct_1 FOREIGN KEY ([historisch_persoon_id]) REFERENCES [historisch_persoon] ([natuurlijk_persoon_id]);
-- historisch_persoon (many-to-many junction, Connector_ID: 12083)

ALTER TABLE [kp_hstrsch_prsn_erfgd_objct] ADD CONSTRAINT fk_kp_hstrsch_prsn_erfgd_objct_2 FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- erfgoed_object (many-to-many junction, Connector_ID: 12083)

ALTER TABLE [kp_ft_erfgd_objct] ADD CONSTRAINT fk_kp_ft_erfgd_objct_1 FOREIGN KEY ([foto_id]) REFERENCES [foto] ([foto_id]);
-- foto (many-to-many junction, Connector_ID: 12086)

ALTER TABLE [kp_ft_erfgd_objct] ADD CONSTRAINT fk_kp_ft_erfgd_objct_2 FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- erfgoed_object (many-to-many junction, Connector_ID: 12086)

ALTER TABLE [kp_vd_opnm_erfgd_objct] ADD CONSTRAINT fk_kp_vd_opnm_erfgd_objct_1 FOREIGN KEY ([video_opname_id]) REFERENCES [video_opname] ([video_opname_id]);
-- video_opname (many-to-many junction, Connector_ID: 12087)

ALTER TABLE [kp_vd_opnm_erfgd_objct] ADD CONSTRAINT fk_kp_vd_opnm_erfgd_objct_2 FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- erfgoed_object (many-to-many junction, Connector_ID: 12087)

ALTER TABLE [kp_erfgd_objct_objctclssfct] ADD CONSTRAINT fk_kp_erfgd_objct_objctclssfct_1 FOREIGN KEY ([erfgoed_object_id]) REFERENCES [erfgoed_object] ([erfgoed_object_id]);
-- erfgoed_object (many-to-many junction, Connector_ID: 12088)

ALTER TABLE [kp_erfgd_objct_objctclssfct] ADD CONSTRAINT fk_kp_erfgd_objct_objctclssfct_2 FOREIGN KEY ([objectclassificatie_id]) REFERENCES [objectclassificatie] ([objectclassificatie_id]);
-- objectclassificatie (many-to-many junction, Connector_ID: 12088)

