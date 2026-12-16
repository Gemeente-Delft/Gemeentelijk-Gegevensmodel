CREATE TABLE [locatie] (
    [locatie_id] INT PRIMARY KEY,
    [hoogte] INT,
    [naam] NVARCHAR(200),
    [nen3610_id] NVARCHAR(80)
);

CREATE TABLE [project] (
    [project_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX)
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

CREATE TABLE [uitvoerende_instantie] (
    [uitvoerende_instantie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200)
);

CREATE TABLE [vraag_classificatie_enum] (
    [vraag_classificatie_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [vraag_classificatie_enum] ([vraag_classificatie_enum_id], value) VALUES
    (1, 'AANVRAGER'),
    (2, 'ACTIVITEIT'),
    (3, 'GEVRAAGDE_BIJLAGE'),
    (4, 'PROJECT'),
    (5, 'VERZOEK');

CREATE TABLE [projectlocatie] (
    [projectlocatie_id] INT PRIMARY KEY,
    [adres] INT,
    [betreft_locatie_id] INT,
    [heeft_project_id] INT,
    [kadastraal_perceel] NVARCHAR(80),
    [kadastrale_gemeente] NVARCHAR(80),
    [kadastrale_sectie] NVARCHAR(80)
);

CREATE TABLE [bevoegd_gezag] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [gemachtigde] (
    [rechtspersoon_id] INT PRIMARY KEY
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
    [voorvoegsel_achternaam] NVARCHAR(10),
    [werkt_bij_uitvoerende_instantie_id] INT
);

CREATE TABLE [initiatiefnemer] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [is_gemachtigd_door_gemachtigde_id] INT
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

CREATE TABLE [zaak] (
    [zaak_id] INT PRIMARY KEY,
    [archiefnominatie] NVARCHAR(1),
    [betreft_project_id] INT,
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

CREATE TABLE [kp_zk_mdwrkr] (
    [kp_zk_mdwrkr_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [medewerker_id] INT
);

CREATE TABLE [verzoek] (
    [verzoek_id] INT PRIMARY KEY,
    [akkoordverklaring] BIT,
    [ambtshalve] BIT,
    [behandelaar_uitvoerende_instantie_id] INT,
    [betreft_eerder_verzoek_verzoek_id] INT,
    [betreft_project_id] INT,
    [datum_indiening] DATE,
    [dient_in_gemachtigde_id] INT,
    [doel] NVARCHAR(255),
    [heeft_als_verantwoordelijke_initiatiefnemer_id] INT,
    [leidt_tot_zaak_id] INT,
    [naam] NVARCHAR(200),
    [referentie_aanvrager] NVARCHAR(200),
    [toelichting_later_aan_te_leveren_informatie] NVARCHAR(MAX),
    [toelichting_niet_aan_te_leveren_informatie] NVARCHAR(MAX),
    [toelichting_verzoek] NVARCHAR(MAX),
    [type] NVARCHAR(255),
    [verantwoordelijke_bevoegd_gezag_id] INT,
    [verzoeknummer] NVARCHAR(80),
    [volgnummer] NVARCHAR(80)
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
    [heeft_bijlagen_verzoek_id] INT,
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [kp_vrzk_lct] (
    [kp_vrzk_lct_id] INT PRIMARY KEY,
    [verzoek_id] INT,
    [locatie_id] INT
);

CREATE TABLE [kp_vrzk_prjctlct] (
    [kp_vrzk_prjctlct_id] INT PRIMARY KEY,
    [verzoek_id] INT,
    [projectlocatie_id] INT
);

CREATE TABLE [specificatie] (
    [specificatie_id] INT PRIMARY KEY,
    [antwoord] NVARCHAR(200),
    [bevat_verzoek_id] INT,
    [groepering] NVARCHAR(200),
    [publiceerbaar] BIT,
    [vraagclassificatie_enum_id] INT,
    [vraag_id] NVARCHAR(80),
    [vraagreferentie] NVARCHAR(200),
    [vraagtekst] NVARCHAR(MAX)
);

CREATE TABLE [kp_zk_dcmnt] (
    [kp_zk_dcmnt_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [document_id] INT
);

ALTER TABLE [bevoegd_gezag] ADD CONSTRAINT fk_bevoegd_gezag_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [gemachtigde] ADD CONSTRAINT fk_gemachtigde_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [initiatiefnemer] ADD CONSTRAINT fk_initiatiefnemer_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_vrzk_prjctlct] ADD CONSTRAINT fk_kp_vrzk_prjctlct_1 FOREIGN KEY ([verzoek_id]) REFERENCES [verzoek] ([verzoek_id]);
-- verzoek (many-to-many junction, Connector_ID: 10890)

ALTER TABLE [kp_vrzk_prjctlct] ADD CONSTRAINT fk_kp_vrzk_prjctlct_2 FOREIGN KEY ([projectlocatie_id]) REFERENCES [projectlocatie] ([projectlocatie_id]);
-- projectlocatie (many-to-many junction, Connector_ID: 10890)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_zk_dcmnt] ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY ([document_id]) REFERENCES [document] ([document_id]);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE [kp_vrzk_lct] ADD CONSTRAINT fk_kp_vrzk_lct_1 FOREIGN KEY ([verzoek_id]) REFERENCES [verzoek] ([verzoek_id]);
-- verzoek (many-to-many junction, Connector_ID: 11480)

ALTER TABLE [kp_vrzk_lct] ADD CONSTRAINT fk_kp_vrzk_lct_2 FOREIGN KEY ([locatie_id]) REFERENCES [locatie] ([locatie_id]);
-- locatie (many-to-many junction, Connector_ID: 11480)

ALTER TABLE [document] ADD CONSTRAINT fk_document_heeft_bijlagen FOREIGN KEY ([heeft_bijlagen_verzoek_id]) REFERENCES [verzoek] ([verzoek_id]);
-- heeft_bijlagen (0..1 to 0..*, Connector_ID: 10891)

ALTER TABLE [initiatiefnemer] ADD CONSTRAINT fk_initiatiefnemer_is_gemachtigd_door FOREIGN KEY ([is_gemachtigd_door_gemachtigde_id]) REFERENCES [gemachtigde] ([rechtspersoon_id]);
-- is_gemachtigd_door (0..1 to 1..*, Connector_ID: 10892)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY ([is_van_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY ([is_verantwoordelijke_voor_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_betreft_eerder_verzoek FOREIGN KEY ([betreft_eerder_verzoek_verzoek_id]) REFERENCES [verzoek] ([verzoek_id]);
-- betreft_eerder_verzoek (0..1 to 0..*, Connector_ID: 11478)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_leidt_tot FOREIGN KEY ([leidt_tot_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11479)

ALTER TABLE [medewerker] ADD CONSTRAINT fk_medewerker_werkt_bij FOREIGN KEY ([werkt_bij_uitvoerende_instantie_id]) REFERENCES [uitvoerende_instantie] ([uitvoerende_instantie_id]);
-- werkt_bij (0..* to 1, Connector_ID: 11482)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_behandelaar FOREIGN KEY ([behandelaar_uitvoerende_instantie_id]) REFERENCES [uitvoerende_instantie] ([uitvoerende_instantie_id]);
-- behandelaar (0..* to 0..1, Connector_ID: 11483)

ALTER TABLE [specificatie] ADD CONSTRAINT fk_specificatie_bevat FOREIGN KEY ([bevat_verzoek_id]) REFERENCES [verzoek] ([verzoek_id]);
-- bevat (1 to 0..*, Connector_ID: 11484)

ALTER TABLE [projectlocatie] ADD CONSTRAINT fk_projectlocatie_betreft FOREIGN KEY ([betreft_locatie_id]) REFERENCES [locatie] ([locatie_id]);
-- betreft (0..* to 0..1, Connector_ID: 11485)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_betreft FOREIGN KEY ([betreft_project_id]) REFERENCES [project] ([project_id]);
-- betreft (1..* to 1.., Connector_ID: 11489)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_betreft FOREIGN KEY ([betreft_project_id]) REFERENCES [project] ([project_id]);
-- betreft (0..* to 0..1, Connector_ID: 11490)

ALTER TABLE [projectlocatie] ADD CONSTRAINT fk_projectlocatie_heeft FOREIGN KEY ([heeft_project_id]) REFERENCES [project] ([project_id]);
-- heeft (1 to 0..*, Connector_ID: 11492)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_heeft_als_verantwoordelijke FOREIGN KEY ([heeft_als_verantwoordelijke_initiatiefnemer_id]) REFERENCES [initiatiefnemer] ([rechtspersoon_id]);
-- heeft_als_verantwoordelijke (1 to 1..*, Connector_ID: 11493)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_dient_in FOREIGN KEY ([dient_in_gemachtigde_id]) REFERENCES [gemachtigde] ([rechtspersoon_id]);
-- dient_in (0..1 to 1..*, Connector_ID: 11495)

ALTER TABLE [verzoek] ADD CONSTRAINT fk_verzoek_verantwoordelijke FOREIGN KEY ([verantwoordelijke_bevoegd_gezag_id]) REFERENCES [bevoegd_gezag] ([rechtspersoon_id]);
-- verantwoordelijke (0..* to 1, Connector_ID: 11497)

ALTER TABLE [specificatie] ADD CONSTRAINT fk_specificatie_vraagclassificatie_enum_id FOREIGN KEY ([vraagclassificatie_enum_id]) REFERENCES [vraag_classificatie_enum] ([vraag_classificatie_enum_id]);
-- vraagclassificatie_enum_id (1 to 1, Connector_ID: enum_ref)

