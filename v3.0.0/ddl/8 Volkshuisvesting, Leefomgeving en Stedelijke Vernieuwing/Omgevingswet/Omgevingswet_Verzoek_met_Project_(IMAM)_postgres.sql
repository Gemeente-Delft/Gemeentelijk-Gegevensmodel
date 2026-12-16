CREATE TABLE project (
    project_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    omschrijving TEXT
);

CREATE TABLE projectlocatie (
    projectlocatie_id INTEGER PRIMARY KEY,
    adres INTEGER,
    heeft_project_id INTEGER,
    kadastraal_perceel VARCHAR(80),
    kadastrale_gemeente VARCHAR(80),
    kadastrale_sectie VARCHAR(80)
);

CREATE TABLE verzoek (
    verzoek_id INTEGER PRIMARY KEY,
    akkoordverklaring BOOLEAN,
    ambtshalve BOOLEAN,
    betreft_eerder_verzoek_verzoek_id INTEGER,
    betreft_project_id INTEGER,
    datum_indiening DATE,
    doel VARCHAR(255),
    naam VARCHAR(200),
    referentie_aanvrager VARCHAR(200),
    toelichting_later_aan_te_leveren_informatie TEXT,
    toelichting_niet_aan_te_leveren_informatie TEXT,
    toelichting_verzoek TEXT,
    type VARCHAR(255),
    verzoeknummer VARCHAR(80),
    volgnummer VARCHAR(80)
);

CREATE TABLE document (
    document_id INTEGER PRIMARY KEY,
    datum_creatie_document DATE,
    datum_ontvangstdocument DATE,
    datum_verzending_document DATE,
    document_auteur VARCHAR(200),
    document_beschrijving VARCHAR(1000),
    document_identificatie VARCHAR(40),
    document_titel VARCHAR(200),
    heeft_bijlagen_verzoek_id INTEGER,
    vertrouwelijk_aanduiding VARCHAR(20)
);

CREATE TABLE kp_vrzk_prjctlct (
    kp_vrzk_prjctlct_id INTEGER PRIMARY KEY,
    verzoek_id INTEGER,
    projectlocatie_id INTEGER
);

CREATE TABLE projectactiviteit (
    projectactiviteit_id INTEGER PRIMARY KEY,
    heeft_betrekking_op_document_id INTEGER,
    heeft_project_id INTEGER,
    uitgevoerd_op_projectlocatie_id INTEGER
);

CREATE TABLE kp_vrzk_prjctctvtt (
    kp_vrzk_prjctctvtt_id INTEGER PRIMARY KEY,
    verzoek_id INTEGER,
    projectactiviteit_id INTEGER
);

CREATE TABLE specificatie (
    specificatie_id INTEGER PRIMARY KEY,
    antwoord VARCHAR(200),
    bevat_verzoek_id INTEGER,
    gedefinieerd_door_projectactiviteit_id INTEGER,
    groepering VARCHAR(200),
    publiceerbaar BOOLEAN,
    vraag_classificatie VARCHAR(255),
    vraag_id VARCHAR(80),
    vraagreferentie VARCHAR(200),
    vraagtekst TEXT
);

ALTER TABLE kp_vrzk_prjctlct ADD CONSTRAINT fk_kp_vrzk_prjctlct_1 FOREIGN KEY (verzoek_id) REFERENCES verzoek (verzoek_id);
-- verzoek (many-to-many junction, Connector_ID: 10890)

ALTER TABLE kp_vrzk_prjctlct ADD CONSTRAINT fk_kp_vrzk_prjctlct_2 FOREIGN KEY (projectlocatie_id) REFERENCES projectlocatie (projectlocatie_id);
-- projectlocatie (many-to-many junction, Connector_ID: 10890)

ALTER TABLE kp_vrzk_prjctctvtt ADD CONSTRAINT fk_kp_vrzk_prjctctvtt_1 FOREIGN KEY (verzoek_id) REFERENCES verzoek (verzoek_id);
-- verzoek (many-to-many junction, Connector_ID: 11486)

ALTER TABLE kp_vrzk_prjctctvtt ADD CONSTRAINT fk_kp_vrzk_prjctctvtt_2 FOREIGN KEY (projectactiviteit_id) REFERENCES projectactiviteit (projectactiviteit_id);
-- projectactiviteit (many-to-many junction, Connector_ID: 11486)

ALTER TABLE projectactiviteit ADD CONSTRAINT fk_projectactiviteit_heeft_betrekking_op FOREIGN KEY (heeft_betrekking_op_document_id) REFERENCES document (document_id);
-- heeft_betrekking_op (None to None, Connector_ID: 10879)

ALTER TABLE document ADD CONSTRAINT fk_document_heeft_bijlagen FOREIGN KEY (heeft_bijlagen_verzoek_id) REFERENCES verzoek (verzoek_id);
-- heeft_bijlagen (0..1 to 0..*, Connector_ID: 10891)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_betreft_eerder_verzoek FOREIGN KEY (betreft_eerder_verzoek_verzoek_id) REFERENCES verzoek (verzoek_id);
-- betreft_eerder_verzoek (0..1 to 0..*, Connector_ID: 11478)

ALTER TABLE specificatie ADD CONSTRAINT fk_specificatie_bevat FOREIGN KEY (bevat_verzoek_id) REFERENCES verzoek (verzoek_id);
-- bevat (1 to 0..*, Connector_ID: 11484)

ALTER TABLE specificatie ADD CONSTRAINT fk_specificatie_gedefinieerd_door FOREIGN KEY (gedefinieerd_door_projectactiviteit_id) REFERENCES projectactiviteit (projectactiviteit_id);
-- gedefinieerd_door (1..* to 0..1, Connector_ID: 11487)

ALTER TABLE projectactiviteit ADD CONSTRAINT fk_projectactiviteit_uitgevoerd_op FOREIGN KEY (uitgevoerd_op_projectlocatie_id) REFERENCES projectlocatie (projectlocatie_id);
-- uitgevoerd_op (1..* to 1, Connector_ID: 11488)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_betreft FOREIGN KEY (betreft_project_id) REFERENCES project (project_id);
-- betreft (1..* to 1.., Connector_ID: 11489)

ALTER TABLE projectactiviteit ADD CONSTRAINT fk_projectactiviteit_heeft FOREIGN KEY (heeft_project_id) REFERENCES project (project_id);
-- heeft (1 to 0..*, Connector_ID: 11491)

ALTER TABLE projectlocatie ADD CONSTRAINT fk_projectlocatie_heeft FOREIGN KEY (heeft_project_id) REFERENCES project (project_id);
-- heeft (1 to 0..*, Connector_ID: 11492)

