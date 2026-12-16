CREATE TABLE [aanbesteding] (
    [aanbesteding_id] INT PRIMARY KEY,
    [datum_publicatie] DATETIME2,
    [datum_start] DATE,
    [digitaal] BIT,
    [naam] NVARCHAR(200),
    [procedure] NVARCHAR(255),
    [referentienummer] NVARCHAR(80),
    [score_maximaal] INT,
    [status] NVARCHAR(80),
    [tenderned_kenmerk] NVARCHAR(80),
    [type] NVARCHAR(255),
    [volgende_sluiting] DATETIME2
);

CREATE TABLE [objectrelatierol_enum] (
    [objectrelatierol_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [objectrelatierol_enum] ([objectrelatierol_enum_id], value) VALUES
    (1, 'ACCOUNTMANAGER'),
    (2, 'ACCOUNTMANAGER_VERKOOP_JURIST_'),
    (3, 'BEHEERDER'),
    (4, 'SERVICE_PROVIDER'),
    (5, 'TAXATEUR'),
    (6, 'TECHNISCH_BEHEERDER');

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
    [monument] NVARCHAR(255),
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

CREATE TABLE [aanbesteding_vastgoed] (
    [aanbesteding_id] INT PRIMARY KEY
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [objectrelatie] (
    [objectrelatie_id] INT PRIMARY KEY,
    [heeft_rechtspersoon_id] INT,
    [heeft_vastgoedobject_id] INT,
    [rol_enum_id] INT
);

CREATE TABLE [kp_lvrncr_anbstdng_vstgd] (
    [kp_lvrncr_anbstdng_vstgd_id] INT PRIMARY KEY,
    [leverancier_id] INT,
    [aanbesteding_vastgoed_id] INT
);

CREATE TABLE [werkbon] (
    [werkbon_id] INT PRIMARY KEY,
    [betreft_vastgoedobject_id] INT,
    [uitvoering_van_aanbesteding_vastgoed_id] INT,
    [voert_werk_uit_conform_leverancier_id] INT
);

ALTER TABLE [aanbesteding_vastgoed] ADD CONSTRAINT fk_aanbesteding_vastgoed_gen_aanbesteding FOREIGN KEY ([aanbesteding_id]) REFERENCES [aanbesteding] ([aanbesteding_id]);
-- Generalization to aanbesteding

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_lvrncr_anbstdng_vstgd] ADD CONSTRAINT fk_kp_lvrncr_anbstdng_vstgd_1 FOREIGN KEY ([leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- leverancier (many-to-many junction, Connector_ID: 11374)

ALTER TABLE [kp_lvrncr_anbstdng_vstgd] ADD CONSTRAINT fk_kp_lvrncr_anbstdng_vstgd_2 FOREIGN KEY ([aanbesteding_vastgoed_id]) REFERENCES [aanbesteding_vastgoed] ([aanbesteding_id]);
-- aanbesteding_vastgoed (many-to-many junction, Connector_ID: 11374)

ALTER TABLE [werkbon] ADD CONSTRAINT fk_werkbon_voert_werk_uit_conform FOREIGN KEY ([voert_werk_uit_conform_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- voert_werk_uit_conform (1 to 0..*, Connector_ID: 11326)

ALTER TABLE [werkbon] ADD CONSTRAINT fk_werkbon_betreft FOREIGN KEY ([betreft_vastgoedobject_id]) REFERENCES [vastgoedobject] ([vastgoedobject_id]);
-- betreft (0..* to 1, Connector_ID: 11330)

ALTER TABLE [objectrelatie] ADD CONSTRAINT fk_objectrelatie_heeft FOREIGN KEY ([heeft_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 11343)

ALTER TABLE [objectrelatie] ADD CONSTRAINT fk_objectrelatie_heeft_2 FOREIGN KEY ([heeft_vastgoedobject_id]) REFERENCES [vastgoedobject] ([vastgoedobject_id]);
-- heeft (1 to 0..*, Connector_ID: 11344)

ALTER TABLE [werkbon] ADD CONSTRAINT fk_werkbon_uitvoering_van FOREIGN KEY ([uitvoering_van_aanbesteding_vastgoed_id]) REFERENCES [aanbesteding_vastgoed] ([aanbesteding_id]);
-- uitvoering_van (0..1 to 0..*, Connector_ID: 11375)

ALTER TABLE [objectrelatie] ADD CONSTRAINT fk_objectrelatie_rol_enum_id FOREIGN KEY ([rol_enum_id]) REFERENCES [objectrelatierol_enum] ([objectrelatierol_enum_id]);
-- rol_enum_id (1 to 1, Connector_ID: enum_ref)

