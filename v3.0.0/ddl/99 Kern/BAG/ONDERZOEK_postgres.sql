CREATE TABLE ligplaats (
    ligplaats_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE pand (
    pand_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    bruto_inhoud_pand INTEGER,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum TIMESTAMP,
    documentnummer TEXT,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie_bovenaanzicht GEOMETRY,
    geometrie_maaiveld GEOMETRY,
    geometrie_punt GEOMETRY,
    hoogste_bouwlaag INTEGER,
    identificatie TEXT,
    laagste_bouwlaag INTEGER,
    oorspronkelijk_bouwjaar INTEGER,
    oppervlakte INTEGER,
    relatieve_hoogteligging INTEGER,
    status VARCHAR(255),
    status_voortgang_bouw VARCHAR(255),
    versie INTEGER
);

CREATE TABLE standplaats (
    standplaats_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE verblijfsobject (
    verblijfsobject_id INTEGER PRIMARY KEY,
    aantal_kamers INTEGER,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    gebruiksdoel VARCHAR(255),
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    hoogste_bouwlaag INTEGER,
    identificatie TEXT,
    laagste_bouwlaag INTEGER,
    ontsluiting_verdieping VARCHAR(255),
    oppervlakte INTEGER,
    soort_woonobject VARCHAR(255),
    status VARCHAR(255),
    toegang_bouwlaag INTEGER,
    versie INTEGER
);

CREATE TABLE woonplaats (
    woonplaats_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    eind_registratie TIMESTAMP,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    status VARCHAR(255),
    tijdstip_actief TIMESTAMP,
    tijdstip_registratie TIMESTAMP,
    versie INTEGER,
    voorkomen DATE,
    woonplaatsnaam VARCHAR(80),
    woonplaatsnaam_nen VARCHAR(24)
);

CREATE TABLE kp_vrbljfsbjct_pnd (
    kp_vrbljfsbjct_pnd_id INTEGER PRIMARY KEY,
    verblijfsobject_id INTEGER,
    pand_id INTEGER
);

CREATE TABLE openbare_ruimte (
    openbare_ruimte_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum TIMESTAMP,
    documentnummer INTEGER,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    huisnummerrange_even_en_oneven_nummers VARCHAR(11),
    huisnummerrange_even_nummers VARCHAR(11),
    huisnummerrange_oneven_nummers VARCHAR(11),
    identificatie TEXT,
    label_naam VARCHAR(80),
    ligt_in_woonplaats_id INTEGER,
    naam_openbareruimte VARCHAR(80),
    status VARCHAR(255),
    straatcode VARCHAR(80),
    straatnaam VARCHAR(24),
    type_openbareruimte VARCHAR(255),
    versie INTEGER,
    wegsegment GEOMETRY
);

CREATE TABLE nummeraanduiding (
    nummeraanduiding_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    documentdatum DATE,
    documentnummer INTEGER,
    einde_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    huisletter VARCHAR(1),
    huisnummer INTEGER,
    huisnummertoevoeging VARCHAR(4),
    identificatie TEXT,
    ligt_aan_openbare_ruimte_id INTEGER,
    ligt_in_woonplaats_id INTEGER,
    postcode VARCHAR(6),
    status VARCHAR(255),
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
);

CREATE TABLE onderzoek (
    onderzoek_id INTEGER PRIMARY KEY,
    begin_geldigheid TIMESTAMP,
    datum_actueel_tot TIMESTAMP,
    documentdatum TIMESTAMP,
    documentnummer INTEGER,
    eind_geldigheid TIMESTAMP,
    eind_registratie TIMESTAMP,
    identificatie TEXT,
    in_onderzoek BOOLEAN,
    kenmerk TEXT,
    object_identificatie TEXT,
    object_identificatie_ligplaats_id INTEGER,
    object_identificatie_nummeraanduiding_id INTEGER,
    object_identificatie_openbare_ruimte_id INTEGER,
    object_identificatie_pand_id INTEGER,
    object_identificatie_standplaats_id INTEGER,
    object_identificatie_verblijfsobject_id INTEGER,
    object_identificatie_woonplaats_id INTEGER,
    objecttype TEXT,
    tijdstip_registratie TIMESTAMP,
    volgnummer INTEGER
);

ALTER TABLE kp_vrbljfsbjct_pnd ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_1 FOREIGN KEY (verblijfsobject_id) REFERENCES verblijfsobject (verblijfsobject_id);
-- verblijfsobject (many-to-many junction, Connector_ID: 11105)

ALTER TABLE kp_vrbljfsbjct_pnd ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_2 FOREIGN KEY (pand_id) REFERENCES pand (pand_id);
-- pand (many-to-many junction, Connector_ID: 11105)

ALTER TABLE openbare_ruimte ADD CONSTRAINT fk_openbare_ruimte_ligt_in FOREIGN KEY (ligt_in_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- ligt_in (1..* to 1, Connector_ID: 11111)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY (ligt_in_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (ligt_aan_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie FOREIGN KEY (object_identificatie_woonplaats_id) REFERENCES woonplaats (woonplaats_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11137)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_2 FOREIGN KEY (object_identificatie_verblijfsobject_id) REFERENCES verblijfsobject (verblijfsobject_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11138)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_3 FOREIGN KEY (object_identificatie_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11139)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_4 FOREIGN KEY (object_identificatie_ligplaats_id) REFERENCES ligplaats (ligplaats_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11140)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_5 FOREIGN KEY (object_identificatie_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11141)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_6 FOREIGN KEY (object_identificatie_pand_id) REFERENCES pand (pand_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11142)

ALTER TABLE onderzoek ADD CONSTRAINT fk_onderzoek_object_identificatie_7 FOREIGN KEY (object_identificatie_standplaats_id) REFERENCES standplaats (standplaats_id);
-- object_identificatie (0..1 to 1, Connector_ID: 11143)

