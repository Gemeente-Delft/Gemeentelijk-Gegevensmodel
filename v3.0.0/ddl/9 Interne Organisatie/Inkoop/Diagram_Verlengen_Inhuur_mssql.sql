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

CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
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

CREATE TABLE [contract] (
    [contract_id] INT PRIMARY KEY,
    [autorisatiegroep] NVARCHAR(200),
    [beschrijving] NVARCHAR(MAX),
    [bovenliggend_contract_id] INT,
    [categorie] NVARCHAR(80),
    [classificatie] NVARCHAR(80),
    [contractant_leverancier_id] INT,
    [contract_revisie] INT,
    [datum_creatie] DATE,
    [datum_einde] DATE,
    [datum_start] DATE,
    [groep] NVARCHAR(80),
    [intern_contract_id] NVARCHAR(40),
    [intern_contract_revisie] INT,
    [opmerkingen] NVARCHAR(MAX),
    [status] NVARCHAR(80),
    [type] NVARCHAR(80),
    [vastlegging_als_contract_document_id] INT,
    [voorwaarde] NVARCHAR(80),
    [zoekwoorden] NVARCHAR(300)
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
    [is_contactpersoon_voor_organisatorische_eenheid_id] INT,
    [is_verantwoordelijk_voor_organisatorische_eenheid_id] INT,
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [inkooporder] (
    [inkooporder_id] INT PRIMARY KEY,
    [artikelcode] NVARCHAR(80),
    [betaling_meerdere_jaren] BIT,
    [betreft] NVARCHAR(40),
    [betreft_contract_id] INT,
    [datum_einde] DATE,
    [datum_ingediend] DATE,
    [datum_start] DATE,
    [gerelateerd_inkooporder_id] INT,
    [goederencode] NVARCHAR(80),
    [omschrijving] NVARCHAR(140),
    [oorspronkelijk_inkooporder_id] INT,
    [ordernummer] NVARCHAR(8),
    [saldo] DECIMAL(10,2),
    [totaal_netto_bedrag] DECIMAL(10,2),
    [verplichting_aan_leverancier_id] INT,
    [wijze_van_aanbesteden] NVARCHAR(40)
);

CREATE TABLE [kp_mdwrkr_orgnstrschnhd] (
    [kp_mdwrkr_orgnstrschnhd_id] INT PRIMARY KEY,
    [medewerker_id] INT,
    [organisatorische_eenheid_id] INT
);

CREATE TABLE [formulier_verlenging_inhuur] (
    [formulier_verlenging_inhuur_id] INT PRIMARY KEY,
    [aanvrager_medewerker_id] INT,
    [betreft_inkooporder_id] INT,
    [betreft_medewerker_id] INT,
    [datum_einde_nieuw] DATE,
    [document_id] INT,
    [indicatie_reden_inhuur_gewijzigd] BIT,
    [indicatie_verhogen_inkooporder] BIT,
    [ingehuurd_via_leverancier_id] INT,
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [kp_kstnplts_inkprdr] (
    [kp_kstnplts_inkprdr_id] INT PRIMARY KEY,
    [kostenplaats_id] INT,
    [inkooporder_id] INT
);

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY ([organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY ([inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [formulier_verlenging_inhuur] ADD CONSTRAINT fk_formulier_verlenging_inhuur_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- unnamed (None to None, Connector_ID: 10880)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY ([vastlegging_als_contract_document_id]) REFERENCES [document] ([document_id]);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY ([is_deel_van_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY ([is_verantwoordelijk_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY ([is_contactpersoon_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY ([geleverd_via_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE [formulier_verlenging_inhuur] ADD CONSTRAINT fk_formulier_verlenging_inhuur_betreft FOREIGN KEY ([betreft_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- betreft (0..* to 1, Connector_ID: 11187)

ALTER TABLE [formulier_verlenging_inhuur] ADD CONSTRAINT fk_formulier_verlenging_inhuur_ingehuurd_via FOREIGN KEY ([ingehuurd_via_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- ingehuurd_via (0..* to 1, Connector_ID: 11188)

ALTER TABLE [formulier_verlenging_inhuur] ADD CONSTRAINT fk_formulier_verlenging_inhuur_aanvrager FOREIGN KEY ([aanvrager_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- aanvrager (0..* to 1, Connector_ID: 11189)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_contractant FOREIGN KEY ([contractant_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY ([bovenliggend_contract_id]) REFERENCES [contract] ([contract_id]);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE [formulier_verlenging_inhuur] ADD CONSTRAINT fk_formulier_verlenging_inhuur_betreft_2 FOREIGN KEY ([betreft_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- betreft (0..* to 1, Connector_ID: 11279)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY ([oorspronkelijk_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY ([gerelateerd_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY ([betreft_contract_id]) REFERENCES [contract] ([contract_id]);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY ([verplichting_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

