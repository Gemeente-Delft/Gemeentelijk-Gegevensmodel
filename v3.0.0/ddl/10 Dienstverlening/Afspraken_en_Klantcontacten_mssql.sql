CREATE TABLE [afspraakstatus] (
    [afspraakstatus_id] INT PRIMARY KEY,
    [status] NVARCHAR(40)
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

CREATE TABLE [product_of_dienst] (
    [product_of_dienst_id] INT PRIMARY KEY,
    [afhandeltijd] INT,
    [ingebruik] BIT,
    [naam] NVARCHAR(80)
);

CREATE TABLE [telefoononderwerp] (
    [telefoononderwerp_id] INT PRIMARY KEY,
    [onderwerp] NVARCHAR(40)
);

CREATE TABLE [telefoonstatus] (
    [telefoonstatus_id] INT PRIMARY KEY,
    [contact_connection_state] NVARCHAR(20),
    [status] NVARCHAR(20)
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

CREATE TABLE [telefoontje] (
    [telefoontje_id] INT PRIMARY KEY,
    [afhandeltijd_na_gesprek] INT,
    [delta_isdn_connectie] INT,
    [eindtijd] DATETIME2,
    [heeft_telefoononderwerp_id] INT,
    [heeft_telefoonstatus_id] INT,
    [starttijd] DATETIME2,
    [totale_on_hold_tijd] INT,
    [totale_spreektijd] INT,
    [totale_tijdsduur] INT,
    [totale_wachttijd] INT,
    [track_id] NVARCHAR(20)
);

CREATE TABLE [kp_zk_mdwrkr] (
    [kp_zk_mdwrkr_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [medewerker_id] INT
);

CREATE TABLE [klantcontact] (
    [klantcontact_id] INT PRIMARY KEY,
    [eindtijd] DATETIME2,
    [heeft_betrekking_op_zaak_id] INT,
    [heeft_telefoononderwerp_id] INT,
    [is_gevoerd_door_medewerker_id] INT,
    [kanaal] NVARCHAR(20),
    [locatie_vestiging_van_zaakbehandelende_organisatie_id] INT,
    [mondt_uit_in_telefoontje_id] INT,
    [notitie] NVARCHAR(MAX),
    [soort] NVARCHAR(255),
    [starttijd] DATETIME2,
    [tijdsduur] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_totaal] INT
);

CREATE TABLE [balieafspraak] (
    [balieafspraak_id] INT PRIMARY KEY,
    [eindtijd_gepland] DATETIME2,
    [heeft_afspraakstatus_id] INT,
    [heeft_betrekking_op_zaak_id] INT,
    [locatie_vestiging_van_zaakbehandelende_organisatie_id] INT,
    [met_medewerker_id] INT,
    [mondt_uit_in_klantcontact_id] INT,
    [notitie] NVARCHAR(MAX),
    [starttijd_gepland] DATETIME2,
    [tijd_aangemaakt] DATETIME2,
    [tijdsduur_gepland] INT,
    [toelichting] NVARCHAR(MAX),
    [wachttijd_na_start_afspraak] INT,
    [wachttijd_totaal] INT,
    [wachttijd_voor_start_afspraak] INT,
    [werkelijke_tijdsduur] INT
);

CREATE TABLE [kp_klntcntct_prdctfdnst] (
    [kp_klntcntct_prdctfdnst_id] INT PRIMARY KEY,
    [klantcontact_id] INT,
    [product_of_dienst_id] INT
);

CREATE TABLE [kp_blfsprk_prdctfdnst] (
    [kp_blfsprk_prdctfdnst_id] INT PRIMARY KEY,
    [balieafspraak_id] INT,
    [product_of_dienst_id] INT
);

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY ([klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_klntcntct_prdctfdnst] ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY ([product_of_dienst_id]) REFERENCES [product_of_dienst] ([product_of_dienst_id]);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE [kp_blfsprk_prdctfdnst] ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY ([balieafspraak_id]) REFERENCES [balieafspraak] ([balieafspraak_id]);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE [kp_blfsprk_prdctfdnst] ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY ([product_of_dienst_id]) REFERENCES [product_of_dienst] ([product_of_dienst_id]);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_locatie FOREIGN KEY ([locatie_vestiging_van_zaakbehandelende_organisatie_id]) REFERENCES [vestiging_van_zaakbehandelende_organisatie] ([vestiging_van_zaakbehandelende_organisatie_id]);
-- locatie (0..* to 0..1, Connector_ID: 11051)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY ([is_gevoerd_door_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY ([mondt_uit_in_telefoontje_id]) REFERENCES [telefoontje] ([telefoontje_id]);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE [telefoontje] ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY ([heeft_telefoonstatus_id]) REFERENCES [telefoonstatus] ([telefoonstatus_id]);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE [telefoontje] ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY ([heeft_telefoononderwerp_id]) REFERENCES [telefoononderwerp] ([telefoononderwerp_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE [klantcontact] ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY ([heeft_telefoononderwerp_id]) REFERENCES [telefoononderwerp] ([telefoononderwerp_id]);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_locatie FOREIGN KEY ([locatie_vestiging_van_zaakbehandelende_organisatie_id]) REFERENCES [vestiging_van_zaakbehandelende_organisatie] ([vestiging_van_zaakbehandelende_organisatie_id]);
-- locatie (0..* to 0..1, Connector_ID: 11158)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_heeft_betrekking_op FOREIGN KEY ([heeft_betrekking_op_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11160)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_met FOREIGN KEY ([met_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- met (0..* to 0..1, Connector_ID: 11161)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY ([mondt_uit_in_klantcontact_id]) REFERENCES [klantcontact] ([klantcontact_id]);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE [balieafspraak] ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY ([heeft_afspraakstatus_id]) REFERENCES [afspraakstatus] ([afspraakstatus_id]);
-- heeft (0..* to 1, Connector_ID: 11163)

