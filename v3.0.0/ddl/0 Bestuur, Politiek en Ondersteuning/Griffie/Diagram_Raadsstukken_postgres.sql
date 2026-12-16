CREATE TABLE categorie (
    categorie_id INTEGER PRIMARY KEY,
    naam VARCHAR(250)
);

CREATE TABLE dossier (
    dossier_id INTEGER PRIMARY KEY,
    naam VARCHAR(250)
);

CREATE TABLE programma (
    programma_id INTEGER PRIMARY KEY,
    naam VARCHAR(250)
);

CREATE TABLE taakveld (
    taakveld_id INTEGER PRIMARY KEY,
    naam VARCHAR(250)
);

CREATE TABLE raadsstuk (
    raadsstuk_id INTEGER PRIMARY KEY,
    besloten BOOLEAN,
    datum_expiratie TIMESTAMP,
    datum_publicatie TIMESTAMP,
    datum_registratie TIMESTAMP,
    heeft_categorie_id INTEGER,
    heeft_taakveld_id INTEGER,
    type_raadsstuk VARCHAR(80)
);

CREATE TABLE kp_dssr_rdsstk (
    kp_dssr_rdsstk_id INTEGER PRIMARY KEY,
    dossier_id INTEGER,
    raadsstuk_id INTEGER
);

CREATE TABLE kp_rdsstk_prgrmm (
    kp_rdsstk_prgrmm_id INTEGER PRIMARY KEY,
    raadsstuk_id INTEGER,
    programma_id INTEGER
);

ALTER TABLE kp_rdsstk_prgrmm ADD CONSTRAINT fk_kp_rdsstk_prgrmm_1 FOREIGN KEY (raadsstuk_id) REFERENCES raadsstuk (raadsstuk_id);
-- raadsstuk (many-to-many junction, Connector_ID: 12275)

ALTER TABLE kp_rdsstk_prgrmm ADD CONSTRAINT fk_kp_rdsstk_prgrmm_2 FOREIGN KEY (programma_id) REFERENCES programma (programma_id);
-- programma (many-to-many junction, Connector_ID: 12275)

ALTER TABLE kp_dssr_rdsstk ADD CONSTRAINT fk_kp_dssr_rdsstk_1 FOREIGN KEY (dossier_id) REFERENCES dossier (dossier_id);
-- dossier (many-to-many junction, Connector_ID: 12279)

ALTER TABLE kp_dssr_rdsstk ADD CONSTRAINT fk_kp_dssr_rdsstk_2 FOREIGN KEY (raadsstuk_id) REFERENCES raadsstuk (raadsstuk_id);
-- raadsstuk (many-to-many junction, Connector_ID: 12279)

ALTER TABLE raadsstuk ADD CONSTRAINT fk_raadsstuk_heeft FOREIGN KEY (heeft_taakveld_id) REFERENCES taakveld (taakveld_id);
-- heeft (0..* to 0..1, Connector_ID: 12269)

ALTER TABLE raadsstuk ADD CONSTRAINT fk_raadsstuk_heeft_2 FOREIGN KEY (heeft_categorie_id) REFERENCES categorie (categorie_id);
-- heeft (0..1 to 0..*, Connector_ID: 12282)

