CREATE TABLE functie (
    functie_id INTEGER PRIMARY KEY,
    code VARCHAR(50),
    leidinggevend BOOLEAN,
    naam VARCHAR(80),
    omschrijving TEXT,
    schaal INTEGER,
    taken TEXT,
    werkomgeving VARCHAR(255)
);

CREATE TABLE leverancier (
    leverancier_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    nummer VARCHAR(40)
);

CREATE TABLE organisatorische_eenheid_hr (
    organisatorische_eenheid_hr_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    type VARCHAR(255)
);

CREATE TABLE contract (
    contract_id INTEGER PRIMARY KEY,
    autorisatiegroep VARCHAR(200),
    beschrijving TEXT,
    bovenliggend_contract_id INTEGER,
    categorie VARCHAR(80),
    classificatie VARCHAR(80),
    contractant_leverancier_id INTEGER,
    contract_revisie INTEGER,
    datum_creatie DATE,
    datum_einde DATE,
    datum_start DATE,
    groep VARCHAR(80),
    intern_contract_id VARCHAR(40),
    intern_contract_revisie INTEGER,
    opmerkingen TEXT,
    status VARCHAR(80),
    type VARCHAR(80),
    voorwaarde VARCHAR(80),
    zoekwoorden VARCHAR(300)
);

CREATE TABLE medewerker (
    medewerker_id INTEGER PRIMARY KEY,
    achternaam VARCHAR(200),
    datum_in_dienst DATE,
    datum_uit_dienst DATE,
    emailadres VARCHAR(254),
    extern TEXT,
    functie VARCHAR(50),
    geleverd_via_leverancier_id INTEGER,
    geslachtsaanduiding VARCHAR(1),
    medewerker_identificatie VARCHAR(24),
    medewerker_toelichting VARCHAR(1000),
    roepnaam VARCHAR(30),
    telefoonnummer VARCHAR(20),
    voorletters VARCHAR(20),
    voorvoegsel_achternaam VARCHAR(10)
);

CREATE TABLE opleidingsbudget (
    opleidingsbudget_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    begroot_voor_organisatorische_eenheid_hr_id INTEGER,
    jaar INTEGER
);

CREATE TABLE rol (
    rol_id INTEGER PRIMARY KEY,
    datum_begin DATE,
    datum_einde DATE,
    hoort_bij_organisatorische_eenheid_hr_id INTEGER,
    omschrijving VARCHAR(50),
    rolsoort VARCHAR(255)
);

CREATE TABLE werknemer (
    medewerker_id INTEGER PRIMARY KEY,
    geboortedatum DATE,
    naam VARCHAR(80),
    voornaam VARCHAR(40),
    woonplaats VARCHAR(50)
);

CREATE TABLE aanstellingscontract (
    aanstellingscontract_id INTEGER PRIMARY KEY,
    aanstellingssoort VARCHAR(255),
    conform_functie_functie_id INTEGER,
    datum_einde DATE,
    datum_start DATE,
    heeft_aanstellingscontract_werknemer_id INTEGER,
    uren_per_week DECIMAL(5,2)
);

CREATE TABLE kp_wrknmr_rol (
    kp_wrknmr_rol_id INTEGER PRIMARY KEY,
    werknemer_id INTEGER,
    rol_id INTEGER
);

CREATE TABLE arbeidsovereenkomst (
    aanstellingscontract_id INTEGER PRIMARY KEY,
    banenafspraak BOOLEAN,
    cao VARCHAR(255),
    contractsoort VARCHAR(255),
    periodiek INTEGER,
    reden_einde VARCHAR(255),
    salaris DECIMAL(10,2),
    schaal INTEGER
);

CREATE TABLE inhuurovereenkomst (
    aanstellingscontract_id INTEGER PRIMARY KEY,
    geleverd_via_leverancier_id INTEGER,
    kosten DECIMAL(10,2),
    vastgelegd_in_contract_id INTEGER
);

CREATE TABLE inzet (
    inzet_id INTEGER PRIMARY KEY,
    bestemming VARCHAR(255),
    datum_begin DATE,
    datum_einde DATE,
    heeft_inzet_aanstellingscontract_id INTEGER,
    inzet_bij_organisatorische_eenheid_hr_id INTEGER,
    inzet_voor_functie_functie_id INTEGER,
    percentage DECIMAL(5,2),
    schaal INTEGER,
    uren DECIMAL(5,2)
);

CREATE TABLE kp_anstllngscntrct_orgnstrschnhdhr (
    kp_anstllngscntrct_orgnstrschnhdhr_id INTEGER PRIMARY KEY,
    aanstellingscontract_id INTEGER,
    organisatorische_eenheid_hr_id INTEGER
);

CREATE TABLE overige_aanstelling (
    aanstellingscontract_id INTEGER PRIMARY KEY
);

CREATE TABLE looncomponent (
    looncomponent_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    hoort_bij_arbeidsovereenkomst_id INTEGER,
    jaar INTEGER,
    looncomponentsoort VARCHAR(255)
);

ALTER TABLE arbeidsovereenkomst ADD CONSTRAINT fk_arbeidsovereenkomst_gen_aanstellingscontract FOREIGN KEY (aanstellingscontract_id) REFERENCES aanstellingscontract (aanstellingscontract_id);
-- Generalization to aanstellingscontract

ALTER TABLE werknemer ADD CONSTRAINT fk_werknemer_gen_medewerker FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- Generalization to medewerker

ALTER TABLE inhuurovereenkomst ADD CONSTRAINT fk_inhuurovereenkomst_gen_aanstellingscontract FOREIGN KEY (aanstellingscontract_id) REFERENCES aanstellingscontract (aanstellingscontract_id);
-- Generalization to aanstellingscontract

ALTER TABLE overige_aanstelling ADD CONSTRAINT fk_overige_aanstelling_gen_aanstellingscontract FOREIGN KEY (aanstellingscontract_id) REFERENCES aanstellingscontract (aanstellingscontract_id);
-- Generalization to aanstellingscontract

ALTER TABLE kp_wrknmr_rol ADD CONSTRAINT fk_kp_wrknmr_rol_1 FOREIGN KEY (werknemer_id) REFERENCES werknemer (medewerker_id);
-- werknemer (many-to-many junction, Connector_ID: 11231)

ALTER TABLE kp_wrknmr_rol ADD CONSTRAINT fk_kp_wrknmr_rol_2 FOREIGN KEY (rol_id) REFERENCES rol (rol_id);
-- rol (many-to-many junction, Connector_ID: 11231)

ALTER TABLE kp_anstllngscntrct_orgnstrschnhdhr ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_1 FOREIGN KEY (aanstellingscontract_id) REFERENCES aanstellingscontract (aanstellingscontract_id);
-- aanstellingscontract (many-to-many junction, Connector_ID: 11260)

ALTER TABLE kp_anstllngscntrct_orgnstrschnhdhr ADD CONSTRAINT fk_kp_anstllngscntrct_orgnstrschnhdhr_2 FOREIGN KEY (organisatorische_eenheid_hr_id) REFERENCES organisatorische_eenheid_hr (organisatorische_eenheid_hr_id);
-- organisatorische_eenheid_hr (many-to-many junction, Connector_ID: 11260)

ALTER TABLE medewerker ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (geleverd_via_leverancier_id) REFERENCES leverancier (leverancier_id);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE contract ADD CONSTRAINT fk_contract_contractant FOREIGN KEY (contractant_leverancier_id) REFERENCES leverancier (leverancier_id);
-- contractant (1 to 0..*, Connector_ID: 11192)

ALTER TABLE contract ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY (bovenliggend_contract_id) REFERENCES contract (contract_id);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE rol ADD CONSTRAINT fk_rol_hoort_bij FOREIGN KEY (hoort_bij_organisatorische_eenheid_hr_id) REFERENCES organisatorische_eenheid_hr (organisatorische_eenheid_hr_id);
-- hoort_bij (0..* to 0..1, Connector_ID: 11235)

ALTER TABLE inzet ADD CONSTRAINT fk_inzet_inzet_bij FOREIGN KEY (inzet_bij_organisatorische_eenheid_hr_id) REFERENCES organisatorische_eenheid_hr (organisatorische_eenheid_hr_id);
-- inzet_bij (0..* to 1, Connector_ID: 11240)

ALTER TABLE inzet ADD CONSTRAINT fk_inzet_inzet_voor_functie FOREIGN KEY (inzet_voor_functie_functie_id) REFERENCES functie (functie_id);
-- inzet_voor_functie (0..* to 1, Connector_ID: 11247)

ALTER TABLE inzet ADD CONSTRAINT fk_inzet_heeft_inzet FOREIGN KEY (heeft_inzet_aanstellingscontract_id) REFERENCES aanstellingscontract (aanstellingscontract_id);
-- heeft_inzet (1 to 0..*, Connector_ID: 11255)

ALTER TABLE aanstellingscontract ADD CONSTRAINT fk_aanstellingscontract_heeft_aanstellingscontract FOREIGN KEY (heeft_aanstellingscontract_werknemer_id) REFERENCES werknemer (medewerker_id);
-- heeft_aanstellingscontract (1 to 1..*, Connector_ID: 11256)

ALTER TABLE aanstellingscontract ADD CONSTRAINT fk_aanstellingscontract_conform_functie FOREIGN KEY (conform_functie_functie_id) REFERENCES functie (functie_id);
-- conform_functie (0..* to 0..1, Connector_ID: 11259)

ALTER TABLE inhuurovereenkomst ADD CONSTRAINT fk_inhuurovereenkomst_geleverd_via FOREIGN KEY (geleverd_via_leverancier_id) REFERENCES leverancier (leverancier_id);
-- geleverd_via (0..* to 0..1, Connector_ID: 12343)

ALTER TABLE inhuurovereenkomst ADD CONSTRAINT fk_inhuurovereenkomst_vastgelegd_in FOREIGN KEY (vastgelegd_in_contract_id) REFERENCES contract (contract_id);
-- vastgelegd_in (0..* to 0..1, Connector_ID: 12344)

ALTER TABLE looncomponent ADD CONSTRAINT fk_looncomponent_hoort_bij FOREIGN KEY (hoort_bij_arbeidsovereenkomst_id) REFERENCES arbeidsovereenkomst (aanstellingscontract_id);
-- hoort_bij (0..* to 1, Connector_ID: 12345)

ALTER TABLE opleidingsbudget ADD CONSTRAINT fk_opleidingsbudget_begroot_voor FOREIGN KEY (begroot_voor_organisatorische_eenheid_hr_id) REFERENCES organisatorische_eenheid_hr (organisatorische_eenheid_hr_id);
-- begroot_voor (0..* to 1, Connector_ID: 12346)

