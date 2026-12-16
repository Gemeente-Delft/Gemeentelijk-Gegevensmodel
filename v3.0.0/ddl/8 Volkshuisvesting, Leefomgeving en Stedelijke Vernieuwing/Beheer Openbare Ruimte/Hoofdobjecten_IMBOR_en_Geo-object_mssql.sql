CREATE TABLE [beheerobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [aangemaakt_door] NVARCHAR(200),
    [begin_garantieperiode] DATE,
    [beheergebied] NVARCHAR(255),
    [beheerobject_memo] NVARCHAR(MAX),
    [beschermde_flora_en_fauna] BIT,
    [buurt] NVARCHAR(80),
    [datum_mutatie] DATE,
    [datum_oplevering] DATE,
    [datum_publicatie_lv] DATE,
    [datum_verwijdering] DATE,
    [einde_garantieperiode] DATE,
    [gebiedstype] NVARCHAR(255),
    [gemeente] NVARCHAR(80),
    [gewijzigd_door] NVARCHAR(200),
    [grondsoort] NVARCHAR(255),
    [grondsoort_plus] NVARCHAR(255),
    [object_begin_tijd] DATETIME2,
    [object_eindtijd] DATETIME2,
    [onderhoudsplichtige] NVARCHAR(255),
    [openbare_ruimte] NVARCHAR(80),
    [postcode] NVARCHAR(6),
    [stadsdeel] NVARCHAR(80),
    [theoretisch_eindejaar] INT,
    [tijdstip_registratie] DATETIME2,
    [type_beheerder] NVARCHAR(255),
    [type_beheerder_plus] NVARCHAR(255),
    [type_eigenaar] NVARCHAR(255),
    [type_eigenaar_plus] NVARCHAR(255),
    [type_ligging] NVARCHAR(255),
    [waterschap] NVARCHAR(80),
    [wijk] NVARCHAR(80),
    [woonplaats] NVARCHAR(80),
    [zettingsgevoeligheid] NVARCHAR(255),
    [zettingsgevoeligheid_plus] NVARCHAR(255)
);

CREATE TABLE [reëel_object] (
    [reëel_object_id] INT PRIMARY KEY,
    [beheerafspraak] NVARCHAR(255),
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(20)
);

CREATE TABLE [bak] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [gewicht_leeg] INT,
    [gewicht_vol] INT,
    [hoogte] INT,
    [inhoud] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [materiaal] NVARCHAR(255),
    [modelnaam] NVARCHAR(255),
    [oppervlakte] INT,
    [productiejaar] INT,
    [serienummer] NVARCHAR(MAX),
    [soort_bak] NVARCHAR(255),
    [transponder] NVARCHAR(MAX),
    [transponderlocatie] NVARCHAR(MAX),
    [verplaatsbaar] BIT,
    [vorm] NVARCHAR(255)
);

CREATE TABLE [bord] (
    [beheerobject_id] INT PRIMARY KEY,
    [afstand_tussen_drager_en_maaiveld] INT,
    [bordopbouw] NVARCHAR(255),
    [breedte] INT,
    [diameter] INT,
    [dikte] INT,
    [hoogte] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [materiaal] NVARCHAR(255),
    [oriëntatierichting] INT,
    [productiejaar] INT,
    [soort_bord] NVARCHAR(255),
    [tijdelijk] BIT,
    [type_bevestiging] NVARCHAR(255),
    [type_uitvoering] NVARCHAR(255),
    [vervangingsdatum] DATE,
    [vorm] NVARCHAR(255)
);

CREATE TABLE [bouwwerk] (
    [beheerobject_id] INT PRIMARY KEY,
    [bouwjaar] INT,
    [bouwwerk_materiaal] NVARCHAR(255),
    [breedte] INT,
    [hoogte] INT,
    [inhoud] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [oppervlakte] INT,
    [soort_bouwwerk] NVARCHAR(255),
    [vorm] NVARCHAR(255),
    [zettingsgevoeligheid] NVARCHAR(255)
);

CREATE TABLE [constructie] (
    [beheerobject_id] INT PRIMARY KEY,
    [aanleghoogte] INT,
    [primaire_kleur] NVARCHAR(255),
    [reëel_object_id] INT,
    [type_conservering] NVARCHAR(255)
);

CREATE TABLE [functioneel_gebied] (
    [beheerobject_id] INT PRIMARY KEY,
    [functioneel_gebied_code] NVARCHAR(20),
    [functioneel_gebied_naam] NVARCHAR(80)
);

CREATE TABLE [geo_object] (
    [beheerobject_id] INT PRIMARY KEY,
    [geometrie] GEOMETRY,
    [identificatie_geovoorziening] NVARCHAR(36),
    [locatieaanduiding] NVARCHAR(MAX),
    [relatieve_hoogteligging] INT,
    [status] NVARCHAR(255)
);

CREATE TABLE [groenobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [bereikbaarheid_gedetailleerd] NVARCHAR(255),
    [bewerkingspercentage] INT,
    [bollen] BIT,
    [breedte] INT,
    [bvc] BIT,
    [controlefrequentie] NVARCHAR(255),
    [ecologisch_beheer] BIT,
    [groenstructuur] NVARCHAR(255),
    [knipfrequentie] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [maaifrequentie] INT,
    [omtrek] INT,
    [onderhoudsregime] NVARCHAR(255),
    [oppervlakte] INT,
    [op_talud] BIT,
    [reëel_object_id] INT,
    [soortnaam] NVARCHAR(255),
    [soort_groenobject] NVARCHAR(255),
    [type_plus2] NVARCHAR(100),
    [type_beplanting] NVARCHAR(255),
    [veiligheidsklasse_boom] NVARCHAR(255),
    [werkelijke_oppervlakte] INT
);

CREATE TABLE [im_geo_object] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [geometrie_soort] NVARCHAR(40),
    [identificatie] NVARCHAR(255),
    [verwijst_naar_beheerobject_id] INT
);

CREATE TABLE [installatie] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [ean_code] NVARCHAR(MAX),
    [hoogte] INT,
    [inbelgegevens] NVARCHAR(MAX),
    [is_verbonden_met_installatie_id] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [modelnaam] NVARCHAR(255),
    [productiejaar] INT,
    [serienummer] NVARCHAR(50),
    [soort_installatie] NVARCHAR(255),
    [verplaatsbaar] BIT,
    [voltage] INT
);

CREATE TABLE [kast] (
    [beheerobject_id] INT PRIMARY KEY,
    [aantal_deuren] INT,
    [aantal_sloten] INT,
    [bag_code] NVARCHAR(36),
    [boven_of_ondergronds] NVARCHAR(255),
    [breedte] INT,
    [deurindeling] NVARCHAR(MAX),
    [ean_code] NVARCHAR(MAX),
    [hoogte] INT,
    [inbelgegevens] NVARCHAR(MAX),
    [jaar_onderhoud_uitgevoerd] INT,
    [kastinrichting] NVARCHAR(MAX),
    [laptopaansluiting] BIT,
    [lengte] INT,
    [mag_beplakt_worden] BIT,
    [meternummer] INT,
    [modelnaam] NVARCHAR(255),
    [oppervlaktebehandeling] NVARCHAR(255),
    [positie_deur] NVARCHAR(MAX),
    [productiejaar] INT,
    [richtingen] NVARCHAR(255),
    [serienummer] NVARCHAR(MAX),
    [sleutelnummer] NVARCHAR(MAX),
    [soort_kast] NVARCHAR(255),
    [telecomadres] NVARCHAR(36),
    [type_afwerking] NVARCHAR(255),
    [type_slot] NVARCHAR(255),
    [verfoppervlakte] INT
);

CREATE TABLE [kunstwerk] (
    [beheerobject_id] INT PRIMARY KEY,
    [anti_graffiti_voorziening] BIT,
    [bereikbaarheid_gedetailleerd] NVARCHAR(255),
    [bouwjaar] INT,
    [breedte] INT,
    [constructietype] NVARCHAR(255),
    [dikte] INT,
    [gewicht] INT,
    [hoogte] INT,
    [jaar_conserveren] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [jaar_vervanging] INT,
    [kilometrering_einde] INT,
    [kunstwerk_materiaal] NVARCHAR(255),
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [minimum_conditiescore] INT,
    [monument] BIT,
    [monumentnummer] NVARCHAR(MAX),
    [onderhoudsregime] NVARCHAR(255),
    [oppervlakte] INT,
    [oppervlaktebehandeling] NVARCHAR(255),
    [oriëntatie] NVARCHAR(255),
    [soort_kunstwerk] NVARCHAR(255),
    [type_monument] NVARCHAR(255),
    [vorm] NVARCHAR(255),
    [zettingsgevoeligheid] NVARCHAR(255)
);

CREATE TABLE [leiding] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [diameter] INT,
    [geo_nauwkeurigheid_xy] INT,
    [hoogte] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [materiaal] NVARCHAR(255),
    [modelnaam] NVARCHAR(255),
    [ontgravingsmethode] NVARCHAR(255),
    [productiejaar] INT,
    [thema_imkl] NVARCHAR(255)
);

CREATE TABLE [leidingelement] (
    [beheerobject_id] INT PRIMARY KEY,
    [afwijkende_dieptelegging] INT,
    [diepte] INT,
    [geo_nauwkeurigheid_xy] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [leverancier] NVARCHAR(255),
    [thema_imkl] NVARCHAR(255)
);

CREATE TABLE [mast] (
    [beheerobject_id] INT PRIMARY KEY,
    [anti_graffiti_voorziening] BIT,
    [breedte] INT,
    [hoogte] INT,
    [indicatie_open] BIT,
    [lengte] INT,
    [maaiveldhoogte] INT,
    [oppervlakte] INT,
    [productiejaar] INT,
    [soort_mast] NVARCHAR(255),
    [verfoppervlakte] INT
);

CREATE TABLE [overbrugging] (
    [beheerobject_id] INT PRIMARY KEY,
    [aantal_overspanningen] INT,
    [draagvermogen] INT,
    [maximaal_toelaatbaar_voertuiggewicht] INT,
    [maximale_asbelasting] INT,
    [maximale_overspanning] INT,
    [modaliteit] NVARCHAR(255),
    [overbruggingsobject_materiaal] NVARCHAR(255),
    [referentie_zwaarste_voertuig] INT
);

CREATE TABLE [paal] (
    [beheerobject_id] INT PRIMARY KEY,
    [botsklasse] NVARCHAR(255),
    [botsvriendelijk] BIT,
    [jaar_onderhoud_uitgevoerd] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [masttopdiameter] INT,
    [materiaal] NVARCHAR(255),
    [oppervlaktebehandeling] NVARCHAR(255),
    [soort_paal] NVARCHAR(255),
    [typenummer] NVARCHAR(MAX)
);

CREATE TABLE [paalconstructie] (
    [beheerobject_id] INT PRIMARY KEY,
    [barcode] NVARCHAR(MAX),
    [breedte] INT,
    [diameter] INT,
    [hoogte] INT,
    [lengte] INT,
    [modelnaam] NVARCHAR(255),
    [productiejaar] INT,
    [verfoppervlakte] INT,
    [verplaatsbaar] BIT,
    [voetconstructie] NVARCHAR(255),
    [vorm] NVARCHAR(255)
);

CREATE TABLE [put] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [diameter] INT,
    [hoogte] INT,
    [is_verbonden_met_put_id] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [materiaal] NVARCHAR(255),
    [modelnaam] NVARCHAR(255),
    [oppervlakte] INT,
    [productiejaar] INT,
    [soort_put] NVARCHAR(255),
    [verdekte_put] BIT,
    [verdiepte_put] BIT,
    [vorm] NVARCHAR(255),
    [wanddikte] INT,
    [zettingsgevoeligheid] NVARCHAR(255)
);

CREATE TABLE [scheiding] (
    [beheerobject_id] INT PRIMARY KEY,
    [bouwjaar] INT,
    [breedte] INT,
    [hoogte] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [oppervlakte] INT,
    [productiejaar] INT,
    [scheiding_materiaal] NVARCHAR(255),
    [soort_scheiding] NVARCHAR(255),
    [verfoppervlakte] INT
);

CREATE TABLE [terreindeel] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [cultuurhistorisch_waardevol] NVARCHAR(255),
    [herplantplicht] BIT,
    [oppervlakte] INT,
    [optalud] BIT,
    [percentage_loofbos] INT,
    [terreindeel_soortnaam] NVARCHAR(255),
    [type] NVARCHAR(255),
    [type_bewerking] NVARCHAR(255),
    [type_plus] NVARCHAR(255),
    [type_plus2] NVARCHAR(100)
);

CREATE TABLE [tunnelobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [aanleghoogte] INT,
    [aantal_tunnelbuizen] INT,
    [breedte] INT,
    [doorrijbreedte] INT,
    [doorrijhoogte] INT,
    [hoogte] INT,
    [jaar_conserveren] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [lengte] INT,
    [leverancier] NVARCHAR(255),
    [objectnaam] NVARCHAR(255),
    [objectnummer] NVARCHAR(20),
    [oppervlakte] INT,
    [tunnelobject_materiaal] NVARCHAR(255)
);

CREATE TABLE [vegetatieobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [bereikbaarheid_gedetailleerd] NVARCHAR(255),
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [reëel_object_id] INT,
    [soortnaam] NVARCHAR(255),
    [soort_vegetatieobject] NVARCHAR(255),
    [type_standplaats_plus] NVARCHAR(255)
);

CREATE TABLE [verhardingsobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [aanleghoogte] INT,
    [aan_of_vrijliggend] NVARCHAR(255),
    [aantal_deklagen] INT,
    [aantal_onderlagen] INT,
    [aantal_tussenlagen] INT,
    [afmeting] NVARCHAR(255),
    [belasting] NVARCHAR(255),
    [bergend_vermogen] INT,
    [bgt_fysiek_voorkomen] NVARCHAR(80),
    [breedte] INT,
    [dikte_constructie] INT,
    [draagkrachtig] BIT,
    [formaat] NVARCHAR(255),
    [fysiek_voorkomen_im_geo] NVARCHAR(80),
    [geluidsreducerend] BIT,
    [jaar_conserveren] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [jaar_praktisch_einde] INT,
    [kleur] NVARCHAR(255),
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [lengte_kunstgras] NVARCHAR(255),
    [lengte_voegen] INT,
    [levensduur] INT,
    [materiaal] NVARCHAR(255),
    [maximale_valhoogte] INT,
    [modaliteit] NVARCHAR(255),
    [omtrek] INT,
    [ondergrondcode] NVARCHAR(10),
    [oppervlakte] INT,
    [optalud] BIT,
    [plaatsorientatie] NVARCHAR(255),
    [prijs_aanschaf] DECIMAL(10,2),
    [soort_voeg] NVARCHAR(255),
    [toelichting_gemengde_bestrating] NVARCHAR(255),
    [type] NVARCHAR(255),
    [type_constructie] NVARCHAR(255),
    [type_fundering] NVARCHAR(255),
    [type_plus] NVARCHAR(255),
    [type_plus2] NVARCHAR(100),
    [type_rijstrook] NVARCHAR(40),
    [type_voeg] NVARCHAR(255),
    [type_voegvulling] NVARCHAR(255),
    [vegen] NVARCHAR(255),
    [verhardingsobject_constructielaag] NVARCHAR(200),
    [verhardingsobject_rand] NVARCHAR(30),
    [verhoogde_ligging] BIT,
    [vulmateriaal_kunstgras] NVARCHAR(255),
    [waterdoorlatendheid] NVARCHAR(255),
    [wegcategorie_dv] NVARCHAR(255),
    [wegcategorie_dv_plus] NVARCHAR(255),
    [wegnummer] NVARCHAR(20),
    [wegtype_bestaand] NVARCHAR(255),
    [wegvaknummer] NVARCHAR(20)
);

CREATE TABLE [verlichtingsobject] (
    [beheerobject_id] INT PRIMARY KEY
);

CREATE TABLE [waterinrichtingsobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [hoogte] INT,
    [jaar_conserveren] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [materiaal] NVARCHAR(255),
    [modelnaam] NVARCHAR(255),
    [oppervlakte] INT,
    [productiejaar] INT,
    [soort_waterinrichtingsobject] NVARCHAR(255)
);

CREATE TABLE [waterobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [folie] BIT,
    [hoogte] INT,
    [infiltrerend_oppervlak] INT,
    [infiltrerend_vermogen] INT,
    [lengte] INT,
    [oppervlakte] INT,
    [porositeit] INT,
    [streefdiepte] INT,
    [type] NVARCHAR(255),
    [type_plus] NVARCHAR(255),
    [type_plus2] NVARCHAR(100),
    [type_vaarwater] NVARCHAR(255),
    [type_waterplant] NVARCHAR(255),
    [uitstroomniveau] INT,
    [vaarwegtraject] NVARCHAR(50),
    [vorm] NVARCHAR(255),
    [waternaam] NVARCHAR(100),
    [waterpeil] INT,
    [waterpeil_winter] INT,
    [waterpeil_zomer] INT,
    [waterplanten] BIT
);

CREATE TABLE [weginrichtingsobject] (
    [beheerobject_id] INT PRIMARY KEY,
    [breedte] INT,
    [hoogte] INT,
    [jaar_conserveren] INT,
    [jaar_onderhoud_uitgevoerd] INT,
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [lengte] INT,
    [materiaal] NVARCHAR(255),
    [modelnaam] NVARCHAR(255),
    [oppervlakte] INT,
    [productiejaar] INT,
    [soort_weginrichtingsobject] NVARCHAR(255)
);

CREATE TABLE [meubilair] (
    [beheerobject_id] INT PRIMARY KEY,
    [bouwjaar] INT,
    [datum_aanschaf] DATE,
    [diameter] INT,
    [fabrikant] NVARCHAR(255),
    [installateur] NVARCHAR(255),
    [jaar_onderhoud_uitgevoerd] INT,
    [jaar_praktisch_einde] INT,
    [kleur] NVARCHAR(255),
    [kwaliteitsniveau_actueel] NVARCHAR(2),
    [kwaliteitsniveau_gewenst] NVARCHAR(255),
    [leverancier] NVARCHAR(255),
    [meubilair_materiaal] NVARCHAR(255),
    [model] NVARCHAR(50),
    [prijs_aanschaf] DECIMAL(10,2),
    [staat_op_geo_object_id] INT,
    [type_fundering] NVARCHAR(255),
    [type_plaat] BIT
);

CREATE TABLE [kp_plcnstrct_brd] (
    [kp_plcnstrct_brd_id] INT PRIMARY KEY,
    [paalconstructie_id] INT,
    [bord_id] INT
);

ALTER TABLE [bak] ADD CONSTRAINT fk_bak_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [bord] ADD CONSTRAINT fk_bord_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [bouwwerk] ADD CONSTRAINT fk_bouwwerk_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [functioneel_gebied] ADD CONSTRAINT fk_functioneel_gebied_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [groenobject] ADD CONSTRAINT fk_groenobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [installatie] ADD CONSTRAINT fk_installatie_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [kast] ADD CONSTRAINT fk_kast_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [kunstwerk] ADD CONSTRAINT fk_kunstwerk_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [leiding] ADD CONSTRAINT fk_leiding_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [leidingelement] ADD CONSTRAINT fk_leidingelement_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [mast] ADD CONSTRAINT fk_mast_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [meubilair] ADD CONSTRAINT fk_meubilair_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [overbrugging] ADD CONSTRAINT fk_overbrugging_gen_kunstwerk FOREIGN KEY ([beheerobject_id]) REFERENCES [kunstwerk] ([beheerobject_id]);
-- Generalization to kunstwerk

ALTER TABLE [paal] ADD CONSTRAINT fk_paal_gen_paalconstructie FOREIGN KEY ([beheerobject_id]) REFERENCES [paalconstructie] ([beheerobject_id]);
-- Generalization to paalconstructie

ALTER TABLE [put] ADD CONSTRAINT fk_put_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [scheiding] ADD CONSTRAINT fk_scheiding_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [terreindeel] ADD CONSTRAINT fk_terreindeel_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [tunnelobject] ADD CONSTRAINT fk_tunnelobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [vegetatieobject] ADD CONSTRAINT fk_vegetatieobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [verhardingsobject] ADD CONSTRAINT fk_verhardingsobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [verlichtingsobject] ADD CONSTRAINT fk_verlichtingsobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [waterinrichtingsobject] ADD CONSTRAINT fk_waterinrichtingsobject_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [waterobject] ADD CONSTRAINT fk_waterobject_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [weginrichtingsobject] ADD CONSTRAINT fk_weginrichtingsobject_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [constructie] ADD CONSTRAINT fk_constructie_gen_geo_object FOREIGN KEY ([beheerobject_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- Generalization to geo_object

ALTER TABLE [geo_object] ADD CONSTRAINT fk_geo_object_gen_beheerobject FOREIGN KEY ([beheerobject_id]) REFERENCES [beheerobject] ([beheerobject_id]);
-- Generalization to beheerobject

ALTER TABLE [paalconstructie] ADD CONSTRAINT fk_paalconstructie_gen_constructie FOREIGN KEY ([beheerobject_id]) REFERENCES [constructie] ([beheerobject_id]);
-- Generalization to constructie

ALTER TABLE [kp_plcnstrct_brd] ADD CONSTRAINT fk_kp_plcnstrct_brd_1 FOREIGN KEY ([paalconstructie_id]) REFERENCES [paalconstructie] ([beheerobject_id]);
-- paalconstructie (many-to-many junction, Connector_ID: 13176)

ALTER TABLE [kp_plcnstrct_brd] ADD CONSTRAINT fk_kp_plcnstrct_brd_2 FOREIGN KEY ([bord_id]) REFERENCES [bord] ([beheerobject_id]);
-- bord (many-to-many junction, Connector_ID: 13176)

ALTER TABLE [im_geo_object] ADD CONSTRAINT fk_im_geo_object_verwijst_naar FOREIGN KEY ([verwijst_naar_beheerobject_id]) REFERENCES [beheerobject] ([beheerobject_id]);
-- verwijst_naar (1 to 0..1, Connector_ID: 11593)

ALTER TABLE [constructie] ADD CONSTRAINT fk_constructie_reëel_object FOREIGN KEY ([reëel_object_id]) REFERENCES [reëel_object] ([reëel_object_id]);
-- unnamed (None to None, Connector_ID: 12435)

ALTER TABLE [groenobject] ADD CONSTRAINT fk_groenobject_reëel_object FOREIGN KEY ([reëel_object_id]) REFERENCES [reëel_object] ([reëel_object_id]);
-- unnamed (None to None, Connector_ID: 12534)

ALTER TABLE [vegetatieobject] ADD CONSTRAINT fk_vegetatieobject_reëel_object FOREIGN KEY ([reëel_object_id]) REFERENCES [reëel_object] ([reëel_object_id]);
-- unnamed (None to None, Connector_ID: 12839)

ALTER TABLE [installatie] ADD CONSTRAINT fk_installatie_is_verbonden_met FOREIGN KEY ([is_verbonden_met_installatie_id]) REFERENCES [installatie] ([beheerobject_id]);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13104)

ALTER TABLE [put] ADD CONSTRAINT fk_put_is_verbonden_met FOREIGN KEY ([is_verbonden_met_put_id]) REFERENCES [put] ([beheerobject_id]);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13198)

ALTER TABLE [meubilair] ADD CONSTRAINT fk_meubilair_staat_op FOREIGN KEY ([staat_op_geo_object_id]) REFERENCES [geo_object] ([beheerobject_id]);
-- staat_op (0..* to 0..1, Connector_ID: 13375)

