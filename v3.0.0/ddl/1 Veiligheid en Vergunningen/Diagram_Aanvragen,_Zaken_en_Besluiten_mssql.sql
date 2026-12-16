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

CREATE TABLE [vom_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [activiteiten] NVARCHAR(500),
    [adres] NVARCHAR(500),
    [bagid] NVARCHAR(255),
    [dossiernummer] NVARCHAR(200),
    [intaketype] NVARCHAR(80),
    [intern_nummer] NVARCHAR(80),
    [kadastrale_aanduiding] NVARCHAR(30),
    [kenmerk] NVARCHAR(80),
    [locatie] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(300),
    [toelichting] NVARCHAR(MAX)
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

CREATE TABLE [besluit] (
    [besluit_id] INT PRIMARY KEY,
    [besluitidentificatie] NVARCHAR(50),
    [besluittoelichting] NVARCHAR(1000),
    [datum_besluit] DATE,
    [datum_publicatie] DATE,
    [datum_start] DATE,
    [datum_uiterlijke_reactie] DATE,
    [datum_verval] DATE,
    [datum_verzending] DATE,
    [is_uitkomst_van_zaak_id] INT,
    [omschrijving] NVARCHAR(200),
    [reden_verval] NVARCHAR(40)
);

CREATE TABLE [object] (
    [object_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [betreft_zaak_id] INT,
    [domein] NVARCHAR(200),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(50),
    [indicatie_risico] BIT,
    [is_besluit_id] INT,
    [kadastrale_aanduiding] NVARCHAR(30),
    [naam] NVARCHAR(200),
    [objecttype] NVARCHAR(3),
    [toelichting] NVARCHAR(MAX)
);

ALTER TABLE [vom_aanvraag_of_melding] ADD CONSTRAINT fk_vom_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [object] ADD CONSTRAINT fk_object_betreft FOREIGN KEY ([betreft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- betreft (0..1 to 1, Connector_ID: 11041)

ALTER TABLE [object] ADD CONSTRAINT fk_object_is FOREIGN KEY ([is_besluit_id]) REFERENCES [besluit] ([besluit_id]);
-- IS (0..1 to 1.., Connector_ID: 11070)

ALTER TABLE [besluit] ADD CONSTRAINT fk_besluit_is_uitkomst_van FOREIGN KEY ([is_uitkomst_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_uitkomst_van (0..* to 1, Connector_ID: 11072)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

