CREATE TABLE aanvraag_of_melding (
    aanvraag_of_melding_id INTEGER PRIMARY KEY,
    afgehandeld BOOLEAN,
    categorie VARCHAR(200),
    categoriecode VARCHAR(80),
    datum_aanmaak DATE,
    datum_afhandeling DATE,
    datum_begin_status DATE,
    datum_eerste_reactie TIMESTAMP,
    datum_einde_status DATE,
    datum_norm_afhandeling TIMESTAMP,
    hoofdcategorie VARCHAR(80),
    hoofdcategoriecode VARCHAR(80),
    identificatie VARCHAR(40),
    indicatie_hoge_prioriteit BOOLEAN,
    kanaal VARCHAR(80),
    onderwerp VARCHAR(200),
    onderwerpcode VARCHAR(80),
    resultaat VARCHAR(80),
    soort VARCHAR(80),
    status VARCHAR(80),
    statuscode VARCHAR(80),
    status_volgorde VARCHAR(80),
    subcategorie VARCHAR(200),
    subcategoriecode VARCHAR(80)
);

CREATE TABLE categorie (
    categorie_id INTEGER PRIMARY KEY,
    code INTEGER,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE containertype (
    containertype_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE fractie (
    fractie_id INTEGER PRIMARY KEY,
    naam VARCHAR(80),
    omschrijving TEXT
);

CREATE TABLE locatie (
    locatie_id INTEGER PRIMARY KEY,
    adresaanduiding VARCHAR(255),
    locatiecode VARCHAR(40),
    locatie_punt GEOMETRY
);

CREATE TABLE melding (
    aanvraag_of_melding_id INTEGER PRIMARY KEY,
    "24uurs" BOOLEAN,
    betreft_containertype_id INTEGER,
    betreft_fractie_id INTEGER,
    betreft_locatie_id INTEGER,
    datumtijd TIMESTAMP,
    hoofdcategorie_categorie_id INTEGER,
    illegaal BOOLEAN,
    meldingnummer VARCHAR(40),
    omschrijving TEXT,
    subcategorie_categorie_id INTEGER
);

ALTER TABLE melding ADD CONSTRAINT fk_melding_gen_aanvraag_of_melding FOREIGN KEY (aanvraag_of_melding_id) REFERENCES aanvraag_of_melding (aanvraag_of_melding_id);
-- Generalization to aanvraag_of_melding

ALTER TABLE melding ADD CONSTRAINT fk_melding_betreft FOREIGN KEY (betreft_locatie_id) REFERENCES locatie (locatie_id);
-- betreft (0..* to 1, Connector_ID: 11609)

ALTER TABLE melding ADD CONSTRAINT fk_melding_betreft_2 FOREIGN KEY (betreft_fractie_id) REFERENCES fractie (fractie_id);
-- betreft (0..* to 0..1, Connector_ID: 11615)

ALTER TABLE melding ADD CONSTRAINT fk_melding_betreft_3 FOREIGN KEY (betreft_containertype_id) REFERENCES containertype (containertype_id);
-- betreft (0..* to 0..1, Connector_ID: 11616)

ALTER TABLE melding ADD CONSTRAINT fk_melding_subcategorie FOREIGN KEY (subcategorie_categorie_id) REFERENCES categorie (categorie_id);
-- subcategorie (0..* to 1, Connector_ID: 11623)

ALTER TABLE melding ADD CONSTRAINT fk_melding_hoofdcategorie FOREIGN KEY (hoofdcategorie_categorie_id) REFERENCES categorie (categorie_id);
-- hoofdcategorie (0..* to 1, Connector_ID: 11624)

