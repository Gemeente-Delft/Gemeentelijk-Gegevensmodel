CREATE TABLE huishouden (
    huishouden_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_huishouden CHAR(8),
    datum_einde_geldigheid_huishouden CHAR(8),
    huishoudengrootte INTEGER,
    huishoudennummer BIGINT,
    huishoudensoort INTEGER
);

CREATE TABLE ingezetene (
    ingezetene_id INTEGER PRIMARY KEY,
    aanduiding_europees_kiesrecht BOOLEAN,
    aanduiding_uitgesloten_kiesrecht BOOLEAN,
    datum_verkrijging_verblijfstitel DATE,
    datum_verlies_verblijfstitel DATE,
    indicatie_blokkering VARCHAR(1),
    indicatie_curateleregister VARCHAR(1),
    indicatie_gezag_minderjarige VARCHAR(1)
);

CREATE TABLE object (
    object_id INTEGER PRIMARY KEY,
    adres_binnenland VARCHAR(255),
    adres_buitenland VARCHAR(200),
    domein VARCHAR(200),
    geometrie GEOMETRY,
    identificatie VARCHAR(50),
    indicatie_risico BOOLEAN,
    is_huishouden_id INTEGER,
    is_ingezetene_id INTEGER,
    kadastrale_aanduiding VARCHAR(30),
    naam VARCHAR(200),
    objecttype VARCHAR(3),
    toelichting TEXT
);

ALTER TABLE object ADD CONSTRAINT fk_object_is FOREIGN KEY (is_ingezetene_id) REFERENCES ingezetene (ingezetene_id);
-- IS (0..1 to 1, Connector_ID: 11037)

ALTER TABLE object ADD CONSTRAINT fk_object_is_2 FOREIGN KEY (is_huishouden_id) REFERENCES huishouden (huishouden_id);
-- IS (0..1 to 1, Connector_ID: 11042)

