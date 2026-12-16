CREATE TABLE buurt (
    buurt_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    code VARCHAR(2),
    datum_einde DATE,
    datum_ingang DATE,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    ligt_in_wijk_id INTEGER,
    naam VARCHAR(40),
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE gemeente (
    gemeente_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    gemeentecode VARCHAR(4),
    gemeentenaam VARCHAR(80),
    gemeentenaam_nen VARCHAR(24),
    geometrie GEOMETRY,
    identificatie TEXT,
    versie INTEGER
);

CREATE TABLE kp_gmnt_is_ovrggn_in (
    kp_gmnt_is_ovrggn_in_id INTEGER PRIMARY KEY,
    is_overgegaan_in_1_id INTEGER,
    is_overgegaan_in_2_id INTEGER
);

CREATE TABLE wijk (
    wijk_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    ligt_in_woonplaats_id INTEGER,
    status VARCHAR(255),
    versie INTEGER,
    wijkcode VARCHAR(2),
    wijknaam VARCHAR(40)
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
    ligt_in_gemeente_id INTEGER,
    status VARCHAR(255),
    tijdstip_actief TIMESTAMP,
    tijdstip_registratie TIMESTAMP,
    versie INTEGER,
    voorkomen DATE,
    woonplaatsnaam VARCHAR(80),
    woonplaatsnaam_nen VARCHAR(24)
);

ALTER TABLE kp_gmnt_is_ovrggn_in ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY (is_overgegaan_in_1_id) REFERENCES gemeente (gemeente_id);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE kp_gmnt_is_ovrggn_in ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY (is_overgegaan_in_2_id) REFERENCES gemeente (gemeente_id);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE wijk ADD CONSTRAINT fk_wijk_ligt_in FOREIGN KEY (ligt_in_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- ligt_in (1..* to 1, Connector_ID: 11097)

ALTER TABLE woonplaats ADD CONSTRAINT fk_woonplaats_ligt_in FOREIGN KEY (ligt_in_gemeente_id) REFERENCES gemeente (gemeente_id);
-- ligt_in (1..* to 1.., Connector_ID: 11120)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (ligt_in_wijk_id) REFERENCES wijk (wijk_id);
-- ligt_in (1..* to 1, Connector_ID: 11126)

