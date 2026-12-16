CREATE TABLE locatie (
    locatie_id INTEGER PRIMARY KEY,
    hoogte INTEGER,
    naam VARCHAR(200),
    nen3610_id VARCHAR(80)
);

CREATE TABLE gebiedengroep (
    locatie_id INTEGER PRIMARY KEY
);

CREATE TABLE lijnengroep (
    locatie_id INTEGER PRIMARY KEY
);

CREATE TABLE puntengroep (
    locatie_id INTEGER PRIMARY KEY
);

CREATE TABLE gebied (
    locatie_id INTEGER PRIMARY KEY,
    gebieds_aanduiding GEOMETRY,
    omvat_gebiedengroep_id INTEGER
);

CREATE TABLE lijn (
    locatie_id INTEGER PRIMARY KEY,
    lijn_locatie GEOMETRY,
    omvat_lijnengroep_id INTEGER
);

CREATE TABLE punt (
    locatie_id INTEGER PRIMARY KEY,
    omvat_puntengroep_id INTEGER,
    punt_locatie GEOMETRY
);

ALTER TABLE gebied ADD CONSTRAINT fk_gebied_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE gebiedengroep ADD CONSTRAINT fk_gebiedengroep_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE lijn ADD CONSTRAINT fk_lijn_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE lijnengroep ADD CONSTRAINT fk_lijnengroep_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE punt ADD CONSTRAINT fk_punt_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE puntengroep ADD CONSTRAINT fk_puntengroep_gen_locatie FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- Generalization to locatie

ALTER TABLE punt ADD CONSTRAINT fk_punt_omvat FOREIGN KEY (omvat_puntengroep_id) REFERENCES puntengroep (locatie_id);
-- omvat (0..1 to 1..*, Connector_ID: 11082)

ALTER TABLE lijn ADD CONSTRAINT fk_lijn_omvat FOREIGN KEY (omvat_lijnengroep_id) REFERENCES lijnengroep (locatie_id);
-- omvat (0..1 to 0..*, Connector_ID: 11085)

ALTER TABLE gebied ADD CONSTRAINT fk_gebied_omvat FOREIGN KEY (omvat_gebiedengroep_id) REFERENCES gebiedengroep (locatie_id);
-- omvat (0..1 to 1..*, Connector_ID: 11088)

