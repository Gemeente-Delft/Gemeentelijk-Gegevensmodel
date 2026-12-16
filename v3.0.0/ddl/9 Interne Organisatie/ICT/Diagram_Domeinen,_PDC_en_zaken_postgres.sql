CREATE TABLE domein_taakveld (
    domein_taakveld_id INTEGER PRIMARY KEY
);

CREATE TABLE prijzenboek (
    prijzenboek_id INTEGER PRIMARY KEY
);

CREATE TABLE onderwerp (
    onderwerp_id INTEGER PRIMARY KEY,
    valt_binnen_domein_taakveld_id INTEGER
);

CREATE TABLE product (
    product_id INTEGER PRIMARY KEY,
    valt_binnen_domein_taakveld_id INTEGER
);

CREATE TABLE kp_prjznbk_prdct (
    kp_prjznbk_prdct_id INTEGER PRIMARY KEY,
    prijzenboek_id INTEGER,
    product_id INTEGER
);

CREATE TABLE zaaktype (
    zaaktype_id INTEGER PRIMARY KEY,
    archiefcode VARCHAR(20),
    betreft_product_id INTEGER,
    datum_begin_geldigheid_zaaktype CHAR(8),
    datum_einde_geldigheid_zaaktype CHAR(8),
    doorlooptijd_behandeling INTEGER,
    indicatie_publicatie VARCHAR(1),
    publicatietekst VARCHAR(1000),
    servicenorm_behandeling INTEGER,
    trefwoord VARCHAR(30),
    vertrouwelijk_aanduiding VARCHAR(20),
    zaakcategorie VARCHAR(40),
    zaaktype_omschrijving VARCHAR(80),
    zaaktype_omschrijving_generiek VARCHAR(80)
);

CREATE TABLE dienst (
    dienst_id INTEGER PRIMARY KEY,
    betreft_product_id INTEGER,
    heeft_onderwerp_id INTEGER,
    start_zaaktype_id INTEGER,
    valt_binnen_domein_taakveld_id INTEGER
);

ALTER TABLE kp_prjznbk_prdct ADD CONSTRAINT fk_kp_prjznbk_prdct_1 FOREIGN KEY (prijzenboek_id) REFERENCES prijzenboek (prijzenboek_id);
-- prijzenboek (many-to-many junction, Connector_ID: 11403)

ALTER TABLE kp_prjznbk_prdct ADD CONSTRAINT fk_kp_prjznbk_prdct_2 FOREIGN KEY (product_id) REFERENCES product (product_id);
-- product (many-to-many junction, Connector_ID: 11403)

ALTER TABLE zaaktype ADD CONSTRAINT fk_zaaktype_betreft FOREIGN KEY (betreft_product_id) REFERENCES product (product_id);
-- betreft (0..1 to 0..*, Connector_ID: 11402)

ALTER TABLE product ADD CONSTRAINT fk_product_valt_binnen FOREIGN KEY (valt_binnen_domein_taakveld_id) REFERENCES domein_taakveld (domein_taakveld_id);
-- valt_binnen (1 to 0..*, Connector_ID: 11418)

ALTER TABLE onderwerp ADD CONSTRAINT fk_onderwerp_valt_binnen FOREIGN KEY (valt_binnen_domein_taakveld_id) REFERENCES domein_taakveld (domein_taakveld_id);
-- valt_binnen (1 to 0..*, Connector_ID: 11419)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_betreft FOREIGN KEY (betreft_product_id) REFERENCES product (product_id);
-- betreft (0..* to 0..1, Connector_ID: 11420)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_heeft FOREIGN KEY (heeft_onderwerp_id) REFERENCES onderwerp (onderwerp_id);
-- heeft (0..* to 1, Connector_ID: 11421)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_start FOREIGN KEY (start_zaaktype_id) REFERENCES zaaktype (zaaktype_id);
-- start (0..* to 0..1, Connector_ID: 11422)

ALTER TABLE dienst ADD CONSTRAINT fk_dienst_valt_binnen FOREIGN KEY (valt_binnen_domein_taakveld_id) REFERENCES domein_taakveld (domein_taakveld_id);
-- valt_binnen (0..* to 1, Connector_ID: 11423)

