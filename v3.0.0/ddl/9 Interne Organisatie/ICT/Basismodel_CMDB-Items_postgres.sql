CREATE TABLE applicatiecategorie_enum (
    applicatiecategorie_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO applicatiecategorie_enum (applicatiecategorie_enum_id, value) VALUES
    (1, 'BBA'),
    (2, 'BEHEER_EN_SYSTEEM'),
    (3, 'KA_BASIS'),
    (4, 'KA_EXTRA'),
    (5, 'KERNAPPLICATIE'),
    (6, 'NIET_INGEDEELD');

CREATE TABLE beheerstatus_enum (
    beheerstatus_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO beheerstatus_enum (beheerstatus_enum_id, value) VALUES
    (1, 'BESCHIKBAAR_STELLEN'),
    (2, 'FUNCTIONEEL_ONDERSTEUNEN'),
    (3, 'INTERN_ONTWIKKELD'),
    (4, 'NIET_INGEDEELD'),
    (5, 'TECHNISCH_ONDERSTEUNEN'),
    (6, 'VOLLEDIG_BEHEER');

CREATE TABLE cmdb_item (
    cmdb_item_id INTEGER PRIMARY KEY,
    beschrijving TEXT,
    naam VARCHAR(255)
);

CREATE TABLE document (
    document_id INTEGER PRIMARY KEY,
    datum_creatie_document DATE,
    datum_ontvangstdocument DATE,
    datum_verzending_document DATE,
    document_auteur VARCHAR(200),
    document_beschrijving VARCHAR(1000),
    document_identificatie VARCHAR(40),
    document_titel VARCHAR(200),
    vertrouwelijk_aanduiding VARCHAR(20)
);

CREATE TABLE enum_gebruikerrol_enum (
    enum_gebruikerrol_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO enum_gebruikerrol_enum (enum_gebruikerrol_enum_id, value) VALUES
    (1, 'EIGENAAR'),
    (2, 'FUNCTIONEEL_BEHEERDER'),
    (3, 'GEBRUIKER'),
    (4, 'GEGEVENSBEHEERDER'),
    (5, 'SUPERUSER');

CREATE TABLE leverancier (
    leverancier_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    nummer VARCHAR(40)
);

CREATE TABLE packagingstatus_enum (
    packagingstatus_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO packagingstatus_enum (packagingstatus_enum_id, value) VALUES
    (1, 'ALLEEN_AANBIEDEN'),
    (2, 'API_MOGELIJK_'),
    (3, 'HANDMATIG_INSTALLEREN'),
    (4, 'NIET_AANBIEDEN'),
    (5, 'NIET_INGEDEELD'),
    (6, 'PACKAGEN_EN_DISTRIBUEREN');

CREATE TABLE servertypes_enum (
    servertypes_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO servertypes_enum (servertypes_enum_id, value) VALUES
    (1, 'NIET_VIRTUEEL'),
    (2, 'VIRTUEEL');

CREATE TABLE koppeling (
    koppeling_id INTEGER PRIMARY KEY,
    beschrijving VARCHAR(200),
    direct BOOLEAN,
    link_naar_linkbaar_cmdb_item_id INTEGER,
    link_van_linkbaar_cmdb_item_id INTEGER,
    toelichting TEXT
);

CREATE TABLE linkbaar_cmdb_item (
    cmdb_item_id INTEGER PRIMARY KEY
);

CREATE TABLE log (
    log_id INTEGER PRIMARY KEY,
    heeft_changelog_cmdb_item_id INTEGER,
    korte_omschrijving VARCHAR(80),
    omschrijving TEXT,
    tijd TIMESTAMP
);

CREATE TABLE gebruikerrol (
    gebruikerrol_id INTEGER PRIMARY KEY,
    rol_enum_id INTEGER
);

CREATE TABLE applicatie (
    cmdb_item_id INTEGER PRIMARY KEY,
    applicatie_url VARCHAR(255),
    beheerstatus INTEGER,
    beleidsdomein VARCHAR(255),
    categorie_enum_id INTEGER,
    guid VARCHAR(36),
    heeft_leverancier_leverancier_id INTEGER,
    naam VARCHAR(255),
    omschrijving TEXT,
    packagingstatus INTEGER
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

CREATE TABLE server (
    cmdb_item_id INTEGER PRIMARY KEY,
    actief BOOLEAN,
    heeft_leverancier_leverancier_id INTEGER,
    ip_adres VARCHAR(40),
    locatie VARCHAR(40),
    organisatie VARCHAR(80),
    serienummer VARCHAR(40),
    servertype_enum_id INTEGER,
    vlan VARCHAR(40)
);

CREATE TABLE kp_applct_dcmnt (
    kp_applct_dcmnt_id INTEGER PRIMARY KEY,
    applicatie_id INTEGER,
    document_id INTEGER
);

CREATE TABLE package (
    package_id INTEGER PRIMARY KEY,
    heeft_packages_applicatie_id INTEGER,
    naam VARCHAR(80),
    proces VARCHAR(40),
    project VARCHAR(40),
    status VARCHAR(40),
    toelichting TEXT
);

CREATE TABLE versie (
    versie_id INTEGER PRIMARY KEY,
    aantal INTEGER,
    datum_einde_support DATE,
    heeft_versies_applicatie_id INTEGER,
    kosten DECIMAL(10,2),
    licentie VARCHAR(40),
    status VARCHAR(40),
    versienummer VARCHAR(8)
);

CREATE TABLE kp_applct_mdwrkr (
    kp_applct_mdwrkr_id INTEGER PRIMARY KEY,
    applicatie_id INTEGER,
    medewerker_id INTEGER
);

CREATE TABLE notitie (
    notitie_id INTEGER PRIMARY KEY,
    auteur_medewerker_id INTEGER,
    datum DATE,
    heeft_notities_applicatie_id INTEGER,
    inhoud TEXT
);

CREATE TABLE database (
    cmdb_item_id INTEGER PRIMARY KEY,
    architectuur VARCHAR(40),
    database_instantie VARCHAR(40),
    database_versie VARCHAR(40),
    dbms VARCHAR(40),
    omschrijving VARCHAR(80),
    otap BOOLEAN,
    server_van_database_server_id INTEGER,
    vlan VARCHAR(40)
);

ALTER TABLE applicatie ADD CONSTRAINT fk_applicatie_gen_linkbaar_cmdb_item FOREIGN KEY (cmdb_item_id) REFERENCES linkbaar_cmdb_item (cmdb_item_id);
-- Generalization to linkbaar_cmdb_item

ALTER TABLE database ADD CONSTRAINT fk_database_gen_linkbaar_cmdb_item FOREIGN KEY (cmdb_item_id) REFERENCES linkbaar_cmdb_item (cmdb_item_id);
-- Generalization to linkbaar_cmdb_item

ALTER TABLE linkbaar_cmdb_item ADD CONSTRAINT fk_linkbaar_cmdb_item_gen_cmdb_item FOREIGN KEY (cmdb_item_id) REFERENCES cmdb_item (cmdb_item_id);
-- Generalization to cmdb_item

ALTER TABLE server ADD CONSTRAINT fk_server_gen_linkbaar_cmdb_item FOREIGN KEY (cmdb_item_id) REFERENCES linkbaar_cmdb_item (cmdb_item_id);
-- Generalization to linkbaar_cmdb_item

ALTER TABLE kp_applct_mdwrkr ADD CONSTRAINT fk_kp_applct_mdwrkr_1 FOREIGN KEY (applicatie_id) REFERENCES applicatie (cmdb_item_id);
-- applicatie (many-to-many junction, Connector_ID: 11416)

ALTER TABLE kp_applct_mdwrkr ADD CONSTRAINT fk_kp_applct_mdwrkr_2 FOREIGN KEY (medewerker_id) REFERENCES medewerker (medewerker_id);
-- medewerker (many-to-many junction, Connector_ID: 11416)

ALTER TABLE kp_applct_dcmnt ADD CONSTRAINT fk_kp_applct_dcmnt_1 FOREIGN KEY (applicatie_id) REFERENCES applicatie (cmdb_item_id);
-- applicatie (many-to-many junction, Connector_ID: 11434)

ALTER TABLE kp_applct_dcmnt ADD CONSTRAINT fk_kp_applct_dcmnt_2 FOREIGN KEY (document_id) REFERENCES document (document_id);
-- document (many-to-many junction, Connector_ID: 11434)

ALTER TABLE medewerker ADD CONSTRAINT fk_medewerker_geleverd_via FOREIGN KEY (geleverd_via_leverancier_id) REFERENCES leverancier (leverancier_id);
-- geleverd_via (0..* to 0..1, Connector_ID: 11176)

ALTER TABLE server ADD CONSTRAINT fk_server_heeft_leverancier FOREIGN KEY (heeft_leverancier_leverancier_id) REFERENCES leverancier (leverancier_id);
-- heeft_leverancier (0..* to 0..1, Connector_ID: 11400)

ALTER TABLE notitie ADD CONSTRAINT fk_notitie_auteur FOREIGN KEY (auteur_medewerker_id) REFERENCES medewerker (medewerker_id);
-- auteur (0..* to 1, Connector_ID: 11406)

ALTER TABLE koppeling ADD CONSTRAINT fk_koppeling_link_van FOREIGN KEY (link_van_linkbaar_cmdb_item_id) REFERENCES linkbaar_cmdb_item (cmdb_item_id);
-- link_van (1 to 0..*, Connector_ID: 11410)

ALTER TABLE koppeling ADD CONSTRAINT fk_koppeling_link_naar FOREIGN KEY (link_naar_linkbaar_cmdb_item_id) REFERENCES linkbaar_cmdb_item (cmdb_item_id);
-- link_naar (0..* to 1, Connector_ID: 11411)

ALTER TABLE database ADD CONSTRAINT fk_database_server_van_database FOREIGN KEY (server_van_database_server_id) REFERENCES server (cmdb_item_id);
-- server_van_database (0..* to 1, Connector_ID: 11424)

ALTER TABLE log ADD CONSTRAINT fk_log_heeft_changelog FOREIGN KEY (heeft_changelog_cmdb_item_id) REFERENCES cmdb_item (cmdb_item_id);
-- heeft_changelog (1 to 0..*, Connector_ID: 11426)

ALTER TABLE package ADD CONSTRAINT fk_package_heeft_packages FOREIGN KEY (heeft_packages_applicatie_id) REFERENCES applicatie (cmdb_item_id);
-- heeft_packages (1 to 0..*, Connector_ID: 11430)

ALTER TABLE notitie ADD CONSTRAINT fk_notitie_heeft_notities FOREIGN KEY (heeft_notities_applicatie_id) REFERENCES applicatie (cmdb_item_id);
-- heeft_notities (1 to 0..*, Connector_ID: 11431)

ALTER TABLE applicatie ADD CONSTRAINT fk_applicatie_heeft_leverancier FOREIGN KEY (heeft_leverancier_leverancier_id) REFERENCES leverancier (leverancier_id);
-- heeft_leverancier (0..* to 0..1, Connector_ID: 11435)

ALTER TABLE versie ADD CONSTRAINT fk_versie_heeft_versies FOREIGN KEY (heeft_versies_applicatie_id) REFERENCES applicatie (cmdb_item_id);
-- heeft_versies (1 to 1..*, Connector_ID: 11436)

ALTER TABLE applicatie ADD CONSTRAINT fk_applicatie_categorie_enum_id FOREIGN KEY (categorie_enum_id) REFERENCES applicatiecategorie_enum (applicatiecategorie_enum_id);
-- categorie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE gebruikerrol ADD CONSTRAINT fk_gebruikerrol_rol_enum_id FOREIGN KEY (rol_enum_id) REFERENCES enum_gebruikerrol_enum (enum_gebruikerrol_enum_id);
-- rol_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE server ADD CONSTRAINT fk_server_servertype_enum_id FOREIGN KEY (servertype_enum_id) REFERENCES servertypes_enum (servertypes_enum_id);
-- servertype_enum_id (1 to 1, Connector_ID: enum_ref)

