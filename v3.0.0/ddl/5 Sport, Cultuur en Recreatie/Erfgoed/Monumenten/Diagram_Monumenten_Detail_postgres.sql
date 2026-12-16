CREATE TABLE ambacht (
    ambacht_id INTEGER PRIMARY KEY,
    ambachtsoort VARCHAR(300),
    jaar_ambacht_tot INTEGER,
    jaar_ambacht_vanaf INTEGER
);

CREATE TABLE bouwactiviteit (
    bouwactiviteit_id INTEGER PRIMARY KEY,
    bouwjaarklasse VARCHAR(80),
    bouwjaar_tot INTEGER,
    bouwjaar_van INTEGER,
    indicatie VARCHAR(8),
    omschrijving VARCHAR(300)
);

CREATE TABLE bouwstijl (
    bouwstijl_id INTEGER PRIMARY KEY,
    hoofdstijl VARCHAR(200),
    substijl VARCHAR(200),
    toelichting TEXT,
    zuiverheid VARCHAR(200)
);

CREATE TABLE bouwtype (
    bouwtype_id INTEGER PRIMARY KEY,
    hoofdcategorie VARCHAR(200),
    subcategorie VARCHAR(200),
    toelichting TEXT
);

CREATE TABLE oorspronkelijke_functie (
    oorspronkelijke_functie_id INTEGER PRIMARY KEY,
    functie VARCHAR(200),
    functiesoort VARCHAR(200),
    hoofdcategorie VARCHAR(200),
    hoofdfunctie BOOLEAN,
    subcategorie VARCHAR(200),
    toelichting TEXT,
    verbijzondering VARCHAR(200)
);

CREATE TABLE type_monument_enum (
    type_monument_enum_id INTEGER PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO type_monument_enum (type_monument_enum_id, value) VALUES
    (1, 'GEMEENTELIJKMONUMENT'),
    (2, 'RIJKSMONUMENT');

CREATE TABLE beschermde_status (
    beschermde_status_id INTEGER PRIMARY KEY,
    bronnen VARCHAR(400),
    complex VARCHAR(200),
    datum_inschrijving_register DATE,
    gemeentelijk_monument_code VARCHAR(80),
    gezichtscode VARCHAR(20),
    naam VARCHAR(200),
    omschrijving TEXT,
    opmerkingen TEXT,
    rijksmonumentcode VARCHAR(80),
    type_enum_id INTEGER
);

CREATE TABLE document (
    document_id INTEGER PRIMARY KEY,
    datum_creatie_document DATE,
    datum_ontvangstdocument DATE,
    datum_verzending_document DATE,
    documentatie_beschermde_status_id INTEGER,
    document_auteur VARCHAR(200),
    document_beschrijving VARCHAR(1000),
    document_identificatie VARCHAR(40),
    document_titel VARCHAR(200),
    vertrouwelijk_aanduiding VARCHAR(20)
);

CREATE TABLE foto (
    foto_id INTEGER PRIMARY KEY,
    bestandsgrootte INTEGER,
    bestandsnaam VARCHAR(200),
    bestandstype VARCHAR(80),
    datumtijd TIMESTAMP,
    locatie GEOMETRY,
    monument_fotos_beschermde_status_id INTEGER,
    pixels_x INTEGER,
    pixels_y INTEGER
);

CREATE TABLE kp_bschrmd_stts_ambcht (
    kp_bschrmd_stts_ambcht_id INTEGER PRIMARY KEY,
    beschermde_status_id INTEGER,
    ambacht_id INTEGER
);

CREATE TABLE kp_bschrmd_stts_bwctvtt (
    kp_bschrmd_stts_bwctvtt_id INTEGER PRIMARY KEY,
    beschermde_status_id INTEGER,
    bouwactiviteit_id INTEGER
);

CREATE TABLE kp_bschrmd_stts_bwstjl (
    kp_bschrmd_stts_bwstjl_id INTEGER PRIMARY KEY,
    beschermde_status_id INTEGER,
    bouwstijl_id INTEGER
);

CREATE TABLE kp_bschrmd_stts_bwtyp (
    kp_bschrmd_stts_bwtyp_id INTEGER PRIMARY KEY,
    beschermde_status_id INTEGER,
    bouwtype_id INTEGER
);

CREATE TABLE kp_bschrmd_stts_orsprnkljkfnct (
    kp_bschrmd_stts_orsprnkljkfnct_id INTEGER PRIMARY KEY,
    beschermde_status_id INTEGER,
    oorspronkelijke_functie_id INTEGER
);

ALTER TABLE kp_bschrmd_stts_orsprnkljkfnct ADD CONSTRAINT fk_kp_bschrmd_stts_orsprnkljkfnct_1 FOREIGN KEY (beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- beschermde_status (many-to-many junction, Connector_ID: 12073)

ALTER TABLE kp_bschrmd_stts_orsprnkljkfnct ADD CONSTRAINT fk_kp_bschrmd_stts_orsprnkljkfnct_2 FOREIGN KEY (oorspronkelijke_functie_id) REFERENCES oorspronkelijke_functie (oorspronkelijke_functie_id);
-- oorspronkelijke_functie (many-to-many junction, Connector_ID: 12073)

ALTER TABLE kp_bschrmd_stts_bwtyp ADD CONSTRAINT fk_kp_bschrmd_stts_bwtyp_1 FOREIGN KEY (beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- beschermde_status (many-to-many junction, Connector_ID: 12075)

ALTER TABLE kp_bschrmd_stts_bwtyp ADD CONSTRAINT fk_kp_bschrmd_stts_bwtyp_2 FOREIGN KEY (bouwtype_id) REFERENCES bouwtype (bouwtype_id);
-- bouwtype (many-to-many junction, Connector_ID: 12075)

ALTER TABLE kp_bschrmd_stts_bwctvtt ADD CONSTRAINT fk_kp_bschrmd_stts_bwctvtt_1 FOREIGN KEY (beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- beschermde_status (many-to-many junction, Connector_ID: 12077)

ALTER TABLE kp_bschrmd_stts_bwctvtt ADD CONSTRAINT fk_kp_bschrmd_stts_bwctvtt_2 FOREIGN KEY (bouwactiviteit_id) REFERENCES bouwactiviteit (bouwactiviteit_id);
-- bouwactiviteit (many-to-many junction, Connector_ID: 12077)

ALTER TABLE kp_bschrmd_stts_bwstjl ADD CONSTRAINT fk_kp_bschrmd_stts_bwstjl_1 FOREIGN KEY (beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- beschermde_status (many-to-many junction, Connector_ID: 12081)

ALTER TABLE kp_bschrmd_stts_bwstjl ADD CONSTRAINT fk_kp_bschrmd_stts_bwstjl_2 FOREIGN KEY (bouwstijl_id) REFERENCES bouwstijl (bouwstijl_id);
-- bouwstijl (many-to-many junction, Connector_ID: 12081)

ALTER TABLE kp_bschrmd_stts_ambcht ADD CONSTRAINT fk_kp_bschrmd_stts_ambcht_1 FOREIGN KEY (beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- beschermde_status (many-to-many junction, Connector_ID: 12082)

ALTER TABLE kp_bschrmd_stts_ambcht ADD CONSTRAINT fk_kp_bschrmd_stts_ambcht_2 FOREIGN KEY (ambacht_id) REFERENCES ambacht (ambacht_id);
-- ambacht (many-to-many junction, Connector_ID: 12082)

ALTER TABLE document ADD CONSTRAINT fk_document_documentatie FOREIGN KEY (documentatie_beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- documentatie (0..1 to 0..*, Connector_ID: 10894)

ALTER TABLE foto ADD CONSTRAINT fk_foto_monument_fotos FOREIGN KEY (monument_fotos_beschermde_status_id) REFERENCES beschermde_status (beschermde_status_id);
-- monument_fotos (1 to 0..*, Connector_ID: 12080)

ALTER TABLE beschermde_status ADD CONSTRAINT fk_beschermde_status_type_enum_id FOREIGN KEY (type_enum_id) REFERENCES type_monument_enum (type_monument_enum_id);
-- type_enum_id (1 to 1, Connector_ID: enum_ref)

