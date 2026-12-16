CREATE TABLE areaal (
    areaal_id INTEGER PRIMARY KEY,
    geometrie GEOMETRY
);

CREATE TABLE schouwronde (
    schouwronde_id INTEGER PRIMARY KEY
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
    status VARCHAR(255),
    versie INTEGER,
    wijkcode VARCHAR(2),
    wijknaam VARCHAR(40)
);

CREATE TABLE kp_arl_schwrnd (
    kp_arl_schwrnd_id INTEGER PRIMARY KEY,
    areaal_id INTEGER,
    schouwronde_id INTEGER
);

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

CREATE TABLE kp_arl_wjk (
    kp_arl_wjk_id INTEGER PRIMARY KEY,
    areaal_id INTEGER,
    wijk_id INTEGER
);

CREATE TABLE kp_arl_brt (
    kp_arl_brt_id INTEGER PRIMARY KEY,
    areaal_id INTEGER,
    buurt_id INTEGER
);

ALTER TABLE kp_arl_schwrnd ADD CONSTRAINT fk_kp_arl_schwrnd_1 FOREIGN KEY (areaal_id) REFERENCES areaal (areaal_id);
-- areaal (many-to-many junction, Connector_ID: 11534)

ALTER TABLE kp_arl_schwrnd ADD CONSTRAINT fk_kp_arl_schwrnd_2 FOREIGN KEY (schouwronde_id) REFERENCES schouwronde (schouwronde_id);
-- schouwronde (many-to-many junction, Connector_ID: 11534)

ALTER TABLE kp_arl_wjk ADD CONSTRAINT fk_kp_arl_wjk_1 FOREIGN KEY (areaal_id) REFERENCES areaal (areaal_id);
-- areaal (many-to-many junction, Connector_ID: 11537)

ALTER TABLE kp_arl_wjk ADD CONSTRAINT fk_kp_arl_wjk_2 FOREIGN KEY (wijk_id) REFERENCES wijk (wijk_id);
-- wijk (many-to-many junction, Connector_ID: 11537)

ALTER TABLE kp_arl_brt ADD CONSTRAINT fk_kp_arl_brt_1 FOREIGN KEY (areaal_id) REFERENCES areaal (areaal_id);
-- areaal (many-to-many junction, Connector_ID: 11538)

ALTER TABLE kp_arl_brt ADD CONSTRAINT fk_kp_arl_brt_2 FOREIGN KEY (buurt_id) REFERENCES buurt (buurt_id);
-- buurt (many-to-many junction, Connector_ID: 11538)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (ligt_in_wijk_id) REFERENCES wijk (wijk_id);
-- ligt_in (1..* to 1, Connector_ID: 11126)

