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

CREATE TABLE [sociale_groep] (
    [sociale_groep_id] INT PRIMARY KEY,
    [einddatum] DATE,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [startdatum] DATE,
    [typering] NVARCHAR(MAX)
);

CREATE TABLE [sociale_relatie] (
    [sociale_relatie_id] INT PRIMARY KEY,
    [einddatum] DATE,
    [startdatum] DATE,
    [typering] NVARCHAR(MAX)
);

CREATE TABLE [client] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [ingeschreven_persoon] (
    [natuurlijk_persoon_id] INT PRIMARY KEY,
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

CREATE TABLE [kp_ntrljkprsn_scl_grp] (
    [kp_ntrljkprsn_scl_grp_id] INT PRIMARY KEY,
    [natuurlijk_persoon_id] INT,
    [sociale_groep_id] INT
);

CREATE TABLE [kp_scl_rlt_ntrljkprsn] (
    [kp_scl_rlt_ntrljkprsn_id] INT PRIMARY KEY,
    [sociale_relatie_id] INT,
    [natuurlijk_persoon_id] INT
);

ALTER TABLE [client] ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [kp_scl_rlt_ntrljkprsn] ADD CONSTRAINT fk_kp_scl_rlt_ntrljkprsn_1 FOREIGN KEY ([sociale_relatie_id]) REFERENCES [sociale_relatie] ([sociale_relatie_id]);
-- sociale_relatie (many-to-many junction, Connector_ID: 11717)

ALTER TABLE [kp_scl_rlt_ntrljkprsn] ADD CONSTRAINT fk_kp_scl_rlt_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11717)

ALTER TABLE [kp_ntrljkprsn_scl_grp] ADD CONSTRAINT fk_kp_ntrljkprsn_scl_grp_1 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11718)

ALTER TABLE [kp_ntrljkprsn_scl_grp] ADD CONSTRAINT fk_kp_ntrljkprsn_scl_grp_2 FOREIGN KEY ([sociale_groep_id]) REFERENCES [sociale_groep] ([sociale_groep_id]);
-- sociale_groep (many-to-many junction, Connector_ID: 11718)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([natuurlijk_persoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

