CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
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
    [melder_rechtspersoon_id] INT,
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

CREATE TABLE [enum_incidenttype_enum] (
    [enum_incidenttype_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

CREATE TABLE [enum_leefgebied_enum] (
    [enum_leefgebied_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

CREATE TABLE [enum_verzoeksoort_enum] (
    [enum_verzoeksoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

CREATE TABLE [incident] (
    [incident_id] INT PRIMARY KEY,
    [berust_op_zorgelijke_situatie_id] INT,
    [datum_tijd_tot] DATETIME2,
    [datumtijd_vanaf] DATETIME2,
    [locatie] GEOMETRY,
    [omschrijving] NVARCHAR(MAX),
    [soort_enum_id] INT,
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [informering] (
    [informering_id] INT PRIMARY KEY,
    [datum] DATE,
    [indicatie_geinformeerd] BIT,
    [informering_incident_id] INT,
    [informering_natuurlijk_persoon_id] INT,
    [reactie] NVARCHAR(MAX),
    [reden_niet_geinformeerd] NVARCHAR(MAX)
);

CREATE TABLE [klantcontact] (
    [klantcontact_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_betrekking_op_zaak_id] INT,
    [is_gevoerd_door_medewerker_id] INT,
    [kanaal] NVARCHAR(20),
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

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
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

CREATE TABLE [kp_zrgmldng_mdwrkr] (
    [kp_zrgmldng_mdwrkr_id] INT PRIMARY KEY,
    [zorgmelding_id] INT,
    [medewerker_id] INT
);

CREATE TABLE [kp_zrgmldng_ntrljkprsn] (
    [kp_zrgmldng_ntrljkprsn_id] INT PRIMARY KEY,
    [zorgmelding_id] INT,
    [natuurlijk_persoon_id] INT
);

CREATE TABLE [leefgebied] (
    [leefgebied_id] INT PRIMARY KEY,
    [leefgebied_omschrijving_enum_id] INT,
    [toelichting] NVARCHAR(MAX),
    [toelichting_zorgelijke_situatie_id] INT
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

CREATE TABLE [natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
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

CREATE TABLE [niet_natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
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

CREATE TABLE [onderwerp] (
    [onderwerp_id] INT PRIMARY KEY,
    [hoofdonderwerp_onderwerp_id] INT,
    [is_actief] BIT,
    [naam] NVARCHAR(80),
    [toelichting] NVARCHAR(MAX)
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

CREATE TABLE [zorgelijke_situatie] (
    [zorgelijke_situatie_id] INT PRIMARY KEY,
    [naar_aanleiding_van_zorgmelding_id] INT,
    [nadere_omschrijving] NVARCHAR(MAX),
    [sitiuatieschets] NVARCHAR(MAX)
);

CREATE TABLE [zorgmelding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [betreft_natuurlijk_persoon_id] INT,
    [nadere_omschrijving] NVARCHAR(MAX),
    [omschrijving] NVARCHAR(MAX),
    [terugkoppeling_gewenst] BIT,
    [verzoek_enum_id] INT,
    [zorgmeldingsoort] INT
);

ALTER TABLE [zorgmelding] ADD CONSTRAINT fk_zorgmelding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [kp_anvrgfmldng_ondrwrp] ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY ([onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE [kp_zrgmldng_mdwrkr] ADD CONSTRAINT fk_kp_zrgmldng_mdwrkr_1 FOREIGN KEY ([zorgmelding_id]) REFERENCES [zorgmelding] ([aanvraag_of_melding_id]);
-- zorgmelding (many-to-many junction, Connector_ID: 11796)

ALTER TABLE [kp_zrgmldng_mdwrkr] ADD CONSTRAINT fk_kp_zrgmldng_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11796)

ALTER TABLE [kp_zrgmldng_ntrljkprsn] ADD CONSTRAINT fk_kp_zrgmldng_ntrljkprsn_1 FOREIGN KEY ([zorgmelding_id]) REFERENCES [zorgmelding] ([aanvraag_of_melding_id]);
-- zorgmelding (many-to-many junction, Connector_ID: 11798)

ALTER TABLE [kp_zrgmldng_ntrljkprsn] ADD CONSTRAINT fk_kp_zrgmldng_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 11798)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY ([is_gevoerd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE [onderwerp] ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY ([hoofdonderwerp_onderwerp_id]) REFERENCES [onderwerp] ([onderwerp_id]);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_melder FOREIGN KEY ([melder_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- melder (1..* to 0..1, Connector_ID: 11165)

ALTER TABLE [document] ADD CONSTRAINT fk_document_heeft_documenten FOREIGN KEY ([heeft_documenten_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- heeft_documenten (0..1 to 0..*, Connector_ID: 11166)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE [zorgmelding] ADD CONSTRAINT fk_zorgmelding_betreft FOREIGN KEY ([betreft_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- betreft (0..* to 1, Connector_ID: 11797)

ALTER TABLE [zorgelijke_situatie] ADD CONSTRAINT fk_zorgelijke_situatie_naar_aanleiding_van FOREIGN KEY ([naar_aanleiding_van_zorgmelding_id]) REFERENCES [zorgmelding] ([aanvraag_of_melding_id]);
-- naar_aanleiding_van (1 to 1..*, Connector_ID: 11800)

ALTER TABLE [incident] ADD CONSTRAINT fk_incident_berust_op FOREIGN KEY ([berust_op_zorgelijke_situatie_id]) REFERENCES [zorgelijke_situatie] ([zorgelijke_situatie_id]);
-- berust_op (1 to 0..*, Connector_ID: 11801)

ALTER TABLE [leefgebied] ADD CONSTRAINT fk_leefgebied_toelichting FOREIGN KEY ([toelichting_zorgelijke_situatie_id]) REFERENCES [zorgelijke_situatie] ([zorgelijke_situatie_id]);
-- toelichting (1 to 0..*, Connector_ID: 11802)

ALTER TABLE [informering] ADD CONSTRAINT fk_informering_informering FOREIGN KEY ([informering_incident_id]) REFERENCES [incident] ([incident_id]);
-- informering (1 to 0..*, Connector_ID: 11803)

ALTER TABLE [informering] ADD CONSTRAINT fk_informering_informering_2 FOREIGN KEY ([informering_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- informering (0..* to 1, Connector_ID: 11804)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY ([behandelaar_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

ALTER TABLE [leefgebied] ADD CONSTRAINT fk_leefgebied_leefgebied_omschrijving_enum_id FOREIGN KEY ([leefgebied_omschrijving_enum_id]) REFERENCES [enum_leefgebied_enum] ([enum_leefgebied_enum_id]);
-- leefgebied_omschrijving_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [zorgmelding] ADD CONSTRAINT fk_zorgmelding_verzoek_enum_id FOREIGN KEY ([verzoek_enum_id]) REFERENCES [enum_verzoeksoort_enum] ([enum_verzoeksoort_enum_id]);
-- verzoek_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [incident] ADD CONSTRAINT fk_incident_soort_enum_id FOREIGN KEY ([soort_enum_id]) REFERENCES [enum_incidenttype_enum] ([enum_incidenttype_enum_id]);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

