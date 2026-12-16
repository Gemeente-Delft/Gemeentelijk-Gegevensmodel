CREATE TABLE [aanvraagdata] (
    [aanvraagdata_id] INT PRIMARY KEY,
    [data] NVARCHAR(MAX),
    [heeft_data_aanvraag_of_melding_id] INT,
    [is_conform_formuliersoortveld_id] INT,
    [veld] NVARCHAR(40)
);

CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [aanvraag_met_formuliersoort_id] INT,
    [afgehandeld] BIT,
    [behandelaar_medewerker_id] INT,
    [categorie] NVARCHAR(200),
    [categoriecode] NVARCHAR(80),
    [datum_aanmaak] DATE,
    [datum_afhandeling] DATE,
    [datum_begin_status] DATE,
    [datum_eerste_reactie] DATETIME2,
    [datum_einde_status] DATE,
    [datum_norm_afhandeling] DATETIME2,
    [hoofdcategorie] NVARCHAR(80),
    [hoofdcategoriecode] NVARCHAR(80),
    [identificatie] NVARCHAR(40),
    [indicatie_hoge_prioriteit] BIT,
    [kanaal] NVARCHAR(80),
    [kan_leiden_tot_klantcontact_id] INT,
    [onderwerp] NVARCHAR(200),
    [onderwerpcode] NVARCHAR(80),
    [resultaat] NVARCHAR(80),
    [soort] NVARCHAR(80),
    [status] NVARCHAR(80),
    [statuscode] NVARCHAR(80),
    [status_volgorde] NVARCHAR(80),
    [subcategorie] NVARCHAR(200),
    [subcategoriecode] NVARCHAR(80)
);

CREATE TABLE [betaling] (
    [betaling_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [datumtijd] DATETIME2,
    [heeft_betaling_zaak_id] INT,
    [omschrijving] NVARCHAR(200),
    [valuta] NVARCHAR(3)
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
    [heeft_documenten_aanvraag_of_melding_id] INT,
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [formuliersoort] (
    [formuliersoort_id] INT PRIMARY KEY,
    [ingebruik] BIT,
    [naam] NVARCHAR(80),
    [onderwerp] NVARCHAR(80)
);

CREATE TABLE [formuliersoortveld] (
    [formuliersoortveld_id] INT PRIMARY KEY,
    [heeft_velden_formuliersoort_id] INT,
    [helptekst] NVARCHAR(MAX),
    [is_verplicht] BIT,
    [label] NVARCHAR(80),
    [max_lengte] INT,
    [veldnaam] NVARCHAR(40),
    [veldtype] NVARCHAR(40)
);

CREATE TABLE [heffing] (
    [heffing_id] INT PRIMARY KEY,
    [aantal_opgegeven] DECIMAL(12,2),
    [aantal_vastgesteld] DECIMAL(12,2),
    [bedrag] DECIMAL(10,2),
    [code] NVARCHAR(80),
    [datum_indiening] DATE,
    [gefactureerd] BIT,
    [heeft_zaak_id] INT,
    [inrekening] DECIMAL(10,2),
    [nummer] INT,
    [runnummer] INT,
    [soort] NVARCHAR(255)
);

CREATE TABLE [klantcontact] (
    [klantcontact_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_betrekking_op_zaak_id] INT,
    [is_gevoerd_door_medewerker_id] INT,
    [kanaal] NVARCHAR(20),
    [locatie_vestiging_van_zaakbehandelende_organisatie_id] INT,
    [notitie] NVARCHAR(MAX),
    [soort] NVARCHAR(255),
    [starttijd] DATETIME2,
    [tijdsduur] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_totaal] INT
);

CREATE TABLE [kp_anvrgfmldng_ondrwrp] (
    [kp_anvrgfmldng_ondrwrp_id] INT PRIMARY KEY,
    [aanvraag_of_melding_id] INT,
    [onderwerp_id] INT
);

CREATE TABLE [kp_frmlrsrt_zktyp] (
    [kp_frmlrsrt_zktyp_id] INT PRIMARY KEY,
    [formuliersoort_id] INT,
    [zaaktype_id] INT
);

CREATE TABLE [kp_klntcntct_prdctfdnst] (
    [kp_klntcntct_prdctfdnst_id] INT PRIMARY KEY,
    [klantcontact_id] INT,
    [product_of_dienst_id] INT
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
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [onderwerp] (
    [onderwerp_id] INT PRIMARY KEY,
    [hoofdonderwerp_onderwerp_id] INT,
    [is_actief] BIT,
    [naam] NVARCHAR(80),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [product_of_dienst] (
    [product_of_dienst_id] INT PRIMARY KEY,
    [afhandeltijd] INT,
    [ingebruik] BIT,
    [naam] NVARCHAR(80)
);

CREATE TABLE [vestiging_van_zaakbehandelende_organisatie] (
    [vestiging_van_zaakbehandelende_organisatie_id] INT PRIMARY KEY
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
    [is_van_zaaktype_id] INT,
    [kan_leiden_tot_aanvraag_of_melding_id] INT,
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

CREATE TABLE [zaaktype] (
    [zaaktype_id] INT PRIMARY KEY,
    [archiefcode] NVARCHAR(20),
    [datum_begin_geldigheid_zaaktype] CHAR(8),
    [datum_einde_geldigheid_zaaktype] CHAR(8),
    [doorlooptijd_behandeling] INT,
    [indicatie_publicatie] NVARCHAR(1),
    [is_verantwoordelijke_voor_medewerker_id] INT,
    [publicatietekst] NVARCHAR(1000),
    [servicenorm_behandeling] INT,
    [trefwoord] NVARCHAR(30),
    [vertrouwelijk_aanduiding] NVARCHAR(20),
    [zaakcategorie] NVARCHAR(40),
    [zaaktype_omschrijving] NVARCHAR(80),
    [zaaktype_omschrijving_generiek] NVARCHAR(80)
);

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY ([klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY ([product_of_dienst_id]) REFERENCES [product_of_dienst] ([product_of_dienst_id]);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_frmlrsrt_zktyp] ADD CONSTRAINT fk_kp_frmlrsrt_zktyp_1 FOREIGN KEY ([formuliersoort_id]) REFERENCES [formuliersoort] ([formuliersoort_id]);
-- formuliersoort (many-to-many junction, Connector_ID: 11157)

ALTER TABLE [kp_frmlrsrt_zktyp] ADD CONSTRAINT fk_kp_frmlrsrt_zktyp_2 FOREIGN KEY ([zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- zaaktype (many-to-many junction, Connector_ID: 11157)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY ([onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY ([is_van_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY ([is_verantwoordelijke_voor_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_locatie FOREIGN KEY ([locatie_vestiging_van_zaakbehandelende_organisatie_id]) REFERENCES [vestiging_van_zaakbehandelende_organisatie] ([vestiging_van_zaakbehandelende_organisatie_id]);
-- locatie (0..* to 0..1, Connector_ID: 11051)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY ([is_gevoerd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_heeft FOREIGN KEY ([heeft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft (1 to 0..*, Connector_ID: 11055)

ALTER TABLE [betaling] ADD CONSTRAINT fk_betaling_heeft_betaling FOREIGN KEY ([heeft_betaling_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betaling (0..1 to 0..*, Connector_ID: 11069)

ALTER TABLE [onderwerp] ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY ([hoofdonderwerp_onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE [formuliersoortveld] ADD CONSTRAINT fk_formuliersoortveld_heeft_velden FOREIGN KEY ([heeft_velden_formuliersoort_id]) REFERENCES [formuliersoort] ([formuliersoort_id]);
-- heeft_velden (1 to 0..*, Connector_ID: 11156)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE [document] ADD CONSTRAINT fk_document_heeft_documenten FOREIGN KEY ([heeft_documenten_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- heeft_documenten (0..1 to 0..*, Connector_ID: 11166)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_aanvraag_met FOREIGN KEY ([aanvraag_met_formuliersoort_id]) REFERENCES [formuliersoort] ([formuliersoort_id]);
-- aanvraag_met (0..* to 0..1, Connector_ID: 11167)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE [aanvraagdata] ADD CONSTRAINT fk_aanvraagdata_heeft_data FOREIGN KEY ([heeft_data_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- heeft_data (1 to 0..*, Connector_ID: 11170)

ALTER TABLE [aanvraagdata] ADD CONSTRAINT fk_aanvraagdata_is_conform FOREIGN KEY ([is_conform_formuliersoortveld_id]) REFERENCES [formuliersoortveld] ([formuliersoortveld_id]);
-- is_conform (0..* to 1, Connector_ID: 11171)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY ([behandelaar_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

