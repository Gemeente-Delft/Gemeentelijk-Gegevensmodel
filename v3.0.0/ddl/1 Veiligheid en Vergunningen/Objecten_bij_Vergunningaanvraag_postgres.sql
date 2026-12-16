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
    is_object_id INTEGER,
    ligt_in_openbare_ruimte_id INTEGER,
    naam VARCHAR(40),
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE inrichtingselement (
    inrichtingselement_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_inrichtingselement DATE,
    datum_einde_geldigheid_inrichtingselement DATE,
    geometrie_inrichtingselement GEOMETRY,
    identificatie_inrichtingselement VARCHAR(255),
    is_object_id INTEGER,
    lod0_geometrie_inrichtingselement GEOMETRY,
    plus_type_inrichtingselement VARCHAR(255),
    relatieve_hoogteligging_inrichtingselement INTEGER,
    status_inrichtingselement VARCHAR(255),
    type_inrichtingselement VARCHAR(255)
);

CREATE TABLE kadastraal_perceel (
    object_id INTEGER PRIMARY KEY,
    aanduiding_soort_grootte VARCHAR(255),
    begrenzing_perceel GEOMETRY,
    grootte_perceel DECIMAL(10,2),
    indicatie_deelperceel BOOLEAN,
    is_object_id INTEGER,
    omschrijving_deelperceel VARCHAR(20),
    plaatscoordinaten_perceel GEOMETRY
);

CREATE TABLE kadastrale_onroerende_zaak (
    object_id INTEGER PRIMARY KEY,
    appartementsrechtvolgnummer INTEGER,
    begrenzing GEOMETRY,
    cultuurcode_onbebouwd VARCHAR(255),
    datum_begin_geldigheid DATE,
    datum_einde_geldigheid DATE,
    gerelateerd_kadastrale_onroerende_zaak_id INTEGER,
    identificatie VARCHAR(250),
    is_object_id INTEGER,
    kadastrale_gemeente VARCHAR(20),
    kadastrale_gemeentecode VARCHAR(20),
    koopjaar INTEGER,
    koopsom DECIMAL(10,2),
    land_inrichting_rente_bedrag DECIMAL(10,2),
    land_inrichting_rente_eindejaar INTEGER,
    ligging GEOMETRY,
    locatie_omschrijving VARCHAR(1000),
    oppervlakte INTEGER,
    perceelnummer INTEGER,
    sectie VARCHAR(2),
    valutacode VARCHAR(255)
);

CREATE TABLE kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij (
    kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id INTEGER PRIMARY KEY,
    is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id INTEGER,
    is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id INTEGER
);

CREATE TABLE kp_ntntrljkprsn_ntrljkprsn (
    kp_ntntrljkprsn_ntrljkprsn_id INTEGER PRIMARY KEY,
    niet_natuurlijk_persoon_id INTEGER,
    natuurlijk_persoon_id INTEGER
);

CREATE TABLE kunstwerkdeel (
    kunstwerkdeel_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_kunstwerkdeel DATE,
    datum_einde_geldigheid_kunstwerkdeel DATE,
    geometrie_kunstwerkdeel VARCHAR(255),
    identificatie_kunstwerkdeel VARCHAR(255),
    is_object_id INTEGER,
    lod0_geometrie_kunstwerkdeel GEOMETRY,
    lod1_geometrie_kunstwerkdeel GEOMETRY,
    lod2_geometrie_kunstwerkdeel GEOMETRY,
    lod3_geometrie_kunstwerkdeel GEOMETRY,
    relatieve_hoogteligging_kunstwerkdeel INTEGER,
    status_kunstwerkdeel VARCHAR(255)
);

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
    is_object_id INTEGER,
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE maatschappelijke_activiteit (
    maatschappelijke_activiteit_id INTEGER PRIMARY KEY,
    adres_binnenland VARCHAR(255),
    adres_correspondentie VARCHAR(100),
    datum_aanvang DATE,
    datum_einde_geldig DATE,
    datum_faillisement DATE,
    indicatie_economisch_actief BOOLEAN,
    is_functionaris_van_natuurlijk_persoon_id INTEGER,
    is_object_id INTEGER,
    kvk_nummer VARCHAR(8),
    rechtsvorm VARCHAR(100),
    rsin VARCHAR(10),
    statutaire_naam VARCHAR(100),
    telefoonnummer VARCHAR(20),
    url VARCHAR(100)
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
    is_object_id INTEGER,
    land_overlijden VARCHAR(255),
    nationaliteit VARCHAR(100),
    overlijdensplaats VARCHAR(200),
    voorletters_aanschrijving VARCHAR(20),
    voornamen VARCHAR(200),
    voornamen_aanschrijving VARCHAR(200),
    voorvoegsel_geslachtsnaam VARCHAR(80)
);

CREATE TABLE niet_natuurlijk_persoon (
    niet_natuurlijk_persoon_id INTEGER PRIMARY KEY,
    datum_aanvang DATE,
    datum_einde DATE,
    datum_uitschrijving DATE,
    datum_voortzetting DATE,
    faxnummer VARCHAR(20),
    ingeschreven BOOLEAN,
    in_oprichting BOOLEAN,
    is_object_id INTEGER,
    kvk_nummer VARCHAR(8),
    nnpid INTEGER,
    rechtsvorm VARCHAR(255),
    rsin_nummer VARCHAR(8),
    statutaire_naam VARCHAR(500),
    statutaire_zetel VARCHAR(40),
    website_url VARCHAR(200)
);

CREATE TABLE object (
    object_id INTEGER PRIMARY KEY,
    adres_binnenland VARCHAR(255),
    adres_buitenland VARCHAR(200),
    domein VARCHAR(200),
    geometrie GEOMETRY,
    identificatie VARCHAR(50),
    indicatie_risico BOOLEAN,
    is_vaartuig_id INTEGER,
    is_voertuig_id INTEGER,
    kadastrale_aanduiding VARCHAR(30),
    naam VARCHAR(200),
    objecttype VARCHAR(3),
    toelichting TEXT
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
    is_object_id INTEGER,
    label_naam VARCHAR(80),
    naam_openbareruimte VARCHAR(80),
    status VARCHAR(255),
    straatcode VARCHAR(80),
    straatnaam VARCHAR(24),
    type_openbareruimte VARCHAR(255),
    versie INTEGER,
    wegsegment GEOMETRY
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
    is_object_id INTEGER,
    laagste_bouwlaag INTEGER,
    oorspronkelijk_bouwjaar INTEGER,
    oppervlakte INTEGER,
    relatieve_hoogteligging INTEGER,
    status VARCHAR(255),
    status_voortgang_bouw VARCHAR(255),
    versie INTEGER,
    zonder_verblijfsobject_ligt_in_buurt_id INTEGER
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
    is_object_id INTEGER,
    status VARCHAR(255),
    versie INTEGER
);

CREATE TABLE vaartuig (
    vaartuig_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    hoogte INTEGER,
    kleur VARCHAR(20),
    lengte INTEGER,
    naam_vaartuig VARCHAR(250),
    registratienummer VARCHAR(80)
);

CREATE TABLE voertuig (
    voertuig_id INTEGER PRIMARY KEY,
    kenteken VARCHAR(12),
    kleur VARCHAR(200),
    land VARCHAR(200),
    merk VARCHAR(200),
    type VARCHAR(200)
);

CREATE TABLE waterdeel (
    waterdeel_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid_waterdeel DATE,
    datum_einde_geldigheid_waterdeel DATE,
    geometrie_waterdeel GEOMETRY,
    identificatie_waterdeel VARCHAR(255),
    is_object_id INTEGER,
    plus_type_waterdeel VARCHAR(255),
    relatieve_hoogteligging_waterdeel INTEGER,
    status_waterdeel VARCHAR(255),
    type_waterdeel VARCHAR(255)
);

ALTER TABLE kadastraal_perceel ADD CONSTRAINT fk_kadastraal_perceel_gen_kadastrale_onroerende_zaak FOREIGN KEY (object_id) REFERENCES kadastrale_onroerende_zaak (object_id);
-- Generalization to kadastrale_onroerende_zaak

ALTER TABLE kadastrale_onroerende_zaak ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gen_object FOREIGN KEY (object_id) REFERENCES object (object_id);
-- Generalization to object

ALTER TABLE kp_ntntrljkprsn_ntrljkprsn ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (niet_natuurlijk_persoon_id) REFERENCES niet_natuurlijk_persoon (niet_natuurlijk_persoon_id);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE kp_ntntrljkprsn_ntrljkprsn ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (natuurlijk_persoon_id) REFERENCES natuurlijk_persoon (natuurlijk_persoon_id);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY (is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id) REFERENCES kadastrale_onroerende_zaak (object_id);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY (is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id) REFERENCES kadastrale_onroerende_zaak (object_id);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE maatschappelijke_activiteit ADD CONSTRAINT fk_maatschappelijke_activiteit_is_functionaris_van FOREIGN KEY (is_functionaris_van_natuurlijk_persoon_id) REFERENCES natuurlijk_persoon (natuurlijk_persoon_id);
-- is_functionaris_van (0..* to 1.., Connector_ID: 10942)

ALTER TABLE kadastrale_onroerende_zaak ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY (gerelateerd_kadastrale_onroerende_zaak_id) REFERENCES kadastrale_onroerende_zaak (object_id);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE natuurlijk_persoon ADD CONSTRAINT fk_natuurlijk_persoon_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11030)

ALTER TABLE kunstwerkdeel ADD CONSTRAINT fk_kunstwerkdeel_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11033)

ALTER TABLE kadastrale_onroerende_zaak ADD CONSTRAINT fk_kadastrale_onroerende_zaak_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11035)

ALTER TABLE kadastraal_perceel ADD CONSTRAINT fk_kadastraal_perceel_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11038)

ALTER TABLE waterdeel ADD CONSTRAINT fk_waterdeel_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11039)

ALTER TABLE inrichtingselement ADD CONSTRAINT fk_inrichtingselement_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11043)

ALTER TABLE niet_natuurlijk_persoon ADD CONSTRAINT fk_niet_natuurlijk_persoon_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11044)

ALTER TABLE maatschappelijke_activiteit ADD CONSTRAINT fk_maatschappelijke_activiteit_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11045)

ALTER TABLE standplaats ADD CONSTRAINT fk_standplaats_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11100)

ALTER TABLE pand ADD CONSTRAINT fk_pand_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11103)

ALTER TABLE openbare_ruimte ADD CONSTRAINT fk_openbare_ruimte_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11108)

ALTER TABLE ligplaats ADD CONSTRAINT fk_ligplaats_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11117)

ALTER TABLE pand ADD CONSTRAINT fk_pand_zonder_verblijfsobject_ligt_in FOREIGN KEY (zonder_verblijfsobject_ligt_in_buurt_id) REFERENCES buurt (buurt_id);
-- zonder_verblijfsobject_ligt_in (0..* to 0..1, Connector_ID: 11122)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (ligt_in_openbare_ruimte_id) REFERENCES openbare_ruimte (openbare_ruimte_id);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE buurt ADD CONSTRAINT fk_buurt_is FOREIGN KEY (is_object_id) REFERENCES object (object_id);
-- IS (0..1 to 0..*, Connector_ID: 11124)

ALTER TABLE object ADD CONSTRAINT fk_object_is FOREIGN KEY (is_voertuig_id) REFERENCES voertuig (voertuig_id);
-- IS (0..1 to 0..1, Connector_ID: 12191)

ALTER TABLE object ADD CONSTRAINT fk_object_is_2 FOREIGN KEY (is_vaartuig_id) REFERENCES vaartuig (vaartuig_id);
-- IS (0..1 to 0..1, Connector_ID: 12237)

