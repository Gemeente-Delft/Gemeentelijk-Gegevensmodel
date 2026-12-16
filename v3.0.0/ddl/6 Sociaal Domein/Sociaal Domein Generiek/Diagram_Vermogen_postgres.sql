CREATE TABLE waardepeiling (
    waardepeiling_id INTEGER PRIMARY KEY,
    bijgevoegd_bewijs BOOLEAN,
    brontype VARCHAR(255),
    datum_aanspraak_vermogenscomponent DATE,
    link_naar_bewijs TEXT,
    peilmoment DATE,
    waarde_soort_vermogenscomponent VARCHAR(255),
    waarde_vermogenscomponent DECIMAL(10,2)
);

CREATE TABLE vermogenscomponent (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    code_soort_vermogenscomponent VARCHAR(255),
    datum_vaststelling_vermogencomponent DATE,
    identificatie INTEGER,
    nog_aan_te_spreken_vermogen DECIMAL(10,2),
    vrmgnscmpnnt_is_gewaardeerd_met_waardepeiling_waardepeiling_id INTEGER,
    vrij_te_laten_vermogen DECIMAL(10,2)
);

CREATE TABLE bankrekening (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    bankrekeningnummer TEXT,
    brontype VARCHAR(255),
    datum_aanvang_bankrekening DATE,
    datum_einde_bankrekening DATE,
    iban TEXT,
    rekeningtype VARCHAR(255),
    tenaamstelling TEXT,
    voorkeur_bankrekening BOOLEAN
);

CREATE TABLE hypotheek (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    overwaarde DECIMAL(10,2)
);

CREATE TABLE motorvoertuig (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    kenteken TEXT,
    soort_motorvoertuig VARCHAR(255)
);

CREATE TABLE onroerend_goed (
    vermogenscomponent_id INTEGER PRIMARY KEY,
    hypotheek_rust_op_onroerend_goed_hypotheek_id INTEGER,
    overwaarde DECIMAL(10,2)
);

ALTER TABLE bankrekening ADD CONSTRAINT fk_bankrekening_gen_vermogenscomponent FOREIGN KEY (vermogenscomponent_id) REFERENCES vermogenscomponent (vermogenscomponent_id);
-- Generalization to vermogenscomponent

ALTER TABLE hypotheek ADD CONSTRAINT fk_hypotheek_gen_vermogenscomponent FOREIGN KEY (vermogenscomponent_id) REFERENCES vermogenscomponent (vermogenscomponent_id);
-- Generalization to vermogenscomponent

ALTER TABLE motorvoertuig ADD CONSTRAINT fk_motorvoertuig_gen_vermogenscomponent FOREIGN KEY (vermogenscomponent_id) REFERENCES vermogenscomponent (vermogenscomponent_id);
-- Generalization to vermogenscomponent

ALTER TABLE onroerend_goed ADD CONSTRAINT fk_onroerend_goed_gen_vermogenscomponent FOREIGN KEY (vermogenscomponent_id) REFERENCES vermogenscomponent (vermogenscomponent_id);
-- Generalization to vermogenscomponent

ALTER TABLE vermogenscomponent ADD CONSTRAINT fk_vrmgnscmpnnt_vrmgnscmpnnt_is_gewaardeerd_met_waardepeiling FOREIGN KEY (vrmgnscmpnnt_is_gewaardeerd_met_waardepeiling_waardepeiling_id) REFERENCES waardepeiling (waardepeiling_id);
-- vermogenscomponent_is_gewaardeerd_met_waardepeiling (0..* to 1..1, Connector_ID: 11664)

ALTER TABLE onroerend_goed ADD CONSTRAINT fk_onroerend_goed_hypotheek_rust_op_onroerend_goed FOREIGN KEY (hypotheek_rust_op_onroerend_goed_hypotheek_id) REFERENCES hypotheek (vermogenscomponent_id);
-- hypotheek_rust_op_onroerend_goed (1..1 to 0..*, Connector_ID: 11667)

