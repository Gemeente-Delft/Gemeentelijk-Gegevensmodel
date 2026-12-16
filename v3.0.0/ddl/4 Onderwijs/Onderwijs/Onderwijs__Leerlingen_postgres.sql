CREATE TABLE boolean_enum (
    boolean_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO boolean_enum (boolean_enum_id, value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE inschrijving (
    inschrijving_id INTEGER PRIMARY KEY,
    datum DATE,
    heeft_leerling_id INTEGER,
    heeft_school_id INTEGER
);

CREATE TABLE kp_schl_ondrwjslpbn (
    kp_schl_ondrwjslpbn_id INTEGER PRIMARY KEY,
    school_id INTEGER,
    onderwijsloopbaan_id INTEGER
);

CREATE TABLE kp_schl_ondrwjssrt (
    kp_schl_ondrwjssrt_id INTEGER PRIMARY KEY,
    school_id INTEGER,
    onderwijssoort_id INTEGER
);

CREATE TABLE leerjaar (
    leerjaar_id INTEGER PRIMARY KEY,
    jaar_einde INTEGER,
    jaar_start INTEGER
);

CREATE TABLE leerling (
    leerling_id INTEGER PRIMARY KEY,
    heeft_startkwalificatie_id INTEGER,
    kwetsbare_jongere_enum_id INTEGER
);

CREATE TABLE locatie (
    vastgoedobject_id INTEGER PRIMARY KEY,
    adres VARCHAR(255),
    school_heeft_school_id INTEGER
);

CREATE TABLE loopbaanstap (
    loopbaanstap_id INTEGER PRIMARY KEY,
    klas INTEGER,
    onderwijsloopbaan_id INTEGER,
    onderwijstype_enum_id INTEGER,
    schooljaar VARCHAR(255)
);

CREATE TABLE onderwijsloopbaan (
    onderwijsloopbaan_id INTEGER PRIMARY KEY,
    heeft_leerling_id INTEGER
);

CREATE TABLE onderwijssoort (
    onderwijssoort_id INTEGER PRIMARY KEY,
    omschrijving VARCHAR(80),
    onderwijstype_enum_id INTEGER
);

CREATE TABLE onderwijstype_enum (
    onderwijstype_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO onderwijstype_enum (onderwijstype_enum_id, value) VALUES
    (1, 'HAVO'),
    (2, 'VMBO_B'),
    (3, 'VMBO_K'),
    (4, 'VMBO_T'),
    (5, 'VWO');

CREATE TABLE school (
    school_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE startkwalificatie (
    startkwalificatie_id INTEGER PRIMARY KEY,
    datum_behaald DATE
);

CREATE TABLE uitschrijving (
    uitschrijving_id INTEGER PRIMARY KEY,
    datum DATE,
    diploma_behaald_enum_id INTEGER,
    heeft_leerling_id INTEGER,
    heeft_school_id INTEGER
);

CREATE TABLE vastgoedobject (
    vastgoedobject_id INTEGER PRIMARY KEY,
    aantal_etages INTEGER,
    aantal_parkeerplaatsen INTEGER,
    aantal_rioleringen INTEGER,
    adresaanduiding VARCHAR(255),
    afgekochte_erfpacht_enum_id INTEGER,
    afgesproken_conditiescore VARCHAR(255),
    afkoopwaarde DECIMAL(10,2),
    asbestrapportage_aanwezig_enum_id INTEGER,
    bedrag_aankoop DECIMAL(10,2),
    bestemmingsplan VARCHAR(200),
    boekwaarde DECIMAL(10,2),
    bouwjaar INTEGER,
    bouwwerk VARCHAR(80),
    bovenliggend_niveau VARCHAR(80),
    bovenliggend_niveaucode VARCHAR(20),
    bruto_vloeroppervlakte INTEGER,
    co2_uitstoot INTEGER,
    conditiescore VARCHAR(255),
    datum_afstoten DATE,
    datum_berekening_oppervlak DATE,
    datum_eigendom DATE,
    datum_verkoop DATE,
    deelportefeuille VARCHAR(80),
    energiekosten DECIMAL(10,2),
    energielabel VARCHAR(255),
    energieverbruik INTEGER,
    fiscale_waarde DECIMAL(10,2),
    foto BYTEA,
    gearchiveerd_enum_id INTEGER,
    herbouwwaarde DECIMAL(10,2),
    hoofdstuk VARCHAR(80),
    identificatie VARCHAR(80),
    jaar_laatste_renovatie INTEGER,
    kostenplaats VARCHAR(80),
    locatie GEOMETRY,
    marktwaarde DECIMAL(10,2),
    monument VARCHAR(255),
    naam VARCHAR(80),
    objectstatus VARCHAR(40),
    objectstatuscode VARCHAR(40),
    objecttype VARCHAR(80),
    objecttypecode VARCHAR(40),
    omschrijving VARCHAR(80),
    onderhoudscategorie VARCHAR(80),
    oppervlakte_kantoor INTEGER,
    portefeuille VARCHAR(80),
    portefeuillecode VARCHAR(40),
    provincie VARCHAR(255),
    toelichting TEXT,
    verhuurbaar_vloeroppervlak INTEGER,
    verkoopbaarheid VARCHAR(80),
    verkoopbedrag DECIMAL(10,2),
    verzekerde_waarde DECIMAL(10,2),
    waarde_grond DECIMAL(10,2),
    waarde_opstal DECIMAL(10,2),
    wijk VARCHAR(255),
    woz_waarde DECIMAL(10,2)
);

ALTER TABLE locatie ADD CONSTRAINT fk_locatie_gen_vastgoedobject FOREIGN KEY (vastgoedobject_id) REFERENCES vastgoedobject (vastgoedobject_id);
-- Generalization to vastgoedobject

ALTER TABLE kp_schl_ondrwjssrt ADD CONSTRAINT fk_kp_schl_ondrwjssrt_1 FOREIGN KEY (school_id) REFERENCES school (school_id);
-- school (many-to-many junction, Connector_ID: 12142)

ALTER TABLE kp_schl_ondrwjssrt ADD CONSTRAINT fk_kp_schl_ondrwjssrt_2 FOREIGN KEY (onderwijssoort_id) REFERENCES onderwijssoort (onderwijssoort_id);
-- onderwijssoort (many-to-many junction, Connector_ID: 12142)

ALTER TABLE kp_schl_ondrwjslpbn ADD CONSTRAINT fk_kp_schl_ondrwjslpbn_1 FOREIGN KEY (school_id) REFERENCES school (school_id);
-- school (many-to-many junction, Connector_ID: 12143)

ALTER TABLE kp_schl_ondrwjslpbn ADD CONSTRAINT fk_kp_schl_ondrwjslpbn_2 FOREIGN KEY (onderwijsloopbaan_id) REFERENCES onderwijsloopbaan (onderwijsloopbaan_id);
-- onderwijsloopbaan (many-to-many junction, Connector_ID: 12143)

ALTER TABLE uitschrijving ADD CONSTRAINT fk_uitschrijving_heeft FOREIGN KEY (heeft_school_id) REFERENCES school (school_id);
-- heeft (1 to 0..*, Connector_ID: 12138)

ALTER TABLE loopbaanstap ADD CONSTRAINT fk_loopbaanstap_onderwijsloopbaan FOREIGN KEY (onderwijsloopbaan_id) REFERENCES onderwijsloopbaan (onderwijsloopbaan_id);
-- unnamed (1 to 0..*, Connector_ID: 12144)

ALTER TABLE locatie ADD CONSTRAINT fk_locatie_school_heeft FOREIGN KEY (school_heeft_school_id) REFERENCES school (school_id);
-- school_heeft (0..1 to 1..*, Connector_ID: 12145)

ALTER TABLE uitschrijving ADD CONSTRAINT fk_uitschrijving_heeft_2 FOREIGN KEY (heeft_leerling_id) REFERENCES leerling (leerling_id);
-- heeft (1 to 0..*, Connector_ID: 12147)

ALTER TABLE onderwijsloopbaan ADD CONSTRAINT fk_onderwijsloopbaan_heeft FOREIGN KEY (heeft_leerling_id) REFERENCES leerling (leerling_id);
-- heeft (1 to 0..*, Connector_ID: 12148)

ALTER TABLE leerling ADD CONSTRAINT fk_leerling_heeft FOREIGN KEY (heeft_startkwalificatie_id) REFERENCES startkwalificatie (startkwalificatie_id);
-- heeft (1 to 0..1, Connector_ID: 12149)

ALTER TABLE inschrijving ADD CONSTRAINT fk_inschrijving_heeft FOREIGN KEY (heeft_leerling_id) REFERENCES leerling (leerling_id);
-- heeft (1 to 0..*, Connector_ID: 12151)

ALTER TABLE inschrijving ADD CONSTRAINT fk_inschrijving_heeft_2 FOREIGN KEY (heeft_school_id) REFERENCES school (school_id);
-- heeft (0..* to 1, Connector_ID: 12152)

ALTER TABLE leerling ADD CONSTRAINT fk_leerling_kwetsbare_jongere_enum_id FOREIGN KEY (kwetsbare_jongere_enum_id) REFERENCES boolean_enum (boolean_enum_id);
-- kwetsbare_jongere_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE loopbaanstap ADD CONSTRAINT fk_loopbaanstap_onderwijstype_enum_id FOREIGN KEY (onderwijstype_enum_id) REFERENCES onderwijstype_enum (onderwijstype_enum_id);
-- onderwijstype_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE onderwijssoort ADD CONSTRAINT fk_onderwijssoort_onderwijstype_enum_id FOREIGN KEY (onderwijstype_enum_id) REFERENCES onderwijstype_enum (onderwijstype_enum_id);
-- onderwijstype_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE uitschrijving ADD CONSTRAINT fk_uitschrijving_diploma_behaald_enum_id FOREIGN KEY (diploma_behaald_enum_id) REFERENCES boolean_enum (boolean_enum_id);
-- diploma_behaald_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE vastgoedobject ADD CONSTRAINT fk_vastgoedobject_afgekochte_erfpacht_enum_id FOREIGN KEY (afgekochte_erfpacht_enum_id) REFERENCES boolean_enum (boolean_enum_id);
-- afgekochte_erfpacht_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE vastgoedobject ADD CONSTRAINT fk_vastgoedobject_asbestrapportage_aanwezig_enum_id FOREIGN KEY (asbestrapportage_aanwezig_enum_id) REFERENCES boolean_enum (boolean_enum_id);
-- asbestrapportage_aanwezig_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE vastgoedobject ADD CONSTRAINT fk_vastgoedobject_gearchiveerd_enum_id FOREIGN KEY (gearchiveerd_enum_id) REFERENCES boolean_enum (boolean_enum_id);
-- gearchiveerd_enum_id (1 to 1, Connector_ID: enum_ref)

