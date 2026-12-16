CREATE TABLE [aanleverende_organisatie] (
    [aanleverende_organisatie_id] INT PRIMARY KEY,
    [kvk_nummer] NVARCHAR(80),
    [naam] NVARCHAR(200)
);

CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [contactpersoon] (
    [contactpersoon_id] INT PRIMARY KEY,
    [contactpersonen_aanleverende_organisatie_id] INT,
    [email] NVARCHAR(MAX),
    [functietitel] NVARCHAR(200),
    [naam] NVARCHAR(200),
    [telefoonnummer] NVARCHAR(200)
);

CREATE TABLE [contactpoging] (
    [contactpoging_id] INT PRIMARY KEY,
    [bereikt] BIT,
    [dagdeel_enum_id] INT,
    [datum] DATE,
    [heeft_vroegsignaalzaak_id] INT,
    [soort_enum_id] INT
);

CREATE TABLE [enum_contactsoort_enum] (
    [enum_contactsoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_contactsoort_enum] ([enum_contactsoort_enum_id], value) VALUES
    (1, 'ADMINISTRATIEF'),
    (2, 'AFSPRAAK_OP_LOCATIE'),
    (3, 'BRIEF'),
    (4, 'HUISBEZOEK'),
    (5, 'KAARTJE'),
    (6, 'MAIL'),
    (7, 'SMS_WHATSAPP'),
    (8, 'TELEFOON');

CREATE TABLE [enum_dagdeel_enum] (
    [enum_dagdeel_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_dagdeel_enum] ([enum_dagdeel_enum_id], value) VALUES
    (1, 'AVOND'),
    (2, 'MIDDAG'),
    (3, 'OCHTEND');

CREATE TABLE [enum_eindresultaat_enum] (
    [enum_eindresultaat_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_eindresultaat_enum] ([enum_eindresultaat_enum_id], value) VALUES
    (1, 'DEFINITIEF_GEEN_CONTACT_KUNNEN_KRIJGEN'),
    (2, 'GEEN_REACTIE_NA_EERDER_CONTACT'),
    (3, 'INWONER_AL_BEKEND_BIJ_SCHULDHULPVERLENING'),
    (4, 'INWONER_HEEFT_AL_EEN_ANDER_LOPEND_TRAJECT'),
    (5, 'INWONER_HEEFT_ZELF_AL_BETAALD_BETALINGSREGELING_GETROFFEN'),
    (6, 'INWONER_HOEFT_GEEN_HULP_VANUIT_VROEGSIGNALERING'),
    (7, 'INWONER_IS_OVERLEDEN'),
    (8, 'NIET_OPGEPAKT_ANDERE_REDEN'),
    (9, 'NIET_OPGEPAKT_HERHAALDE_MELDING'),
    (10, 'NIET_OPGEPAKT_ONTERECHT_SIGNAAL'),
    (11, 'PERSOON_IS_GEEN_INWONER_MEER_IN_DE_GEMEENTE'),
    (12, 'VERVOLGHULP_EN_OF_VERWIJZING_FINANCIEEL'),
    (13, 'VERVOLGHULP_EN_OF_VERWIJZING_NIET_FINANCIEEL'),
    (14, 'VERWIJZING_ZONDER_CONTACT'),
    (15, '_BUDGET_ADVIES_EN_OF_QUICK_FIX');

CREATE TABLE [enum_signaalpartner_enum] (
    [enum_signaalpartner_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_signaalpartner_enum] ([enum_signaalpartner_enum_id], value) VALUES
    (1, 'BELASTINGDIENST'),
    (2, 'CAK_EIGEN_BIJDRAGE'),
    (3, 'CAK_ZORGVERZEKERINGEN'),
    (4, 'DIENST_TOESLAGEN'),
    (5, 'DUO'),
    (6, 'ENERGIE'),
    (7, 'HUUR'),
    (8, 'HYPOTHEEK'),
    (9, 'OVERIGE'),
    (10, 'WATER'),
    (11, 'ZORG');

CREATE TABLE [gemeente] (
    [gemeente_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [gemeentecode] NVARCHAR(4),
    [gemeentenaam] NVARCHAR(80),
    [gemeentenaam_nen] NVARCHAR(24),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [versie] INT
);

CREATE TABLE [kp_gmnt_is_ovrggn_in] (
    [kp_gmnt_is_ovrggn_in_id] INT PRIMARY KEY,
    [is_overgegaan_in_1_id] INT,
    [is_overgegaan_in_2_id] INT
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
    [kvknummer] NVARCHAR(8),
    [nnpid] INT,
    [rechtsvorm] NVARCHAR(255),
    [rsin_nummer] NVARCHAR(8),
    [statutaire_naam] NVARCHAR(500),
    [statutaire_zetel] NVARCHAR(40),
    [website_url] NVARCHAR(200)
);

CREATE TABLE [rechtspersoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(149),
    [adres_correspondentie] NVARCHAR(100),
    [emailadres] NVARCHAR(80),
    [faxnummer] NVARCHAR(20),
    [identificatie] NVARCHAR(17),
    [kvknummer] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [rechtsvorm] NVARCHAR(100),
    [rekeningnummer] NVARCHAR(34),
    [telefoonnummer] NVARCHAR(20)
);

CREATE TABLE [signaalpartner] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [type_enum_id] INT
);

CREATE TABLE [vroegsignaal] (
    [vroegsignaal_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [betreft_client_id] INT,
    [crisissignaal] BIT,
    [ontstaansdatum] DATE,
    [opgepakt_in_vroegsignaalzaak_id] INT,
    [signaaldatum] DATE,
    [status] NVARCHAR(255),
    [verzonden_door_signaalpartner_id] INT,
    [warme_overdracht] BIT
);

CREATE TABLE [vroegsignaalzaak] (
    [zaak_id] INT PRIMARY KEY,
    [datum_opgepakt] DATE,
    [einddatum_matchingperiode] DATE,
    [matchingsdatum] DATE,
    [opgepakt_door_niet_natuurlijk_persoon_id] INT,
    [opgepakt_namens_gemeente_id] INT,
    [resultaat_enum_id] INT,
    [startdatum_matchtingperiode] DATE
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

ALTER TABLE [signaalpartner] ADD CONSTRAINT fk_signaalpartner_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_gen_zaak FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- Generalization to zaak

ALTER TABLE [niet_natuurlijk_persoon] ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY ([is_overgegaan_in_1_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY ([is_overgegaan_in_2_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_opgepakt_door FOREIGN KEY ([opgepakt_door_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([rechtspersoon_id]);
-- opgepakt_door (0..* to 1, Connector_ID: 11744)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_opgepakt_namens FOREIGN KEY ([opgepakt_namens_gemeente_id]) REFERENCES [gemeente] ([gemeente_id]);
-- opgepakt_namens (0..* to 1, Connector_ID: 11745)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_betreft FOREIGN KEY ([betreft_client_id]) REFERENCES [client] ([client_id]);
-- betreft (0..* to 1, Connector_ID: 11747)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_opgepakt_in FOREIGN KEY ([opgepakt_in_vroegsignaalzaak_id]) REFERENCES [vroegsignaalzaak] ([zaak_id]);
-- opgepakt_in (1..* to 0..1, Connector_ID: 11748)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_verzonden_door FOREIGN KEY ([verzonden_door_signaalpartner_id]) REFERENCES [signaalpartner] ([rechtspersoon_id]);
-- verzonden_door (0..* to 1, Connector_ID: 11749)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_heeft FOREIGN KEY ([heeft_vroegsignaalzaak_id]) REFERENCES [vroegsignaalzaak] ([zaak_id]);
-- heeft (1 to 0..*, Connector_ID: 11751)

ALTER TABLE [contactpersoon] ADD CONSTRAINT fk_contactpersoon_contactpersonen FOREIGN KEY ([contactpersonen_aanleverende_organisatie_id]) REFERENCES [aanleverende_organisatie] ([aanleverende_organisatie_id]);
-- contactpersonen (1 to 1..*, Connector_ID: 11752)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_dagdeel_enum_id FOREIGN KEY ([dagdeel_enum_id]) REFERENCES [enum_dagdeel_enum] ([enum_dagdeel_enum_id]);
-- dagdeel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_soort_enum_id FOREIGN KEY ([soort_enum_id]) REFERENCES [enum_contactsoort_enum] ([enum_contactsoort_enum_id]);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [signaalpartner] ADD CONSTRAINT fk_signaalpartner_type_enum_id FOREIGN KEY ([type_enum_id]) REFERENCES [enum_signaalpartner_enum] ([enum_signaalpartner_enum_id]);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_resultaat_enum_id FOREIGN KEY ([resultaat_enum_id]) REFERENCES [enum_eindresultaat_enum] ([enum_eindresultaat_enum_id]);
-- resultaat_enum_id (1 to 1, Connector_ID: enum_ref)

