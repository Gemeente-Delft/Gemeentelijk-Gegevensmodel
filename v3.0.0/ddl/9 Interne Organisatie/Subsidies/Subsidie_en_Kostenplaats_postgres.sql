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

CREATE TABLE subsidieprogramma (
    subsidieprogramma_id INTEGER PRIMARY KEY,
    datum_einde DATE,
    datum_start DATE,
    naam VARCHAR(200),
    omschrijving TEXT,
    programmabegroting DECIMAL(10,2)
);

CREATE TABLE mutatie (
    mutatie_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    datum DATE,
    heeft_betrekking_op_kostenplaats_id INTEGER
);

CREATE TABLE subsidiecomponent (
    subsidiecomponent_id INTEGER PRIMARY KEY,
    gereserveerd_bedrag DECIMAL(10,2),
    heeft_kostenplaats_id INTEGER,
    toegekend_bedrag DECIMAL(10,2)
);

CREATE TABLE subsidie (
    subsidie_id INTEGER PRIMARY KEY,
    accountantscontrole BOOLEAN,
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
    heeft_kostenplaats_id INTEGER,
    hoogte_subsidie DECIMAL(10,2),
    niveau VARCHAR(255),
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
    verantwoorden_op DATE
);

CREATE TABLE betaalmoment (
    betaalmoment_id INTEGER PRIMARY KEY,
    bedrag DECIMAL(10,2),
    datum DATE,
    heeft_subsidiecomponent_id INTEGER,
    voorschot BOOLEAN
);

ALTER TABLE mutatie ADD CONSTRAINT fk_mutatie_heeft_betrekking_op FOREIGN KEY (heeft_betrekking_op_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 11271)

ALTER TABLE subsidiecomponent ADD CONSTRAINT fk_subsidiecomponent_heeft FOREIGN KEY (heeft_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft (0..* to 1, Connector_ID: 11379)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_gaat_over FOREIGN KEY (gaat_over_subsidieprogramma_id) REFERENCES subsidieprogramma (subsidieprogramma_id);
-- gaat_over (0..1 to 1..*, Connector_ID: 11381)

ALTER TABLE subsidie ADD CONSTRAINT fk_subsidie_heeft FOREIGN KEY (heeft_kostenplaats_id) REFERENCES kostenplaats (kostenplaats_id);
-- heeft (0..* to 0..1, Connector_ID: 11388)

ALTER TABLE betaalmoment ADD CONSTRAINT fk_betaalmoment_heeft FOREIGN KEY (heeft_subsidiecomponent_id) REFERENCES subsidiecomponent (subsidiecomponent_id);
-- heeft (1 to 1..*, Connector_ID: 11396)

