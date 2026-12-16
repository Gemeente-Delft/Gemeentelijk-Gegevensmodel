CREATE TABLE archiefstuk (
    archiefstuk_id INTEGER PRIMARY KEY,
    beschrijving TEXT,
    inventarisnummer VARCHAR(20),
    omvang VARCHAR(40),
    openbaarheidsbeperking BOOLEAN,
    trefwoorden VARCHAR(200),
    uiterlijke_vorm VARCHAR(40)
);

CREATE TABLE bezoeker (
    bezoeker_id INTEGER PRIMARY KEY
);

CREATE TABLE aanvraag (
    aanvraag_id INTEGER PRIMARY KEY,
    datumtijd TIMESTAMP,
    doet_bezoeker_id INTEGER
);

CREATE TABLE kp_anvrg_archfstk (
    kp_anvrg_archfstk_id INTEGER PRIMARY KEY,
    aanvraag_id INTEGER,
    archiefstuk_id INTEGER
);

ALTER TABLE kp_anvrg_archfstk ADD CONSTRAINT fk_kp_anvrg_archfstk_1 FOREIGN KEY (aanvraag_id) REFERENCES aanvraag (aanvraag_id);
-- aanvraag (many-to-many junction, Connector_ID: 12117)

ALTER TABLE kp_anvrg_archfstk ADD CONSTRAINT fk_kp_anvrg_archfstk_2 FOREIGN KEY (archiefstuk_id) REFERENCES archiefstuk (archiefstuk_id);
-- archiefstuk (many-to-many junction, Connector_ID: 12117)

ALTER TABLE aanvraag ADD CONSTRAINT fk_aanvraag_doet FOREIGN KEY (doet_bezoeker_id) REFERENCES bezoeker (bezoeker_id);
-- doet (1 to 0..*, Connector_ID: 12116)

