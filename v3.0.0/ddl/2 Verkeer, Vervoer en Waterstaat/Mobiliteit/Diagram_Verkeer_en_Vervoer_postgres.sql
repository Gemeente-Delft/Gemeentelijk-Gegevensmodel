CREATE TABLE kast (
    kast_id INTEGER PRIMARY KEY,
    aantal_deuren INTEGER,
    aantal_sloten INTEGER,
    bag_code VARCHAR(36),
    boven_of_ondergronds VARCHAR(255),
    breedte INTEGER,
    deurindeling TEXT,
    ean_code TEXT,
    hoogte INTEGER,
    inbelgegevens TEXT,
    jaar_onderhoud_uitgevoerd INTEGER,
    kastinrichting TEXT,
    laptopaansluiting BOOLEAN,
    lengte INTEGER,
    mag_beplakt_worden BOOLEAN,
    meternummer INTEGER,
    modelnaam VARCHAR(255),
    oppervlaktebehandeling VARCHAR(255),
    positie_deur TEXT,
    productiejaar INTEGER,
    richtingen VARCHAR(255),
    serienummer TEXT,
    sleutelnummer TEXT,
    soort_kast VARCHAR(255),
    telecomadres VARCHAR(36),
    type_afwerking VARCHAR(255),
    type_slot VARCHAR(255),
    verfoppervlakte INTEGER
);

CREATE TABLE kp_snsr_hft_dl (
    kp_snsr_hft_dl_id INTEGER PRIMARY KEY,
    heeft_deel_1_id INTEGER,
    heeft_deel_2_id INTEGER
);

CREATE TABLE paal (
    paal_id INTEGER PRIMARY KEY,
    botsklasse VARCHAR(255),
    botsvriendelijk BOOLEAN,
    jaar_onderhoud_uitgevoerd INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    masttopdiameter INTEGER,
    materiaal VARCHAR(255),
    oppervlaktebehandeling VARCHAR(255),
    soort_paal VARCHAR(255),
    typenummer TEXT
);

CREATE TABLE sensor (
    sensor_id INTEGER PRIMARY KEY,
    afstand_tussen_drager_en_maaiveld INTEGER,
    breedte INTEGER,
    hoogte INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    modelnaam VARCHAR(255),
    productiejaar INTEGER,
    serienummer TEXT,
    soort_sensor VARCHAR(255),
    type_bevestiging VARCHAR(255),
    verplaatsbaar BOOLEAN,
    voltage INTEGER
);

CREATE TABLE verkeerstelling (
    verkeerstelling_id INTEGER PRIMARY KEY,
    aantal INTEGER,
    gegenereerd_door_sensor_id INTEGER,
    tijd_tot TIMESTAMP,
    tijd_vanaf TIMESTAMP
);

CREATE TABLE v_log_info (
    v_log_info_id INTEGER PRIMARY KEY,
    detectie_verkeer INTEGER,
    eindegroen BOOLEAN,
    gegenereerd_door_kast_id INTEGER,
    gegenereerd_door_paal_id INTEGER,
    gegenereerd_door_sensor_id INTEGER,
    snelheid INTEGER,
    startgroen BOOLEAN,
    tijdstip TIMESTAMP,
    verkeer_wil_groen BOOLEAN,
    wachttijd INTEGER
);

ALTER TABLE kp_snsr_hft_dl ADD CONSTRAINT fk_kp_snsr_hft_dl_1 FOREIGN KEY (heeft_deel_1_id) REFERENCES sensor (sensor_id);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE kp_snsr_hft_dl ADD CONSTRAINT fk_kp_snsr_hft_dl_2 FOREIGN KEY (heeft_deel_2_id) REFERENCES sensor (sensor_id);
-- sensor (many-to-many junction, Connector_ID: 13237)

ALTER TABLE v_log_info ADD CONSTRAINT fk_v_log_info_gegenereerd_door FOREIGN KEY (gegenereerd_door_kast_id) REFERENCES kast (kast_id);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12213)

ALTER TABLE v_log_info ADD CONSTRAINT fk_v_log_info_gegenereerd_door_2 FOREIGN KEY (gegenereerd_door_paal_id) REFERENCES paal (paal_id);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12214)

ALTER TABLE v_log_info ADD CONSTRAINT fk_v_log_info_gegenereerd_door_3 FOREIGN KEY (gegenereerd_door_sensor_id) REFERENCES sensor (sensor_id);
-- gegenereerd_door (0..* to 0..1, Connector_ID: 12215)

ALTER TABLE verkeerstelling ADD CONSTRAINT fk_verkeerstelling_gegenereerd_door FOREIGN KEY (gegenereerd_door_sensor_id) REFERENCES sensor (sensor_id);
-- gegenereerd_door (1 to 0..*, Connector_ID: 12216)

