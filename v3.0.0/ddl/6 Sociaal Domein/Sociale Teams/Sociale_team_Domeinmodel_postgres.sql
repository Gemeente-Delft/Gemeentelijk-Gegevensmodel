CREATE TABLE behandelsoort (
    behandelsoort_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE bijzonderheidsoort (
    bijzonderheidsoort_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE caseaanmelding (
    caseaanmelding_id INTEGER PRIMARY KEY,
    datum DATE
);

CREATE TABLE client (
    client_id INTEGER PRIMARY KEY,
    code VARCHAR(80),
    gezagsdrager_gekend BOOLEAN,
    juridische_status VARCHAR(80),
    wettelijke_vertegenwoordiging VARCHAR(80)
);

CREATE TABLE clientbegeleider (
    clientbegeleider_id INTEGER PRIMARY KEY,
    begeleiderscode VARCHAR(20)
);

CREATE TABLE doelstellingsoort (
    doelstellingsoort_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE leefgebied (
    leefgebied_id INTEGER PRIMARY KEY,
    naam VARCHAR(80)
);

CREATE TABLE relatie (
    relatie_id INTEGER PRIMARY KEY,
    relatiesoort INTEGER
);

CREATE TABLE scoresoort (
    scoresoort_id INTEGER PRIMARY KEY,
    niveau INTEGER
);

CREATE TABLE sociaalteam_dossiersoort (
    sociaalteam_dossiersoort_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE zelfredzaamheidmatrix (
    zelfredzaamheidmatrix_id INTEGER PRIMARY KEY,
    datum_einde_geldigheid DATE,
    datum_start_geldigheid DATE,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE kp_clntbgldr_clnt (
    kp_clntbgldr_clnt_id INTEGER PRIMARY KEY,
    clientbegeleider_id INTEGER,
    client_id INTEGER
);

CREATE TABLE kp_clnt_rlt (
    kp_clnt_rlt_id INTEGER PRIMARY KEY,
    client_id INTEGER,
    relatie_id INTEGER
);

CREATE TABLE score (
    score_id INTEGER PRIMARY KEY,
    datum DATE,
    heeft_client_id INTEGER,
    hoogte_score_scoresoort_id INTEGER,
    score_bij_leeggebied_leefgebied_id INTEGER
);

CREATE TABLE sociaal_team_dossier (
    sociaal_team_dossier_id INTEGER PRIMARY KEY,
    datum_einde DATE,
    datum_start DATE,
    datum_vaststelling DATE,
    heeft_aanmelding_caseaanmelding_id INTEGER,
    heeft_clientbegeleider_id INTEGER,
    heeft_client_id INTEGER,
    heeft_soort_sociaalteam_dossiersoort_id INTEGER,
    omschrijving TEXT,
    status VARCHAR(20)
);

CREATE TABLE kp_zlfrdzmhdmtrx_lfgbd (
    kp_zlfrdzmhdmtrx_lfgbd_id INTEGER PRIMARY KEY,
    zelfredzaamheidmatrix_id INTEGER,
    leefgebied_id INTEGER
);

CREATE TABLE kp_zlfrdzmhdmtrx_scrsrt (
    kp_zlfrdzmhdmtrx_scrsrt_id INTEGER PRIMARY KEY,
    zelfredzaamheidmatrix_id INTEGER,
    scoresoort_id INTEGER
);

CREATE TABLE behandeling (
    behandeling_id INTEGER PRIMARY KEY,
    datum_einde DATE,
    datum_start DATE,
    heeft_behandeling_sociaal_team_dossier_id INTEGER,
    is_van_soort_behandelsoort_id INTEGER,
    toelichting TEXT
);

CREATE TABLE bijzonderheid (
    bijzonderheid_id INTEGER PRIMARY KEY,
    heeft_bijzonderheid_sociaal_team_dossier_id INTEGER,
    is_van_soort_bijzonderheidsoort_id INTEGER,
    omschrijving TEXT
);

CREATE TABLE doelstelling (
    doelstelling_id INTEGER PRIMARY KEY,
    heeft_doelstelling_sociaal_team_dossier_id INTEGER,
    is_van_soort_doelstellingsoort_id INTEGER,
    omschrijving TEXT
);

CREATE TABLE kp_scltmdssr_rlt (
    kp_scltmdssr_rlt_id INTEGER PRIMARY KEY,
    sociaal_team_dossier_id INTEGER,
    relatie_id INTEGER
);

ALTER TABLE kp_scltmdssr_rlt ADD CONSTRAINT fk_kp_scltmdssr_rlt_1 FOREIGN KEY (sociaal_team_dossier_id) REFERENCES sociaal_team_dossier (sociaal_team_dossier_id);
-- sociaal_team_dossier (many-to-many junction, Connector_ID: 11719)

ALTER TABLE kp_scltmdssr_rlt ADD CONSTRAINT fk_kp_scltmdssr_rlt_2 FOREIGN KEY (relatie_id) REFERENCES relatie (relatie_id);
-- relatie (many-to-many junction, Connector_ID: 11719)

ALTER TABLE kp_clntbgldr_clnt ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY (clientbegeleider_id) REFERENCES clientbegeleider (clientbegeleider_id);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE kp_clntbgldr_clnt ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY (client_id) REFERENCES client (client_id);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE kp_clnt_rlt ADD CONSTRAINT fk_kp_clnt_rlt_1 FOREIGN KEY (client_id) REFERENCES client (client_id);
-- client (many-to-many junction, Connector_ID: 11741)

ALTER TABLE kp_clnt_rlt ADD CONSTRAINT fk_kp_clnt_rlt_2 FOREIGN KEY (relatie_id) REFERENCES relatie (relatie_id);
-- relatie (many-to-many junction, Connector_ID: 11741)

ALTER TABLE kp_zlfrdzmhdmtrx_scrsrt ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_scrsrt_1 FOREIGN KEY (zelfredzaamheidmatrix_id) REFERENCES zelfredzaamheidmatrix (zelfredzaamheidmatrix_id);
-- zelfredzaamheidmatrix (many-to-many junction, Connector_ID: 11974)

ALTER TABLE kp_zlfrdzmhdmtrx_scrsrt ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_scrsrt_2 FOREIGN KEY (scoresoort_id) REFERENCES scoresoort (scoresoort_id);
-- scoresoort (many-to-many junction, Connector_ID: 11974)

ALTER TABLE kp_zlfrdzmhdmtrx_lfgbd ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_lfgbd_1 FOREIGN KEY (zelfredzaamheidmatrix_id) REFERENCES zelfredzaamheidmatrix (zelfredzaamheidmatrix_id);
-- zelfredzaamheidmatrix (many-to-many junction, Connector_ID: 11981)

ALTER TABLE kp_zlfrdzmhdmtrx_lfgbd ADD CONSTRAINT fk_kp_zlfrdzmhdmtrx_lfgbd_2 FOREIGN KEY (leefgebied_id) REFERENCES leefgebied (leefgebied_id);
-- leefgebied (many-to-many junction, Connector_ID: 11981)

ALTER TABLE sociaal_team_dossier ADD CONSTRAINT fk_sociaal_team_dossier_heeft_soort FOREIGN KEY (heeft_soort_sociaalteam_dossiersoort_id) REFERENCES sociaalteam_dossiersoort (sociaalteam_dossiersoort_id);
-- heeft_soort (0..* to 1, Connector_ID: 11656)

ALTER TABLE doelstelling ADD CONSTRAINT fk_doelstelling_heeft_doelstelling FOREIGN KEY (heeft_doelstelling_sociaal_team_dossier_id) REFERENCES sociaal_team_dossier (sociaal_team_dossier_id);
-- heeft_doelstelling (1 to 0..*, Connector_ID: 11657)

ALTER TABLE doelstelling ADD CONSTRAINT fk_doelstelling_is_van_soort FOREIGN KEY (is_van_soort_doelstellingsoort_id) REFERENCES doelstellingsoort (doelstellingsoort_id);
-- is_van_soort (0..* to 1, Connector_ID: 11658)

ALTER TABLE sociaal_team_dossier ADD CONSTRAINT fk_sociaal_team_dossier_heeft_aanmelding FOREIGN KEY (heeft_aanmelding_caseaanmelding_id) REFERENCES caseaanmelding (caseaanmelding_id);
-- heeft_aanmelding (0..1 to 0..1, Connector_ID: 11659)

ALTER TABLE bijzonderheid ADD CONSTRAINT fk_bijzonderheid_heeft_bijzonderheid FOREIGN KEY (heeft_bijzonderheid_sociaal_team_dossier_id) REFERENCES sociaal_team_dossier (sociaal_team_dossier_id);
-- heeft_bijzonderheid (1 to 0..*, Connector_ID: 11660)

ALTER TABLE bijzonderheid ADD CONSTRAINT fk_bijzonderheid_is_van_soort FOREIGN KEY (is_van_soort_bijzonderheidsoort_id) REFERENCES bijzonderheidsoort (bijzonderheidsoort_id);
-- is_van_soort (0..* to 1, Connector_ID: 11661)

ALTER TABLE behandeling ADD CONSTRAINT fk_behandeling_heeft_behandeling FOREIGN KEY (heeft_behandeling_sociaal_team_dossier_id) REFERENCES sociaal_team_dossier (sociaal_team_dossier_id);
-- heeft_behandeling (1 to 0..*, Connector_ID: 11662)

ALTER TABLE behandeling ADD CONSTRAINT fk_behandeling_is_van_soort FOREIGN KEY (is_van_soort_behandelsoort_id) REFERENCES behandelsoort (behandelsoort_id);
-- is_van_soort (0..* to 1, Connector_ID: 11663)

ALTER TABLE sociaal_team_dossier ADD CONSTRAINT fk_sociaal_team_dossier_heeft FOREIGN KEY (heeft_clientbegeleider_id) REFERENCES clientbegeleider (clientbegeleider_id);
-- heeft (1 to 0..*, Connector_ID: 11734)

ALTER TABLE sociaal_team_dossier ADD CONSTRAINT fk_sociaal_team_dossier_heeft_2 FOREIGN KEY (heeft_client_id) REFERENCES client (client_id);
-- heeft (1 to 0..*, Connector_ID: 11737)

ALTER TABLE score ADD CONSTRAINT fk_score_heeft FOREIGN KEY (heeft_client_id) REFERENCES client (client_id);
-- heeft (1 to 0..*, Connector_ID: 11975)

ALTER TABLE score ADD CONSTRAINT fk_score_hoogte_score FOREIGN KEY (hoogte_score_scoresoort_id) REFERENCES scoresoort (scoresoort_id);
-- hoogte_score (0..* to 1, Connector_ID: 11976)

ALTER TABLE score ADD CONSTRAINT fk_score_score_bij_leeggebied FOREIGN KEY (score_bij_leeggebied_leefgebied_id) REFERENCES leefgebied (leefgebied_id);
-- score_bij_leeggebied (0..* to 1, Connector_ID: 11982)

