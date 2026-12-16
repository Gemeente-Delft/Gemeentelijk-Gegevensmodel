CREATE TABLE adresseerbaar_object (
    adresseerbaar_object_id INTEGER PRIMARY KEY,
    heeft_als_hoofdadres_nummeraanduiding_id INTEGER,
    heeft_winkelvloeroppervlak_id INTEGER,
    identificatie TEXT,
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
);

CREATE TABLE buurt (
    buurt_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    code VARCHAR(2),
    datum_einde DATE,
    datum_ingang DATE,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    ligt_in_openbare_ruimte_id INTEGER,
    ligt_in_wijk_id INTEGER,
    naam VARCHAR(40),
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE gebied (
    gebied_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_gebied DATE,
    datum_einde_geldigheid_gebied DATE,
    gebiedcode VARCHAR(2),
    gebiedsoort VARCHAR(80),
    geometrie GEOMETRY,
    identificatie_im_geo_brt VARCHAR(255),
    komt_overeen_buurt_id INTEGER,
    naam VARCHAR(40)
);

CREATE TABLE kp_nmmrnddng_gbd (
    kp_nmmrnddng_gbd_id INTEGER PRIMARY KEY,
    nummeraanduiding_id INTEGER,
    gebied_id INTEGER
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
    heeft_als_nevenadres_adresseerbaar_object_id INTEGER,
    huisletter VARCHAR(1),
    huisnummer INTEGER,
    huisnummertoevoeging VARCHAR(4),
    identificatie TEXT,
    ligt_aan_openbare_ruimte_id INTEGER,
    ligt_in_buurt_id INTEGER,
    postcode VARCHAR(6),
    status VARCHAR(255),
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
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
    naam_openbareruimte VARCHAR(80),
    status VARCHAR(255),
    straatcode VARCHAR(80),
    straatnaam VARCHAR(24),
    type_openbareruimte VARCHAR(255),
    versie INTEGER,
    wegsegment GEOMETRY
);

CREATE TABLE verblijfsobject (
    adresseerbaar_object_id INTEGER PRIMARY KEY,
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

CREATE TABLE vestiging (
    vestiging_id INTEGER PRIMARY KEY,
    commerciele_vestiging BOOLEAN,
    datum_aanvang DATE,
    datum_einde DATE,
    datum_voortzetting DATE,
    fulltime_werkzame_mannen INTEGER,
    fulltime_werkzame_vrouwen INTEGER,
    handelsnaam VARCHAR(625),
    heeft_als_locatie_adres_nummeraanduiding_id INTEGER,
    heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id INTEGER,
    heeft_nevenlocatie_in_of_op_adresseerbaar_object_id INTEGER,
    parttime_werkzame_mannen INTEGER,
    parttime_werkzame_vrouwen INTEGER,
    toevoeging_adres VARCHAR(100),
    totaal_werkzame_personen INTEGER,
    verkorte_naam VARCHAR(45),
    vestigingsnummer VARCHAR(12)
);

CREATE TABLE wijk (
    wijk_id INTEGER PRIMARY KEY,
    begin_geldigheid DATE,
    datum_einde DATE,
    datum_ingang DATE,
    eind_geldigheid DATE,
    geconstateerd BOOLEAN,
    geometrie GEOMETRY,
    identificatie TEXT,
    status VARCHAR(255),
    versie INTEGER,
    wijkcode VARCHAR(2),
    wijknaam VARCHAR(40)
);

CREATE TABLE winkelvloeroppervlak (
    winkelvloeroppervlak_id INTEGER PRIMARY KEY,
    aantal_kassa INTEGER,
    bron_wvo VARCHAR(40),
    leegstand BOOLEAN,
    winkelvloeroppervlakte INTEGER,
    wvo_klasse VARCHAR(40)
);

ALTER TABLE verblijfsobject ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY (adresseerbaar_object_id) REFERENCES adresseerbaar_object (adresseerbaar_object_id);
-- Generalization to adresseerbaar_object

ALTER TABLE kp_nmmrnddng_gbd ADD CONSTRAINT fk_kp_nmmrnddng_gbd_1 FOREIGN KEY (nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- nummeraanduiding (many-to-many junction, Connector_ID: 11134)

ALTER TABLE kp_nmmrnddng_gbd ADD CONSTRAINT fk_kp_nmmrnddng_gbd_2 FOREIGN KEY (gebied_id) REFERENCES gebied (gebied_id);
-- gebied (many-to-many junction, Connector_ID: 11134)

ALTER TABLE vestiging ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY (heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id) REFERENCES adresseerbaar_object (adresseerbaar_object_id);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE vestiging ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY (heeft_nevenlocatie_in_of_op_adresseerbaar_object_id) REFERENCES adresseerbaar_object (adresseerbaar_object_id);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (ligt_in_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE gebied ADD CONSTRAINT fk_gebied_komt_overeen FOREIGN KEY (komt_overeen_buurt_id) REFERENCES buurt (buurt_id);
-- komt_overeen (0..1 to 0..1, Connector_ID: 11125)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_ligt_in_2 FOREIGN KEY (ligt_in_wijk_id) REFERENCES wijk (wijk_id);
-- ligt_in (1..* to 1, Connector_ID: 11126)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (heeft_als_nevenadres_adresseerbaar_object_id) REFERENCES adresseerbaar_object (adresseerbaar_object_id);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE adresseerbaar_object ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (heeft_als_hoofdadres_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY (ligt_in_buurt_id) REFERENCES buurt (buurt_id);
-- ligt_in (1 to 1, Connector_ID: 11133)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (ligt_aan_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE vestiging ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY (heeft_als_locatie_adres_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

ALTER TABLE adresseerbaar_object ADD CONSTRAINT fk_adresseerbaar_object_heeft FOREIGN KEY (heeft_winkelvloeroppervlak_id) REFERENCES winkelvloeroppervlak (winkelvloeroppervlak_id);
-- heeft (1 to 0..1, Connector_ID: 12182)

