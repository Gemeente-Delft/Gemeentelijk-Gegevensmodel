CREATE TABLE aanvraag (
    aanvraag_id INTEGER PRIMARY KEY,
    aanvraagdatum DATE,
    code_ontvangende_gemeente VARCHAR(4),
    leidt_tot_besluit_id INTEGER
);

CREATE TABLE aanvraagtype (
    aanvraagtype_id INTEGER PRIMARY KEY,
    beschrijft_aanvraag_id INTEGER,
    betreft_diensttype_id INTEGER,
    einddatum DATE,
    naam TEXT,
    soort_aanvraag VARCHAR(255),
    startdatum DATE
);

CREATE TABLE beschikking (
    beschikking_id INTEGER PRIMARY KEY,
    bevat_onderdeel_beschikking_id INTEGER,
    datum_beschikking DATE
);

CREATE TABLE besluit (
    besluit_id INTEGER PRIMARY KEY,
    datum_beslissing DATE,
    initieert_dienst_id INTEGER,
    leidt_tot_beschikking_id INTEGER
);

CREATE TABLE betalingsblokkade (
    betalingsblokkade_id INTEGER PRIMARY KEY,
    aanduiding TEXT,
    direct_blokkeren VARCHAR(255),
    initiële_aanmaakdatum DATE,
    reden TEXT
);

CREATE TABLE dienst (
    dienst_id INTEGER PRIMARY KEY,
    aantal_kostendelers INTEGER,
    begindatum DATE,
    einddatum DATE,
    heeft_referteperiode_id INTEGER,
    in_kader_van_leveringsopdracht_id INTEGER,
    ondergaat_betalingsblokkade_id INTEGER,
    periodiciteit_statusformulier VARCHAR(255),
    startdatum_statusformulier DATE,
    vereist_individuele_plicht_id INTEGER
);

CREATE TABLE diensttype (
    diensttype_id INTEGER PRIMARY KEY,
    beschrijft_dienst_id INTEGER,
    bevat_onderdeel_beschikking_id INTEGER,
    duur_referteperiode TEXT,
    einddatum DATE,
    heeft_leveringscomponenttype_id INTEGER,
    heeft_verstrekkingsvorm_id INTEGER,
    min_betrouwbaarheidsniveau VARCHAR(255),
    naam TEXT,
    periodiciteit VARCHAR(255),
    periodiciteit_inkomstenformulier VARCHAR(255),
    startdatum DATE,
    type_referteperiodebepaling VARCHAR(255)
);

CREATE TABLE individuele_plicht (
    individuele_plicht_id INTEGER PRIMARY KEY
);

CREATE TABLE kp_dnsttyp_vrwrdtyp (
    kp_dnsttyp_vrwrdtyp_id INTEGER PRIMARY KEY,
    diensttype_id INTEGER,
    voorwaardetype_id INTEGER
);

CREATE TABLE kp_rcht_vrwrd (
    kp_rcht_vrwrd_id INTEGER PRIMARY KEY,
    recht_id INTEGER,
    voorwaarde_id INTEGER
);

CREATE TABLE kp_vrwrd_is_opgbwd_uit (
    kp_vrwrd_is_opgbwd_uit_id INTEGER PRIMARY KEY,
    is_opgebouwd_uit_1_id INTEGER,
    is_opgebouwd_uit_2_id INTEGER
);

CREATE TABLE leveringscomponent (
    leveringscomponent_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    einddatum DATE,
    gevalsrubriek VARCHAR(255),
    omschrijving_afwijking TEXT,
    percentage DECIMAL(5,2),
    periode_startdatum DATE,
    soort TEXT
);

CREATE TABLE leveringscomponenttype (
    leveringscomponenttype_id INTEGER PRIMARY KEY,
    afwijkende_norm TEXT,
    beschrijft_leveringscomponent_id INTEGER,
    einddatum DATE,
    fiscaal VARCHAR(255),
    kostensoort VARCHAR(255),
    normbedrag DECIMAL(10,2),
    normpercentage TEXT,
    rubriek VARCHAR(255),
    soort_wettelijke_norm TEXT,
    startdatum DATE
);

CREATE TABLE leveringsopdracht (
    leveringsopdracht_id INTEGER PRIMARY KEY,
    bestaat_uit_leveringsspecificatie_id INTEGER,
    leveringskanaal VARCHAR(200)
);

CREATE TABLE leveringsspecificatie (
    leveringsspecificatie_id INTEGER PRIMARY KEY,
    bestaat_uit_leveringscomponent_id INTEGER,
    periode_einddatum DATE,
    periode_startdatum DATE,
    periodiciteit VARCHAR(255)
);

CREATE TABLE onderdeel_beschikking (
    onderdeel_beschikking_id INTEGER PRIMARY KEY,
    datum_beschikking_diensttype DATE,
    reden_beschikking_diensttype TEXT
);

CREATE TABLE periodiek_dienst_bijz_bijstand (
    periodiek_dienst_bijz_bijstand_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    einddatum DATE,
    fiscaal VARCHAR(255),
    kostensoort VARCHAR(255),
    periodiciteit VARCHAR(255),
    startdatum DATE
);

CREATE TABLE recht (
    recht_id INTEGER PRIMARY KEY,
    begindatum_van_het_recht DATE,
    beschrijving TEXT,
    einddatum_van_het_recht DATE,
    is_grondslag_voor_besluit_id INTEGER,
    vaststeldatum_van_het_recht DATE
);

CREATE TABLE referteperiode (
    referteperiode_id INTEGER PRIMARY KEY,
    einddatum DATE,
    startdatum DATE
);

CREATE TABLE regeling (
    regeling_id INTEGER PRIMARY KEY,
    beschrijving TEXT,
    bevat_diensttype_id INTEGER,
    einddatum DATE,
    naam TEXT,
    startdatum DATE
);

CREATE TABLE uitsluitingsgrond (
    voorwaarde_id INTEGER PRIMARY KEY,
    type TEXT
);

CREATE TABLE verstrekkingsvorm (
    verstrekkingsvorm_id INTEGER PRIMARY KEY,
    heeft_leveringsopdracht_id INTEGER,
    naam TEXT,
    type TEXT
);

CREATE TABLE voorliggende_voorziening (
    voorwaarde_id INTEGER PRIMARY KEY,
    type VARCHAR(255)
);

CREATE TABLE voorwaarde (
    voorwaarde_id INTEGER PRIMARY KEY,
    brontype VARCHAR(255),
    conclusie TEXT,
    vastleggingsdatum DATE,
    verantwoording_vaststelling VARCHAR(255)
);

CREATE TABLE voorwaardetype (
    voorwaardetype_id INTEGER PRIMARY KEY,
    beschrijft_voorwaarde_id INTEGER,
    beschrijving TEXT
);

ALTER TABLE uitsluitingsgrond ADD CONSTRAINT fk_uitsluitingsgrond_gen_voorwaarde FOREIGN KEY (voorwaarde_id) REFERENCES voorwaarde (voorwaarde_id);
-- Generalization to voorwaarde

ALTER TABLE voorliggende_voorziening ADD CONSTRAINT fk_voorliggende_voorziening_gen_voorwaarde FOREIGN KEY (voorwaarde_id) REFERENCES voorwaarde (voorwaarde_id);
-- Generalization to voorwaarde

ALTER TABLE kp_vrwrd_is_opgbwd_uit ADD CONSTRAINT fk_kp_vrwrd_is_opgbwd_uit_1 FOREIGN KEY (is_opgebouwd_uit_1_id) REFERENCES voorwaarde (voorwaarde_id);
-- voorwaarde (many-to-many junction, Connector_ID: 11891)

ALTER TABLE kp_vrwrd_is_opgbwd_uit ADD CONSTRAINT fk_kp_vrwrd_is_opgbwd_uit_2 FOREIGN KEY (is_opgebouwd_uit_2_id) REFERENCES voorwaarde (voorwaarde_id);
-- voorwaarde (many-to-many junction, Connector_ID: 11891)

ALTER TABLE kp_rcht_vrwrd ADD CONSTRAINT fk_kp_rcht_vrwrd_1 FOREIGN KEY (recht_id) REFERENCES recht (recht_id);
-- recht (many-to-many junction, Connector_ID: 11894)

ALTER TABLE kp_rcht_vrwrd ADD CONSTRAINT fk_kp_rcht_vrwrd_2 FOREIGN KEY (voorwaarde_id) REFERENCES voorwaarde (voorwaarde_id);
-- voorwaarde (many-to-many junction, Connector_ID: 11894)

ALTER TABLE kp_dnsttyp_vrwrdtyp ADD CONSTRAINT fk_kp_dnsttyp_vrwrdtyp_1 FOREIGN KEY (diensttype_id) REFERENCES diensttype (diensttype_id);
-- diensttype (many-to-many junction, Connector_ID: 11905)

ALTER TABLE kp_dnsttyp_vrwrdtyp ADD CONSTRAINT fk_kp_dnsttyp_vrwrdtyp_2 FOREIGN KEY (voorwaardetype_id) REFERENCES voorwaardetype (voorwaardetype_id);
-- voorwaardetype (many-to-many junction, Connector_ID: 11905)

ALTER TABLE voorwaardetype ADD CONSTRAINT fk_voorwaardetype_beschrijft FOREIGN KEY (beschrijft_voorwaarde_id) REFERENCES voorwaarde (voorwaarde_id);
-- beschrijft (0..* to 1..1, Connector_ID: 11890)

ALTER TABLE leveringsopdracht ADD CONSTRAINT fk_leveringsopdracht_bestaat_uit FOREIGN KEY (bestaat_uit_leveringsspecificatie_id) REFERENCES leveringsspecificatie (leveringsspecificatie_id);
-- bestaat_uit (1..* to 1..1, Connector_ID: 11895)

ALTER TABLE verstrekkingsvorm ADD CONSTRAINT fk_verstrekkingsvorm_heeft FOREIGN KEY (heeft_leveringsopdracht_id) REFERENCES leveringsopdracht (leveringsopdracht_id);
-- heeft (1..1 to 0..*, Connector_ID: 11896)

ALTER TABLE leveringsspecificatie ADD CONSTRAINT fk_leveringsspecificatie_bestaat_uit FOREIGN KEY (bestaat_uit_leveringscomponent_id) REFERENCES leveringscomponent (leveringscomponent_id);
-- bestaat_uit (1..* to 1..1, Connector_ID: 11897)

ALTER TABLE leveringscomponenttype ADD CONSTRAINT fk_leveringscomponenttype_beschrijft FOREIGN KEY (beschrijft_leveringscomponent_id) REFERENCES leveringscomponent (leveringscomponent_id);
-- beschrijft (0..* to 1..1, Connector_ID: 11898)

ALTER TABLE regeling ADD CONSTRAINT fk_regeling_bevat FOREIGN KEY (bevat_diensttype_id) REFERENCES diensttype (diensttype_id);
-- bevat (1..* to 1..1, Connector_ID: 11901)

ALTER TABLE diensttype ADD CONSTRAINT fk_diensttype_heeft FOREIGN KEY (heeft_verstrekkingsvorm_id) REFERENCES verstrekkingsvorm (verstrekkingsvorm_id);
-- heeft (1..* to 1..1, Connector_ID: 11902)

ALTER TABLE diensttype ADD CONSTRAINT fk_diensttype_bevat FOREIGN KEY (bevat_onderdeel_beschikking_id) REFERENCES onderdeel_beschikking (onderdeel_beschikking_id);
-- bevat (0..* to 1..1, Connector_ID: 11903)

ALTER TABLE diensttype ADD CONSTRAINT fk_diensttype_heeft_2 FOREIGN KEY (heeft_leveringscomponenttype_id) REFERENCES leveringscomponenttype (leveringscomponenttype_id);
-- heeft (1..* to 1..1, Connector_ID: 11904)

ALTER TABLE diensttype ADD CONSTRAINT fk_diensttype_beschrijft FOREIGN KEY (beschrijft_dienst_id) REFERENCES dienst (dienst_id);
-- beschrijft (0..* to 1..1, Connector_ID: 11907)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_in_kader_van FOREIGN KEY (in_kader_van_leveringsopdracht_id) REFERENCES leveringsopdracht (leveringsopdracht_id);
-- in_kader_van (1..1 to 1..*, Connector_ID: 11908)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_heeft FOREIGN KEY (heeft_referteperiode_id) REFERENCES referteperiode (referteperiode_id);
-- heeft (0..1 to 1..1, Connector_ID: 11910)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_vereist FOREIGN KEY (vereist_individuele_plicht_id) REFERENCES individuele_plicht (individuele_plicht_id);
-- vereist (0..* to 1..1, Connector_ID: 11911)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_ondergaat FOREIGN KEY (ondergaat_betalingsblokkade_id) REFERENCES betalingsblokkade (betalingsblokkade_id);
-- ondergaat (0..1 to 1..1, Connector_ID: 11912)

ALTER TABLE recht ADD CONSTRAINT fk_recht_is_grondslag_voor FOREIGN KEY (is_grondslag_voor_besluit_id) REFERENCES besluit (besluit_id);
-- is_grondslag_voor (1..1 to 1..1, Connector_ID: 11913)

ALTER TABLE besluit ADD CONSTRAINT fk_besluit_initieert FOREIGN KEY (initieert_dienst_id) REFERENCES dienst (dienst_id);
-- initieert (0..* to 1..1, Connector_ID: 11914)

ALTER TABLE besluit ADD CONSTRAINT fk_besluit_leidt_tot FOREIGN KEY (leidt_tot_beschikking_id) REFERENCES beschikking (beschikking_id);
-- leidt_tot (1..1 to 1..1, Connector_ID: 11915)

ALTER TABLE beschikking ADD CONSTRAINT fk_beschikking_bevat FOREIGN KEY (bevat_onderdeel_beschikking_id) REFERENCES onderdeel_beschikking (onderdeel_beschikking_id);
-- bevat (1..* to 1..1, Connector_ID: 11916)

ALTER TABLE aanvraagtype ADD CONSTRAINT fk_aanvraagtype_betreft FOREIGN KEY (betreft_diensttype_id) REFERENCES diensttype (diensttype_id);
-- betreft (1..* to 1..1, Connector_ID: 11917)

ALTER TABLE aanvraagtype ADD CONSTRAINT fk_aanvraagtype_beschrijft FOREIGN KEY (beschrijft_aanvraag_id) REFERENCES aanvraag (aanvraag_id);
-- beschrijft (0..* to 1..1, Connector_ID: 11919)

ALTER TABLE aanvraag ADD CONSTRAINT fk_aanvraag_leidt_tot FOREIGN KEY (leidt_tot_besluit_id) REFERENCES besluit (besluit_id);
-- leidt_tot (0..1 to 1..1, Connector_ID: 11920)

