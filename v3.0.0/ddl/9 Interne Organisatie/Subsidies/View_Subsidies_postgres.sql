CREATE TABLE document (
    document_id INTEGER PRIMARY KEY,
    datum_creatie_document DATE,
    datum_ontvangstdocument DATE,
    datum_verzending_document DATE,
    document_auteur VARCHAR(200),
    document_beschrijving VARCHAR(1000),
    document_identificatie VARCHAR(40),
    document_titel VARCHAR(200),
    heeft_rapportagemoment_id INTEGER,
    vertrouwelijk_aanduiding VARCHAR(20)
);

CREATE TABLE kostenplaats (
    kostenplaats_id INTEGER PRIMARY KEY,
    btw_code VARCHAR(40),
    btw_omschrijving VARCHAR(80),
    indicatie_hulpkostenplaats BOOLEAN,
    kostenplaatssoort_code VARCHAR(20),
    kostenplaatssoort_omschrijving VARCHAR(80),
    kostenplaatstype_code VARCHAR(20),
    kostenplaatstype_omschrijving VARCHAR(80),
    naam VARCHAR(80),
    omschrijving VARCHAR(200)
);

CREATE TABLE kp_mdwrkr_orgnstrschnhd (
    kp_mdwrkr_orgnstrschnhd_id INTEGER PRIMARY KEY,
    medewerker_id INTEGER,
    organisatorische_eenheid_id INTEGER
);

CREATE TABLE kp_zk_dcmnt (
    kp_zk_dcmnt_id INTEGER PRIMARY KEY,
    zaak_id INTEGER,
    document_id INTEGER
);

CREATE TABLE kp_zk_mdwrkr (
    kp_zk_mdwrkr_id INTEGER PRIMARY KEY,
    zaak_id INTEGER,
    medewerker_id INTEGER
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
    is_contactpersoon_voor_organisatorische_eenheid_id INTEGER,
    is_verantwoordelijk_voor_organisatorische_eenheid_id INTEGER,
    medewerker_identificatie VARCHAR(24),
    medewerker_toelichting VARCHAR(1000),
    roepnaam VARCHAR(30),
    telefoonnummer VARCHAR(20),
    voorletters VARCHAR(20),
    voorvoegsel_achternaam VARCHAR(10)
);

CREATE TABLE organisatorische_eenheid (
    organisatorische_eenheid_id INTEGER PRIMARY KEY,
    datum_ontstaan DATE,
    datum_opheffing DATE,
    emailadres VARCHAR(254),
    faxnummer VARCHAR(20),
    formatie VARCHAR(255),
    heeft_kostenplaats_id INTEGER,
    is_deel_van_organisatorische_eenheid_id INTEGER,
    naam VARCHAR(50),
    naam_verkort VARCHAR(25),
    omschrijving VARCHAR(80),
    organisatie_identificatie VARCHAR(24),
    telefoonnummer VARCHAR(20),
    toelichting VARCHAR(1000)
);

CREATE TABLE rapportagemoment (
    rapportagemoment_id INTEGER PRIMARY KEY,
    datum DATE,
    heeft_subsidie_id INTEGER,
    naam VARCHAR(200),
    omschrijving TEXT,
    projectleider_rechtspersoon_id INTEGER,
    termijn INTEGER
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

CREATE TABLE sector (
    sector_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    omschrijving TEXT
);

CREATE TABLE subsidie (
    subsidie_id INTEGER PRIMARY KEY,
    aanvrager_medewerker_id INTEGER,
    aanvrager_rechtspersoon_id INTEGER,
    accountantscontrole BOOLEAN,
    behandelaar_medewerker_id INTEGER,
    co_financiering DECIMAL(10,2),
    datum_behandeltermijn DATE,
    datum_bewaartermijn DATE,
    datum_einde DATE,
    datum_start DATE,
    datum_subsidievaststelling DATE,
    datum_verzending_eindeafrekening DATE,
    deadline_indiening DATE,
    doelstelling VARCHAR(200),
    gaat_over_subsidieprogramma_id INTEGER,
    gerealiseerde_projectkosten DECIMAL(10,2),
    heeft_document_id INTEGER,
    heeft_kostenplaats_id INTEGER,
    heeft_zaak_id INTEGER,
    hoogte_subsidie DECIMAL(10,2),
    niveau_enum_id INTEGER,
    onderwerp VARCHAR(200),
    ontvangen_bedrag DECIMAL(10,2),
    opmerkingen TEXT,
    opmerkingen_voorschotten TEXT,
    prestatiesubsidie BOOLEAN,
    social_return_bedrag DECIMAL(10,2),
    social_return_nagekomen BOOLEAN,
    social_return_verplichting BOOLEAN,
    status VARCHAR(80),
    subsidiebedrag DECIMAL(10,2),
    subsidiesoort VARCHAR(80),
    subsidievaststelling_bedrag DECIMAL(10,2),
    uitgaande_subsidie BOOLEAN,
    valt_binnen_sector_id INTEGER,
    verantwoorden_op DATE,
    verstrekker_rechtspersoon_id INTEGER
);

CREATE TABLE subsidieaanvraag (
    subsidieaanvraag_id INTEGER PRIMARY KEY,
    aangevraagd_bedrag DECIMAL(10,2),
    betreft_subsidie_id INTEGER,
    datum_indiening DATE,
    kenmerk VARCHAR(80),
    mondt_uit_subsidiebeschikking_id INTEGER,
    ontvangstbevestiging DATE,
    verwachte_beschikking DATE
);

CREATE TABLE subsidiebeschikking (
    subsidiebeschikking_id INTEGER PRIMARY KEY,
    beschikkingsnummer VARCHAR(80),
    beschikt_bedrag DECIMAL(10,2),
    besluit VARCHAR(80),
    betreft_subsidie_id INTEGER,
    intern_kenmerk VARCHAR(80),
    kenmerk VARCHAR(80),
    ontvangen DATE,
    opmerkingen TEXT
);

CREATE TABLE subsidiecomponent (
    subsidiecomponent_id INTEGER PRIMARY KEY,
    gereserveerd_bedrag DECIMAL(10,2),
    heeft_kostenplaats_id INTEGER,
    toegekend_bedrag DECIMAL(10,2)
);

CREATE TABLE subsidieniveau_enum (
    subsidieniveau_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO subsidieniveau_enum (subsidieniveau_enum_id, value) VALUES
    (1, 'EUROPEES'),
    (2, 'GEMEENTE'),
    (3, 'NATIONAAL'),
    (4, 'PROVINCIE'),
    (5, 'REGIONAAL');

CREATE TABLE subsidieprogramma (
    subsidieprogramma_id INTEGER PRIMARY KEY,
    datum_einde DATE,
    datum_start DATE,
    naam VARCHAR(200),
    omschrijving TEXT,
    programmabegroting DECIMAL(10,2),
    verantwoordelijk_voor_organisatorische_eenheid_id INTEGER
);

CREATE TABLE taak (
    taak_id INTEGER PRIMARY KEY,
    datum_einde DATE,
    datum_start DATE,
    heeft_subsidie_id INTEGER,
    projectleider_rechtspersoon_id INTEGER,
    taakomschrijving TEXT,
    termijn INTEGER
);

CREATE TABLE zaak (
    zaak_id INTEGER PRIMARY KEY,
    archiefnominatie VARCHAR(1),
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

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY (zaak_id) REFERENCES zaak (zaak_id);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_zk_mdwrkr ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE kp_mdwrkr_orgnstrschnhd ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_1 FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- medewerker (many-to-many junction, Connector_ID: 11049)

ALTER TABLE kp_mdwrkr_orgnstrschnhd ADD CONSTRAINT fk_kp_mdwrkr_orgnstrschnhd_2 FOREIGN KEY (organisatorische_eenheid_id) REFERENCES organisatorische_eenheid (organisatorische_eenheid_id);
-- organisatorische_eenheid (many-to-many junction, Connector_ID: 11049)

ALTER TABLE kp_zk_dcmnt ADD CONSTRAINT fk_kp_zk_dcmnt_1 FOREIGN KEY (zaak_id) REFERENCES zaak (zaak_id);
-- zaak (many-to-many junction, Connector_ID: 11058)

ALTER TABLE kp_zk_dcmnt ADD CONSTRAINT fk_kp_zk_dcmnt_2 FOREIGN KEY (document_id) REFERENCES document (document_id);
-- document (many-to-many junction, Connector_ID: 11058)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY (heeft_betrekking_op_andere_zaak_id) REFERENCES zaak (zaak_id);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE zaak ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY (is_deelzaak_van_zaak_id) REFERENCES zaak (zaak_id);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE organisatorische_eenheid ADD CONSTRAINT fk_organisatorische_eenheid_is_deel_van FOREIGN KEY (is_deel_van_organisatorische_eenheid_id) REFERENCES organisatorische_eenheid (organisatorische_eenheid_id);
-- is_deel_van (1 to 0..1, Connector_ID: 11027)

ALTER TABLE medewerker ADD CONSTRAINT fk_medewerker_is_verantwoordelijk_voor FOREIGN KEY (is_verantwoordelijk_voor_organisatorische_eenheid_id) REFERENCES organisatorische_eenheid (organisatorische_eenheid_id);
-- is_verantwoordelijk_voor (0..1 to 0..1, Connector_ID: 11047)

ALTER TABLE medewerker ADD CONSTRAINT fk_medewerker_is_contactpersoon_voor FOREIGN KEY (is_contactpersoon_voor_organisatorische_eenheid_id) REFERENCES organisatorische_eenheid (organisatorische_eenheid_id);
-- is_contactpersoon_voor (0..1 to 0..1, Connector_ID: 11050)

ALTER TABLE organisatorische_eenheid ADD CONSTRAINT fk_organisatorische_eenheid_heeft FOREIGN KEY (heeft_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft (0..1 to 1, Connector_ID: 11272)

ALTER TABLE taak ADD CONSTRAINT fk_taak_projectleider FOREIGN KEY (projectleider_rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- projectleider (0..* to 0..1, Connector_ID: 11377)

ALTER TABLE subsidieprogramma ADD CONSTRAINT fk_subsidieprogramma_verantwoordelijk_voor FOREIGN KEY (verantwoordelijk_voor_organisatorische_eenheid_id) REFERENCES organisatorische_eenheid (organisatorische_eenheid_id);
-- verantwoordelijk_voor (0..* to 1, Connector_ID: 11378)

ALTER TABLE subsidiecomponent ADD CONSTRAINT fk_subsidiecomponent_heeft FOREIGN KEY (heeft_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft (0..* to 1, Connector_ID: 11379)

ALTER TABLE subsidieaanvraag ADD CONSTRAINT fk_subsidieaanvraag_mondt_uit FOREIGN KEY (mondt_uit_subsidiebeschikking_id) REFERENCES subsidiebeschikking (subsidiebeschikking_id);
-- mondt_uit (1 to 0..1, Connector_ID: 11380)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_gaat_over FOREIGN KEY (gaat_over_subsidieprogramma_id) REFERENCES subsidieprogramma (subsidieprogramma_id);
-- gaat_over (0..1 to 1..*, Connector_ID: 11381)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_aanvrager FOREIGN KEY (aanvrager_medewerker_id) REFERENCES medewerker (medewerker_id);
-- aanvrager (0..1 to 0..*, Connector_ID: 11382)

ALTER TABLE subsidiebeschikking ADD CONSTRAINT fk_subsidiebeschikking_betreft FOREIGN KEY (betreft_subsidie_id) REFERENCES subsidie (subsidie_id);
-- betreft (0..1 to 1, Connector_ID: 11383)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_aanvrager_2 FOREIGN KEY (aanvrager_rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- aanvrager (0..1 to 0..*, Connector_ID: 11384)

ALTER TABLE subsidieaanvraag ADD CONSTRAINT fk_subsidieaanvraag_betreft FOREIGN KEY (betreft_subsidie_id) REFERENCES subsidie (subsidie_id);
-- betreft (1 to 1, Connector_ID: 11385)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_heeft FOREIGN KEY (heeft_zaak_id) REFERENCES zaak (zaak_id);
-- heeft (0..1 to 0..1, Connector_ID: 11386)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_heeft_2 FOREIGN KEY (heeft_document_id) REFERENCES document (document_id);
-- heeft (0..* to 0..1, Connector_ID: 11387)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_heeft_3 FOREIGN KEY (heeft_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft (0..* to 0..1, Connector_ID: 11388)

ALTER TABLE taak ADD CONSTRAINT fk_taak_heeft FOREIGN KEY (heeft_subsidie_id) REFERENCES subsidie (subsidie_id);
-- heeft (1 to 0..*, Connector_ID: 11389)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_verstrekker FOREIGN KEY (verstrekker_rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- verstrekker (0..* to 0..1, Connector_ID: 11390)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_behandelaar FOREIGN KEY (behandelaar_medewerker_id) REFERENCES medewerker (medewerker_id);
-- behandelaar (0..* to 0..1, Connector_ID: 11391)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_valt_binnen FOREIGN KEY (valt_binnen_sector_id) REFERENCES sector (sector_id);
-- valt_binnen (0..* to 0..1, Connector_ID: 11392)

ALTER TABLE rapportagemoment ADD CONSTRAINT fk_rapportagemoment_projectleider FOREIGN KEY (projectleider_rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- projectleider (0..1 to 0..*, Connector_ID: 11393)

ALTER TABLE rapportagemoment ADD CONSTRAINT fk_rapportagemoment_heeft FOREIGN KEY (heeft_subsidie_id) REFERENCES subsidie (subsidie_id);
-- heeft (1 to 0..*, Connector_ID: 11394)

ALTER TABLE document ADD CONSTRAINT fk_document_heeft FOREIGN KEY (heeft_rapportagemoment_id) REFERENCES rapportagemoment (rapportagemoment_id);
-- heeft (0..1 to 0..*, Connector_ID: 11395)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_niveau_enum_id FOREIGN KEY (niveau_enum_id) REFERENCES subsidieniveau_enum (subsidieniveau_enum_id);
-- niveau_enum_id (1 to 1, Connector_ID: enum_ref)

