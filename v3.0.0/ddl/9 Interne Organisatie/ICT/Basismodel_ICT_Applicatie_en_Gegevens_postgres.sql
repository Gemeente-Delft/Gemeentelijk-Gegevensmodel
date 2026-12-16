CREATE TABLE applicatie (
    applicatie_id INTEGER PRIMARY KEY,
    applicatie_url VARCHAR(255),
    beheerstatus INTEGER,
    beleidsdomein VARCHAR(255),
    categorie VARCHAR(255),
    guid VARCHAR(36),
    naam VARCHAR(255),
    omschrijving TEXT,
    packagingstatus INTEGER
);

CREATE TABLE classificatie (
    classificatie_id INTEGER PRIMARY KEY,
    bevat_persoonsgegevens BOOLEAN,
    gerelateerd_persoonsgegevens VARCHAR(200)
);

CREATE TABLE datatype (
    datatype_id INTEGER PRIMARY KEY,
    datum_opname DATE,
    definitie TEXT,
    domein VARCHAR(255),
    ea_guid VARCHAR(36),
    herkomst VARCHAR(255),
    kardinaliteit VARCHAR(40),
    lengte VARCHAR(40),
    naam VARCHAR(255),
    patroon VARCHAR(40),
    toelichting TEXT
);

CREATE TABLE externe_bron (
    externe_bron_id INTEGER PRIMARY KEY,
    guid VARCHAR(36),
    naam VARCHAR(255)
);

CREATE TABLE generalisatie (
    generalisatie_id INTEGER PRIMARY KEY,
    datum_opname DATE,
    definitie TEXT,
    ea_guid VARCHAR(36),
    herkomst VARCHAR(255),
    herkomst_definitie VARCHAR(255),
    indicatie_materiele_historie BOOLEAN,
    naam VARCHAR(255),
    toelichting TEXT
);

CREATE TABLE objecttype (
    objecttype_id INTEGER PRIMARY KEY,
    datum_opname DATE,
    definitie TEXT,
    ea_guid VARCHAR(36),
    generalisatie_id INTEGER,
    herkomst VARCHAR(255),
    herkomst_definitie VARCHAR(255),
    indicatie_abstract BOOLEAN,
    kwaliteit VARCHAR(255),
    naam VARCHAR(255),
    populatie TEXT,
    stereotype VARCHAR(255),
    toelichting TEXT,
    unieke_aanduiding VARCHAR(255)
);

CREATE TABLE attribuutsoort (
    attribuutsoort_id INTEGER PRIMARY KEY,
    authentiek BOOLEAN,
    bezit_objecttype_id INTEGER,
    datum_opname DATE,
    definitie TEXT,
    domein VARCHAR(80),
    ea_guid VARCHAR(36),
    heeft_datatype_id INTEGER,
    herkomst VARCHAR(80),
    herkomst_definitie VARCHAR(80),
    identificerend BOOLEAN,
    indicatie_afleidbaar BOOLEAN,
    indicatie_materiele_historie BOOLEAN,
    kardinaliteit VARCHAR(40),
    lengte VARCHAR(40),
    mogelijk_geen_waarde BOOLEAN,
    naam VARCHAR(80),
    patroon VARCHAR(40),
    precisie INTEGER,
    stereotype VARCHAR(40),
    toelichting TEXT
);

CREATE TABLE gegeven (
    gegeven_id INTEGER PRIMARY KEY,
    alias VARCHAR(255),
    bevat_applicatie_id INTEGER,
    ea_guid VARCHAR(36),
    gedefinieerd_door_objecttype_id INTEGER,
    levert_externe_bron_id INTEGER,
    naam VARCHAR(255),
    stereotype VARCHAR(255),
    toelichting TEXT
);

CREATE TABLE relatiesoort (
    relatiesoort_id INTEGER PRIMARY KEY,
    authentiek BOOLEAN,
    bezit_objecttype_id INTEGER,
    datum_opname DATE,
    definitie TEXT,
    ea_guid VARCHAR(36),
    gerelateerd_objecttype_objecttype_id INTEGER,
    herkomst VARCHAR(80),
    herkomst_definitie VARCHAR(80),
    indicatie_afleidbaar BOOLEAN,
    indicatie_materiele_historie BOOLEAN,
    kardinaliteit VARCHAR(40),
    mogelijk_geen_waarde BOOLEAN,
    naam VARCHAR(80),
    toelichting TEXT,
    unidirectioneel VARCHAR(40)
);

CREATE TABLE kp_ggvn_clssfct (
    kp_ggvn_clssfct_id INTEGER PRIMARY KEY,
    gegeven_id INTEGER,
    classificatie_id INTEGER
);

ALTER TABLE kp_ggvn_clssfct ADD CONSTRAINT fk_kp_ggvn_clssfct_1 FOREIGN KEY (gegeven_id) REFERENCES gegeven (gegeven_id);
-- gegeven (many-to-many junction, Connector_ID: 11427)

ALTER TABLE kp_ggvn_clssfct ADD CONSTRAINT fk_kp_ggvn_clssfct_2 FOREIGN KEY (classificatie_id) REFERENCES classificatie (classificatie_id);
-- classificatie (many-to-many junction, Connector_ID: 11427)

ALTER TABLE relatiesoort ADD CONSTRAINT fk_relatiesoort_gerelateerd_objecttype FOREIGN KEY (gerelateerd_objecttype_objecttype_id) REFERENCES objecttype (objecttype_id);
-- gerelateerd_objecttype (0..* to 1, Connector_ID: 11404)

ALTER TABLE relatiesoort ADD CONSTRAINT fk_relatiesoort_bezit FOREIGN KEY (bezit_objecttype_id) REFERENCES objecttype (objecttype_id);
-- bezit (1 to 0..*, Connector_ID: 11405)

ALTER TABLE objecttype ADD CONSTRAINT fk_objecttype_generalisatie FOREIGN KEY (generalisatie_id) REFERENCES generalisatie (generalisatie_id);
-- unnamed (1 to 0..1, Connector_ID: 11414)

ALTER TABLE gegeven ADD CONSTRAINT fk_gegeven_gedefinieerd_door FOREIGN KEY (gedefinieerd_door_objecttype_id) REFERENCES objecttype (objecttype_id);
-- gedefinieerd_door (0..* to 0..1, Connector_ID: 11415)

ALTER TABLE gegeven ADD CONSTRAINT fk_gegeven_levert FOREIGN KEY (levert_externe_bron_id) REFERENCES externe_bron (externe_bron_id);
-- levert (0..1 to 0..*, Connector_ID: 11417)

ALTER TABLE attribuutsoort ADD CONSTRAINT fk_attribuutsoort_bezit FOREIGN KEY (bezit_objecttype_id) REFERENCES objecttype (objecttype_id);
-- bezit (0..1 to 0..*, Connector_ID: 11428)

ALTER TABLE attribuutsoort ADD CONSTRAINT fk_attribuutsoort_heeft FOREIGN KEY (heeft_datatype_id) REFERENCES datatype (datatype_id);
-- heeft (0..* to 0..1, Connector_ID: 11429)

ALTER TABLE gegeven ADD CONSTRAINT fk_gegeven_bevat FOREIGN KEY (bevat_applicatie_id) REFERENCES applicatie (applicatie_id);
-- bevat (0..1 to 0..*, Connector_ID: 11433)

