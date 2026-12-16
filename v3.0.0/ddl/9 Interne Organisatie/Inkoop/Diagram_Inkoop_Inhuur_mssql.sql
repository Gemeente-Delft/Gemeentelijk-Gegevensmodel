CREATE TABLE [aanbesteding_inhuur] (
    [aanbesteding_inhuur_id] INT PRIMARY KEY,
    [aanvraag_gesloten] DATETIME2,
    [aanvraagnummer] NVARCHAR(80),
    [datum_creatie] DATETIME2,
    [datum_opening_kluis] DATETIME2,
    [datum_sluiting] DATETIME2,
    [datum_verzending] DATETIME2,
    [document_id] INT,
    [eigenaar_medewerker_id] INT,
    [fase] NVARCHAR(80),
    [hoogste_tarief] DECIMAL(10,2),
    [laagste_tarief] DECIMAL(10,2),
    [mondt_uit_gunning_id] INT,
    [omschrijving] NVARCHAR(MAX),
    [perceel] NVARCHAR(80),
    [procedure] NVARCHAR(80),
    [projectnaam] NVARCHAR(200),
    [projectreferentie] NVARCHAR(40),
    [publicatie] NVARCHAR(80),
    [referentie] NVARCHAR(80),
    [status] NVARCHAR(80),
    [titel] NVARCHAR(200),
    [type] NVARCHAR(255),
    [valt_binnen_categorie_id] INT
);

CREATE TABLE [categorie] (
    [categorie_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [omschrijving] NVARCHAR(300)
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

CREATE TABLE [formulier_inhuur] (
    [formulier_inhuur_id] INT PRIMARY KEY,
    [aanvrager_medewerker_id] INT,
    [akkoord_financieel_adviseur] BIT,
    [akkoord_hr_adviseur] BIT,
    [datum_ingang_inhuur] DATE,
    [document_id] INT,
    [functienaam_inhuur] NVARCHAR(200),
    [heeft_kostenplaats_id] INT,
    [mondt_uit_in_aanbesteding_inhuur_id] INT
);

CREATE TABLE [gunning] (
    [gunning_id] INT PRIMARY KEY,
    [bericht] NVARCHAR(300),
    [betreft_kandidaat_id] INT,
    [datum_gunning] DATETIME2,
    [datum_publicatie] DATETIME2,
    [datum_voorlopige_gunning] DATETIME2,
    [gegunde_prijs] DECIMAL(10,2),
    [inhuur_medewerker_id] INT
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

CREATE TABLE [kandidaat] (
    [kandidaat_id] INT PRIMARY KEY,
    [betreft_natuurlijk_persoon_id] INT,
    [biedt_aan_leverancier_id] INT,
    [datum_ingestuurd] DATETIME2,
    [ingediend_voor_aanbesteding_inhuur_id] INT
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

CREATE TABLE [kp_kstnplts_inkprdr] (
    [kp_kstnplts_inkprdr_id] INT PRIMARY KEY,
    [kostenplaats_id] INT,
    [inkooporder_id] INT
);

CREATE TABLE [kp_lvrncr_ctgr] (
    [kp_lvrncr_ctgr_id] INT PRIMARY KEY,
    [leverancier_id] INT,
    [categorie_id] INT
);

CREATE TABLE [kp_mdwrkr_orgnstrschnhd] (
    [kp_mdwrkr_orgnstrschnhd_id] INT PRIMARY KEY,
    [medewerker_id] INT,
    [organisatorische_eenheid_id] INT
);

CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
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
    [is_contactpersoon_voor_organisatorische_eenheid_id] INT,
    [is_verantwoordelijk_voor_organisatorische_eenheid_id] INT,
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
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

CREATE TABLE [uitnodiging] (
    [uitnodiging_id] INT PRIMARY KEY,
    [afgewezen] BIT,
    [betreft_aanbesteding_inhuur_id] INT,
    [datum] DATETIME2,
    [geaccepteerd] BIT,
    [gericht_aan_leverancier_id] INT
);

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_mdwrkr_orgnstrschnhd] ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY ([organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE [kp_lvrncr_ctgr] ADD CONSTRAINT fk_kp_lvrncr_ctgr_1 FOREIGN KEY ([leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- leverancier (many-to-many junction, Connector_ID: 11194)

ALTER TABLE [kp_lvrncr_ctgr] ADD CONSTRAINT fk_kp_lvrncr_ctgr_2 FOREIGN KEY ([categorie_id]) REFERENCES [categorie] ([categorie_id]);
-- categorie (many-to-many junction, Connector_ID: 11194)

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [kp_kstnplts_inkprdr] ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY ([inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE [formulier_inhuur] ADD CONSTRAINT fk_formulier_inhuur_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- unnamed (None to None, Connector_ID: 10881)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_vastlegging_als_contract FOREIGN KEY ([vastlegging_als_contract_document_id]) REFERENCES [document] ([document_id]);
-- vastlegging_als_contract (None to None, Connector_ID: 10882)

ALTER TABLE [aanbesteding_inhuur] ADD CONSTRAINT fk_aanbesteding_inhuur_document FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- unnamed (None to None, Connector_ID: 10884)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY ([is_deel_van_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY ([is_verantwoordelijk_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY ([is_contactpersoon_voor_organisatorische_eenheid_id]) REFERENCES [organisatorische_eenheid] ([organisatorische_eenheid_id]);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY ([geleverd_via_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE [uitnodiging] ADD CONSTRAINT fk_uitnodiging_gericht_aan FOREIGN KEY ([gericht_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- gericht_aan (0..* to 1, Connector_ID: 11177)

ALTER TABLE [kandidaat] ADD CONSTRAINT fk_kandidaat_biedt_aan FOREIGN KEY ([biedt_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- biedt_aan (1 to 0..*, Connector_ID: 11180)

ALTER TABLE [kandidaat] ADD CONSTRAINT fk_kandidaat_betreft FOREIGN KEY ([betreft_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- betreft (0..* to 1, Connector_ID: 11181)

ALTER TABLE [gunning] ADD CONSTRAINT fk_gunning_inhuur FOREIGN KEY ([inhuur_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- inhuur (0..* to 0..1, Connector_ID: 11183)

ALTER TABLE [gunning] ADD CONSTRAINT fk_gunning_betreft FOREIGN KEY ([betreft_kandidaat_id]) REFERENCES [kandidaat] ([kandidaat_id]);
-- betreft (0..1 to 1, Connector_ID: 11185)

ALTER TABLE [formulier_inhuur] ADD CONSTRAINT fk_formulier_inhuur_aanvrager FOREIGN KEY ([aanvrager_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- aanvrager (0..* to 1, Connector_ID: 11190)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_contractant FOREIGN KEY ([contractant_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY ([bovenliggend_contract_id]) REFERENCES [contract] ([contract_id]);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE [kandidaat] ADD CONSTRAINT fk_kandidaat_ingediend_voor FOREIGN KEY ([ingediend_voor_aanbesteding_inhuur_id]) REFERENCES [aanbesteding_inhuur] ([aanbesteding_inhuur_id]);
-- ingediend_voor (0..* to 1, Connector_ID: 11202)

ALTER TABLE [formulier_inhuur] ADD CONSTRAINT fk_formulier_inhuur_mondt_uit_in FOREIGN KEY ([mondt_uit_in_aanbesteding_inhuur_id]) REFERENCES [aanbesteding_inhuur] ([aanbesteding_inhuur_id]);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11203)

ALTER TABLE [uitnodiging] ADD CONSTRAINT fk_uitnodiging_betreft FOREIGN KEY ([betreft_aanbesteding_inhuur_id]) REFERENCES [aanbesteding_inhuur] ([aanbesteding_inhuur_id]);
-- betreft (0..* to 1, Connector_ID: 11204)

ALTER TABLE [aanbesteding_inhuur] ADD CONSTRAINT fk_aanbesteding_inhuur_valt_binnen FOREIGN KEY ([valt_binnen_categorie_id]) REFERENCES [categorie] ([categorie_id]);
-- valt_binnen (0..* to 1, Connector_ID: 11205)

ALTER TABLE [aanbesteding_inhuur] ADD CONSTRAINT fk_aanbesteding_inhuur_eigenaar FOREIGN KEY ([eigenaar_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- eigenaar (0..* to 0..1, Connector_ID: 11206)

ALTER TABLE [aanbesteding_inhuur] ADD CONSTRAINT fk_aanbesteding_inhuur_mondt_uit FOREIGN KEY ([mondt_uit_gunning_id]) REFERENCES [gunning] ([gunning_id]);
-- mondt_uit (1 to 0..1, Connector_ID: 11208)

ALTER TABLE [organisatorische_eenheid] ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE [formulier_inhuur] ADD CONSTRAINT fk_formulier_inhuur_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 1, Connector_ID: 11273)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY ([oorspronkelijk_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY ([gerelateerd_inkooporder_id]) REFERENCES [inkooporder] ([inkooporder_id]);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_betreft FOREIGN KEY ([betreft_contract_id]) REFERENCES [contract] ([contract_id]);
-- betreft (0..1 to 1, Connector_ID: 11283)

ALTER TABLE [inkooporder] ADD CONSTRAINT fk_inkooporder_verplichting_aan FOREIGN KEY ([verplichting_aan_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- verplichting_aan (0..* to 1, Connector_ID: 11284)

