CREATE TABLE client (
    client_id INTEGER PRIMARY KEY,
    code VARCHAR(80),
    gezagsdrager_gekend BOOLEAN,
    juridische_status VARCHAR(80),
    wettelijke_vertegenwoordiging VARCHAR(80)
);

CREATE TABLE primair_inkomstencomponent (
    primair_inkomstencomponent_id INTEGER PRIMARY KEY
);

CREATE TABLE profiel (
    profiel_id INTEGER PRIMARY KEY,
    datum_aanvang_profiel DATE,
    datum_einde_profiel DATE,
    heeft_client_id INTEGER,
    profieltype VARCHAR(200)
);

CREATE TABLE inkomstenverhouding (
    inkomstenverhouding_id INTEGER PRIMARY KEY,
    bevat_profiel_id INTEGER,
    categorie_inkomsten VARCHAR(255),
    inkmstnvrhdng_bevat_prmr_inkmstncmpnnt_primair_inkmstncmpnnt_id INTEGER,
    periode_einddatum DATE,
    periode_startdatum DATE
);

CREATE TABLE vermogenscomponent (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    bevat_profiel_id INTEGER,
    code_soort_vermogenscomponent VARCHAR(255),
    datum_vaststelling_vermogencomponent DATE,
    identificatie INTEGER,
    nog_aan_te_spreken_vermogen DECIMAL(10,2),
    vrij_te_laten_vermogen DECIMAL(10,2)
);

CREATE TABLE bankrekening (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    bankrekeningnummer TEXT,
    bezit_client_id INTEGER,
    brontype VARCHAR(255),
    datum_aanvang_bankrekening DATE,
    datum_einde_bankrekening DATE,
    iban TEXT,
    rekeningtype VARCHAR(255),
    tenaamstelling TEXT,
    voorkeur_bankrekening BOOLEAN
);

ALTER TABLE bankrekening ADD CONSTRAINT fk_bankrekening_gen_vermogenscomponent FOREIGN KEY (vermogenscomponent_id) REFERENCES vermogenscomponent (vermogenscomponent_id);
-- Generalization to vermogenscomponent

ALTER TABLE inkomstenverhouding ADD CONSTRAINT fk_inkmstnvrhdng_inkmstnvrhdng_bevat_primair_inkomstencomponent FOREIGN KEY (inkmstnvrhdng_bevat_prmr_inkmstncmpnnt_primair_inkmstncmpnnt_id) REFERENCES primair_inkomstencomponent (primair_inkomstencomponent_id);
-- inkomstenverhouding_bevat_primair_inkomstencomponent (1..* to 0..1, Connector_ID: 11699)

ALTER TABLE vermogenscomponent ADD CONSTRAINT fk_vermogenscomponent_bevat FOREIGN KEY (bevat_profiel_id) REFERENCES profiel (profiel_id);
-- bevat (1..2 to 0..*, Connector_ID: 11722)

ALTER TABLE inkomstenverhouding ADD CONSTRAINT fk_inkomstenverhouding_bevat FOREIGN KEY (bevat_profiel_id) REFERENCES profiel (profiel_id);
-- bevat (1 to 0..*, Connector_ID: 11723)

ALTER TABLE bankrekening ADD CONSTRAINT fk_bankrekening_bezit FOREIGN KEY (bezit_client_id) REFERENCES client (client_id);
-- bezit (1..2 to 0..*, Connector_ID: 11738)

ALTER TABLE profiel ADD CONSTRAINT fk_profiel_heeft FOREIGN KEY (heeft_client_id) REFERENCES client (client_id);
-- heeft (1 to 1..*, Connector_ID: 11739)

