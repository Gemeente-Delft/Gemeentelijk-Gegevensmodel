CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [heeft_rapportagemoment_id] INT,
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [kostenplaats] (
    [kostenplaats_id] INT PRIMARY KEY,
    [btw_code] NVARCHAR(40),
    [btw_omschrijving] NVARCHAR(80),
    [indicatie_hulpkostenplaats] BIT,
    [kostenplaatssoort_code] NVARCHAR(20),
    [kostenplaatssoort_omschrijving] NVARCHAR(80),
    [kostenplaatstype_code] NVARCHAR(20),
    [kostenplaatstype_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [kp_mdwrkr_orgnstrschnhd] (
    [kp_mdwrkr_orgnstrschnhd_id] INT PRIMARY KEY,
    [medewerker_id] INT,
    [organisatorische_eenheid_id] INT
);

CREATE TABLE [kp_zk_dcmnt] (
    [kp_zk_dcmnt_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [document_id] INT
);

CREATE TABLE [kp_zk_mdwrkr] (
    [kp_zk_mdwrkr_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [medewerker_id] INT
);

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geslachtsaanduiding] NVARCHAR(1),
    [is_contactpersoon_voor_organisatorische_eenheid_id] INT,
    [is_verantwoordelijk_voor_organisatorische_eenheid_id] INT,
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [organisatorische_eenheid] (
    [organisatorische_eenheid_id] INT PRIMARY KEY,
    [datum_ontstaan] DATE,
    [datum_opheffing] DATE,
    [emailadres] NVARCHAR(254),
    [faxnummer] NVARCHAR(20),
    [formatie] NVARCHAR(255),
    [heeft_kostenplaats_id] INT,
    [is_deel_van_organisatorische_eenheid_id] INT,
    [naam] NVARCHAR(50),
    [naam_verkort] NVARCHAR(25),
    [omschrijving] NVARCHAR(80),
    [organisatie_identificatie] NVARCHAR(24),
    [telefoonnummer] NVARCHAR(20),
    [toelichting] NVARCHAR(1000)
);

CREATE TABLE [rapportagemoment] (
    [rapportagemoment_id] INT PRIMARY KEY,
    [datum] DATE,
    [heeft_subsidie_id] INT,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [projectleider_rechtspersoon_id] INT,
    [termijn] INT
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

CREATE TABLE [sector] (
    [sector_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [subsidie] (
    [subsidie_id] INT PRIMARY KEY,
    [aanvrager_medewerker_id] INT,
    [aanvrager_rechtspersoon_id] INT,
    [accountantscontrole] BIT,
    [behandelaar_medewerker_id] INT,
    [co_financiering] DECIMAL(10,2),
    [datum_behandeltermijn] DATE,
    [datum_bewaartermijn] DATE,
    [datum_einde] DATE,
    [datum_start] DATE,
    [datum_subsidievaststelling] DATE,
    [datum_verzending_eindeafrekening] DATE,
    [deadline_indiening] DATE,
    [doelstelling] NVARCHAR(200),
    [gaat_over_subsidieprogramma_id] INT,
    [gerealiseerde_projectkosten] DECIMAL(10,2),
    [heeft_document_id] INT,
    [heeft_kostenplaats_id] INT,
    [heeft_zaak_id] INT,
    [hoogte_subsidie] DECIMAL(10,2),
    [niveau_enum_id] INT,
    [onderwerp] NVARCHAR(200),
    [ontvangen_bedrag] DECIMAL(10,2),
    [opmerkingen] NVARCHAR(MAX),
    [opmerkingen_voorschotten] NVARCHAR(MAX),
    [prestatiesubsidie] BIT,
    [social_return_bedrag] DECIMAL(10,2),
    [social_return_nagekomen] BIT,
    [social_return_verplichting] BIT,
    [status] NVARCHAR(80),
    [subsidiebedrag] DECIMAL(10,2),
    [subsidiesoort] NVARCHAR(80),
    [subsidievaststelling_bedrag] DECIMAL(10,2),
    [uitgaande_subsidie] BIT,
    [valt_binnen_sector_id] INT,
    [verantwoorden_op] DATE,
    [verstrekker_rechtspersoon_id] INT
);

CREATE TABLE [subsidieaanvraag] (
    [subsidieaanvraag_id] INT PRIMARY KEY,
    [aangevraagd_bedrag] DECIMAL(10,2),
    [betreft_subsidie_id] INT,
    [datum_indiening] DATE,
    [kenmerk] NVARCHAR(80),
    [mondt_uit_subsidiebeschikking_id] INT,
    [ontvangstbevestiging] DATE,
    [verwachte_beschikking] DATE
);

CREATE TABLE [subsidiebeschikking] (
    [subsidiebeschikking_id] INT PRIMARY KEY,
    [beschikkingsnummer] NVARCHAR(80),
    [beschikt_bedrag] DECIMAL(10,2),
    [besluit] NVARCHAR(80),
    [betreft_subsidie_id] INT,
    [intern_kenmerk] NVARCHAR(80),
    [kenmerk] NVARCHAR(80),
    [ontvangen] DATE,
    [opmerkingen] NVARCHAR(MAX)
);

CREATE TABLE [subsidiecomponent] (
    [subsidiecomponent_id] INT PRIMARY KEY,
    [gereserveerd_bedrag] DECIMAL(10,2),
    [heeft_kostenplaats_id] INT,
    [toegekend_bedrag] DECIMAL(10,2)
);

CREATE TABLE [subsidieniveau_enum] (
    [subsidieniveau_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [subsidieniveau_enum] ([subsidieniveau_enum_id], value) VALUES
    (1, 'EUROPEES'),
    (2, 'GEMEENTE'),
    (3, 'NATIONAAL'),
    (4, 'PROVINCIE'),
    (5, 'REGIONAAL');

CREATE TABLE [subsidieprogramma] (
    [subsidieprogramma_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX),
    [programmabegroting] DECIMAL(10,2),
    [verantwoordelijk_voor_organisatorische_eenheid_id] INT
);

CREATE TABLE [taak] (
    [taak_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [heeft_subsidie_id] INT,
    [projectleider_rechtspersoon_id] INT,
    [taakomschrijving] NVARCHAR(MAX),
    [termijn] INT
);

CREATE TABLE [zaak] (
    [zaak_id] INT PRIMARY KEY,
    [archiefnominatie] NVARCHAR(1),
    [datum_einde] DATE,
    [datum_einde_gepland] DATE,
    [datum_einde_uiterlijke_afdoening] DATE,
    [datum_laatste_betaling] DATE,
    [datum_publicatie] DATE,
    [datum_registratie] DATE,
    [datum_start] DATE,
    [datum_vernietiging_dossier] DATE,
    [duur_verlenging] INT,
    [heeft_betrekking_op_andere_zaak_id] INT,
    [indicatie_betaling] NVARCHAR(12),
    [indicatie_deelzaken] BIT,
    [indicatie_opschorting] NVARCHAR(1),
    [is_deelzaak_van_zaak_id] INT,
    [leges] NVARCHAR(100),
    [omschrijving] NVARCHAR(80),
    [omschrijving_resultaat] NVARCHAR(80),
    [reden_opschorting] NVARCHAR(200),
    [reden_verlenging] NVARCHAR(200),
    [toelichting] NVARCHAR(1000),
    [toelichting_resultaat] NVARCHAR(1000),
    [vertrouwelijkheid] NVARCHAR(40),
    [zaakidentificatie] NVARCHAR(40),
    [zaakniveau] INT
);

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY ([organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY ([is_deel_van_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY ([is_verantwoordelijk_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY ([is_contactpersoon_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE [taak] ADD CONSTRAINT fk_taak_projectleider FOREIGN KEY ([projectleider_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- projectleider (0..* to 0..1, Connector_ID: 11377)

ALTER TABLE [subsidieprogramma] ADD CONSTRAINT fk_subsidieprogramma_verantwoordelijk_voor FOREIGN KEY ([verantwoordelijk_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- verantwoordelijk_voor (0..* to 1, Connector_ID: 11378)

ALTER TABLE [subsidiecomponent] ADD CONSTRAINT fk_subsidiecomponent_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 1, Connector_ID: 11379)

ALTER TABLE [subsidieaanvraag] ADD CONSTRAINT fk_subsidieaanvraag_mondt_uit FOREIGN KEY ([mondt_uit_subsidiebeschikking_id]) REFERENCES [subsidiebeschikking] ([subsidiebeschikking_id]);
-- mondt_uit (1 to 0..1, Connector_ID: 11380)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_gaat_over FOREIGN KEY ([gaat_over_subsidieprogramma_id]) REFERENCES [subsidieprogramma] ([subsidieprogramma_id]);
-- gaat_over (0..1 to 1..*, Connector_ID: 11381)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_aanvrager FOREIGN KEY ([aanvrager_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- aanvrager (0..1 to 0..*, Connector_ID: 11382)

ALTER TABLE [subsidiebeschikking] ADD CONSTRAINT fk_subsidiebeschikking_betreft FOREIGN KEY ([betreft_subsidie_id]) REFERENCES [subsidie] ([subsidie_id]);
-- betreft (0..1 to 1, Connector_ID: 11383)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_aanvrager_2 FOREIGN KEY ([aanvrager_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- aanvrager (0..1 to 0..*, Connector_ID: 11384)

ALTER TABLE [subsidieaanvraag] ADD CONSTRAINT fk_subsidieaanvraag_betreft FOREIGN KEY ([betreft_subsidie_id]) REFERENCES [subsidie] ([subsidie_id]);
-- betreft (1 to 1, Connector_ID: 11385)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_heeft FOREIGN KEY ([heeft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft (0..1 to 0..1, Connector_ID: 11386)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_heeft_2 FOREIGN KEY ([heeft_document_id]) REFERENCES [document] ([document_id]);
-- heeft (0..* to 0..1, Connector_ID: 11387)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_heeft_3 FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 0..1, Connector_ID: 11388)

ALTER TABLE [taak] ADD CONSTRAINT fk_taak_heeft FOREIGN KEY ([heeft_subsidie_id]) REFERENCES [subsidie] ([subsidie_id]);
-- heeft (1 to 0..*, Connector_ID: 11389)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_verstrekker FOREIGN KEY ([verstrekker_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- verstrekker (0..* to 0..1, Connector_ID: 11390)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_behandelaar FOREIGN KEY ([behandelaar_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- behandelaar (0..* to 0..1, Connector_ID: 11391)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_valt_binnen FOREIGN KEY ([valt_binnen_sector_id]) REFERENCES [sector] ([sector_id]);
-- valt_binnen (0..* to 0..1, Connector_ID: 11392)

ALTER TABLE [rapportagemoment] ADD CONSTRAINT fk_rapportagemoment_projectleider FOREIGN KEY ([projectleider_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- projectleider (0..1 to 0..*, Connector_ID: 11393)

ALTER TABLE [rapportagemoment] ADD CONSTRAINT fk_rapportagemoment_heeft FOREIGN KEY ([heeft_subsidie_id]) REFERENCES [subsidie] ([subsidie_id]);
-- heeft (1 to 0..*, Connector_ID: 11394)

ALTER TABLE [document] ADD CONSTRAINT fk_document_heeft FOREIGN KEY ([heeft_rapportagemoment_id]) REFERENCES [rapportagemoment] ([rapportagemoment_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11395)

ALTER TABLE [subsidie] ADD CONSTRAINT fk_subsidie_niveau_enum_id FOREIGN KEY ([niveau_enum_id]) REFERENCES [subsidieniveau_enum] ([subsidieniveau_enum_id]);
-- niveau_enum_id (1 to 1, Connector_ID: enum_ref)

