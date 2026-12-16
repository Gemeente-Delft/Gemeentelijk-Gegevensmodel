CREATE TABLE [ingeschreven_persoon] (
    [ingeschreven_persoon_id] INT PRIMARY KEY,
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

CREATE TABLE [niet_natuurlijk_persoon] (
    [niet_natuurlijk_persoon_id] INT PRIMARY KEY,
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

CREATE TABLE [client] (
    [ingeschreven_persoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [schuldhulporganisatie] (
    [niet_natuurlijk_persoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200)
);

CREATE TABLE [schuldhulptraject] (
    [schuldhulptraject_id] INT PRIMARY KEY,
    [einddatum] DATE,
    [heeft_traject_client_id] INT,
    [omschrijving] NVARCHAR(MAX),
    [startdatum] DATE,
    [toekenningsdatum] DATE,
    [totaal_schuldbedrag_bij_aanvang_schuld] DECIMAL(10,2)
);

CREATE TABLE [kp_schldhlprgnst_schldhlptrjct] (
    [kp_schldhlprgnst_schldhlptrjct_id] INT PRIMARY KEY,
    [schuldhulporganisatie_id] INT,
    [schuldhulptraject_id] INT
);

ALTER TABLE [schuldhulporganisatie] ADD CONSTRAINT fk_schuldhulporganisatie_gen_niet_natuurlijk_persoon FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE [client] ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY ([ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [kp_schldhlprgnst_schldhlptrjct] ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_1 FOREIGN KEY ([schuldhulporganisatie_id]) REFERENCES [schuldhulporganisatie] ([niet_natuurlijk_persoon_id]);
-- schuldhulporganisatie (many-to-many junction, Connector_ID: 11761)

ALTER TABLE [kp_schldhlprgnst_schldhlptrjct] ADD CONSTRAINT fk_kp_schldhlprgnst_schldhlptrjct_2 FOREIGN KEY ([schuldhulptraject_id]) REFERENCES [schuldhulptraject] ([schuldhulptraject_id]);
-- schuldhulptraject (many-to-many junction, Connector_ID: 11761)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([ingeschreven_persoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [schuldhulptraject] ADD CONSTRAINT fk_schuldhulptraject_heeft_traject FOREIGN KEY ([heeft_traject_client_id]) REFERENCES [client] ([ingeschreven_persoon_id]);
-- heeft_traject (0..* to 1..2, Connector_ID: 11759)

