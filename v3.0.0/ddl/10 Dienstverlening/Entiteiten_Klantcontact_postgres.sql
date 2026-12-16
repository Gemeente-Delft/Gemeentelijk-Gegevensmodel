CREATE TABLE afspraakstatus (
    afspraakstatus_id INTEGER PRIMARY KEY,
    status VARCHAR(40)
);

CREATE TABLE formuliersoort (
    formuliersoort_id INTEGER PRIMARY KEY,
    ingebruik BOOLEAN,
    naam VARCHAR(80),
    onderwerp VARCHAR(80)
);

CREATE TABLE onderwerp (
    onderwerp_id INTEGER PRIMARY KEY,
    hoofdonderwerp_onderwerp_id INTEGER,
    is_actief BOOLEAN,
    naam VARCHAR(80),
    toelichting TEXT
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

CREATE TABLE formuliersoortveld (
    formuliersoortveld_id INTEGER PRIMARY KEY,
    heeft_velden_formuliersoort_id INTEGER,
    helptekst TEXT,
    is_verplicht BOOLEAN,
    label VARCHAR(80),
    max_lengte INTEGER,
    veldnaam VARCHAR(40),
    veldtype VARCHAR(40)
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

CREATE TABLE klantcontact (
    klantcontact_id INTEGER PRIMARY KEY,
    eindtijd TIMESTAMP,
    heeft_telefoononderwerp_id INTEGER,
    kanaal VARCHAR(20),
    mondt_uit_in_telefoontje_id INTEGER,
    notitie TEXT,
    soort VARCHAR(255),
    starttijd TIMESTAMP,
    tijdsduur INTEGER,
    toelichting TEXT,
    wachttijd_totaal INTEGER
);

CREATE TABLE aanvraag_of_melding (
    aanvraag_of_melding_id INTEGER PRIMARY KEY,
    aanvraag_met_formuliersoort_id INTEGER,
    afgehandeld BOOLEAN,
    categorie VARCHAR(200),
    categoriecode VARCHAR(80),
    datum_aanmaak DATE,
    datum_afhandeling DATE,
    datum_begin_status DATE,
    datum_eerste_reactie TIMESTAMP,
    datum_einde_status DATE,
    datum_norm_afhandeling TIMESTAMP,
    hoofdcategorie VARCHAR(80),
    hoofdcategoriecode VARCHAR(80),
    identificatie VARCHAR(40),
    indicatie_hoge_prioriteit BOOLEAN,
    kanaal VARCHAR(80),
    kan_leiden_tot_klantcontact_id INTEGER,
    onderwerp VARCHAR(200),
    onderwerpcode VARCHAR(80),
    resultaat VARCHAR(80),
    soort VARCHAR(80),
    status VARCHAR(80),
    statuscode VARCHAR(80),
    status_volgorde VARCHAR(80),
    subcategorie VARCHAR(200),
    subcategoriecode VARCHAR(80)
);

CREATE TABLE balieafspraak (
    balieafspraak_id INTEGER PRIMARY KEY,
    eindtijd_gepland TIMESTAMP,
    heeft_afspraakstatus_id INTEGER,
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

CREATE TABLE aanvraagdata (
    aanvraagdata_id INTEGER PRIMARY KEY,
    data TEXT,
    heeft_data_aanvraag_of_melding_id INTEGER,
    is_conform_formuliersoortveld_id INTEGER,
    veld VARCHAR(40)
);

CREATE TABLE kp_anvrgfmldng_ondrwrp (
    kp_anvrgfmldng_ondrwrp_id INTEGER PRIMARY KEY,
    aanvraag_of_melding_id INTEGER,
    onderwerp_id INTEGER
);

CREATE TABLE kp_blfsprk_prdctfdnst (
    kp_blfsprk_prdctfdnst_id INTEGER PRIMARY KEY,
    balieafspraak_id INTEGER,
    product_of_dienst_id INTEGER
);

ALTER TABLE kp_klntcntct_prdctfdnst ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_1 FOREIGN KEY (klantcontact_id) REFERENCES klantcontact (klantcontact_id);
-- klantcontact (many-to-many junction, Connector_ID: 11148)

ALTER TABLE kp_klntcntct_prdctfdnst ADD CONSTRAINT fk_kp_klntcntct_prdctfdnst_2 FOREIGN KEY (product_of_dienst_id) REFERENCES product_of_dienst (product_of_dienst_id);
-- product_of_dienst (many-to-many junction, Connector_ID: 11148)

ALTER TABLE kp_blfsprk_prdctfdnst ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_1 FOREIGN KEY (balieafspraak_id) REFERENCES balieafspraak (balieafspraak_id);
-- balieafspraak (many-to-many junction, Connector_ID: 11159)

ALTER TABLE kp_blfsprk_prdctfdnst ADD CONSTRAINT fk_kp_blfsprk_prdctfdnst_2 FOREIGN KEY (product_of_dienst_id) REFERENCES product_of_dienst (product_of_dienst_id);
-- product_of_dienst (many-to-many junction, Connector_ID: 11159)

ALTER TABLE kp_anvrgfmldng_ondrwrp ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_1 FOREIGN KEY (aanvraag_of_melding_id) REFERENCES aanvraag_of_melding (aanvraag_of_melding_id);
-- aanvraag_of_melding (many-to-many junction, Connector_ID: 11169)

ALTER TABLE kp_anvrgfmldng_ondrwrp ADD CONSTRAINT fk_kp_anvrgfmldng_ondrwrp_2 FOREIGN KEY (onderwerp_id) REFERENCES onderwerp (onderwerp_id);
-- onderwerp (many-to-many junction, Connector_ID: 11169)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_mondt_uit_in FOREIGN KEY (mondt_uit_in_telefoontje_id) REFERENCES telefoontje (telefoontje_id);
-- mondt_uit_in (0..1 to 0..*, Connector_ID: 11144)

ALTER TABLE telefoontje ADD CONSTRAINT fk_telefoontje_heeft FOREIGN KEY (heeft_telefoonstatus_id) REFERENCES telefoonstatus (telefoonstatus_id);
-- heeft (0..* to 1, Connector_ID: 11145)

ALTER TABLE telefoontje ADD CONSTRAINT fk_telefoontje_heeft_2 FOREIGN KEY (heeft_telefoononderwerp_id) REFERENCES telefoononderwerp (telefoononderwerp_id);
-- heeft (0..1 to 0..*, Connector_ID: 11146)

ALTER TABLE klantcontact ADD CONSTRAINT fk_klantcontact_heeft FOREIGN KEY (heeft_telefoononderwerp_id) REFERENCES telefoononderwerp (telefoononderwerp_id);
-- heeft (0..1 to 0..*, Connector_ID: 11147)

ALTER TABLE onderwerp ADD CONSTRAINT fk_onderwerp_hoofdonderwerp FOREIGN KEY (hoofdonderwerp_onderwerp_id) REFERENCES onderwerp (onderwerp_id);
-- hoofdonderwerp (0..* to 1, Connector_ID: 11149)

ALTER TABLE formuliersoortveld ADD CONSTRAINT fk_formuliersoortveld_heeft_velden FOREIGN KEY (heeft_velden_formuliersoort_id) REFERENCES formuliersoort (formuliersoort_id);
-- heeft_velden (1 to 0..*, Connector_ID: 11156)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_mondt_uit_in FOREIGN KEY (mondt_uit_in_klantcontact_id) REFERENCES klantcontact (klantcontact_id);
-- mondt_uit_in (0..1 to 0..1, Connector_ID: 11162)

ALTER TABLE balieafspraak ADD CONSTRAINT fk_balieafspraak_heeft FOREIGN KEY (heeft_afspraakstatus_id) REFERENCES afspraakstatus (afspraakstatus_id);
-- heeft (0..* to 1, Connector_ID: 11163)

ALTER TABLE aanvraag_of_melding ADD CONSTRAINT fk_aanvraag_of_melding_kan_leiden_tot FOREIGN KEY (kan_leiden_tot_klantcontact_id) REFERENCES klantcontact (klantcontact_id);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11164)

ALTER TABLE aanvraag_of_melding ADD CONSTRAINT fk_aanvraag_of_melding_aanvraag_met FOREIGN KEY (aanvraag_met_formuliersoort_id) REFERENCES formuliersoort (formuliersoort_id);
-- aanvraag_met (0..* to 0..1, Connector_ID: 11167)

ALTER TABLE aanvraagdata ADD CONSTRAINT fk_aanvraagdata_heeft_data FOREIGN KEY (heeft_data_aanvraag_of_melding_id) REFERENCES aanvraag_of_melding (aanvraag_of_melding_id);
-- heeft_data (1 to 0..*, Connector_ID: 11170)

ALTER TABLE aanvraagdata ADD CONSTRAINT fk_aanvraagdata_is_conform FOREIGN KEY (is_conform_formuliersoortveld_id) REFERENCES formuliersoortveld (formuliersoortveld_id);
-- is_conform (0..* to 1, Connector_ID: 11171)

