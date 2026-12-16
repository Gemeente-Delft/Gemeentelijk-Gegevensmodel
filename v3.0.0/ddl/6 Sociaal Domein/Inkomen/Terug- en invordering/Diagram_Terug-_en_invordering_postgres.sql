CREATE TABLE aflossing (
    aflossing_id INTEGER PRIMARY KEY,
    aflossingskenmerk TEXT,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE,
    ontvangstdatum DATE
);

CREATE TABLE aflossingsafspraak (
    aflossingsafspraak_id INTEGER PRIMARY KEY,
    aflossingsafspraak_bevat_aflossing_aflossing_id INTEGER,
    bedrag DECIMAL(10,2),
    einddatum DATE,
    indicatie_inclusief_vakantiegeld VARCHAR(255),
    periodiek VARCHAR(255),
    startdatum DATE
);

CREATE TABLE aflossingsplan (
    aflossingsplan_id INTEGER PRIMARY KEY,
    aflossingskenmerk TEXT,
    aflossingsplan_ondergaat_uitstel_aflossing_uitstel_aflossing_id INTEGER,
    bevat_aflossingsafspraak_id INTEGER,
    einddatum DATE,
    is_gebaseerd_op_invorderingsbasis_id INTEGER,
    startdatum DATE
);

CREATE TABLE afschrijving (
    afschrijving_id INTEGER PRIMARY KEY,
    aanmaakdatum DATE,
    reden_afschrijving TEXT
);

CREATE TABLE betaalcomponent (
    betaalcomponent_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE
);

CREATE TABLE boetevordering (
    vordering_id INTEGER PRIMARY KEY,
    is_gerelateerd_aan_verwijtbare_vordering_id INTEGER
);

CREATE TABLE conservatoir_beslag (
    conservatoir_beslag_id INTEGER PRIMARY KEY,
    aanvraagdatum DATE,
    toestemmingsdatum DATE
);

CREATE TABLE correctie (
    correctie_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE,
    reden VARCHAR(255)
);

CREATE TABLE debiteur (
    debiteur_id INTEGER PRIMARY KEY,
    debiteur_heeft_aangegaan_leenbijstand_leenbijstand_id INTEGER,
    debiteur_heeft_afgesloten_krediethypotheek_krediethypotheek_id INTEGER,
    debiteur_heeft_invorderingsbasis_invorderingsbasis_id INTEGER,
    debiteur_heeft_vordering_vordering_id INTEGER,
    eigen_kenmerk TEXT,
    heeft_aflossingsplan_id INTEGER,
    opvoerdatum DATE,
    soort_debiteur VARCHAR(255)
);

CREATE TABLE incassokostenvordering (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE interventie (
    interventie_id INTEGER PRIMARY KEY,
    beslisdatum DATE,
    ingangsdatum DATE,
    initieert_interventieverzoek_id INTEGER,
    interventietype VARCHAR(255)
);

CREATE TABLE interventieverzoek (
    interventieverzoek_id INTEGER PRIMARY KEY,
    verzoekdatum DATE
);

CREATE TABLE invorderingsbasis (
    invorderingsbasis_id INTEGER PRIMARY KEY,
    aflossingscapaciteit DECIMAL(10,2),
    beslagvrije_voet DECIMAL(10,2),
    invorderingsmogelijkheid VARCHAR(255),
    type_invorderingsmogelijkheid VARCHAR(255),
    vaststeldatum_aflossingscapaciteit DATE,
    vaststeldatum_beslagvrije_voet DATE,
    vaststeldatum_invorderingsmogelijkheid DATE
);

CREATE TABLE kp_intrvntvrzk_aflssngsfsprk (
    kp_intrvntvrzk_aflssngsfsprk_id INTEGER PRIMARY KEY,
    interventieverzoek_id INTEGER,
    aflossingsafspraak_id INTEGER
);

CREATE TABLE krediethypotheek (
    krediethypotheek_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    is_origine_van_krediethypotheekvordering_id INTEGER,
    vestigingsdatum DATE
);

CREATE TABLE krediethypotheekvordering (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE kwijtschelding (
    kwijtschelding_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE,
    reden VARCHAR(255)
);

CREATE TABLE leenbijstand (
    leenbijstand_id INTEGER PRIMARY KEY,
    aflossingskenmerk TEXT,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE,
    is_origine_van_leenbijstandvordering_id INTEGER,
    ontvangstdatum DATE
);

CREATE TABLE leenbijstandvordering (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE loonbeslagafspraak (
    aflossingsafspraak_id INTEGER PRIMARY KEY
);

CREATE TABLE rechtmaand (
    rechtmaand_id INTEGER PRIMARY KEY,
    boekjaar INTEGER,
    jaar INTEGER,
    maand INTEGER,
    rechtmaand_bevat_betaalcomponent_betaalcomponent_id INTEGER
);

CREATE TABLE rentevordering (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE restitutie (
    restitutie_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    betaaldatum DATE,
    boekingsdatum DATE
);

CREATE TABLE terugvorderingsverzoek (
    terugvorderingsverzoek_id INTEGER PRIMARY KEY,
    aanmaakdatum DATE,
    behandelstatus_verzoek VARCHAR(255),
    categorie VARCHAR(255),
    fiscaal VARCHAR(255),
    leidt_tot_vordering_id INTEGER,
    periode_einddatum DATE,
    periode_startdatum DATE,
    priotype TEXT,
    regeling VARCHAR(255),
    subcategorie VARCHAR(255),
    terugvorderingsverzoek_bevat_rechtmaand_rechtmaand_id INTEGER
);

CREATE TABLE uitstel_aflossing (
    uitstel_aflossing_id INTEGER PRIMARY KEY,
    aanmaakdatum DATE,
    periode_einddatum DATE,
    periode_startdatum DATE,
    reden_uitstel VARCHAR(255)
);

CREATE TABLE vermindering_terugvordering (
    vermindering_terugvordering_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    boekingsdatum DATE,
    motivatie_vermindering TEXT,
    vaststeldatum DATE,
    verminderingtype TEXT
);

CREATE TABLE verrekening (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE verwijtbare_vordering (
    vordering_id INTEGER PRIMARY KEY
);

CREATE TABLE vordering (
    vordering_id INTEGER PRIMARY KEY,
    aflossingsafspraak_betreft_vordering_aflossingsafspraak_id INTEGER,
    categorie VARCHAR(255),
    fiscaal VARCHAR(255),
    incsskstnvrdrng_is_gerelateerd_aan_vordering_incsskstnvrdrng_id INTEGER,
    periode_einddatum DATE,
    periode_startdatum DATE,
    priotype TEXT,
    regeling VARCHAR(255),
    rentevordering_is_gerelateerd_aan_vordering_rentevordering_id INTEGER,
    stuitingsvoortgangsindicator TEXT,
    subcategorie VARCHAR(255),
    titel VARCHAR(255),
    vaststeldatum_terugvordering DATE,
    verjaringsdatum DATE,
    verwerkingsstatus VARCHAR(255),
    vordering_bevat_aflossing_aflossing_id INTEGER,
    vordering_bevat_afschrijving_afschrijving_id INTEGER,
    vordering_bevat_correctie_correctie_id INTEGER,
    vordering_bevat_kwijtschelding_kwijtschelding_id INTEGER,
    vordering_bevat_restitutie_restitutie_id INTEGER,
    vordering_bevat_vrmndrng_trgvrdrng_vermindering_trgvrdrng_id INTEGER,
    vordering_bevat_vorderingscomponent_vorderingscomponent_id INTEGER,
    vordering_is_gerelateerd_aan_cnsrvtr_beslag_cnsrvtr_beslag_id INTEGER
);

CREATE TABLE vorderingscomponent (
    vorderingscomponent_id INTEGER PRIMARY KEY,
    periode_einddatum DATE,
    periode_startdatum DATE,
    priotype TEXT,
    vorderingscomponent_bevat_rechtmaand_rechtmaand_id INTEGER
);

ALTER TABLE boetevordering ADD CONSTRAINT fk_boetevordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE incassokostenvordering ADD CONSTRAINT fk_incassokostenvordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE krediethypotheekvordering ADD CONSTRAINT fk_krediethypotheekvordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE leenbijstandvordering ADD CONSTRAINT fk_leenbijstandvordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE loonbeslagafspraak ADD CONSTRAINT fk_loonbeslagafspraak_gen_aflossingsafspraak FOREIGN KEY (aflossingsafspraak_id) REFERENCES aflossingsafspraak (aflossingsafspraak_id);
-- Generalization to aflossingsafspraak

ALTER TABLE rentevordering ADD CONSTRAINT fk_rentevordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE verrekening ADD CONSTRAINT fk_verrekening_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE verwijtbare_vordering ADD CONSTRAINT fk_verwijtbare_vordering_gen_vordering FOREIGN KEY (vordering_id) REFERENCES vordering (vordering_id);
-- Generalization to vordering

ALTER TABLE kp_intrvntvrzk_aflssngsfsprk ADD CONSTRAINT fk_kp_intrvntvrzk_aflssngsfsprk_1 FOREIGN KEY (interventieverzoek_id) REFERENCES interventieverzoek (interventieverzoek_id);
-- interventieverzoek (many-to-many junction, Connector_ID: 11840)

ALTER TABLE kp_intrvntvrzk_aflssngsfsprk ADD CONSTRAINT fk_kp_intrvntvrzk_aflssngsfsprk_2 FOREIGN KEY (aflossingsafspraak_id) REFERENCES aflossingsafspraak (aflossingsafspraak_id);
-- aflossingsafspraak (many-to-many junction, Connector_ID: 11840)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_vorderingscomponent FOREIGN KEY (vordering_bevat_vorderingscomponent_vorderingscomponent_id) REFERENCES vorderingscomponent (vorderingscomponent_id);
-- vordering_bevat_vorderingscomponent (0..* to 0..1, Connector_ID: 11805)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_vermindering_terugvordering FOREIGN KEY (vordering_bevat_vrmndrng_trgvrdrng_vermindering_trgvrdrng_id) REFERENCES vermindering_terugvordering (vermindering_terugvordering_id);
-- vordering_bevat_vermindering_terugvordering (0..* to 1..1, Connector_ID: 11808)

ALTER TABLE terugvorderingsverzoek ADD CONSTRAINT fk_terugvorderingsverzoek_leidt_tot FOREIGN KEY (leidt_tot_vordering_id) REFERENCES vordering (vordering_id);
-- leidt_tot (0..1 to 1..1, Connector_ID: 11810)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_restitutie FOREIGN KEY (vordering_bevat_restitutie_restitutie_id) REFERENCES restitutie (restitutie_id);
-- vordering_bevat_restitutie (0..* to 1..1, Connector_ID: 11811)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_rentevordering_is_gerelateerd_aan_vordering FOREIGN KEY (rentevordering_is_gerelateerd_aan_vordering_rentevordering_id) REFERENCES rentevordering (vordering_id);
-- rentevordering_is_gerelateerd_aan_vordering (1..1 to 0..*, Connector_ID: 11812)

ALTER TABLE vorderingscomponent ADD CONSTRAINT fk_vorderingscomponent_vorderingscomponent_bevat_rechtmaand FOREIGN KEY (vorderingscomponent_bevat_rechtmaand_rechtmaand_id) REFERENCES rechtmaand (rechtmaand_id);
-- vorderingscomponent_bevat_rechtmaand (0..* to 1..1, Connector_ID: 11814)

ALTER TABLE terugvorderingsverzoek ADD CONSTRAINT fk_trgvrdrngsvrzk_terugvorderingsverzoek_bevat_rechtmaand FOREIGN KEY (terugvorderingsverzoek_bevat_rechtmaand_rechtmaand_id) REFERENCES rechtmaand (rechtmaand_id);
-- terugvorderingsverzoek_bevat_rechtmaand (0..* to 1..1, Connector_ID: 11815)

ALTER TABLE leenbijstand ADD CONSTRAINT fk_leenbijstand_is_origine_van FOREIGN KEY (is_origine_van_leenbijstandvordering_id) REFERENCES leenbijstandvordering (vordering_id);
-- is_origine_van (0..* to 1..1, Connector_ID: 11818)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_kwijtschelding FOREIGN KEY (vordering_bevat_kwijtschelding_kwijtschelding_id) REFERENCES kwijtschelding (kwijtschelding_id);
-- vordering_bevat_kwijtschelding (0..1 to 1..1, Connector_ID: 11819)

ALTER TABLE krediethypotheek ADD CONSTRAINT fk_krediethypotheek_is_origine_van FOREIGN KEY (is_origine_van_krediethypotheekvordering_id) REFERENCES krediethypotheekvordering (vordering_id);
-- is_origine_van (0..* to 1..1, Connector_ID: 11821)

ALTER TABLE interventie ADD CONSTRAINT fk_interventie_initieert FOREIGN KEY (initieert_interventieverzoek_id) REFERENCES interventieverzoek (interventieverzoek_id);
-- initieert (0..1 to 1..*, Connector_ID: 11823)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_incsskstnvrdrng_is_gerelateerd_aan_vordering FOREIGN KEY (incsskstnvrdrng_is_gerelateerd_aan_vordering_incsskstnvrdrng_id) REFERENCES incassokostenvordering (vordering_id);
-- incassokostenvordering_is_gerelateerd_aan_vordering (1..1 to 0..*, Connector_ID: 11824)

ALTER TABLE debiteur ADD CONSTRAINT fk_debiteur_debiteur_heeft_aangegaan_leenbijstand FOREIGN KEY (debiteur_heeft_aangegaan_leenbijstand_leenbijstand_id) REFERENCES leenbijstand (leenbijstand_id);
-- debiteur_heeft_aangegaan_leenbijstand (0..* to 1..2, Connector_ID: 11826)

ALTER TABLE debiteur ADD CONSTRAINT fk_debiteur_debiteur_heeft_afgesloten_krediethypotheek FOREIGN KEY (debiteur_heeft_afgesloten_krediethypotheek_krediethypotheek_id) REFERENCES krediethypotheek (krediethypotheek_id);
-- debiteur_heeft_afgesloten_krediethypotheek (0..1 to 1..2, Connector_ID: 11827)

ALTER TABLE debiteur ADD CONSTRAINT fk_debiteur_debiteur_heeft_vordering FOREIGN KEY (debiteur_heeft_vordering_vordering_id) REFERENCES vordering (vordering_id);
-- debiteur_heeft_vordering (1..* to 1..2, Connector_ID: 11829)

ALTER TABLE debiteur ADD CONSTRAINT fk_debiteur_debiteur_heeft_invorderingsbasis FOREIGN KEY (debiteur_heeft_invorderingsbasis_invorderingsbasis_id) REFERENCES invorderingsbasis (invorderingsbasis_id);
-- debiteur_heeft_invorderingsbasis (1..1 to 1..1, Connector_ID: 11830)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_correctie FOREIGN KEY (vordering_bevat_correctie_correctie_id) REFERENCES correctie (correctie_id);
-- vordering_bevat_correctie (0..* to 1..1, Connector_ID: 11831)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_is_gerelateerd_aan_conservatoir_beslag FOREIGN KEY (vordering_is_gerelateerd_aan_cnsrvtr_beslag_cnsrvtr_beslag_id) REFERENCES conservatoir_beslag (conservatoir_beslag_id);
-- vordering_is_gerelateerd_aan_conservatoir_beslag (0..1 to 1..1, Connector_ID: 11832)

ALTER TABLE boetevordering ADD CONSTRAINT fk_boetevordering_is_gerelateerd_aan FOREIGN KEY (is_gerelateerd_aan_verwijtbare_vordering_id) REFERENCES verwijtbare_vordering (vordering_id);
-- is_gerelateerd_aan (0..1 to 0..1, Connector_ID: 11833)

ALTER TABLE rechtmaand ADD CONSTRAINT fk_rechtmaand_rechtmaand_bevat_betaalcomponent FOREIGN KEY (rechtmaand_bevat_betaalcomponent_betaalcomponent_id) REFERENCES betaalcomponent (betaalcomponent_id);
-- rechtmaand_bevat_betaalcomponent (1..* to 1..1, Connector_ID: 11835)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_afschrijving FOREIGN KEY (vordering_bevat_afschrijving_afschrijving_id) REFERENCES afschrijving (afschrijving_id);
-- vordering_bevat_afschrijving (0..1 to 1..1, Connector_ID: 11836)

ALTER TABLE debiteur ADD CONSTRAINT fk_debiteur_heeft FOREIGN KEY (heeft_aflossingsplan_id) REFERENCES aflossingsplan (aflossingsplan_id);
-- heeft (0..1 to 1..1, Connector_ID: 11837)

ALTER TABLE aflossingsplan ADD CONSTRAINT fk_aflossingsplan_is_gebaseerd_op FOREIGN KEY (is_gebaseerd_op_invorderingsbasis_id) REFERENCES invorderingsbasis (invorderingsbasis_id);
-- is_gebaseerd_op (1..1 to 1..1, Connector_ID: 11838)

ALTER TABLE aflossingsplan ADD CONSTRAINT fk_aflossingsplan_aflossingsplan_ondergaat_uitstel_aflossing FOREIGN KEY (aflossingsplan_ondergaat_uitstel_aflossing_uitstel_aflossing_id) REFERENCES uitstel_aflossing (uitstel_aflossing_id);
-- aflossingsplan_ondergaat_uitstel_aflossing (0..1 to 1..1, Connector_ID: 11839)

ALTER TABLE aflossingsplan ADD CONSTRAINT fk_aflossingsplan_bevat FOREIGN KEY (bevat_aflossingsafspraak_id) REFERENCES aflossingsafspraak (aflossingsafspraak_id);
-- bevat (1..* to 1..1, Connector_ID: 11841)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_aflossingsafspraak_betreft_vordering FOREIGN KEY (aflossingsafspraak_betreft_vordering_aflossingsafspraak_id) REFERENCES aflossingsafspraak (aflossingsafspraak_id);
-- aflossingsafspraak_betreft_vordering (1..1 to 0..*, Connector_ID: 11842)

ALTER TABLE vordering ADD CONSTRAINT fk_vordering_vordering_bevat_aflossing FOREIGN KEY (vordering_bevat_aflossing_aflossing_id) REFERENCES aflossing (aflossing_id);
-- vordering_bevat_aflossing (0..* to 1..1, Connector_ID: 11843)

ALTER TABLE aflossingsafspraak ADD CONSTRAINT fk_aflossingsafspraak_aflossingsafspraak_bevat_aflossing FOREIGN KEY (aflossingsafspraak_bevat_aflossing_aflossing_id) REFERENCES aflossing (aflossing_id);
-- aflossingsafspraak_bevat_aflossing (0..* to 1..1, Connector_ID: 11844)

