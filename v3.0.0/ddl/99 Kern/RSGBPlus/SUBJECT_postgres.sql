CREATE TABLE correspondentieadres_buitenland (
    correspondentieadres_buitenland_id INTEGER PRIMARY KEY,
    adres_buitenland1 VARCHAR(35),
    adres_buitenland2 VARCHAR(35),
    adres_buitenland3 VARCHAR(35),
    adres_buitenland4 VARCHAR(35),
    adres_buitenland5 VARCHAR(35),
    adres_buitenland6 VARCHAR(35),
    land_correspondentieadres VARCHAR(255)
);

CREATE TABLE rekeningnummer (
    rekeningnummer_id INTEGER PRIMARY KEY,
    bic VARCHAR(11),
    iban VARCHAR(34)
);

CREATE TABLE verblijf_buitenland (
    verblijf_buitenland_id INTEGER PRIMARY KEY,
    adresregel_buitenland1 VARCHAR(35),
    adresregel_buitenland2 VARCHAR(35),
    adresregel_buitenland3 VARCHAR(35),
    adresregel_buitenland4 VARCHAR(35),
    adresregel_buitenland5 VARCHAR(35),
    adresregel_buitenland6 VARCHAR(35),
    land_of_gebied_verblijfadres VARCHAR(255)
);

CREATE TABLE woonplaats (
    woonplaats_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    eind_registratie TIMESTAMP,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    status VARCHAR(255),
    tijdstip_actief TIMESTAMP,
    tijdstip_registratie TIMESTAMP,
    versie INTEGER,
    voorkomen DATE,
    woonplaatsnaam VARCHAR(80),
    woonplaatsnaam_nen VARCHAR(24)
);

CREATE TABLE woz_object (
    woz_object_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_woz_object DATE,
    datum_einde_geldigheid_woz_object DATE,
    datum_waardepeiling DATE,
    gebruikscode VARCHAR(255),
    geometrie_woz_object GEOMETRY,
    grondoppervlakte BIGINT,
    soortobjectcode VARCHAR(255),
    status_woz_object VARCHAR(255),
    vastgestelde_waarde BIGINT,
    woz_objectnummer VARCHAR(12)
);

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
    ligt_in_woonplaats_id INTEGER,
    postcode VARCHAR(6),
    status VARCHAR(255),
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
);

CREATE TABLE postadres (
    postadres_id INTEGER PRIMARY KEY,
    heeft_als_correspondentieadres_postadres_in_woonplaats_id INTEGER,
    postadres_type VARCHAR(255),
    postbus_of_antwoordnummer INTEGER,
    postcode_postadres VARCHAR(6)
);

ALTER TABLE postadres ADD CONSTRAINT fk_postadres_heeft_als_correspondentieadres_postadres_in FOREIGN KEY (heeft_als_correspondentieadres_postadres_in_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- heeft_als_correspondentieadres_postadres_in (0..* to 1, Connector_ID: 11095)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY (ligt_in_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

