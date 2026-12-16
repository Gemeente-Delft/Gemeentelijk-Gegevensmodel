CREATE TABLE ontbinding_huwelijk_geregistreerd_partnerschap (
    ontbinding_huwelijk_geregistreerd_partnerschap_id INTEGER PRIMARY KEY,
    buitenlandse_plaats_einde VARCHAR(40),
    buitenlandse_regio_einde VARCHAR(35),
    datum_einde DATE,
    gemeente_einde VARCHAR(80),
    land_of_gebied_einde VARCHAR(255),
    omschrijving_locatie_einde VARCHAR(40),
    reden_einde VARCHAR(255)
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

CREATE TABLE sluiting_of_aangaan_huwelijk_of_geregistreerd_partnerschap (
    sluiting_of_aangaan_huwelijk_of_geregistreerd_partnerschap_id INTEGER PRIMARY KEY,
    buitenlandse_plaats_aanvang VARCHAR(40),
    buitenlandse_regio_aanvang VARCHAR(35),
    datum_aanvang DATE,
    gemeente_aanvang VARCHAR(80),
    land_of_gebied_aanvang VARCHAR(255),
    omschrijving_locatie_aanvang VARCHAR(40)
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
    postcode VARCHAR(6),
    status VARCHAR(255),
    type_adresseerbaar_object VARCHAR(255),
    versie INTEGER
);

CREATE TABLE huishouden (
    huishouden_id INTEGER PRIMARY KEY,
    heeft_als_adres_nummeraanduiding_id INTEGER,
    soort VARCHAR(255)
);

CREATE TABLE natuurlijk_persoon (
    natuurlijk_persoon_id INTEGER PRIMARY KEY,
    aanduiding_naamgebruik VARCHAR(50),
    aanhef_aanschrijving VARCHAR(50),
    academische_titel VARCHAR(80),
    achternaam VARCHAR(100),
    adellijke_titel_of_predikaat VARCHAR(255),
    anummer VARCHAR(20),
    bijzonder_nederlanderschap VARCHAR(50),
    burgerservicenummer VARCHAR(9),
    datum_geboorte CHAR(8),
    datum_overlijden CHAR(8),
    geboorteland VARCHAR(255),
    geboorteplaats VARCHAR(200),
    geslachtsaanduiding VARCHAR(1),
    geslachtsnaam VARCHAR(200),
    geslachtsnaam_aanschrijving VARCHAR(200),
    handlichting VARCHAR(50),
    indicatie_afscherming_persoonsgegevens BOOLEAN,
    indicatie_overleden BOOLEAN,
    land_overlijden VARCHAR(255),
    maakt_onderdeel_uit_van_huishouden_id INTEGER,
    nationaliteit VARCHAR(100),
    overlijdensplaats VARCHAR(200),
    voorletters_aanschrijving VARCHAR(20),
    voornamen VARCHAR(200),
    voornamen_aanschrijving VARCHAR(200),
    voorvoegsel_geslachtsnaam VARCHAR(80)
);

CREATE TABLE client (
    natuurlijk_persoon_id INTEGER PRIMARY KEY,
    code VARCHAR(80),
    gezagsdrager_gekend BOOLEAN,
    juridische_status VARCHAR(80),
    maakt_onderdeel_uit_van_huishouden_id INTEGER,
    wettelijke_vertegenwoordiging VARCHAR(80)
);

CREATE TABLE ingeschreven_persoon (
    natuurlijk_persoon_id INTEGER PRIMARY KEY,
    adres_herkomst VARCHAR(1),
    anummer VARCHAR(20),
    beschrijving_locatie VARCHAR(200),
    buitenlands_reisdocument VARCHAR(80),
    burgerlijke_staat INTEGER,
    datum_begin_geldigheid_verblijfplaats DATE,
    datum_einde_geldigheid_verblijfsplaats DATE,
    datum_inschrijving_gemeente DATE,
    datum_opschorting_bijhouding DATE,
    datum_vertrek_uit_nederland CHAR(8),
    datum_vestiging_nederland CHAR(8),
    gemeente_van_inschrijving VARCHAR(80),
    gezinsrelatie VARCHAR(255),
    heeft_als_adres_nummeraanduiding_id INTEGER,
    indicatie_geheim BOOLEAN,
    ingezetene BOOLEAN,
    land_waarnaar_vertrokken VARCHAR(255),
    land_waarvandaan_ingeschreven VARCHAR(255),
    ouder1 VARCHAR(40),
    ouder2 VARCHAR(40),
    ouder_1_ingeschreven_persoon_id INTEGER,
    ouder_2_ingeschreven_persoon_id INTEGER,
    partner_id VARCHAR(40),
    reden_einde_bewoning VARCHAR(200),
    reden_opschorting_bijhouding VARCHAR(200),
    signalering_reisdocument BOOLEAN,
    verblijfstitel VARCHAR(255)
);

ALTER TABLE client ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY (natuurlijk_persoon_id) REFERENCES ingeschreven_persoon (natuurlijk_persoon_id);
-- Generalization to ingeschreven_persoon

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (natuurlijk_persoon_id) REFERENCES natuurlijk_persoon (natuurlijk_persoon_id);
-- Generalization to natuurlijk_persoon

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (ouder_1_ingeschreven_persoon_id) REFERENCES ingeschreven_persoon (natuurlijk_persoon_id);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (ouder_2_ingeschreven_persoon_id) REFERENCES ingeschreven_persoon (natuurlijk_persoon_id);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_heeft_als_adres FOREIGN KEY (heeft_als_adres_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- heeft_als_adres (0..* to 0..1, Connector_ID: 11129)

ALTER TABLE nummeraanduiding ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (ligt_aan_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE natuurlijk_persoon ADD CONSTRAINT fk_natuurlijk_persoon_maakt_onderdeel_uit_van FOREIGN KEY (maakt_onderdeel_uit_van_huishouden_id) REFERENCES huishouden (huishouden_id);
-- maakt_onderdeel_uit_van (1..* to 0..1, Connector_ID: 11726)

ALTER TABLE huishouden ADD CONSTRAINT fk_huishouden_heeft_als_adres FOREIGN KEY (heeft_als_adres_nummeraanduiding_id) REFERENCES nummeraanduiding (nummeraanduiding_id);
-- heeft_als_adres (0..* to 1, Connector_ID: 11729)

ALTER TABLE client ADD CONSTRAINT fk_client_maakt_onderdeel_uit_van FOREIGN KEY (maakt_onderdeel_uit_van_huishouden_id) REFERENCES huishouden (huishouden_id);
-- maakt_onderdeel_uit_van (0..* to 1, Connector_ID: 11740)

