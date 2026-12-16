CREATE TABLE beperkingscategorie (
    beperkingscategorie_id INTEGER PRIMARY KEY,
    code VARCHAR(8),
    wet VARCHAR(255)
);

CREATE TABLE beperkingscoresoort (
    beperkingscoresoort_id INTEGER PRIMARY KEY,
    vraag VARCHAR(200),
    wet VARCHAR(255)
);

CREATE TABLE beschikking (
    beschikking_id INTEGER PRIMARY KEY,
    code VARCHAR(20),
    commentaar VARCHAR(200),
    datum_afgifte DATE,
    grondslagen INTEGER,
    wet VARCHAR(255)
);

CREATE TABLE beperkingscore (
    beperkingscore_id INTEGER PRIMARY KEY,
    beperking_id INTEGER,
    commentaar VARCHAR(200),
    is_een_beperkingscoresoort_id INTEGER,
    score INTEGER,
    wet VARCHAR(255)
);

CREATE TABLE beperking (
    beperking_id INTEGER PRIMARY KEY,
    categorie INTEGER,
    commentaar INTEGER,
    duur INTEGER,
    is_een_beperkingscategorie_id INTEGER,
    is_gebaseerd_op_beschikking_id INTEGER,
    wet VARCHAR(255)
);

ALTER TABLE beperkingscore ADD CONSTRAINT fk_beperkingscore_is_een FOREIGN KEY (is_een_beperkingscoresoort_id) REFERENCES beperkingscoresoort (beperkingscoresoort_id);
-- is_een (0..* to 0..1, Connector_ID: 12001)

ALTER TABLE beperkingscore ADD CONSTRAINT fk_beperkingscore_beperking FOREIGN KEY (beperking_id) REFERENCES beperking (beperking_id);
-- unnamed (0..1 to 0..*, Connector_ID: 12002)

ALTER TABLE beperking ADD CONSTRAINT fk_beperking_is_gebaseerd_op FOREIGN KEY (is_gebaseerd_op_beschikking_id) REFERENCES beschikking (beschikking_id);
-- is_gebaseerd_op (0..* to 0..1, Connector_ID: 12003)

ALTER TABLE beperking ADD CONSTRAINT fk_beperking_is_een FOREIGN KEY (is_een_beperkingscategorie_id) REFERENCES beperkingscategorie (beperkingscategorie_id);
-- is_een (0..* to 0..1, Connector_ID: 12004)

