CREATE TABLE [belprovider] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(40)
);

CREATE TABLE [boolean_enum] (
    [boolean_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [boolean_enum] ([boolean_enum_id], value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE [doelgroepenplaatsen_enum] (
    [doelgroepenplaatsen_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [doelgroepenplaatsen_enum] ([doelgroepenplaatsen_enum_id], value) VALUES
    (1, 'DP01'),
    (2, 'DP02'),
    (3, 'DP03'),
    (4, 'DP04'),
    (5, 'DP05'),
    (6, 'LEEG');

CREATE TABLE [kp_prkrrcht_prkrzn] (
    [kp_prkrrcht_prkrzn_id] INT PRIMARY KEY,
    [parkeerrecht_id] INT,
    [parkeerzone_id] INT
);

CREATE TABLE [kp_prkrvrgnnng_prkrzn] (
    [kp_prkrvrgnnng_prkrzn_id] INT PRIMARY KEY,
    [parkeervergunning_id] INT,
    [parkeerzone_id] INT
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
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

CREATE TABLE [mulder_feit] (
    [mulder_feit_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [betreft_voertuig_voertuig_id] INT,
    [bezwaar_afgehandeld] DATE,
    [bezwaar_ingetrokken] DATE,
    [bezwaar_toegewezen] DATE,
    [bonnummer] INT,
    [datum_betaling] DATE,
    [datum_bezwaar] DATE,
    [datum_geseponeerd] DATE,
    [datum_indiening] DATE,
    [dienst_cd] NVARCHAR(40),
    [organisatie] NVARCHAR(200),
    [overtreding] NVARCHAR(80),
    [parkeertarief] DECIMAL(10,2),
    [reden_seponeren] NVARCHAR(300),
    [vorderingnummer] INT
);

CREATE TABLE [naheffing] (
    [naheffing_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [bezwaar_afgehandeld] DATE,
    [bezwaar_ingetrokken] DATE,
    [bezwaar_toegewezen] DATE,
    [bonnummer] INT,
    [datum_betaling] DATE,
    [datum_bezwaar] DATE,
    [datum_geseponeerd] DATE,
    [datum_indiening] DATE,
    [dienst_cd] NVARCHAR(40),
    [fiscaal_enum_id] INT,
    [organisatie] NVARCHAR(200),
    [overtreding] NVARCHAR(80),
    [parkeertarief] DECIMAL(10,2),
    [reden_seponeren] NVARCHAR(300),
    [vorderingnummer] INT
);

CREATE TABLE [parkeergarage] (
    [parkeerzone_id] INT PRIMARY KEY
);

CREATE TABLE [parkeerrecht] (
    [parkeerrecht_id] INT PRIMARY KEY,
    [aanmaaktijd] DATETIME2,
    [bedrag_aankoop] DECIMAL(10,2),
    [bedrag_btw] DECIMAL(10,2),
    [betreft_voertuig_id] INT,
    [datumtijd_einde] DATETIME2,
    [datumtijd_start] DATETIME2,
    [leverancier_belprovider_id] INT,
    [productnaam] NVARCHAR(80),
    [productomschrijving] NVARCHAR(MAX)
);

CREATE TABLE [parkeerscan] (
    [parkeerscan_id] INT PRIMARY KEY,
    [betreft_parkeervlak_id] INT,
    [betreft_voertuig_id] INT,
    [code_gebruiker] NVARCHAR(40),
    [code_scanvoertuig] NVARCHAR(40),
    [coordinaten] GEOMETRY,
    [foto] VARBINARY(MAX),
    [kenteken] NVARCHAR(12),
    [komt_voort_uit_naheffing_id] INT,
    [parkeerrecht_enum_id] INT,
    [tijdstip] DATETIME2,
    [transactie_id] NVARCHAR(40),
    [uitgevoerd_door_medewerker_id] INT,
    [verificatie_parkeerrecht_id] INT
);

CREATE TABLE [parkeervergunning] (
    [parkeervergunning_id] INT PRIMARY KEY,
    [datum_einde_geldigheid] DATETIME2,
    [datum_reservering] DATE,
    [datum_start] DATETIME2,
    [houder_rechtspersoon_id] INT,
    [kenteken] NVARCHAR(12),
    [minuten_afgeschreven] INT,
    [minuten_geldig] INT,
    [minuten_resterend] INT,
    [nummer] INT,
    [resulteert_parkeerrecht_id] INT,
    [soort_productgroep_id] INT,
    [soort_productsoort_id] INT,
    [type] NVARCHAR(40)
);

CREATE TABLE [parkeervlak] (
    [parkeervlak_id] INT PRIMARY KEY,
    [aantal] INT,
    [bevat_parkeerzone_id] INT,
    [bevat_straatsectie_id] INT,
    [coordinaten] GEOMETRY,
    [doelgroep_enum_id] INT,
    [fiscaal_enum_id] INT,
    [plaats] NVARCHAR(200),
    [vlak_id] NVARCHAR(40)
);

CREATE TABLE [parkeerzone] (
    [parkeerzone_id] INT PRIMARY KEY,
    [aantal_parkeervlakken] INT,
    [alleen_dagtarief_enum_id] INT,
    [dagtarief] DECIMAL(10,2),
    [eindedag] NVARCHAR(20),
    [eindtijd] INT,
    [gebruik] NVARCHAR(250),
    [geometrie] GEOMETRY,
    [ipm_code] NVARCHAR(40),
    [ipm_naam] NVARCHAR(250),
    [is_parkeergarage_enum_id] INT,
    [naam] NVARCHAR(250),
    [sectorcode] NVARCHAR(40),
    [soort_code] NVARCHAR(40),
    [startdag] NVARCHAR(20),
    [starttarief] DECIMAL(10,2),
    [starttijd] INT,
    [type_code] NVARCHAR(40),
    [type_naam] NVARCHAR(250),
    [uurtarief] DECIMAL(10,2)
);

CREATE TABLE [productgroep] (
    [productgroep_id] INT PRIMARY KEY,
    [beslisboom] NVARCHAR(250),
    [code] NVARCHAR(40),
    [omschrijving] NVARCHAR(250)
);

CREATE TABLE [productsoort] (
    [productsoort_id] INT PRIMARY KEY,
    [code] NVARCHAR(40),
    [omschrijving] NVARCHAR(250),
    [tarief] DECIMAL(10,2),
    [tariefperiode] NVARCHAR(20),
    [valt_binnen_productgroep_id] INT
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

CREATE TABLE [straatsectie] (
    [straatsectie_id] INT PRIMARY KEY,
    [bevat_parkeerzone_id] INT,
    [code] NVARCHAR(40),
    [omschrijving] NVARCHAR(500),
    [zone_code_enum_id] INT
);

CREATE TABLE [voertuig] (
    [voertuig_id] INT PRIMARY KEY,
    [kenteken] NVARCHAR(12),
    [kleur] NVARCHAR(200),
    [land] NVARCHAR(200),
    [merk] NVARCHAR(200),
    [type] NVARCHAR(200)
);

CREATE TABLE [zonesoort_enum] (
    [zonesoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [zonesoort_enum] ([zonesoort_enum_id], value) VALUES
    (1, 'GSM_ZONE'),
    (2, 'VERGUNNINGHOUDERZONE');

ALTER TABLE [belprovider] ADD CONSTRAINT fk_belprovider_gen_leverancier FOREIGN KEY ([rechtspersoon_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- Generalization to leverancier

ALTER TABLE [parkeergarage] ADD CONSTRAINT fk_parkeergarage_gen_parkeerzone FOREIGN KEY ([parkeerzone_id]) REFERENCES [parkeerzone] ([parkeerzone_id]);
-- Generalization to parkeerzone

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_prkrvrgnnng_prkrzn] ADD CONSTRAINT fk_kp_prkrvrgnnng_prkrzn_1 FOREIGN KEY ([parkeervergunning_id]) REFERENCES [parkeervergunning] ([parkeervergunning_id]);
-- parkeervergunning (many-to-many junction, Connector_ID: 12199)

ALTER TABLE [kp_prkrvrgnnng_prkrzn] ADD CONSTRAINT fk_kp_prkrvrgnnng_prkrzn_2 FOREIGN KEY ([parkeerzone_id]) REFERENCES [parkeerzone] ([parkeerzone_id]);
-- parkeerzone (many-to-many junction, Connector_ID: 12199)

ALTER TABLE [kp_prkrrcht_prkrzn] ADD CONSTRAINT fk_kp_prkrrcht_prkrzn_1 FOREIGN KEY ([parkeerrecht_id]) REFERENCES [parkeerrecht] ([parkeerrecht_id]);
-- parkeerrecht (many-to-many junction, Connector_ID: 12206)

ALTER TABLE [kp_prkrrcht_prkrzn] ADD CONSTRAINT fk_kp_prkrrcht_prkrzn_2 FOREIGN KEY ([parkeerzone_id]) REFERENCES [parkeerzone] ([parkeerzone_id]);
-- parkeerzone (many-to-many junction, Connector_ID: 12206)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY ([geleverd_via_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE [productsoort] ADD CONSTRAINT fk_productsoort_valt_binnen FOREIGN KEY ([valt_binnen_productgroep_id]) REFERENCES [productgroep] ([productgroep_id]);
-- valt_binnen (0..* to 1, Connector_ID: 12192)

ALTER TABLE [straatsectie] ADD CONSTRAINT fk_straatsectie_bevat FOREIGN KEY ([bevat_parkeerzone_id]) REFERENCES [parkeerzone] ([parkeerzone_id]);
-- bevat (1 to 0..*, Connector_ID: 12193)

ALTER TABLE [parkeervlak] ADD CONSTRAINT fk_parkeervlak_bevat FOREIGN KEY ([bevat_straatsectie_id]) REFERENCES [straatsectie] ([straatsectie_id]);
-- bevat (1 to 0..*, Connector_ID: 12194)

ALTER TABLE [parkeervlak] ADD CONSTRAINT fk_parkeervlak_bevat_2 FOREIGN KEY ([bevat_parkeerzone_id]) REFERENCES [parkeerzone] ([parkeerzone_id]);
-- bevat (1 to 0..*, Connector_ID: 12195)

ALTER TABLE [parkeervergunning] ADD CONSTRAINT fk_parkeervergunning_soort FOREIGN KEY ([soort_productsoort_id]) REFERENCES [productsoort] ([productsoort_id]);
-- soort (1 to 0..*, Connector_ID: 12196)

ALTER TABLE [parkeervergunning] ADD CONSTRAINT fk_parkeervergunning_soort_2 FOREIGN KEY ([soort_productgroep_id]) REFERENCES [productgroep] ([productgroep_id]);
-- soort (1 to 0..*, Connector_ID: 12197)

ALTER TABLE [parkeervergunning] ADD CONSTRAINT fk_parkeervergunning_houder FOREIGN KEY ([houder_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- houder (0..* to 1, Connector_ID: 12198)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_betreft FOREIGN KEY ([betreft_parkeervlak_id]) REFERENCES [parkeervlak] ([parkeervlak_id]);
-- betreft (0..* to 1, Connector_ID: 12201)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_betreft_2 FOREIGN KEY ([betreft_voertuig_id]) REFERENCES [voertuig] ([voertuig_id]);
-- betreft (0..* to 1, Connector_ID: 12202)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_uitgevoerd_door FOREIGN KEY ([uitgevoerd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- uitgevoerd_door (0..* to 1, Connector_ID: 12203)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_verificatie FOREIGN KEY ([verificatie_parkeerrecht_id]) REFERENCES [parkeerrecht] ([parkeerrecht_id]);
-- verificatie (0..1 to 0..1, Connector_ID: 12204)

ALTER TABLE [parkeervergunning] ADD CONSTRAINT fk_parkeervergunning_resulteert FOREIGN KEY ([resulteert_parkeerrecht_id]) REFERENCES [parkeerrecht] ([parkeerrecht_id]);
-- resulteert (0..1 to 0..1, Connector_ID: 12205)

ALTER TABLE [parkeerrecht] ADD CONSTRAINT fk_parkeerrecht_betreft FOREIGN KEY ([betreft_voertuig_id]) REFERENCES [voertuig] ([voertuig_id]);
-- betreft (0..* to 1, Connector_ID: 12207)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_komt_voort_uit FOREIGN KEY ([komt_voort_uit_naheffing_id]) REFERENCES [naheffing] ([naheffing_id]);
-- komt_voort_uit (0..1 to 0..1, Connector_ID: 12209)

ALTER TABLE [mulder_feit] ADD CONSTRAINT fk_mulder_feit_betreft_voertuig FOREIGN KEY ([betreft_voertuig_voertuig_id]) REFERENCES [voertuig] ([voertuig_id]);
-- betreft_voertuig (0..* to 0..1, Connector_ID: 12210)

ALTER TABLE [parkeerrecht] ADD CONSTRAINT fk_parkeerrecht_leverancier FOREIGN KEY ([leverancier_belprovider_id]) REFERENCES [belprovider] ([rechtspersoon_id]);
-- leverancier (0..* to 0..1, Connector_ID: 12211)

ALTER TABLE [naheffing] ADD CONSTRAINT fk_naheffing_fiscaal_enum_id FOREIGN KEY ([fiscaal_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- fiscaal_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [parkeerscan] ADD CONSTRAINT fk_parkeerscan_parkeerrecht_enum_id FOREIGN KEY ([parkeerrecht_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- parkeerrecht_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [parkeervlak] ADD CONSTRAINT fk_parkeervlak_doelgroep_enum_id FOREIGN KEY ([doelgroep_enum_id]) REFERENCES [doelgroepenplaatsen_enum] ([doelgroepenplaatsen_enum_id]);
-- doelgroep_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [parkeervlak] ADD CONSTRAINT fk_parkeervlak_fiscaal_enum_id FOREIGN KEY ([fiscaal_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- fiscaal_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [parkeerzone] ADD CONSTRAINT fk_parkeerzone_alleen_dagtarief_enum_id FOREIGN KEY ([alleen_dagtarief_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- alleen_dagtarief_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [parkeerzone] ADD CONSTRAINT fk_parkeerzone_is_parkeergarage_enum_id FOREIGN KEY ([is_parkeergarage_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- is_parkeergarage_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [straatsectie] ADD CONSTRAINT fk_straatsectie_zone_code_enum_id FOREIGN KEY ([zone_code_enum_id]) REFERENCES [zonesoort_enum] ([zonesoort_enum_id]);
-- zone_code_enum_id (1 to 1, Connector_ID: enum_ref)

