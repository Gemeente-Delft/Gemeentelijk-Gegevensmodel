CREATE TABLE nummeraanduiding (
    nummeraanduiding_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    einde_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    huisletter VARCHAR(1),
    huisnummer INTEGER,
    huisnummertoevoeging VARCHAR(4),
    identificatie TEXT,
    postcode VARCHAR(6),
    status VARCHAR(255),
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
);

CREATE TABLE adresaanduiding (
    adresaanduiding_id INTEGER PRIMARY KEY,
    bagid VARCHAR(255),
    gemeentenaam VARCHAR(80),
    huisletter INTEGER,
    huisnummer INTEGER,
    huisnummertoevoeging VARCHAR(4),
    postcode VARCHAR(6),
    straatnaam VARCHAR(200),
    verwijst_naar_nummeraanduiding_id INTEGER
);

ALTER TABLE adresaanduiding ADD CONSTRAINT fk_adresaanduiding_verwijst_naar FOREIGN KEY (verwijst_naar_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- verwijst_naar (0..1 to 0..1, Connector_ID: 11128)

