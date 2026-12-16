CREATE TABLE [crow_kwaliteitsniveaus_enum] (
    [crow_kwaliteitsniveaus_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [crow_kwaliteitsniveaus_enum] ([crow_kwaliteitsniveaus_enum_id], value) VALUES
    (1, 'NIVEAU_A'),
    (2, 'NIVEAU_A_'),
    (3, 'NIVEAU_B'),
    (4, 'NIVEAU_C'),
    (5, 'NIVEAU_D');

CREATE TABLE [kwaliteitscatalogus_openbare_ruimte] (
    [kwaliteitscatalogus_openbare_ruimte_id] INT PRIMARY KEY
);

CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [logboek] (
    [logboek_id] INT PRIMARY KEY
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

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geleverd_via_leverancier_id] INT,
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [beheerobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [aangemaakt_door] NVARCHAR(200),
    [begin_garantieperiode] DATE,
    [beheergebied] NVARCHAR(255),
    [beheerobject_memo] NVARCHAR(MAX),
    [beschermde_flora_en_fauna] BIT,
    [buurt] NVARCHAR(80),
    [datum_mutatie] DATE,
    [datum_oplevering] DATE,
    [datum_publicatie_lv] DATE,
    [datum_verwijdering] DATE,
    [einde_garantieperiode] DATE,
    [gebiedstype] NVARCHAR(255),
    [gemeente] NVARCHAR(80),
    [gewijzigd_door] NVARCHAR(200),
    [grondsoort] NVARCHAR(255),
    [grondsoort_plus] NVARCHAR(255),
    [heeft_logboek_id] INT,
    [object_begin_tijd] DATETIME2,
    [object_eindtijd] DATETIME2,
    [onderhoudsplichtige] NVARCHAR(255),
    [openbare_ruimte] NVARCHAR(80),
    [postcode] NVARCHAR(6),
    [stadsdeel] NVARCHAR(80),
    [theoretisch_eindejaar] INT,
    [tijdstip_registratie] DATETIME2,
    [type_beheerder] NVARCHAR(255),
    [type_beheerder_plus] NVARCHAR(255),
    [type_eigenaar] NVARCHAR(255),
    [type_eigenaar_plus] NVARCHAR(255),
    [type_ligging] NVARCHAR(255),
    [waterschap] NVARCHAR(80),
    [wijk] NVARCHAR(80),
    [woonplaats] NVARCHAR(80),
    [zettingsgevoeligheid] NVARCHAR(255),
    [zettingsgevoeligheid_plus] NVARCHAR(255)
);

CREATE TABLE [schouwronde] (
    [schouwronde_id] INT PRIMARY KEY,
    [voert_uit_medewerker_id] INT
);

CREATE TABLE [melding] (
    [melding_id] INT PRIMARY KEY,
    [advies] NVARCHAR(MAX),
    [bevat_logboek_id] INT,
    [categorie] NVARCHAR(80),
    [constatering] NVARCHAR(MAX),
    [datum_advies] DATETIME2,
    [datum_melding] DATETIME2,
    [datum_uitvoering] DATETIME2,
    [foto] VARBINARY(MAX),
    [heeft_schouwronde_id] INT,
    [locatie] GEOMETRY,
    [melder_medewerker_id] INT,
    [melder_natuurlijk_persoon_id] INT,
    [opmerkingen] NVARCHAR(MAX),
    [status] NVARCHAR(40),
    [uitgevoerd] BIT,
    [uitvoerder_leverancier_id] INT,
    [uitvoerder_medewerker_id] INT
);

CREATE TABLE [actie] (
    [melding_id] INT PRIMARY KEY
);

CREATE TABLE [crow_melding] (
    [melding_id] INT PRIMARY KEY,
    [conform_kwaliteitscatalogus_openbare_ruimte_id] INT,
    [kwaliteitsniveau_enum_id] INT
);

CREATE TABLE [inspectie] (
    [melding_id] INT PRIMARY KEY
);

CREATE TABLE [kp_mldng_bhrbjct] (
    [kp_mldng_bhrbjct_id] INT PRIMARY KEY,
    [melding_id] INT,
    [beheerobject_id] INT
);

CREATE TABLE [melding_ongeval] (
    [melding_id] INT PRIMARY KEY
);

CREATE TABLE [storing] (
    [melding_id] INT PRIMARY KEY
);

ALTER TABLE [actie] ADD CONSTRAINT fk_actie_gen_melding FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- Generalization to melding

ALTER TABLE [crow_melding] ADD CONSTRAINT fk_crow_melding_gen_melding FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- Generalization to melding

ALTER TABLE [inspectie] ADD CONSTRAINT fk_inspectie_gen_melding FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- Generalization to melding

ALTER TABLE [melding_ongeval] ADD CONSTRAINT fk_melding_ongeval_gen_melding FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- Generalization to melding

ALTER TABLE [storing] ADD CONSTRAINT fk_storing_gen_melding FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- Generalization to melding

ALTER TABLE [kp_mldng_bhrbjct] ADD CONSTRAINT fk_kp_mldng_bhrbjct_1 FOREIGN KEY ([melding_id]) REFERENCES [melding] ([melding_id]);
-- melding (many-to-many junction, Connector_ID: 11594)

ALTER TABLE [kp_mldng_bhrbjct] ADD CONSTRAINT fk_kp_mldng_bhrbjct_2 FOREIGN KEY ([beheerobject_id]) REFERENCES [beheerobject] ([beheerobject_id]);
-- beheerobject (many-to-many junction, Connector_ID: 11594)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY ([geleverd_via_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE [schouwronde] ADD CONSTRAINT fk_schouwronde_voert_uit FOREIGN KEY ([voert_uit_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- voert_uit (1 to 0..*, Connector_ID: 11511)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_heeft FOREIGN KEY ([heeft_schouwronde_id]) REFERENCES [schouwronde] ([schouwronde_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11521)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_uitvoerder FOREIGN KEY ([uitvoerder_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- uitvoerder (0..* to 0..1, Connector_ID: 11522)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_uitvoerder_2 FOREIGN KEY ([uitvoerder_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- uitvoerder (0..* to 0..1, Connector_ID: 11523)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_melder FOREIGN KEY ([melder_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- melder (0..* to 0..1, Connector_ID: 11524)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_melder_2 FOREIGN KEY ([melder_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- melder (0..* to 0..1, Connector_ID: 11525)

ALTER TABLE [melding] ADD CONSTRAINT fk_melding_bevat FOREIGN KEY ([bevat_logboek_id]) REFERENCES [logboek] ([logboek_id]);
-- bevat (1 to 0..*, Connector_ID: 11526)

ALTER TABLE [crow_melding] ADD CONSTRAINT fk_crow_melding_conform FOREIGN KEY ([conform_kwaliteitscatalogus_openbare_ruimte_id]) REFERENCES [kwaliteitscatalogus_openbare_ruimte] ([kwaliteitscatalogus_openbare_ruimte_id]);
-- conform (0..* to 1, Connector_ID: 11532)

ALTER TABLE [beheerobject] ADD CONSTRAINT fk_beheerobject_heeft FOREIGN KEY ([heeft_logboek_id]) REFERENCES [logboek] ([logboek_id]);
-- heeft (1 to 0..1, Connector_ID: 11595)

ALTER TABLE [crow_melding] ADD CONSTRAINT fk_crow_melding_kwaliteitsniveau_enum_id FOREIGN KEY ([kwaliteitsniveau_enum_id]) REFERENCES [crow_kwaliteitsniveaus_enum] ([crow_kwaliteitsniveaus_enum_id]);
-- kwaliteitsniveau_enum_id (1 to 1, Connector_ID: enum_ref)

