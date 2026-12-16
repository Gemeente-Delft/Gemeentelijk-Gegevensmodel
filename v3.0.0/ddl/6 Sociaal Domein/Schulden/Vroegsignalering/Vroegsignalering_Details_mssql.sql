CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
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

CREATE TABLE [enum_signaalstatus_enum] (
    [enum_signaalstatus_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_signaalstatus_enum] ([enum_signaalstatus_enum_id], value) VALUES
    (1, 'INWONER_IS_OVERLEDEN'),
    (2, 'NIET_OPGEPAKT_ANDERE_REDEN'),
    (3, 'NIET_OPGEPAKT_HERHAALDE_MELDING'),
    (4, 'NIET_OPGEPAKT_ONTERECHT_SIGNAAL'),
    (5, 'NOG_NIET_OPGEPAKT'),
    (6, 'PERSOON_IS_GEEN_INWONER_MEER_IN_DE_GEMEENTE');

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

CREATE TABLE [signaalpartner] (
    [signaalpartner_id] INT PRIMARY KEY,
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
    [status_enum_id] INT,
    [verzonden_door_signaalpartner_id] INT,
    [warme_overdracht] BIT
);

CREATE TABLE [vroegsignaalzaak] (
    [vroegsignaalzaak_id] INT PRIMARY KEY,
    [datum_opgepakt] DATE,
    [einddatum_matchingperiode] DATE,
    [matchingsdatum] DATE,
    [opgepakt_door_niet_natuurlijk_persoon_id] INT,
    [opgepakt_namens_gemeente_id] INT,
    [resultaat_enum_id] INT,
    [startdatum_matchtingperiode] DATE
);

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY ([is_overgegaan_in_1_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [kp_gmnt_is_ovrggn_in] ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY ([is_overgegaan_in_2_id]) REFERENCES [gemeente] ([gemeente_id]);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_opgepakt_door FOREIGN KEY ([opgepakt_door_niet_natuurlijk_persoon_id]) REFERENCES [niet_natuurlijk_persoon] ([niet_natuurlijk_persoon_id]);
-- opgepakt_door (0..* to 1, Connector_ID: 11744)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_opgepakt_namens FOREIGN KEY ([opgepakt_namens_gemeente_id]) REFERENCES [gemeente] ([gemeente_id]);
-- opgepakt_namens (0..* to 1, Connector_ID: 11745)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_betreft FOREIGN KEY ([betreft_client_id]) REFERENCES [client] ([client_id]);
-- betreft (0..* to 1, Connector_ID: 11747)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_opgepakt_in FOREIGN KEY ([opgepakt_in_vroegsignaalzaak_id]) REFERENCES [vroegsignaalzaak] ([vroegsignaalzaak_id]);
-- opgepakt_in (1..* to 0..1, Connector_ID: 11748)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_verzonden_door FOREIGN KEY ([verzonden_door_signaalpartner_id]) REFERENCES [signaalpartner] ([signaalpartner_id]);
-- verzonden_door (0..* to 1, Connector_ID: 11749)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_heeft FOREIGN KEY ([heeft_vroegsignaalzaak_id]) REFERENCES [vroegsignaalzaak] ([vroegsignaalzaak_id]);
-- heeft (1 to 0..*, Connector_ID: 11751)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_dagdeel_enum_id FOREIGN KEY ([dagdeel_enum_id]) REFERENCES [enum_dagdeel_enum] ([enum_dagdeel_enum_id]);
-- dagdeel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [contactpoging] ADD CONSTRAINT fk_contactpoging_soort_enum_id FOREIGN KEY ([soort_enum_id]) REFERENCES [enum_contactsoort_enum] ([enum_contactsoort_enum_id]);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [signaalpartner] ADD CONSTRAINT fk_signaalpartner_type_enum_id FOREIGN KEY ([type_enum_id]) REFERENCES [enum_signaalpartner_enum] ([enum_signaalpartner_enum_id]);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vroegsignaal] ADD CONSTRAINT fk_vroegsignaal_status_enum_id FOREIGN KEY ([status_enum_id]) REFERENCES [enum_signaalstatus_enum] ([enum_signaalstatus_enum_id]);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vroegsignaalzaak] ADD CONSTRAINT fk_vroegsignaalzaak_resultaat_enum_id FOREIGN KEY ([resultaat_enum_id]) REFERENCES [enum_eindresultaat_enum] ([enum_eindresultaat_enum_id]);
-- resultaat_enum_id (1 to 1, Connector_ID: enum_ref)

