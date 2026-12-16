CREATE TABLE afspraakstatus (
    afspraakstatus_id INTEGER PRIMARY KEY,
    status VARCHAR(40)
);

CREATE TABLE medewerker (
    medewerker_id INTEGER PRIMARY KEY,
    achternaam VARCHAR(200),
    datum_in_dienst DATE,
    datum_uit_dienst DATE,
    emailadres VARCHAR(254),
    extern TEXT,
    functie VARCHAR(50),
    geslachtsaanduiding VARCHAR(1),
    medewerker_identificatie VARCHAR(24),
    medewerker_toelichting VARCHAR(1000),
    roepnaam VARCHAR(30),
    telefoonnummer VARCHAR(20),
    voorletters VARCHAR(20),
    voorvoegsel_achternaam VARCHAR(10)
);

CREATE TABLE product_of_dienst (
    product_of_dienst_id INTEGER PRIMARY KEY,
    afhandeltijd INTEGER,
    ingebruik BOOLEAN,
    naam VARCHAR(80)
);

CREATE TABLE telefoononderwerp (
    telefoononderwerp_id INTEGER PRIMARY KEY,
    onderwerp VARCHAR(40)
);

CREATE TABLE telefoonstatus (
    telefoonstatus_id INTEGER PRIMARY KEY,
    contact_connection_state VARCHAR(20),
    status VARCHAR(20)
);

CREATE TABLE vestiging_van_zaakbehandelende_organisatie (
    vestiging_van_zaakbehandelende_organisatie_id INTEGER PRIMARY KEY
);

CREATE TABLE zaak (
    zaak_id INTEGER PRIMARY KEY,
    archiefnominatie VARCHAR(1),
    datum_einde DATE,
    datum_einde_gepland DATE,
    datum_einde_uiterlijke_afdoening DATE,
    datum_laatste_betaling DATE,
    datum_publicatie DATE,
    datum_registratie DATE,
    datum_start DATE,
    datum_vernietiging_dossier DATE,
    duur_verlenging INTEGER,
    heeft_betrekking_op_andere_zaak_id INTEGER,
    indicatie_betaling VARCHAR(12),
    indicatie_deelzaken BOOLEAN,
    indicatie_opschorting VARCHAR(1),
    is_deelzaak_van_zaak_id INTEGER,
    leges VARCHAR(100),
    omschrijving VARCHAR(80),
    omschrijving_resultaat VARCHAR(80),
    reden_opschorting VARCHAR(200),
    reden_verlenging VARCHAR(200),
    toelichting VARCHAR(1000),
    toelichting_resultaat VARCHAR(1000),
    vertrouwelijkheid VARCHAR(40),
    zaakidentificatie VARCHAR(40),
    zaakniveau INTEGER
);

CREATE TABLE telefoontje (
    telefoontje_id INTEGER PRIMARY KEY,
    afhandeltijd_na_gesprek INTEGER,
    delta_isdn_connectie INTEGER,
    eindtijd TIMESTAMP,
    heeft_telefoononderwerp_id INTEGER,
    heeft_telefoonstatus_id INTEGER,
    starttijd TIMESTAMP,
    totale_on_hold_tijd INTEGER,
    totale_spreektijd INTEGER,
    totale_tijdsduur INTEGER,
    totale_wachttijd INTEGER,
    track_id VARCHAR(20)
);

CREATE TABLE kp_zk_mdwrkr (
    kp_zk_mdwrkr_id INTEGER PRIMARY KEY,
    zaak_id INTEGER,
    medewerker_id INTEGER
);

CREATE TABLE klantcontact (
    klantcontact_id INTEGER PRIMARY KEY,
    eindtijd TIMESTAMP,
    heeft_betrekking_op_zaak_id INTEGER,
    heeft_telefoononderwerp_id INTEGER,
    is_gevoerd_door_medewerker_id INTEGER,
    kanaal VARCHAR(20),
    locatie_vestiging_van_zaakbehandelende_organisatie_id INTEGER,
    mondt_uit_in_telefoontje_id INTEGER,
    notitie TEXT,
    soort VARCHAR(255),
    starttijd TIMESTAMP,
    tijdsduur INTEGER,
    toelichting TEXT,
    wachttijd_totaal INTEGER
);

CREATE TABLE balieafspraak (
    balieafspraak_id INTEGER PRIMARY KEY,
    eindtijd_gepland TIMESTAMP,
    heeft_afspraakstatus_id INTEGER,
    heeft_betrekking_op_zaak_id INTEGER,
    locatie_vestiging_van_zaakbehandelende_organisatie_id INTEGER,
    met_medewerker_id INTEGER,
    mondt_uit_in_klantcontact_id INTEGER,
    notitie TEXT,
    starttijd_gepland TIMESTAMP,
    tijd_aangemaakt TIMESTAMP,
    tijdsduur_gepland INTEGER,
    toelichting TEXT,
    wachttijd_na_start_afspraak INTEGER,
    wachttijd_totaal INTEGER,
    wachttijd_voor_start_afspraak INTEGER,
    werkelijke_tijdsduur INTEGER
);

CREATE TABLE kp_klntcntct_prdctfdnst (
    kp_klntcntct_prdctfdnst_id INTEGER PRIMARY KEY,
    klantcontact_id INTEGER,
    product_of_dienst_id INTEGER
);

CREATE TABLE kp_blfsprk_prdctfdnst (
    kp_blfsprk_prdctfdnst_id INTEGER PRIMARY KEY,
    balieafspraak_id INTEGER,
    product_of_dienst_id INTEGER
);

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (zaak_id) REFERENCES zaak (zaak_id);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_klntcntct_prdctfdnst ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY (klantcontact_id) REFERENCES klantcontact (klantcontact_id);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE kp_klntcntct_prdctfdnst ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY (product_of_dienst_id) REFERENCES product_of_dienst (product_of_dienst_id);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE kp_blfsprk_prdctfdnst ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY (balieafspraak_id) REFERENCES balieafspraak (balieafspraak_id);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE kp_blfsprk_prdctfdnst ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY (product_of_dienst_id) REFERENCES product_of_dienst (product_of_dienst_id);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (heeft_betrekking_op_andere_zaak_id) REFERENCES zaak (zaak_id);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (is_deelzaak_van_zaak_id) REFERENCES zaak (zaak_id);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_locatie FOREIGN KEY (locatie_vestiging_van_zaakbehandelende_organisatie_id) REFERENCES vestiging_van_zaakbehandelende_organisatie (vestiging_van_zaakbehandelende_organisatie_id);
-- locatie (0..* to 0..1, Connector_ID: 11051)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_is_gevoerd_door FOREIGN KEY (is_gevoerd_door_medewerker_id) REFERENCES medewerker (medewerker_id);
-- is_gevoerd_door (0..* to 0..1, Connector_ID: 11052)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_heeft_betrekking_op FOREIGN KEY (heeft_betrekking_op_zaak_id) REFERENCES zaak (zaak_id);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11054)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY (mondt_uit_in_telefoontje_id) REFERENCES telefoontje (telefoontje_id);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE telefoontje ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY (heeft_telefoonstatus_id) REFERENCES telefoonstatus (telefoonstatus_id);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE telefoontje ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY (heeft_telefoononderwerp_id) REFERENCES telefoononderwerp (telefoononderwerp_id);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY (heeft_telefoononderwerp_id) REFERENCES telefoononderwerp (telefoononderwerp_id);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_locatie FOREIGN KEY (locatie_vestiging_van_zaakbehandelende_organisatie_id) REFERENCES vestiging_van_zaakbehandelende_organisatie (vestiging_van_zaakbehandelende_organisatie_id);
-- locatie (0..* to 0..1, Connector_ID: 11158)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_heeft_betrekking_op FOREIGN KEY (heeft_betrekking_op_zaak_id) REFERENCES zaak (zaak_id);
-- heeft_betrekking_op (0..* to 0..1, Connector_ID: 11160)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_met FOREIGN KEY (met_medewerker_id) REFERENCES medewerker (medewerker_id);
-- met (0..* to 0..1, Connector_ID: 11161)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY (mondt_uit_in_klantcontact_id) REFERENCES klantcontact (klantcontact_id);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY (heeft_afspraakstatus_id) REFERENCES afspraakstatus (afspraakstatus_id);
-- heeft (0..* to 1, Connector_ID: 11163)

