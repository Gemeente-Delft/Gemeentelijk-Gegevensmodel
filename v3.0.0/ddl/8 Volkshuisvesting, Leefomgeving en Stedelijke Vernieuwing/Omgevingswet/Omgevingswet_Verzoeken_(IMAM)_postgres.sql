CREATE TABLE locatie (
    locatie_id INTEGER PRIMARY KEY,
    hoogte INTEGER,
    naam VARCHAR(200),
    nen3610_id VARCHAR(80)
);

CREATE TABLE project (
    project_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    omschrijving TEXT
);

CREATE TABLE rechtspersoon (
    rechtspersoon_id INTEGER PRIMARY KEY,
    adres_binnenland VARCHAR(255),
    adres_buitenland VARCHAR(149),
    adres_correspondentie VARCHAR(100),
    emailadres VARCHAR(80),
    faxnummer VARCHAR(20),
    identificatie VARCHAR(17),
    kvk_nummer VARCHAR(20),
    naam VARCHAR(200),
    rechtsvorm VARCHAR(100),
    rekeningnummer VARCHAR(34),
    telefoonnummer VARCHAR(20)
);

CREATE TABLE uitvoerende_instantie (
    uitvoerende_instantie_id INTEGER PRIMARY KEY,
    naam VARCHAR(200)
);

CREATE TABLE vraag_classificatie_enum (
    vraag_classificatie_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO vraag_classificatie_enum (vraag_classificatie_enum_id, value) VALUES
    (1, 'AANVRAGER'),
    (2, 'ACTIVITEIT'),
    (3, 'GEVRAAGDE_BIJLAGE'),
    (4, 'PROJECT'),
    (5, 'VERZOEK');

CREATE TABLE projectlocatie (
    projectlocatie_id INTEGER PRIMARY KEY,
    adres INTEGER,
    betreft_locatie_id INTEGER,
    heeft_project_id INTEGER,
    kadastraal_perceel VARCHAR(80),
    kadastrale_gemeente VARCHAR(80),
    kadastrale_sectie VARCHAR(80)
);

CREATE TABLE bevoegd_gezag (
    rechtspersoon_id INTEGER PRIMARY KEY
);

CREATE TABLE gemachtigde (
    rechtspersoon_id INTEGER PRIMARY KEY
);

CREATE TABLE medewerker (
    medewerker_id INTEGER PRIMARY KEY,
    achternaam VARCHAR(200),
    datum_in_dienst DATE,
    datum_uit_dienst DATE,
    emailadres VARCHAR(254),
    extern TEXT,
    functie VARCHAR(50),
    geslachtsaanduiding VARCHAR(1),
    medewerker_identificatie VARCHAR(24),
    medewerker_toelichting VARCHAR(1000),
    roepnaam VARCHAR(30),
    telefoonnummer VARCHAR(20),
    voorletters VARCHAR(20),
    voorvoegsel_achternaam VARCHAR(10),
    werkt_bij_uitvoerende_instantie_id INTEGER
);

CREATE TABLE initiatiefnemer (
    rechtspersoon_id INTEGER PRIMARY KEY,
    is_gemachtigd_door_gemachtigde_id INTEGER
);

CREATE TABLE zaaktype (
    zaaktype_id INTEGER PRIMARY KEY,
    archiefcode VARCHAR(20),
    datum_begin_geldigheid_zaaktype CHAR(8),
    datum_einde_geldigheid_zaaktype CHAR(8),
    doorlooptijd_behandeling INTEGER,
    indicatie_publicatie VARCHAR(1),
    is_verantwoordelijke_voor_medewerker_id INTEGER,
    publicatietekst VARCHAR(1000),
    servicenorm_behandeling INTEGER,
    trefwoord VARCHAR(30),
    vertrouwelijk_aanduiding VARCHAR(20),
    zaakcategorie VARCHAR(40),
    zaaktype_omschrijving VARCHAR(80),
    zaaktype_omschrijving_generiek VARCHAR(80)
);

CREATE TABLE zaak (
    zaak_id INTEGER PRIMARY KEY,
    archiefnominatie VARCHAR(1),
    betreft_project_id INTEGER,
    datum_einde DATE,
    datum_einde_gepland DATE,
    datum_einde_uiterlijke_afdoening DATE,
    datum_laatste_betaling DATE,
    datum_publicatie DATE,
    datum_registratie DATE,
    datum_start DATE,
    datum_vernietiging_dossier DATE,
    duur_verlenging INTEGER,
    heeft_betrekking_op_andere_zaak_id INTEGER,
    indicatie_betaling VARCHAR(12),
    indicatie_deelzaken BOOLEAN,
    indicatie_opschorting VARCHAR(1),
    is_deelzaak_van_zaak_id INTEGER,
    is_van_zaaktype_id INTEGER,
    leges VARCHAR(100),
    omschrijving VARCHAR(80),
    omschrijving_resultaat VARCHAR(80),
    reden_opschorting VARCHAR(200),
    reden_verlenging VARCHAR(200),
    toelichting VARCHAR(1000),
    toelichting_resultaat VARCHAR(1000),
    vertrouwelijkheid VARCHAR(40),
    zaakidentificatie VARCHAR(40),
    zaakniveau INTEGER
);

CREATE TABLE kp_zk_mdwrkr (
    kp_zk_mdwrkr_id INTEGER PRIMARY KEY,
    zaak_id INTEGER,
    medewerker_id INTEGER
);

CREATE TABLE verzoek (
    verzoek_id INTEGER PRIMARY KEY,
    akkoordverklaring BOOLEAN,
    ambtshalve BOOLEAN,
    behandelaar_uitvoerende_instantie_id INTEGER,
    betreft_eerder_verzoek_verzoek_id INTEGER,
    betreft_project_id INTEGER,
    datum_indiening DATE,
    dient_in_gemachtigde_id INTEGER,
    doel VARCHAR(255),
    heeft_als_verantwoordelijke_initiatiefnemer_id INTEGER,
    leidt_tot_zaak_id INTEGER,
    naam VARCHAR(200),
    referentie_aanvrager VARCHAR(200),
    toelichting_later_aan_te_leveren_informatie TEXT,
    toelichting_niet_aan_te_leveren_informatie TEXT,
    toelichting_verzoek TEXT,
    type VARCHAR(255),
    verantwoordelijke_bevoegd_gezag_id INTEGER,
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

CREATE TABLE kp_vrzk_lct (
    kp_vrzk_lct_id INTEGER PRIMARY KEY,
    verzoek_id INTEGER,
    locatie_id INTEGER
);

CREATE TABLE kp_vrzk_prjctlct (
    kp_vrzk_prjctlct_id INTEGER PRIMARY KEY,
    verzoek_id INTEGER,
    projectlocatie_id INTEGER
);

CREATE TABLE specificatie (
    specificatie_id INTEGER PRIMARY KEY,
    antwoord VARCHAR(200),
    bevat_verzoek_id INTEGER,
    groepering VARCHAR(200),
    publiceerbaar BOOLEAN,
    vraagclassificatie_enum_id INTEGER,
    vraag_id VARCHAR(80),
    vraagreferentie VARCHAR(200),
    vraagtekst TEXT
);

CREATE TABLE kp_zk_dcmnt (
    kp_zk_dcmnt_id INTEGER PRIMARY KEY,
    zaak_id INTEGER,
    document_id INTEGER
);

ALTER TABLE bevoegd_gezag ADD CONSTRAINT fk_bevoegd_gezag_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE gemachtigde ADD CONSTRAINT fk_gemachtigde_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE initiatiefnemer ADD CONSTRAINT fk_initiatiefnemer_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE kp_vrzk_prjctlct ADD CONSTRAINT fk_kp_vrzk_prjctlct_1 FOREIGN KEY (verzoek_id) REFERENCES verzoek (verzoek_id);
-- verzoek (many-to-many junction, Connector_ID: 10890)

ALTER TABLE kp_vrzk_prjctlct ADD CONSTRAINT fk_kp_vrzk_prjctlct_2 FOREIGN KEY (projectlocatie_id) REFERENCES projectlocatie (projectlocatie_id);
-- projectlocatie (many-to-many junction, Connector_ID: 10890)

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (zaak_id) REFERENCES zaak (zaak_id);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_zk_dcmnt ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (zaak_id) REFERENCES zaak (zaak_id);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE kp_zk_dcmnt ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (document_id) REFERENCES document (document_id);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE kp_vrzk_lct ADD CONSTRAINT fk_kp_vrzk_lct_1 FOREIGN KEY (verzoek_id) REFERENCES verzoek (verzoek_id);
-- verzoek (many-to-many junction, Connector_ID: 11480)

ALTER TABLE kp_vrzk_lct ADD CONSTRAINT fk_kp_vrzk_lct_2 FOREIGN KEY (locatie_id) REFERENCES locatie (locatie_id);
-- locatie (many-to-many junction, Connector_ID: 11480)

ALTER TABLE document ADD CONSTRAINT fk_document_heeft_bijlagen FOREIGN KEY (heeft_bijlagen_verzoek_id) REFERENCES verzoek (verzoek_id);
-- heeft_bijlagen (0..1 to 0..*, Connector_ID: 10891)

ALTER TABLE initiatiefnemer ADD CONSTRAINT fk_initiatiefnemer_is_gemachtigd_door FOREIGN KEY (is_gemachtigd_door_gemachtigde_id) REFERENCES gemachtigde (rechtspersoon_id);
-- is_gemachtigd_door (0..1 to 1..*, Connector_ID: 10892)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (heeft_betrekking_op_andere_zaak_id) REFERENCES zaak (zaak_id);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY (is_van_zaaktype_id) REFERENCES zaaktype (zaaktype_id);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (is_deelzaak_van_zaak_id) REFERENCES zaak (zaak_id);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE zaaktype ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY (is_verantwoordelijke_voor_medewerker_id) REFERENCES medewerker (medewerker_id);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_betreft_eerder_verzoek FOREIGN KEY (betreft_eerder_verzoek_verzoek_id) REFERENCES verzoek (verzoek_id);
-- betreft_eerder_verzoek (0..1 to 0..*, Connector_ID: 11478)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_leidt_tot FOREIGN KEY (leidt_tot_zaak_id) REFERENCES zaak (zaak_id);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11479)

ALTER TABLE medewerker ADD CONSTRAINT fk_medewerker_werkt_bij FOREIGN KEY (werkt_bij_uitvoerende_instantie_id) REFERENCES uitvoerende_instantie (uitvoerende_instantie_id);
-- werkt_bij (0..* to 1, Connector_ID: 11482)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_behandelaar FOREIGN KEY (behandelaar_uitvoerende_instantie_id) REFERENCES uitvoerende_instantie (uitvoerende_instantie_id);
-- behandelaar (0..* to 0..1, Connector_ID: 11483)

ALTER TABLE specificatie ADD CONSTRAINT fk_specificatie_bevat FOREIGN KEY (bevat_verzoek_id) REFERENCES verzoek (verzoek_id);
-- bevat (1 to 0..*, Connector_ID: 11484)

ALTER TABLE projectlocatie ADD CONSTRAINT fk_projectlocatie_betreft FOREIGN KEY (betreft_locatie_id) REFERENCES locatie (locatie_id);
-- betreft (0..* to 0..1, Connector_ID: 11485)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_betreft FOREIGN KEY (betreft_project_id) REFERENCES project (project_id);
-- betreft (1..* to 1.., Connector_ID: 11489)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_betreft FOREIGN KEY (betreft_project_id) REFERENCES project (project_id);
-- betreft (0..* to 0..1, Connector_ID: 11490)

ALTER TABLE projectlocatie ADD CONSTRAINT fk_projectlocatie_heeft FOREIGN KEY (heeft_project_id) REFERENCES project (project_id);
-- heeft (1 to 0..*, Connector_ID: 11492)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_heeft_als_verantwoordelijke FOREIGN KEY (heeft_als_verantwoordelijke_initiatiefnemer_id) REFERENCES initiatiefnemer (rechtspersoon_id);
-- heeft_als_verantwoordelijke (1 to 1..*, Connector_ID: 11493)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_dient_in FOREIGN KEY (dient_in_gemachtigde_id) REFERENCES gemachtigde (rechtspersoon_id);
-- dient_in (0..1 to 1..*, Connector_ID: 11495)

ALTER TABLE verzoek ADD CONSTRAINT fk_verzoek_verantwoordelijke FOREIGN KEY (verantwoordelijke_bevoegd_gezag_id) REFERENCES bevoegd_gezag (rechtspersoon_id);
-- verantwoordelijke (0..* to 1, Connector_ID: 11497)

ALTER TABLE specificatie ADD CONSTRAINT fk_specificatie_vraagclassificatie_enum_id FOREIGN KEY (vraagclassificatie_enum_id) REFERENCES vraag_classificatie_enum (vraag_classificatie_enum_id);
-- vraagclassificatie_enum_id (1 to 1, Connector_ID: enum_ref)

