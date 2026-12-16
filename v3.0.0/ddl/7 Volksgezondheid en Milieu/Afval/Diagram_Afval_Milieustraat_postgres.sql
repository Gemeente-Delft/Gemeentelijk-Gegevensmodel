CREATE TABLE fractie (
    fractie_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE milieustraat (
    milieustraat_id INTEGER PRIMARY KEY,
    adresaanduiding VARCHAR(255),
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE pas (
    pas_id INTEGER PRIMARY KEY,
    adresaanduiding VARCHAR(255),
    pasnummer VARCHAR(40)
);

CREATE TABLE prijsregel (
    prijsregel_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    betreft_fractie_id INTEGER,
    credit BOOLEAN
);

CREATE TABLE kp_mlstrt_frct (
    kp_mlstrt_frct_id INTEGER PRIMARY KEY,
    milieustraat_id INTEGER,
    fractie_id INTEGER
);

CREATE TABLE kp_pas_mlstrt (
    kp_pas_mlstrt_id INTEGER PRIMARY KEY,
    pas_id INTEGER,
    milieustraat_id INTEGER
);

CREATE TABLE storting (
    storting_id INTEGER PRIMARY KEY,
    bij_milieustraat_id INTEGER,
    datumtijd TIMESTAMP,
    gewicht INTEGER,
    uitgevoerde_storting_pas_id INTEGER
);

CREATE TABLE kp_strtng_frct (
    kp_strtng_frct_id INTEGER PRIMARY KEY,
    storting_id INTEGER,
    fractie_id INTEGER
);

ALTER TABLE kp_pas_mlstrt ADD CONSTRAINT fk_kp_pas_mlstrt_1 FOREIGN KEY (pas_id) REFERENCES pas (pas_id);
-- pas (many-to-many junction, Connector_ID: 11605)

ALTER TABLE kp_pas_mlstrt ADD CONSTRAINT fk_kp_pas_mlstrt_2 FOREIGN KEY (milieustraat_id) REFERENCES milieustraat (milieustraat_id);
-- milieustraat (many-to-many junction, Connector_ID: 11605)

ALTER TABLE kp_strtng_frct ADD CONSTRAINT fk_kp_strtng_frct_1 FOREIGN KEY (storting_id) REFERENCES storting (storting_id);
-- storting (many-to-many junction, Connector_ID: 11612)

ALTER TABLE kp_strtng_frct ADD CONSTRAINT fk_kp_strtng_frct_2 FOREIGN KEY (fractie_id) REFERENCES fractie (fractie_id);
-- fractie (many-to-many junction, Connector_ID: 11612)

ALTER TABLE kp_mlstrt_frct ADD CONSTRAINT fk_kp_mlstrt_frct_1 FOREIGN KEY (milieustraat_id) REFERENCES milieustraat (milieustraat_id);
-- milieustraat (many-to-many junction, Connector_ID: 11613)

ALTER TABLE kp_mlstrt_frct ADD CONSTRAINT fk_kp_mlstrt_frct_2 FOREIGN KEY (fractie_id) REFERENCES fractie (fractie_id);
-- fractie (many-to-many junction, Connector_ID: 11613)

ALTER TABLE storting ADD CONSTRAINT fk_storting_uitgevoerde_storting FOREIGN KEY (uitgevoerde_storting_pas_id) REFERENCES pas (pas_id);
-- uitgevoerde_storting (1 to 0..*, Connector_ID: 11603)

ALTER TABLE storting ADD CONSTRAINT fk_storting_bij FOREIGN KEY (bij_milieustraat_id) REFERENCES milieustraat (milieustraat_id);
-- bij (0..* to 1, Connector_ID: 11606)

ALTER TABLE prijsregel ADD CONSTRAINT fk_prijsregel_betreft FOREIGN KEY (betreft_fractie_id) REFERENCES fractie (fractie_id);
-- betreft (1..* to 1, Connector_ID: 11614)

