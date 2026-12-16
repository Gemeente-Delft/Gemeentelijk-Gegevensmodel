CREATE TABLE huishouden (
    huishouden_id INTEGER PRIMARY KEY,
    soort VARCHAR(255)
);

CREATE TABLE relatiesoort (
    relatiesoort_id INTEGER PRIMARY KEY,
    omschrijving VARCHAR(500)
);

CREATE TABLE client (
    client_id INTEGER PRIMARY KEY,
    code VARCHAR(80),
    gezagsdrager_gekend BOOLEAN,
    juridische_status VARCHAR(80),
    maakt_onderdeel_uit_van_huishouden_id INTEGER,
    wettelijke_vertegenwoordiging VARCHAR(80)
);

CREATE TABLE relatie (
    relatie_id INTEGER PRIMARY KEY,
    is_soort_relatiesoort_id INTEGER,
    relatiesoort INTEGER
);

CREATE TABLE kp_clnt_rlt (
    kp_clnt_rlt_id INTEGER PRIMARY KEY,
    client_id INTEGER,
    relatie_id INTEGER
);

CREATE TABLE kp_rlt_hshdn (
    kp_rlt_hshdn_id INTEGER PRIMARY KEY,
    relatie_id INTEGER,
    huishouden_id INTEGER
);

ALTER TABLE kp_rlt_hshdn ADD CONSTRAINT fk_kp_rlt_hshdn_1 FOREIGN KEY (relatie_id) REFERENCES relatie (relatie_id);
-- relatie (many-to-many junction, Connector_ID: 11727)

ALTER TABLE kp_rlt_hshdn ADD CONSTRAINT fk_kp_rlt_hshdn_2 FOREIGN KEY (huishouden_id) REFERENCES huishouden (huishouden_id);
-- huishouden (many-to-many junction, Connector_ID: 11727)

ALTER TABLE kp_clnt_rlt ADD CONSTRAINT fk_kp_clnt_rlt_1 FOREIGN KEY (client_id) REFERENCES client (client_id);
-- client (many-to-many junction, Connector_ID: 11741)

ALTER TABLE kp_clnt_rlt ADD CONSTRAINT fk_kp_clnt_rlt_2 FOREIGN KEY (relatie_id) REFERENCES relatie (relatie_id);
-- relatie (many-to-many junction, Connector_ID: 11741)

ALTER TABLE relatie ADD CONSTRAINT fk_relatie_is_soort FOREIGN KEY (is_soort_relatiesoort_id) REFERENCES relatiesoort (relatiesoort_id);
-- is_soort (0..* to 1, Connector_ID: 11720)

ALTER TABLE client ADD CONSTRAINT fk_client_maakt_onderdeel_uit_van FOREIGN KEY (maakt_onderdeel_uit_van_huishouden_id) REFERENCES huishouden (huishouden_id);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11740)

