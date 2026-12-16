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

CREATE TABLE ingeschreven_persoon (
    rechtspersoon_id INTEGER PRIMARY KEY,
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

CREATE TABLE ingezetene (
    rechtspersoon_id INTEGER PRIMARY KEY,
    aanduiding_europees_kiesrecht BOOLEAN,
    aanduiding_uitgesloten_kiesrecht BOOLEAN,
    datum_verkrijging_verblijfstitel DATE,
    datum_verlies_verblijfstitel DATE,
    indicatie_blokkering VARCHAR(1),
    indicatie_curateleregister VARCHAR(1),
    indicatie_gezag_minderjarige VARCHAR(1)
);

CREATE TABLE natuurlijk_persoon (
    rechtspersoon_id INTEGER PRIMARY KEY,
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
    nationaliteit VARCHAR(100),
    overlijdensplaats VARCHAR(200),
    voorletters_aanschrijving VARCHAR(20),
    voornamen VARCHAR(200),
    voornamen_aanschrijving VARCHAR(200),
    voorvoegsel_geslachtsnaam VARCHAR(80)
);

CREATE TABLE niet_natuurlijk_persoon (
    rechtspersoon_id INTEGER PRIMARY KEY,
    datum_aanvang DATE,
    datum_einde DATE,
    datum_uitschrijving DATE,
    datum_voortzetting DATE,
    faxnummer VARCHAR(20),
    ingeschreven BOOLEAN,
    in_oprichting BOOLEAN,
    kvk_nummer VARCHAR(8),
    nnpid INTEGER,
    rechtsvorm VARCHAR(255),
    rsin_nummer VARCHAR(8),
    statutaire_naam VARCHAR(500),
    statutaire_zetel VARCHAR(40),
    website_url VARCHAR(200)
);

CREATE TABLE kp_ntntrljkprsn_ntrljkprsn (
    kp_ntntrljkprsn_ntrljkprsn_id INTEGER PRIMARY KEY,
    niet_natuurlijk_persoon_id INTEGER,
    natuurlijk_persoon_id INTEGER
);

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (rechtspersoon_id) REFERENCES natuurlijk_persoon (rechtspersoon_id);
-- Generalization to natuurlijk_persoon

ALTER TABLE ingezetene ADD CONSTRAINT fk_ingezetene_gen_ingeschreven_persoon FOREIGN KEY (rechtspersoon_id) REFERENCES ingeschreven_persoon (rechtspersoon_id);
-- Generalization to ingeschreven_persoon

ALTER TABLE natuurlijk_persoon ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE niet_natuurlijk_persoon ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE kp_ntntrljkprsn_ntrljkprsn ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (niet_natuurlijk_persoon_id) REFERENCES niet_natuurlijk_persoon (rechtspersoon_id);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE kp_ntntrljkprsn_ntrljkprsn ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (natuurlijk_persoon_id) REFERENCES natuurlijk_persoon (rechtspersoon_id);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (ouder_1_ingeschreven_persoon_id) REFERENCES ingeschreven_persoon (rechtspersoon_id);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE ingeschreven_persoon ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (ouder_2_ingeschreven_persoon_id) REFERENCES ingeschreven_persoon (rechtspersoon_id);
-- ouder_2 (1 to 1, Connector_ID: 10949)

