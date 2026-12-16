CREATE TABLE `beheerobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `aangemaakt_door` VARCHAR(200),
    `begin_garantieperiode` DATE,
    `beheergebied` VARCHAR(255),
    `beheerobject_memo` TEXT,
    `beschermde_flora_en_fauna` BOOLEAN,
    `buurt` VARCHAR(80),
    `datum_mutatie` DATE,
    `datum_oplevering` DATE,
    `datum_publicatie_lv` DATE,
    `datum_verwijdering` DATE,
    `einde_garantieperiode` DATE,
    `gebiedstype` VARCHAR(255),
    `gemeente` VARCHAR(80),
    `gewijzigd_door` VARCHAR(200),
    `grondsoort` VARCHAR(255),
    `grondsoort_plus` VARCHAR(255),
    `object_begin_tijd` DATETIME,
    `object_eindtijd` DATETIME,
    `onderhoudsplichtige` VARCHAR(255),
    `openbare_ruimte` VARCHAR(80),
    `postcode` VARCHAR(6),
    `stadsdeel` VARCHAR(80),
    `theoretisch_eindejaar` INT,
    `tijdstip_registratie` DATETIME,
    `type_beheerder` VARCHAR(255),
    `type_beheerder_plus` VARCHAR(255),
    `type_eigenaar` VARCHAR(255),
    `type_eigenaar_plus` VARCHAR(255),
    `type_ligging` VARCHAR(255),
    `waterschap` VARCHAR(80),
    `wijk` VARCHAR(80),
    `woonplaats` VARCHAR(80),
    `zettingsgevoeligheid` VARCHAR(255),
    `zettingsgevoeligheid_plus` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `reëel_object` (
    `reëel_object_id` INT PRIMARY KEY,
    `beheerafspraak` VARCHAR(255),
    `naam` VARCHAR(200),
    `nummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `bak` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `gewicht_leeg` INT,
    `gewicht_vol` INT,
    `hoogte` INT,
    `inhoud` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `materiaal` VARCHAR(255),
    `modelnaam` VARCHAR(255),
    `oppervlakte` INT,
    `productiejaar` INT,
    `serienummer` TEXT,
    `soort_bak` VARCHAR(255),
    `transponder` TEXT,
    `transponderlocatie` TEXT,
    `verplaatsbaar` BOOLEAN,
    `vorm` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `bord` (
    `beheerobject_id` INT PRIMARY KEY,
    `afstand_tussen_drager_en_maaiveld` INT,
    `bordopbouw` VARCHAR(255),
    `breedte` INT,
    `diameter` INT,
    `dikte` INT,
    `hoogte` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `materiaal` VARCHAR(255),
    `oriëntatierichting` INT,
    `productiejaar` INT,
    `soort_bord` VARCHAR(255),
    `tijdelijk` BOOLEAN,
    `type_bevestiging` VARCHAR(255),
    `type_uitvoering` VARCHAR(255),
    `vervangingsdatum` DATE,
    `vorm` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `bouwwerk` (
    `beheerobject_id` INT PRIMARY KEY,
    `bouwjaar` INT,
    `bouwwerk_materiaal` VARCHAR(255),
    `breedte` INT,
    `hoogte` INT,
    `inhoud` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `oppervlakte` INT,
    `soort_bouwwerk` VARCHAR(255),
    `vorm` VARCHAR(255),
    `zettingsgevoeligheid` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `constructie` (
    `beheerobject_id` INT PRIMARY KEY,
    `aanleghoogte` INT,
    `primaire_kleur` VARCHAR(255),
    `reëel_object_id` INT,
    `type_conservering` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `functioneel_gebied` (
    `beheerobject_id` INT PRIMARY KEY,
    `functioneel_gebied_code` VARCHAR(20),
    `functioneel_gebied_naam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `geo_object` (
    `beheerobject_id` INT PRIMARY KEY,
    `geometrie` GEOMETRY,
    `identificatie_geovoorziening` VARCHAR(36),
    `locatieaanduiding` TEXT,
    `relatieve_hoogteligging` INT,
    `status` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `groenobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `bereikbaarheid_gedetailleerd` VARCHAR(255),
    `bewerkingspercentage` INT,
    `bollen` BOOLEAN,
    `breedte` INT,
    `bvc` BOOLEAN,
    `controlefrequentie` VARCHAR(255),
    `ecologisch_beheer` BOOLEAN,
    `groenstructuur` VARCHAR(255),
    `knipfrequentie` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `maaifrequentie` INT,
    `omtrek` INT,
    `onderhoudsregime` VARCHAR(255),
    `oppervlakte` INT,
    `op_talud` BOOLEAN,
    `reëel_object_id` INT,
    `soortnaam` VARCHAR(255),
    `soort_groenobject` VARCHAR(255),
    `type_plus2` VARCHAR(100),
    `type_beplanting` VARCHAR(255),
    `veiligheidsklasse_boom` VARCHAR(255),
    `werkelijke_oppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `im_geo_object` (
    `im_geo_object_id` INT PRIMARY KEY,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `geometrie_soort` VARCHAR(40),
    `identificatie` VARCHAR(255),
    `verwijst_naar_beheerobject_id` INT
) ENGINE=InnoDB;

CREATE TABLE `installatie` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `ean_code` TEXT,
    `hoogte` INT,
    `inbelgegevens` TEXT,
    `is_verbonden_met_installatie_id` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `modelnaam` VARCHAR(255),
    `productiejaar` INT,
    `serienummer` VARCHAR(50),
    `soort_installatie` VARCHAR(255),
    `verplaatsbaar` BOOLEAN,
    `voltage` INT
) ENGINE=InnoDB;

CREATE TABLE `kast` (
    `beheerobject_id` INT PRIMARY KEY,
    `aantal_deuren` INT,
    `aantal_sloten` INT,
    `bag_code` VARCHAR(36),
    `boven_of_ondergronds` VARCHAR(255),
    `breedte` INT,
    `deurindeling` TEXT,
    `ean_code` TEXT,
    `hoogte` INT,
    `inbelgegevens` TEXT,
    `jaar_onderhoud_uitgevoerd` INT,
    `kastinrichting` TEXT,
    `laptopaansluiting` BOOLEAN,
    `lengte` INT,
    `mag_beplakt_worden` BOOLEAN,
    `meternummer` INT,
    `modelnaam` VARCHAR(255),
    `oppervlaktebehandeling` VARCHAR(255),
    `positie_deur` TEXT,
    `productiejaar` INT,
    `richtingen` VARCHAR(255),
    `serienummer` TEXT,
    `sleutelnummer` TEXT,
    `soort_kast` VARCHAR(255),
    `telecomadres` VARCHAR(36),
    `type_afwerking` VARCHAR(255),
    `type_slot` VARCHAR(255),
    `verfoppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `kunstwerk` (
    `beheerobject_id` INT PRIMARY KEY,
    `anti_graffiti_voorziening` BOOLEAN,
    `bereikbaarheid_gedetailleerd` VARCHAR(255),
    `bouwjaar` INT,
    `breedte` INT,
    `constructietype` VARCHAR(255),
    `dikte` INT,
    `gewicht` INT,
    `hoogte` INT,
    `jaar_conserveren` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `jaar_vervanging` INT,
    `kilometrering_einde` INT,
    `kunstwerk_materiaal` VARCHAR(255),
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `minimum_conditiescore` INT,
    `monument` BOOLEAN,
    `monumentnummer` TEXT,
    `onderhoudsregime` VARCHAR(255),
    `oppervlakte` INT,
    `oppervlaktebehandeling` VARCHAR(255),
    `oriëntatie` VARCHAR(255),
    `soort_kunstwerk` VARCHAR(255),
    `type_monument` VARCHAR(255),
    `vorm` VARCHAR(255),
    `zettingsgevoeligheid` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `leiding` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `diameter` INT,
    `geo_nauwkeurigheid_xy` INT,
    `hoogte` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `materiaal` VARCHAR(255),
    `modelnaam` VARCHAR(255),
    `ontgravingsmethode` VARCHAR(255),
    `productiejaar` INT,
    `thema_imkl` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `leidingelement` (
    `beheerobject_id` INT PRIMARY KEY,
    `afwijkende_dieptelegging` INT,
    `diepte` INT,
    `geo_nauwkeurigheid_xy` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `leverancier` VARCHAR(255),
    `thema_imkl` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `mast` (
    `beheerobject_id` INT PRIMARY KEY,
    `anti_graffiti_voorziening` BOOLEAN,
    `breedte` INT,
    `hoogte` INT,
    `indicatie_open` BOOLEAN,
    `lengte` INT,
    `maaiveldhoogte` INT,
    `oppervlakte` INT,
    `productiejaar` INT,
    `soort_mast` VARCHAR(255),
    `verfoppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `overbrugging` (
    `beheerobject_id` INT PRIMARY KEY,
    `aantal_overspanningen` INT,
    `draagvermogen` INT,
    `maximaal_toelaatbaar_voertuiggewicht` INT,
    `maximale_asbelasting` INT,
    `maximale_overspanning` INT,
    `modaliteit` VARCHAR(255),
    `overbruggingsobject_materiaal` VARCHAR(255),
    `referentie_zwaarste_voertuig` INT
) ENGINE=InnoDB;

CREATE TABLE `paal` (
    `beheerobject_id` INT PRIMARY KEY,
    `botsklasse` VARCHAR(255),
    `botsvriendelijk` BOOLEAN,
    `jaar_onderhoud_uitgevoerd` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `masttopdiameter` INT,
    `materiaal` VARCHAR(255),
    `oppervlaktebehandeling` VARCHAR(255),
    `soort_paal` VARCHAR(255),
    `typenummer` TEXT
) ENGINE=InnoDB;

CREATE TABLE `paalconstructie` (
    `beheerobject_id` INT PRIMARY KEY,
    `barcode` TEXT,
    `breedte` INT,
    `diameter` INT,
    `hoogte` INT,
    `lengte` INT,
    `modelnaam` VARCHAR(255),
    `productiejaar` INT,
    `verfoppervlakte` INT,
    `verplaatsbaar` BOOLEAN,
    `voetconstructie` VARCHAR(255),
    `vorm` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `put` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `diameter` INT,
    `hoogte` INT,
    `is_verbonden_met_put_id` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `materiaal` VARCHAR(255),
    `modelnaam` VARCHAR(255),
    `oppervlakte` INT,
    `productiejaar` INT,
    `soort_put` VARCHAR(255),
    `verdekte_put` BOOLEAN,
    `verdiepte_put` BOOLEAN,
    `vorm` VARCHAR(255),
    `wanddikte` INT,
    `zettingsgevoeligheid` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `scheiding` (
    `beheerobject_id` INT PRIMARY KEY,
    `bouwjaar` INT,
    `breedte` INT,
    `hoogte` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `oppervlakte` INT,
    `productiejaar` INT,
    `scheiding_materiaal` VARCHAR(255),
    `soort_scheiding` VARCHAR(255),
    `verfoppervlakte` INT
) ENGINE=InnoDB;

CREATE TABLE `terreindeel` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `cultuurhistorisch_waardevol` VARCHAR(255),
    `herplantplicht` BOOLEAN,
    `oppervlakte` INT,
    `optalud` BOOLEAN,
    `percentage_loofbos` INT,
    `terreindeel_soortnaam` VARCHAR(255),
    `type` VARCHAR(255),
    `type_bewerking` VARCHAR(255),
    `type_plus` VARCHAR(255),
    `type_plus2` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `tunnelobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `aanleghoogte` INT,
    `aantal_tunnelbuizen` INT,
    `breedte` INT,
    `doorrijbreedte` INT,
    `doorrijhoogte` INT,
    `hoogte` INT,
    `jaar_conserveren` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `lengte` INT,
    `leverancier` VARCHAR(255),
    `objectnaam` VARCHAR(255),
    `objectnummer` VARCHAR(20),
    `oppervlakte` INT,
    `tunnelobject_materiaal` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vegetatieobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `bereikbaarheid_gedetailleerd` VARCHAR(255),
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `reëel_object_id` INT,
    `soortnaam` VARCHAR(255),
    `soort_vegetatieobject` VARCHAR(255),
    `type_standplaats_plus` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `verhardingsobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `aanleghoogte` INT,
    `aan_of_vrijliggend` VARCHAR(255),
    `aantal_deklagen` INT,
    `aantal_onderlagen` INT,
    `aantal_tussenlagen` INT,
    `afmeting` VARCHAR(255),
    `belasting` VARCHAR(255),
    `bergend_vermogen` INT,
    `bgt_fysiek_voorkomen` VARCHAR(80),
    `breedte` INT,
    `dikte_constructie` INT,
    `draagkrachtig` BOOLEAN,
    `formaat` VARCHAR(255),
    `fysiek_voorkomen_im_geo` VARCHAR(80),
    `geluidsreducerend` BOOLEAN,
    `jaar_conserveren` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `jaar_praktisch_einde` INT,
    `kleur` VARCHAR(255),
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `lengte_kunstgras` VARCHAR(255),
    `lengte_voegen` INT,
    `levensduur` INT,
    `materiaal` VARCHAR(255),
    `maximale_valhoogte` INT,
    `modaliteit` VARCHAR(255),
    `omtrek` INT,
    `ondergrondcode` VARCHAR(10),
    `oppervlakte` INT,
    `optalud` BOOLEAN,
    `plaatsorientatie` VARCHAR(255),
    `prijs_aanschaf` DECIMAL(10,2),
    `soort_voeg` VARCHAR(255),
    `toelichting_gemengde_bestrating` VARCHAR(255),
    `type` VARCHAR(255),
    `type_constructie` VARCHAR(255),
    `type_fundering` VARCHAR(255),
    `type_plus` VARCHAR(255),
    `type_plus2` VARCHAR(100),
    `type_rijstrook` VARCHAR(40),
    `type_voeg` VARCHAR(255),
    `type_voegvulling` VARCHAR(255),
    `vegen` VARCHAR(255),
    `verhardingsobject_constructielaag` VARCHAR(200),
    `verhardingsobject_rand` VARCHAR(30),
    `verhoogde_ligging` BOOLEAN,
    `vulmateriaal_kunstgras` VARCHAR(255),
    `waterdoorlatendheid` VARCHAR(255),
    `wegcategorie_dv` VARCHAR(255),
    `wegcategorie_dv_plus` VARCHAR(255),
    `wegnummer` VARCHAR(20),
    `wegtype_bestaand` VARCHAR(255),
    `wegvaknummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `verlichtingsobject` (
    `beheerobject_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `waterinrichtingsobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `hoogte` INT,
    `jaar_conserveren` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `materiaal` VARCHAR(255),
    `modelnaam` VARCHAR(255),
    `oppervlakte` INT,
    `productiejaar` INT,
    `soort_waterinrichtingsobject` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `waterobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `folie` BOOLEAN,
    `hoogte` INT,
    `infiltrerend_oppervlak` INT,
    `infiltrerend_vermogen` INT,
    `lengte` INT,
    `oppervlakte` INT,
    `porositeit` INT,
    `streefdiepte` INT,
    `type` VARCHAR(255),
    `type_plus` VARCHAR(255),
    `type_plus2` VARCHAR(100),
    `type_vaarwater` VARCHAR(255),
    `type_waterplant` VARCHAR(255),
    `uitstroomniveau` INT,
    `vaarwegtraject` VARCHAR(50),
    `vorm` VARCHAR(255),
    `waternaam` VARCHAR(100),
    `waterpeil` INT,
    `waterpeil_winter` INT,
    `waterpeil_zomer` INT,
    `waterplanten` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `weginrichtingsobject` (
    `beheerobject_id` INT PRIMARY KEY,
    `breedte` INT,
    `hoogte` INT,
    `jaar_conserveren` INT,
    `jaar_onderhoud_uitgevoerd` INT,
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `lengte` INT,
    `materiaal` VARCHAR(255),
    `modelnaam` VARCHAR(255),
    `oppervlakte` INT,
    `productiejaar` INT,
    `soort_weginrichtingsobject` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `meubilair` (
    `beheerobject_id` INT PRIMARY KEY,
    `bouwjaar` INT,
    `datum_aanschaf` DATE,
    `diameter` INT,
    `fabrikant` VARCHAR(255),
    `installateur` VARCHAR(255),
    `jaar_onderhoud_uitgevoerd` INT,
    `jaar_praktisch_einde` INT,
    `kleur` VARCHAR(255),
    `kwaliteitsniveau_actueel` VARCHAR(2),
    `kwaliteitsniveau_gewenst` VARCHAR(255),
    `leverancier` VARCHAR(255),
    `meubilair_materiaal` VARCHAR(255),
    `model` VARCHAR(50),
    `prijs_aanschaf` DECIMAL(10,2),
    `staat_op_geo_object_id` INT,
    `type_fundering` VARCHAR(255),
    `type_plaat` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `kp_plcnstrct_brd` (
    `kp_plcnstrct_brd_id` INT PRIMARY KEY,
    `paalconstructie_id` INT,
    `bord_id` INT
) ENGINE=InnoDB;

ALTER TABLE `bak` ADD CONSTRAINT fk_bak_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `bord` ADD CONSTRAINT fk_bord_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `bouwwerk` ADD CONSTRAINT fk_bouwwerk_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `functioneel_gebied` ADD CONSTRAINT fk_functioneel_gebied_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `groenobject` ADD CONSTRAINT fk_groenobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `installatie` ADD CONSTRAINT fk_installatie_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `kast` ADD CONSTRAINT fk_kast_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `kunstwerk` ADD CONSTRAINT fk_kunstwerk_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `leiding` ADD CONSTRAINT fk_leiding_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `leidingelement` ADD CONSTRAINT fk_leidingelement_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `mast` ADD CONSTRAINT fk_mast_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `meubilair` ADD CONSTRAINT fk_meubilair_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `overbrugging` ADD CONSTRAINT fk_overbrugging_gen_kunstwerk FOREIGN KEY (`beheerobject_id`) REFERENCES `kunstwerk` (`beheerobject_id`);
-- Generalization to kunstwerk

ALTER TABLE `paal` ADD CONSTRAINT fk_paal_gen_paalconstructie FOREIGN KEY (`beheerobject_id`) REFERENCES `paalconstructie` (`beheerobject_id`);
-- Generalization to paalconstructie

ALTER TABLE `put` ADD CONSTRAINT fk_put_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `scheiding` ADD CONSTRAINT fk_scheiding_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `terreindeel` ADD CONSTRAINT fk_terreindeel_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `tunnelobject` ADD CONSTRAINT fk_tunnelobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `vegetatieobject` ADD CONSTRAINT fk_vegetatieobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `verhardingsobject` ADD CONSTRAINT fk_verhardingsobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `verlichtingsobject` ADD CONSTRAINT fk_verlichtingsobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `waterinrichtingsobject` ADD CONSTRAINT fk_waterinrichtingsobject_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `waterobject` ADD CONSTRAINT fk_waterobject_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `weginrichtingsobject` ADD CONSTRAINT fk_weginrichtingsobject_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `constructie` ADD CONSTRAINT fk_constructie_gen_geo_object FOREIGN KEY (`beheerobject_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- Generalization to geo_object

ALTER TABLE `geo_object` ADD CONSTRAINT fk_geo_object_gen_beheerobject FOREIGN KEY (`beheerobject_id`) REFERENCES `beheerobject` (`beheerobject_id`);
-- Generalization to beheerobject

ALTER TABLE `paalconstructie` ADD CONSTRAINT fk_paalconstructie_gen_constructie FOREIGN KEY (`beheerobject_id`) REFERENCES `constructie` (`beheerobject_id`);
-- Generalization to constructie

ALTER TABLE `kp_plcnstrct_brd` ADD CONSTRAINT fk_kp_plcnstrct_brd_1 FOREIGN KEY (`paalconstructie_id`) REFERENCES `paalconstructie` (`beheerobject_id`);
-- paalconstructie (many-to-many junction, Connector_ID: 13176)

ALTER TABLE `kp_plcnstrct_brd` ADD CONSTRAINT fk_kp_plcnstrct_brd_2 FOREIGN KEY (`bord_id`) REFERENCES `bord` (`beheerobject_id`);
-- bord (many-to-many junction, Connector_ID: 13176)

ALTER TABLE `im_geo_object` ADD CONSTRAINT fk_im_geo_object_verwijst_naar FOREIGN KEY (`verwijst_naar_beheerobject_id`) REFERENCES `beheerobject` (`beheerobject_id`);
-- verwijst_naar (1 to 0..1, Connector_ID: 11593)

ALTER TABLE `constructie` ADD CONSTRAINT fk_constructie_reëel_object FOREIGN KEY (`reëel_object_id`) REFERENCES `reëel_object` (`reëel_object_id`);
-- unnamed (None to None, Connector_ID: 12435)

ALTER TABLE `groenobject` ADD CONSTRAINT fk_groenobject_reëel_object FOREIGN KEY (`reëel_object_id`) REFERENCES `reëel_object` (`reëel_object_id`);
-- unnamed (None to None, Connector_ID: 12534)

ALTER TABLE `vegetatieobject` ADD CONSTRAINT fk_vegetatieobject_reëel_object FOREIGN KEY (`reëel_object_id`) REFERENCES `reëel_object` (`reëel_object_id`);
-- unnamed (None to None, Connector_ID: 12839)

ALTER TABLE `installatie` ADD CONSTRAINT fk_installatie_is_verbonden_met FOREIGN KEY (`is_verbonden_met_installatie_id`) REFERENCES `installatie` (`beheerobject_id`);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13104)

ALTER TABLE `put` ADD CONSTRAINT fk_put_is_verbonden_met FOREIGN KEY (`is_verbonden_met_put_id`) REFERENCES `put` (`beheerobject_id`);
-- is_verbonden_met (0..* to 0..1, Connector_ID: 13198)

ALTER TABLE `meubilair` ADD CONSTRAINT fk_meubilair_staat_op FOREIGN KEY (`staat_op_geo_object_id`) REFERENCES `geo_object` (`beheerobject_id`);
-- staat_op (0..* to 0..1, Connector_ID: 13375)

