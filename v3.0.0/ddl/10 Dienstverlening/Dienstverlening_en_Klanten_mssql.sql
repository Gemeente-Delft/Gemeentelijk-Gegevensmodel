CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [afgehandeld] BIT,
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

CREATE TABLE [betrokkene] (
    [betrokkene_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [identificatie] NVARCHAR(50),
    [is_natuurlijk_persoon_id] INT,
    [is_niet_natuurlijk_persoon_id] INT,
    [naam] NVARCHAR(200)
);

CREATE TABLE [klantcontact] (
    [klantcontact_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_betrekking_op_zaak_id] INT,
    [heeft_klantcontacten_betrokkene_id] INT,
    [kanaal] NVARCHAR(20),
    [notitie] NVARCHAR(MAX),
    [soort] NVARCHAR(255),
    [starttijd] DATETIME2,
    [tijdsduur] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_totaal] INT
);

CREATE TABLE [kp_btrkkn_zk] (
    [kp_btrkkn_zk_id] INT PRIMARY KEY,
    [betrokkene_id] INT,
    [zaak_id] INT
);

CREATE TABLE [kp_ntntrljkprsn_ntrljkprsn] (
    [kp_ntntrljkprsn_ntrljkprsn_id] INT PRIMARY KEY,
    [niet_natuurlijk_persoon_id] INT,
    [natuurlijk_persoon_id] INT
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

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY ([niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_ntntrljkprsn_ntrljkprsn] ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY ([natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE [kp_btrkkn_zk] ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY ([betrokkene_id]) REFERENCES [betrokkene] ([betrokkene_id]);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE [kp_btrkkn_zk] ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft_klantcontacten FOREIGN KEY ([heeft_klantcontacten_betrokkene_id]) REFERENCES [betrokkene] ([betrokkene_id]);
-- heeft_klantcontacten (0..* to 0..1, Connector_ID: 11062)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY ([is_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- IS (0..1 to 1, Connector_ID: 11064)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is_2 FOREIGN KEY ([is_natuurlijk_persoon_id]) REFERENCES [natuurlijk_persoon] ([natuurlijk_persoon_id]);
-- IS (0..1 to 1, Connector_ID: 11066)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

