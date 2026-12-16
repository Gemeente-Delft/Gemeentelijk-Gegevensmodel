CREATE TABLE beheerobject (
    beheerobject_id INTEGER PRIMARY KEY,
    aangemaakt_door VARCHAR(200),
    begin_garantieperiode DATE,
    beheergebied VARCHAR(255),
    beheerobject_memo TEXT,
    beschermde_flora_en_fauna BOOLEAN,
    buurt VARCHAR(80),
    datum_mutatie DATE,
    datum_oplevering DATE,
    datum_publicatie_lv DATE,
    datum_verwijdering DATE,
    einde_garantieperiode DATE,
    gebiedstype VARCHAR(255),
    gemeente VARCHAR(80),
    gewijzigd_door VARCHAR(200),
    grondsoort VARCHAR(255),
    grondsoort_plus VARCHAR(255),
    object_begin_tijd TIMESTAMP,
    object_eindtijd TIMESTAMP,
    onderhoudsplichtige VARCHAR(255),
    openbare_ruimte VARCHAR(80),
    postcode VARCHAR(6),
    stadsdeel VARCHAR(80),
    theoretisch_eindejaar INTEGER,
    tijdstip_registratie TIMESTAMP,
    type_beheerder VARCHAR(255),
    type_beheerder_plus VARCHAR(255),
    type_eigenaar VARCHAR(255),
    type_eigenaar_plus VARCHAR(255),
    type_ligging VARCHAR(255),
    waterschap VARCHAR(80),
    wijk VARCHAR(80),
    woonplaats VARCHAR(80),
    zettingsgevoeligheid VARCHAR(255),
    zettingsgevoeligheid_plus VARCHAR(255)
);

CREATE TABLE reëel_object (
    reëel_object_id INTEGER PRIMARY KEY,
    beheerafspraak VARCHAR(255),
    naam VARCHAR(200),
    nummer VARCHAR(20)
);

CREATE TABLE bak (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    gewicht_leeg INTEGER,
    gewicht_vol INTEGER,
    hoogte INTEGER,
    inhoud INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    materiaal VARCHAR(255),
    modelnaam VARCHAR(255),
    oppervlakte INTEGER,
    productiejaar INTEGER,
    serienummer TEXT,
    soort_bak VARCHAR(255),
    transponder TEXT,
    transponderlocatie TEXT,
    verplaatsbaar BOOLEAN,
    vorm VARCHAR(255)
);

CREATE TABLE bord (
    beheerobject_id INTEGER PRIMARY KEY,
    afstand_tussen_drager_en_maaiveld INTEGER,
    bordopbouw VARCHAR(255),
    breedte INTEGER,
    diameter INTEGER,
    dikte INTEGER,
    hoogte INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    materiaal VARCHAR(255),
    oriëntatierichting INTEGER,
    productiejaar INTEGER,
    soort_bord VARCHAR(255),
    tijdelijk BOOLEAN,
    type_bevestiging VARCHAR(255),
    type_uitvoering VARCHAR(255),
    vervangingsdatum DATE,
    vorm VARCHAR(255)
);

CREATE TABLE bouwwerk (
    beheerobject_id INTEGER PRIMARY KEY,
    bouwjaar INTEGER,
    bouwwerk_materiaal VARCHAR(255),
    breedte INTEGER,
    hoogte INTEGER,
    inhoud INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    oppervlakte INTEGER,
    soort_bouwwerk VARCHAR(255),
    vorm VARCHAR(255),
    zettingsgevoeligheid VARCHAR(255)
);

CREATE TABLE constructie (
    beheerobject_id INTEGER PRIMARY KEY,
    aanleghoogte INTEGER,
    primaire_kleur VARCHAR(255),
    reëel_object_id INTEGER,
    type_conservering VARCHAR(255)
);

CREATE TABLE functioneel_gebied (
    beheerobject_id INTEGER PRIMARY KEY,
    functioneel_gebied_code VARCHAR(20),
    functioneel_gebied_naam VARCHAR(80)
);

CREATE TABLE geo_object (
    beheerobject_id INTEGER PRIMARY KEY,
    geometrie GEOMETRY,
    identificatie_geovoorziening VARCHAR(36),
    locatieaanduiding TEXT,
    relatieve_hoogteligging INTEGER,
    status VARCHAR(255)
);

CREATE TABLE groenobject (
    beheerobject_id INTEGER PRIMARY KEY,
    bereikbaarheid_gedetailleerd VARCHAR(255),
    bewerkingspercentage INTEGER,
    bollen BOOLEAN,
    breedte INTEGER,
    bvc BOOLEAN,
    controlefrequentie VARCHAR(255),
    ecologisch_beheer BOOLEAN,
    groenstructuur VARCHAR(255),
    knipfrequentie INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    maaifrequentie INTEGER,
    omtrek INTEGER,
    onderhoudsregime VARCHAR(255),
    oppervlakte INTEGER,
    op_talud BOOLEAN,
    reëel_object_id INTEGER,
    soortnaam VARCHAR(255),
    soort_groenobject VARCHAR(255),
    type_plus2 VARCHAR(100),
    type_beplanting VARCHAR(255),
    veiligheidsklasse_boom VARCHAR(255),
    werkelijke_oppervlakte INTEGER
);

CREATE TABLE im_geo_object (
    im_geo_object_id INTEGER PRIMARY KEY,
    datum_begin_geldigheid DATE,
    datum_einde_geldigheid DATE,
    geometrie_soort VARCHAR(40),
    identificatie VARCHAR(255),
    verwijst_naar_beheerobject_id INTEGER
);

CREATE TABLE installatie (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    ean_code TEXT,
    hoogte INTEGER,
    inbelgegevens TEXT,
    is_verbonden_met_installatie_id INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    modelnaam VARCHAR(255),
    productiejaar INTEGER,
    serienummer VARCHAR(50),
    soort_installatie VARCHAR(255),
    verplaatsbaar BOOLEAN,
    voltage INTEGER
);

CREATE TABLE kast (
    beheerobject_id INTEGER PRIMARY KEY,
    aantal_deuren INTEGER,
    aantal_sloten INTEGER,
    bag_code VARCHAR(36),
    boven_of_ondergronds VARCHAR(255),
    breedte INTEGER,
    deurindeling TEXT,
    ean_code TEXT,
    hoogte INTEGER,
    inbelgegevens TEXT,
    jaar_onderhoud_uitgevoerd INTEGER,
    kastinrichting TEXT,
    laptopaansluiting BOOLEAN,
    lengte INTEGER,
    mag_beplakt_worden BOOLEAN,
    meternummer INTEGER,
    modelnaam VARCHAR(255),
    oppervlaktebehandeling VARCHAR(255),
    positie_deur TEXT,
    productiejaar INTEGER,
    richtingen VARCHAR(255),
    serienummer TEXT,
    sleutelnummer TEXT,
    soort_kast VARCHAR(255),
    telecomadres VARCHAR(36),
    type_afwerking VARCHAR(255),
    type_slot VARCHAR(255),
    verfoppervlakte INTEGER
);

CREATE TABLE kunstwerk (
    beheerobject_id INTEGER PRIMARY KEY,
    anti_graffiti_voorziening BOOLEAN,
    bereikbaarheid_gedetailleerd VARCHAR(255),
    bouwjaar INTEGER,
    breedte INTEGER,
    constructietype VARCHAR(255),
    dikte INTEGER,
    gewicht INTEGER,
    hoogte INTEGER,
    jaar_conserveren INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    jaar_vervanging INTEGER,
    kilometrering_einde INTEGER,
    kunstwerk_materiaal VARCHAR(255),
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    minimum_conditiescore INTEGER,
    monument BOOLEAN,
    monumentnummer TEXT,
    onderhoudsregime VARCHAR(255),
    oppervlakte INTEGER,
    oppervlaktebehandeling VARCHAR(255),
    oriëntatie VARCHAR(255),
    soort_kunstwerk VARCHAR(255),
    type_monument VARCHAR(255),
    vorm VARCHAR(255),
    zettingsgevoeligheid VARCHAR(255)
);

CREATE TABLE leiding (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    diameter INTEGER,
    geo_nauwkeurigheid_xy INTEGER,
    hoogte INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    materiaal VARCHAR(255),
    modelnaam VARCHAR(255),
    ontgravingsmethode VARCHAR(255),
    productiejaar INTEGER,
    thema_imkl VARCHAR(255)
);

CREATE TABLE leidingelement (
    beheerobject_id INTEGER PRIMARY KEY,
    afwijkende_dieptelegging INTEGER,
    diepte INTEGER,
    geo_nauwkeurigheid_xy INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    leverancier VARCHAR(255),
    thema_imkl VARCHAR(255)
);

CREATE TABLE mast (
    beheerobject_id INTEGER PRIMARY KEY,
    anti_graffiti_voorziening BOOLEAN,
    breedte INTEGER,
    hoogte INTEGER,
    indicatie_open BOOLEAN,
    lengte INTEGER,
    maaiveldhoogte INTEGER,
    oppervlakte INTEGER,
    productiejaar INTEGER,
    soort_mast VARCHAR(255),
    verfoppervlakte INTEGER
);

CREATE TABLE overbrugging (
    beheerobject_id INTEGER PRIMARY KEY,
    aantal_overspanningen INTEGER,
    draagvermogen INTEGER,
    maximaal_toelaatbaar_voertuiggewicht INTEGER,
    maximale_asbelasting INTEGER,
    maximale_overspanning INTEGER,
    modaliteit VARCHAR(255),
    overbruggingsobject_materiaal VARCHAR(255),
    referentie_zwaarste_voertuig INTEGER
);

CREATE TABLE paal (
    beheerobject_id INTEGER PRIMARY KEY,
    botsklasse VARCHAR(255),
    botsvriendelijk BOOLEAN,
    jaar_onderhoud_uitgevoerd INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    masttopdiameter INTEGER,
    materiaal VARCHAR(255),
    oppervlaktebehandeling VARCHAR(255),
    soort_paal VARCHAR(255),
    typenummer TEXT
);

CREATE TABLE paalconstructie (
    beheerobject_id INTEGER PRIMARY KEY,
    barcode TEXT,
    breedte INTEGER,
    diameter INTEGER,
    hoogte INTEGER,
    lengte INTEGER,
    modelnaam VARCHAR(255),
    productiejaar INTEGER,
    verfoppervlakte INTEGER,
    verplaatsbaar BOOLEAN,
    voetconstructie VARCHAR(255),
    vorm VARCHAR(255)
);

CREATE TABLE put (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    diameter INTEGER,
    hoogte INTEGER,
    is_verbonden_met_put_id INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    materiaal VARCHAR(255),
    modelnaam VARCHAR(255),
    oppervlakte INTEGER,
    productiejaar INTEGER,
    soort_put VARCHAR(255),
    verdekte_put BOOLEAN,
    verdiepte_put BOOLEAN,
    vorm VARCHAR(255),
    wanddikte INTEGER,
    zettingsgevoeligheid VARCHAR(255)
);

CREATE TABLE scheiding (
    beheerobject_id INTEGER PRIMARY KEY,
    bouwjaar INTEGER,
    breedte INTEGER,
    hoogte INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    oppervlakte INTEGER,
    productiejaar INTEGER,
    scheiding_materiaal VARCHAR(255),
    soort_scheiding VARCHAR(255),
    verfoppervlakte INTEGER
);

CREATE TABLE terreindeel (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    cultuurhistorisch_waardevol VARCHAR(255),
    herplantplicht BOOLEAN,
    oppervlakte INTEGER,
    optalud BOOLEAN,
    percentage_loofbos INTEGER,
    terreindeel_soortnaam VARCHAR(255),
    type VARCHAR(255),
    type_bewerking VARCHAR(255),
    type_plus VARCHAR(255),
    type_plus2 VARCHAR(100)
);

CREATE TABLE tunnelobject (
    beheerobject_id INTEGER PRIMARY KEY,
    aanleghoogte INTEGER,
    aantal_tunnelbuizen INTEGER,
    breedte INTEGER,
    doorrijbreedte INTEGER,
    doorrijhoogte INTEGER,
    hoogte INTEGER,
    jaar_conserveren INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    lengte INTEGER,
    leverancier VARCHAR(255),
    objectnaam VARCHAR(255),
    objectnummer VARCHAR(20),
    oppervlakte INTEGER,
    tunnelobject_materiaal VARCHAR(255)
);

CREATE TABLE vegetatieobject (
    beheerobject_id INTEGER PRIMARY KEY,
    bereikbaarheid_gedetailleerd VARCHAR(255),
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    reëel_object_id INTEGER,
    soortnaam VARCHAR(255),
    soort_vegetatieobject VARCHAR(255),
    type_standplaats_plus VARCHAR(255)
);

CREATE TABLE verhardingsobject (
    beheerobject_id INTEGER PRIMARY KEY,
    aanleghoogte INTEGER,
    aan_of_vrijliggend VARCHAR(255),
    aantal_deklagen INTEGER,
    aantal_onderlagen INTEGER,
    aantal_tussenlagen INTEGER,
    afmeting VARCHAR(255),
    belasting VARCHAR(255),
    bergend_vermogen INTEGER,
    bgt_fysiek_voorkomen VARCHAR(80),
    breedte INTEGER,
    dikte_constructie INTEGER,
    draagkrachtig BOOLEAN,
    formaat VARCHAR(255),
    fysiek_voorkomen_im_geo VARCHAR(80),
    geluidsreducerend BOOLEAN,
    jaar_conserveren INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    jaar_praktisch_einde INTEGER,
    kleur VARCHAR(255),
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    lengte_kunstgras VARCHAR(255),
    lengte_voegen INTEGER,
    levensduur INTEGER,
    materiaal VARCHAR(255),
    maximale_valhoogte INTEGER,
    modaliteit VARCHAR(255),
    omtrek INTEGER,
    ondergrondcode VARCHAR(10),
    oppervlakte INTEGER,
    optalud BOOLEAN,
    plaatsorientatie VARCHAR(255),
    prijs_aanschaf DECIMAL(10,2),
    soort_voeg VARCHAR(255),
    toelichting_gemengde_bestrating VARCHAR(255),
    type VARCHAR(255),
    type_constructie VARCHAR(255),
    type_fundering VARCHAR(255),
    type_plus VARCHAR(255),
    type_plus2 VARCHAR(100),
    type_rijstrook VARCHAR(40),
    type_voeg VARCHAR(255),
    type_voegvulling VARCHAR(255),
    vegen VARCHAR(255),
    verhardingsobject_constructielaag VARCHAR(200),
    verhardingsobject_rand VARCHAR(30),
    verhoogde_ligging BOOLEAN,
    vulmateriaal_kunstgras VARCHAR(255),
    waterdoorlatendheid VARCHAR(255),
    wegcategorie_dv VARCHAR(255),
    wegcategorie_dv_plus VARCHAR(255),
    wegnummer VARCHAR(20),
    wegtype_bestaand VARCHAR(255),
    wegvaknummer VARCHAR(20)
);

CREATE TABLE verlichtingsobject (
    beheerobject_id INTEGER PRIMARY KEY
);

CREATE TABLE waterinrichtingsobject (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    hoogte INTEGER,
    jaar_conserveren INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    materiaal VARCHAR(255),
    modelnaam VARCHAR(255),
    oppervlakte INTEGER,
    productiejaar INTEGER,
    soort_waterinrichtingsobject VARCHAR(255)
);

CREATE TABLE waterobject (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    folie BOOLEAN,
    hoogte INTEGER,
    infiltrerend_oppervlak INTEGER,
    infiltrerend_vermogen INTEGER,
    lengte INTEGER,
    oppervlakte INTEGER,
    porositeit INTEGER,
    streefdiepte INTEGER,
    type VARCHAR(255),
    type_plus VARCHAR(255),
    type_plus2 VARCHAR(100),
    type_vaarwater VARCHAR(255),
    type_waterplant VARCHAR(255),
    uitstroomniveau INTEGER,
    vaarwegtraject VARCHAR(50),
    vorm VARCHAR(255),
    waternaam VARCHAR(100),
    waterpeil INTEGER,
    waterpeil_winter INTEGER,
    waterpeil_zomer INTEGER,
    waterplanten BOOLEAN
);

CREATE TABLE weginrichtingsobject (
    beheerobject_id INTEGER PRIMARY KEY,
    breedte INTEGER,
    hoogte INTEGER,
    jaar_conserveren INTEGER,
    jaar_onderhoud_uitgevoerd INTEGER,
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    lengte INTEGER,
    materiaal VARCHAR(255),
    modelnaam VARCHAR(255),
    oppervlakte INTEGER,
    productiejaar INTEGER,
    soort_weginrichtingsobject VARCHAR(255)
);

CREATE TABLE meubilair (
    beheerobject_id INTEGER PRIMARY KEY,
    bouwjaar INTEGER,
    datum_aanschaf DATE,
    diameter INTEGER,
    fabrikant VARCHAR(255),
    installateur VARCHAR(255),
    jaar_onderhoud_uitgevoerd INTEGER,
    jaar_praktisch_einde INTEGER,
    kleur VARCHAR(255),
    kwaliteitsniveau_actueel VARCHAR(2),
    kwaliteitsniveau_gewenst VARCHAR(255),
    leverancier VARCHAR(255),
    meubilair_materiaal VARCHAR(255),
    model VARCHAR(50),
    prijs_aanschaf DECIMAL(10,2),
    staat_op_geo_object_id INTEGER,
    type_fundering VARCHAR(255),
    type_plaat BOOLEAN
);

CREATE TABLE kp_plcnstrct_brd (
    kp_plcnstrct_brd_id INTEGER PRIMARY KEY,
    paalconstructie_id INTEGER,
    bord_id INTEGER
);

ALTER TABLE bak ADD CONSTRAINT fk_bak_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE bord ADD CONSTRAINT fk_bord_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE bouwwerk ADD CONSTRAINT fk_bouwwerk_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE functioneel_gebied ADD CONSTRAINT fk_functioneel_gebied_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE groenobject ADD CONSTRAINT fk_groenobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE installatie ADD CONSTRAINT fk_installatie_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE kast ADD CONSTRAINT fk_kast_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE kunstwerk ADD CONSTRAINT fk_kunstwerk_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE leiding ADD CONSTRAINT fk_leiding_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE leidingelement ADD CONSTRAINT fk_leidingelement_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE mast ADD CONSTRAINT fk_mast_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE meubilair ADD CONSTRAINT fk_meubilair_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE overbrugging ADD CONSTRAINT fk_overbrugging_gen_kunstwerk FOREIGN KEY (beheerobject_id) REFERENCES kunstwerk (beheerobject_id);
-- Generalization to kunstwerk

ALTER TABLE paal ADD CONSTRAINT fk_paal_gen_paalconstructie FOREIGN KEY (beheerobject_id) REFERENCES paalconstructie (beheerobject_id);
-- Generalization to paalconstructie

ALTER TABLE put ADD CONSTRAINT fk_put_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE scheiding ADD CONSTRAINT fk_scheiding_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE terreindeel ADD CONSTRAINT fk_terreindeel_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE tunnelobject ADD CONSTRAINT fk_tunnelobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE vegetatieobject ADD CONSTRAINT fk_vegetatieobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE verhardingsobject ADD CONSTRAINT fk_verhardingsobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE verlichtingsobject ADD CONSTRAINT fk_verlichtingsobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE waterinrichtingsobject ADD CONSTRAINT fk_waterinrichtingsobject_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE waterobject ADD CONSTRAINT fk_waterobject_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE weginrichtingsobject ADD CONSTRAINT fk_weginrichtingsobject_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE constructie ADD CONSTRAINT fk_constructie_gen_geo_object FOREIGN KEY (beheerobject_id) REFERENCES geo_object (beheerobject_id);
-- Generalization to geo_object

ALTER TABLE geo_object ADD CONSTRAINT fk_geo_object_gen_beheerobject FOREIGN KEY (beheerobject_id) REFERENCES beheerobject (beheerobject_id);
-- Generalization to beheerobject

ALTER TABLE paalconstructie ADD CONSTRAINT fk_paalconstructie_gen_constructie FOREIGN KEY (beheerobject_id) REFERENCES constructie (beheerobject_id);
-- Generalization to constructie

ALTER TABLE kp_plcnstrct_brd ADD CONSTRAINT fk_kp_plcnstrct_brd_1 FOREIGN KEY (paalconstructie_id) REFERENCES paalconstructie (beheerobject_id);
-- paalconstructie (many-to-many junction, Connector_ID: 13176)

ALTER TABLE kp_plcnstrct_brd ADD CONSTRAINT fk_kp_plcnstrct_brd_2 FOREIGN KEY (bord_id) REFERENCES bord (beheerobject_id);
-- bord (many-to-many junction, Connector_ID: 13176)

ALTER TABLE im_geo_object ADD CONSTRAINT fk_im_geo_object_verwijst_naar FOREIGN KEY (verwijst_naar_beheerobject_id) REFERENCES beheerobject (beheerobject_id);
-- verwijst_naar (1 to 0..1, Connector_ID: 11593)

ALTER TABLE constructie ADD CONSTRAINT fk_constructie_reëel_object FOREIGN KEY (reëel_object_id) REFERENCES reëel_object (reëel_object_id);
-- unnamed (None to None, Connector_ID: 12435)

ALTER TABLE groenobject ADD CONSTRAINT fk_groenobject_reëel_object FOREIGN KEY (reëel_object_id) REFERENCES reëel_object (reëel_object_id);
-- unnamed (None to None, Connector_ID: 12534)

ALTER TABLE vegetatieobject ADD CONSTRAINT fk_vegetatieobject_reëel_object FOREIGN KEY (reëel_object_id) REFERENCES reëel_object (reëel_object_id);
-- unnamed (None to None, Connector_ID: 12839)

ALTER TABLE installatie ADD CONSTRAINT fk_installatie_is_verbonden_met FOREIGN KEY (is_verbonden_met_installatie_id) REFERENCES installatie (beheerobject_id);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13104)

ALTER TABLE put ADD CONSTRAINT fk_put_is_verbonden_met FOREIGN KEY (is_verbonden_met_put_id) REFERENCES put (beheerobject_id);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13198)

ALTER TABLE meubilair ADD CONSTRAINT fk_meubilair_staat_op FOREIGN KEY (staat_op_geo_object_id) REFERENCES geo_object (beheerobject_id);
-- staat_op (0..* to 0..1, Connector_ID: 13375)

