CREATE TABLE aantal (
    aantal_id INTEGER PRIMARY KEY,
    aantal_materiaal INTEGER
);

CREATE TABLE belijning (
    belijning_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE niet_natuurlijk_persoon (
    niet_natuurlijk_persoon_id INTEGER PRIMARY KEY,
    datum_aanvang DATE,
    datum_einde DATE,
    datum_uitschrijving DATE,
    datum_voortzetting DATE,
    faxnummer VARCHAR(20),
    ingeschreven BOOLEAN,
    in_oprichting BOOLEAN,
    kvk_nummer VARCHAR(8),
    nnpid INTEGER,
    rechtsvorm VARCHAR(255),
    rsin_nummer VARCHAR(8),
    statutaire_naam VARCHAR(500),
    statutaire_zetel VARCHAR(40),
    website_url VARCHAR(200)
);

CREATE TABLE sport (
    sport_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE sportlocatie (
    sportlocatie_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE sportmateriaal (
    sportmateriaal_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE school (
    niet_natuurlijk_persoon_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE sportvereniging (
    niet_natuurlijk_persoon_id INTEGER PRIMARY KEY,
    aantal_norm_teams DECIMAL(18,6),
    adres VARCHAR(255),
    binnensport BOOLEAN,
    buitensport BOOLEAN,
    email VARCHAR(80),
    ledenaantal INTEGER,
    naam VARCHAR(200),
    type_sport VARCHAR(200)
);

CREATE TABLE binnenlocatie (
    sportlocatie_id INTEGER PRIMARY KEY,
    adres VARCHAR(255),
    bouwjaar INTEGER,
    gemeentelijk BOOLEAN,
    geschatte_kosten_per_jaar DECIMAL(10,2),
    gymzaal BOOLEAN,
    klokuren_onderwijs DECIMAL(18,6),
    klokuren_verenigingen DECIMAL(18,6),
    locatie GEOMETRY,
    onderhoudsniveau VARCHAR(80),
    onderhoudsstatus INTEGER,
    sporthal BOOLEAN,
    vloeroppervlakte INTEGER
);

CREATE TABLE sportpark (
    sportlocatie_id INTEGER PRIMARY KEY
);

CREATE TABLE kp_schl_sprtlct (
    kp_schl_sprtlct_id INTEGER PRIMARY KEY,
    school_id INTEGER,
    sportlocatie_id INTEGER
);

CREATE TABLE kp_sprtvrngng_sprt (
    kp_sprtvrngng_sprt_id INTEGER PRIMARY KEY,
    sportvereniging_id INTEGER,
    sport_id INTEGER
);

CREATE TABLE kp_sprtvrngng_sprtlct (
    kp_sprtvrngng_sprtlct_id INTEGER PRIMARY KEY,
    sportvereniging_id INTEGER,
    sportlocatie_id INTEGER
);

CREATE TABLE kp_bnnnlct_bljnng (
    kp_bnnnlct_bljnng_id INTEGER PRIMARY KEY,
    binnenlocatie_id INTEGER,
    belijning_id INTEGER
);

CREATE TABLE kp_bnnnlct_sprtmtrl (
    kp_bnnnlct_sprtmtrl_id INTEGER PRIMARY KEY,
    binnenlocatie_id INTEGER,
    sportmateriaal_id INTEGER
);

CREATE TABLE veld (
    veld_id INTEGER PRIMARY KEY,
    heeft_sportpark_id INTEGER,
    naam VARCHAR(200)
);

CREATE TABLE kp_vld_bljnng (
    kp_vld_bljnng_id INTEGER PRIMARY KEY,
    veld_id INTEGER,
    belijning_id INTEGER
);

ALTER TABLE school ADD CONSTRAINT fk_school_gen_niet_natuurlijk_persoon FOREIGN KEY (niet_natuurlijk_persoon_id) REFERENCES niet_natuurlijk_persoon (niet_natuurlijk_persoon_id);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE binnenlocatie ADD CONSTRAINT fk_binnenlocatie_gen_sportlocatie FOREIGN KEY (sportlocatie_id) REFERENCES sportlocatie (sportlocatie_id);
-- Generalization to sportlocatie

ALTER TABLE sportpark ADD CONSTRAINT fk_sportpark_gen_sportlocatie FOREIGN KEY (sportlocatie_id) REFERENCES sportlocatie (sportlocatie_id);
-- Generalization to sportlocatie

ALTER TABLE sportvereniging ADD CONSTRAINT fk_sportvereniging_gen_niet_natuurlijk_persoon FOREIGN KEY (niet_natuurlijk_persoon_id) REFERENCES niet_natuurlijk_persoon (niet_natuurlijk_persoon_id);
-- Generalization to niet_natuurlijk_persoon

ALTER TABLE kp_sprtvrngng_sprtlct ADD CONSTRAINT fk_kp_sprtvrngng_sprtlct_1 FOREIGN KEY (sportvereniging_id) REFERENCES sportvereniging (niet_natuurlijk_persoon_id);
-- sportvereniging (many-to-many junction, Connector_ID: 12019)

ALTER TABLE kp_sprtvrngng_sprtlct ADD CONSTRAINT fk_kp_sprtvrngng_sprtlct_2 FOREIGN KEY (sportlocatie_id) REFERENCES sportlocatie (sportlocatie_id);
-- sportlocatie (many-to-many junction, Connector_ID: 12019)

ALTER TABLE kp_sprtvrngng_sprt ADD CONSTRAINT fk_kp_sprtvrngng_sprt_1 FOREIGN KEY (sportvereniging_id) REFERENCES sportvereniging (niet_natuurlijk_persoon_id);
-- sportvereniging (many-to-many junction, Connector_ID: 12020)

ALTER TABLE kp_sprtvrngng_sprt ADD CONSTRAINT fk_kp_sprtvrngng_sprt_2 FOREIGN KEY (sport_id) REFERENCES sport (sport_id);
-- sport (many-to-many junction, Connector_ID: 12020)

ALTER TABLE kp_bnnnlct_sprtmtrl ADD CONSTRAINT fk_kp_bnnnlct_sprtmtrl_1 FOREIGN KEY (binnenlocatie_id) REFERENCES binnenlocatie (sportlocatie_id);
-- binnenlocatie (many-to-many junction, Connector_ID: 12024)

ALTER TABLE kp_bnnnlct_sprtmtrl ADD CONSTRAINT fk_kp_bnnnlct_sprtmtrl_2 FOREIGN KEY (sportmateriaal_id) REFERENCES sportmateriaal (sportmateriaal_id);
-- sportmateriaal (many-to-many junction, Connector_ID: 12024)

ALTER TABLE kp_vld_bljnng ADD CONSTRAINT fk_kp_vld_bljnng_1 FOREIGN KEY (veld_id) REFERENCES veld (veld_id);
-- veld (many-to-many junction, Connector_ID: 12028)

ALTER TABLE kp_vld_bljnng ADD CONSTRAINT fk_kp_vld_bljnng_2 FOREIGN KEY (belijning_id) REFERENCES belijning (belijning_id);
-- belijning (many-to-many junction, Connector_ID: 12028)

ALTER TABLE kp_bnnnlct_bljnng ADD CONSTRAINT fk_kp_bnnnlct_bljnng_1 FOREIGN KEY (binnenlocatie_id) REFERENCES binnenlocatie (sportlocatie_id);
-- binnenlocatie (many-to-many junction, Connector_ID: 12029)

ALTER TABLE kp_bnnnlct_bljnng ADD CONSTRAINT fk_kp_bnnnlct_bljnng_2 FOREIGN KEY (belijning_id) REFERENCES belijning (belijning_id);
-- belijning (many-to-many junction, Connector_ID: 12029)

ALTER TABLE kp_schl_sprtlct ADD CONSTRAINT fk_kp_schl_sprtlct_1 FOREIGN KEY (school_id) REFERENCES school (niet_natuurlijk_persoon_id);
-- school (many-to-many junction, Connector_ID: 12137)

ALTER TABLE kp_schl_sprtlct ADD CONSTRAINT fk_kp_schl_sprtlct_2 FOREIGN KEY (sportlocatie_id) REFERENCES sportlocatie (sportlocatie_id);
-- sportlocatie (many-to-many junction, Connector_ID: 12137)

ALTER TABLE veld ADD CONSTRAINT fk_veld_heeft FOREIGN KEY (heeft_sportpark_id) REFERENCES sportpark (sportlocatie_id);
-- heeft (0..1 to 0..*, Connector_ID: 12017)

