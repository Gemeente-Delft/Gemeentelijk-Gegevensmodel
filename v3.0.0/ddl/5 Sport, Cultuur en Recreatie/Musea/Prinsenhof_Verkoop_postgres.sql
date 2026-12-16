CREATE TABLE leverancier (
    leverancier_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    nummer VARCHAR(40)
);

CREATE TABLE omzetgroep (
    omzetgroep_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE productgroep (
    productgroep_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE product (
    product_id INTEGER PRIMARY KEY,
    code_museumjaarkaart VARCHAR(40),
    datum_einde_geldigheid DATE,
    datum_start DATE,
    entreekaart INTEGER,
    leverancier_leverancier_id INTEGER,
    omschrijving VARCHAR(80),
    prijs DECIMAL(10,2)
);

CREATE TABLE balieverkoop (
    balieverkoop_id INTEGER PRIMARY KEY,
    aantal INTEGER,
    betreft_product_id INTEGER,
    kanaal VARCHAR(80),
    verkooptijd TIMESTAMP
);

CREATE TABLE entreekaart (
    product_id INTEGER PRIMARY KEY,
    rondleiding BOOLEAN
);

CREATE TABLE kp_prdct_omztgrp (
    kp_prdct_omztgrp_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    omzetgroep_id INTEGER
);

CREATE TABLE kp_prdct_prdctgrp (
    kp_prdct_prdctgrp_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    productgroep_id INTEGER
);

CREATE TABLE winkelvoorraaditem (
    winkelvoorraaditem_id INTEGER PRIMARY KEY,
    aantal INTEGER,
    aantal_in_bestelling INTEGER,
    betreft_product_id INTEGER,
    datum_levering_bestelling DATE,
    locatie VARCHAR(80)
);

CREATE TABLE balieverkoop_entreekaart (
    balieverkoop_id INTEGER PRIMARY KEY,
    datum_einde_geldigheid TIMESTAMP,
    datum_start TIMESTAMP,
    gebruikt_op TIMESTAMP,
    rondleiding BOOLEAN
);

ALTER TABLE balieverkoop_entreekaart ADD CONSTRAINT fk_balieverkoop_entreekaart_gen_balieverkoop FOREIGN KEY (balieverkoop_id) REFERENCES balieverkoop (balieverkoop_id);
-- Generalization to balieverkoop

ALTER TABLE entreekaart ADD CONSTRAINT fk_entreekaart_gen_product FOREIGN KEY (product_id) REFERENCES product (product_id);
-- Generalization to product

ALTER TABLE kp_prdct_prdctgrp ADD CONSTRAINT fk_kp_prdct_prdctgrp_1 FOREIGN KEY (product_id) REFERENCES product (product_id);
-- product (many-to-many junction, Connector_ID: 12044)

ALTER TABLE kp_prdct_prdctgrp ADD CONSTRAINT fk_kp_prdct_prdctgrp_2 FOREIGN KEY (productgroep_id) REFERENCES productgroep (productgroep_id);
-- productgroep (many-to-many junction, Connector_ID: 12044)

ALTER TABLE kp_prdct_omztgrp ADD CONSTRAINT fk_kp_prdct_omztgrp_1 FOREIGN KEY (product_id) REFERENCES product (product_id);
-- product (many-to-many junction, Connector_ID: 12046)

ALTER TABLE kp_prdct_omztgrp ADD CONSTRAINT fk_kp_prdct_omztgrp_2 FOREIGN KEY (omzetgroep_id) REFERENCES omzetgroep (omzetgroep_id);
-- omzetgroep (many-to-many junction, Connector_ID: 12046)

ALTER TABLE winkelvoorraaditem ADD CONSTRAINT fk_winkelvoorraaditem_betreft FOREIGN KEY (betreft_product_id) REFERENCES product (product_id);
-- betreft (0..1 to 1, Connector_ID: 12042)

ALTER TABLE product ADD CONSTRAINT fk_product_leverancier FOREIGN KEY (leverancier_leverancier_id) REFERENCES leverancier (leverancier_id);
-- leverancier (0..* to 0..1, Connector_ID: 12043)

ALTER TABLE balieverkoop ADD CONSTRAINT fk_balieverkoop_betreft FOREIGN KEY (betreft_product_id) REFERENCES product (product_id);
-- betreft (0..* to 1, Connector_ID: 12065)

