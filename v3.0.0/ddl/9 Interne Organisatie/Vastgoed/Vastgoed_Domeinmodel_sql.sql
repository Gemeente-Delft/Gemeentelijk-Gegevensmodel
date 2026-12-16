CREATE TABLE `bouwdeel` (
    `bouwdeel_id` INT PRIMARY KEY,
    `bestaat_uit_vastgoedobject_id` INT,
    `code` VARCHAR(40),
    `omschrijving` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `bouwdeelelement` (
    `bouwdeelelement_id` INT PRIMARY KEY,
    `bestaat_uit_bouwdeel_id` INT,
    `code` VARCHAR(40),
    `omschrijving` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `energielabel_gebouwen_enum` (
    `energielabel_gebouwen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `energielabel_gebouwen_enum` (`energielabel_gebouwen_enum_id`, value) VALUES
    (1, 'A'),
    (2, 'A_'),
    (3, 'A_'),
    (4, 'B'),
    (5, 'C'),
    (6, 'D'),
    (7, 'E'),
    (8, 'F'),
    (9, 'G'),
    (10, 'LEEG'),
    (11, 'ONBEKEND');

CREATE TABLE `hoofdrekening` (
    `hoofdrekening_id` INT PRIMARY KEY,
    `naam` VARCHAR(80),
    `nummer` VARCHAR(8),
    `omschrijving` VARCHAR(200),
    `pia_hoofcategorie_omschrijving` VARCHAR(80),
    `pia_hoofdcategorie_code` VARCHAR(20),
    `subcode` VARCHAR(20),
    `subcode_omschrijving` VARCHAR(80),
    `valt_binnen_hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inkooporder` (
    `inkooporder_id` INT PRIMARY KEY,
    `artikelcode` VARCHAR(80),
    `betaling_meerdere_jaren` BOOLEAN,
    `betreft` VARCHAR(40),
    `datum_einde` DATE,
    `datum_ingediend` DATE,
    `datum_start` DATE,
    `gerelateerd_inkooporder_id` INT,
    `goederencode` VARCHAR(80),
    `omschrijving` VARCHAR(140),
    `oorspronkelijk_inkooporder_id` INT,
    `ordernummer` VARCHAR(8),
    `saldo` DECIMAL(10,2),
    `totaal_netto_bedrag` DECIMAL(10,2),
    `wijze_van_aanbesteden` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `inspectie` (
    `inspectie_id` INT PRIMARY KEY,
    `betreft_vastgoedobject_id` INT,
    `bevindingen` TEXT,
    `datum` DATE,
    `leidt_tot_mjop_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kostenplaats` (
    `kostenplaats_id` INT PRIMARY KEY,
    `btw_code` VARCHAR(40),
    `btw_omschrijving` VARCHAR(80),
    `indicatie_hulpkostenplaats` BOOLEAN,
    `kostenplaatssoort_code` VARCHAR(20),
    `kostenplaatssoort_omschrijving` VARCHAR(80),
    `kostenplaatstype_code` VARCHAR(20),
    `kostenplaatstype_omschrijving` VARCHAR(80),
    `naam` VARCHAR(80),
    `omschrijving` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kp_hfdrknng_kstnplts` (
    `kp_hfdrknng_kstnplts_id` INT PRIMARY KEY,
    `hoofdrekening_id` INT,
    `kostenplaats_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_inkprdr_hfdrknng` (
    `kp_inkprdr_hfdrknng_id` INT PRIMARY KEY,
    `inkooporder_id` INT,
    `hoofdrekening_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kstnplts_inkprdr` (
    `kp_kstnplts_inkprdr_id` INT PRIMARY KEY,
    `kostenplaats_id` INT,
    `inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vstgdbjct_zkljk_rcht` (
    `kp_vstgdbjct_zkljk_rcht_id` INT PRIMARY KEY,
    `vastgoedobject_id` INT,
    `zakelijk_recht_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_wrkbn_bwdl` (
    `kp_wrkbn_bwdl_id` INT PRIMARY KEY,
    `werkbon_id` INT,
    `bouwdeel_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_wrkbn_bwdllmnt` (
    `kp_wrkbn_bwdllmnt_id` INT PRIMARY KEY,
    `werkbon_id` INT,
    `bouwdeelelement_id` INT
) ENGINE=InnoDB;

CREATE TABLE `mjop` (
    `mjop_id` INT PRIMARY KEY,
    `betreft_vastgoedobject_id` INT,
    `datum` DATE,
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `mjop_item` (
    `mjop_item_id` INT PRIMARY KEY,
    `bestaat_uit_mjop_id` INT,
    `betreft_bouwdeelelement_id` INT,
    `betreft_bouwdeel_id` INT,
    `betreft_vastgoedobject_id` INT,
    `code` VARCHAR(40),
    `datum_einde` DATE,
    `datum_opzegging_aanbieder` DATE,
    `datum_opzegging_ontvanger` DATE,
    `datum_start` DATE,
    `kosten` DECIMAL(10,2),
    `omschrijving` VARCHAR(80),
    `opzegtermijn_aanbieder` INT,
    `opzegtermijn_ontvanger` INT,
    `op_basis_van_prijzenboekitem_id` INT
) ENGINE=InnoDB;

CREATE TABLE `nen2767_conditiescore_enum` (
    `nen2767_conditiescore_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `nen2767_conditiescore_enum` (`nen2767_conditiescore_enum_id`, value) VALUES
    (1, '1'),
    (2, '2'),
    (3, '3'),
    (4, '4'),
    (5, '5'),
    (6, '6'),
    (7, 'LEEG'),
    (8, 'ONBEKEND');

CREATE TABLE `prijzenboekitem` (
    `prijzenboekitem_id` INT PRIMARY KEY,
    `datum_einde_geldigheid` DATE,
    `datum_start` DATE,
    `prijs` DECIMAL(10,2),
    `verrichting` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `rechtspersoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_binnenland` VARCHAR(255),
    `adres_buitenland` VARCHAR(149),
    `adres_correspondentie` VARCHAR(100),
    `emailadres` VARCHAR(80),
    `faxnummer` VARCHAR(20),
    `identificatie` VARCHAR(17),
    `kvk_nummer` VARCHAR(20),
    `naam` VARCHAR(200),
    `rechtsvorm` VARCHAR(100),
    `rekeningnummer` VARCHAR(34),
    `telefoonnummer` VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE `vastgoedobject` (
    `vastgoedobject_id` INT PRIMARY KEY,
    `aantal_etages` INT,
    `aantal_parkeerplaatsen` INT,
    `aantal_rioleringen` INT,
    `adresaanduiding` VARCHAR(255),
    `afgekochte_erfpacht` BOOLEAN,
    `afgesproken_conditiescore_enum_id` INT,
    `afkoopwaarde` DECIMAL(10,2),
    `asbestrapportage_aanwezig` BOOLEAN,
    `bedrag_aankoop` DECIMAL(10,2),
    `bestemmingsplan` VARCHAR(200),
    `boekwaarde` DECIMAL(10,2),
    `bouwjaar` INT,
    `bouwwerk` VARCHAR(80),
    `bovenliggend_niveau` VARCHAR(80),
    `bovenliggend_niveaucode` VARCHAR(20),
    `bruto_vloeroppervlakte` INT,
    `co2_uitstoot` INT,
    `conditiescore_enum_id` INT,
    `datum_afstoten` DATE,
    `datum_berekening_oppervlak` DATE,
    `datum_eigendom` DATE,
    `datum_verkoop` DATE,
    `deelportefeuille` VARCHAR(80),
    `energiekosten` DECIMAL(10,2),
    `energielabel_enum_id` INT,
    `energieverbruik` INT,
    `fiscale_waarde` DECIMAL(10,2),
    `foto` LONGBLOB,
    `gearchiveerd` BOOLEAN,
    `heeft_kostenplaats_id` INT,
    `herbouwwaarde` DECIMAL(10,2),
    `hoofdstuk` VARCHAR(80),
    `identificatie` VARCHAR(80),
    `jaar_laatste_renovatie` INT,
    `kostenplaats` VARCHAR(80),
    `locatie` GEOMETRY,
    `marktwaarde` DECIMAL(10,2),
    `monument` VARCHAR(255),
    `naam` VARCHAR(80),
    `objectstatus` VARCHAR(40),
    `objectstatuscode` VARCHAR(40),
    `objecttype` VARCHAR(80),
    `objecttypecode` VARCHAR(40),
    `omschrijving` VARCHAR(80),
    `onderhoudscategorie` VARCHAR(80),
    `oppervlakte_kantoor` INT,
    `portefeuille` VARCHAR(80),
    `portefeuillecode` VARCHAR(40),
    `provincie` VARCHAR(255),
    `toelichting` TEXT,
    `verhuurbaar_vloeroppervlak` INT,
    `verkoopbaarheid` VARCHAR(80),
    `verkoopbedrag` DECIMAL(10,2),
    `verzekerde_waarde` DECIMAL(10,2),
    `waarde_grond` DECIMAL(10,2),
    `waarde_opstal` DECIMAL(10,2),
    `wijk` VARCHAR(255),
    `woz_waarde` DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE `vastgoed_contract` (
    `vastgoed_contract_id` INT PRIMARY KEY,
    `beschrijving` VARCHAR(200),
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_rechtspersoon_id` INT,
    `identificatie` VARCHAR(80),
    `maandbedrag` DECIMAL(10,2),
    `opzegtermijn` VARCHAR(80),
    `status` VARCHAR(80),
    `type` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `verhuurbaar_eenheid` (
    `verhuurbaar_eenheid_id` INT PRIMARY KEY,
    `adres` VARCHAR(350),
    `afmeting` INT,
    `bezetting` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `datum_werkelijk_begin` DATE,
    `datum_werkelijk_einde` DATE,
    `heeft_vastgoedobject_id` INT,
    `huurprijs` DECIMAL(10,2),
    `identificatie` VARCHAR(80),
    `naam` VARCHAR(80),
    `netto_omtrek` INT,
    `netto_oppervlak` INT,
    `opmerkingen` TEXT,
    `type` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `werkbon` (
    `werkbon_id` INT PRIMARY KEY,
    `betreft_vastgoedobject_id` INT,
    `gerealiseerd_door_mjop_id` INT,
    `hoort_bij_inkooporder_id` INT
) ENGINE=InnoDB;

CREATE TABLE `zakelijk_recht_14195_enum` (
    `zakelijk_recht_14195_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `zakelijk_recht_14195_enum` (`zakelijk_recht_14195_enum_id`, value) VALUES
    (1, 'EIGENDOM'),
    (2, 'HUUR'),
    (3, 'LEEG'),
    (4, 'ONBEKEND'),
    (5, 'PACHT'),
    (6, 'RECHT_VAN_OPSTAL');

CREATE TABLE `zakelijk_recht_14551` (
    `zakelijk_recht_14551_id` INT PRIMARY KEY,
    `aard_zakelijk_recht` VARCHAR(255),
    `datum_einde_recht` DATE,
    `datum_ingang_recht` DATE,
    `identificatie_zakelijk_recht` VARCHAR(255),
    `is_belast_met_zakelijk_recht_14551_id` INT,
    `toelichting_bewaarder` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `zakelijk_recht` (
    `zakelijk_recht_14551_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `datum_start` DATE,
    `heeft_kostenplaats_id` INT,
    `kosten` DECIMAL(10,2),
    `soort_enum_id` INT
) ENGINE=InnoDB;

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_gen_zakelijk_recht_14551 FOREIGN KEY (`zakelijk_recht_14551_id`) REFERENCES `zakelijk_recht_14551` (`zakelijk_recht_14551_id`);
-- Generalization to zakelijk_recht_14551

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_1 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_kstnplts_inkprdr` ADD CONSTRAINT fk_kp_kstnplts_inkprdr_2 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11280)

ALTER TABLE `kp_inkprdr_hfdrknng` ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_1 FOREIGN KEY (`inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- inkooporder (many-to-many junction, Connector_ID: 11287)

ALTER TABLE `kp_inkprdr_hfdrknng` ADD CONSTRAINT fk_kp_inkprdr_hfdrknng_2 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11287)

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_1 FOREIGN KEY (`hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- hoofdrekening (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `kp_hfdrknng_kstnplts` ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_2 FOREIGN KEY (`kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- kostenplaats (many-to-many junction, Connector_ID: 11293)

ALTER TABLE `kp_vstgdbjct_zkljk_rcht` ADD CONSTRAINT fk_kp_vstgdbjct_zkljk_rcht_1 FOREIGN KEY (`vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- vastgoedobject (many-to-many junction, Connector_ID: 11332)

ALTER TABLE `kp_vstgdbjct_zkljk_rcht` ADD CONSTRAINT fk_kp_vstgdbjct_zkljk_rcht_2 FOREIGN KEY (`zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_14551_id`);
-- zakelijk_recht (many-to-many junction, Connector_ID: 11332)

ALTER TABLE `kp_wrkbn_bwdllmnt` ADD CONSTRAINT fk_kp_wrkbn_bwdllmnt_1 FOREIGN KEY (`werkbon_id`) REFERENCES `werkbon` (`werkbon_id`);
-- werkbon (many-to-many junction, Connector_ID: 11368)

ALTER TABLE `kp_wrkbn_bwdllmnt` ADD CONSTRAINT fk_kp_wrkbn_bwdllmnt_2 FOREIGN KEY (`bouwdeelelement_id`) REFERENCES `bouwdeelelement` (`bouwdeelelement_id`);
-- bouwdeelelement (many-to-many junction, Connector_ID: 11368)

ALTER TABLE `kp_wrkbn_bwdl` ADD CONSTRAINT fk_kp_wrkbn_bwdl_1 FOREIGN KEY (`werkbon_id`) REFERENCES `werkbon` (`werkbon_id`);
-- werkbon (many-to-many junction, Connector_ID: 11370)

ALTER TABLE `kp_wrkbn_bwdl` ADD CONSTRAINT fk_kp_wrkbn_bwdl_2 FOREIGN KEY (`bouwdeel_id`) REFERENCES `bouwdeel` (`bouwdeel_id`);
-- bouwdeel (many-to-many junction, Connector_ID: 11370)

ALTER TABLE `zakelijk_recht_14551` ADD CONSTRAINT fk_zakelijk_recht_14551_is_belast_met FOREIGN KEY (`is_belast_met_zakelijk_recht_14551_id`) REFERENCES `zakelijk_recht_14551` (`zakelijk_recht_14551_id`);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_oorspronkelijk FOREIGN KEY (`oorspronkelijk_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- oorspronkelijk (0..1 to 0..1, Connector_ID: 11281)

ALTER TABLE `inkooporder` ADD CONSTRAINT fk_inkooporder_gerelateerd FOREIGN KEY (`gerelateerd_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- gerelateerd (0..1 to 0..*, Connector_ID: 11282)

ALTER TABLE `hoofdrekening` ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY (`valt_binnen_hoofdrekening_id`) REFERENCES `hoofdrekening` (`hoofdrekening_id`);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (0..* to 1, Connector_ID: 11322)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_hoort_bij FOREIGN KEY (`hoort_bij_inkooporder_id`) REFERENCES `inkooporder` (`inkooporder_id`);
-- hoort_bij (1 to 0..*, Connector_ID: 11327)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_heeft FOREIGN KEY (`heeft_kostenplaats_id`) REFERENCES `kostenplaats` (`kostenplaats_id`);
-- heeft (1 to 0..*, Connector_ID: 11328)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_betreft FOREIGN KEY (`betreft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- betreft (0..* to 1, Connector_ID: 11330)

ALTER TABLE `verhuurbaar_eenheid` ADD CONSTRAINT fk_verhuurbaar_eenheid_heeft FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 0..*, Connector_ID: 11335)

ALTER TABLE `vastgoed_contract` ADD CONSTRAINT fk_vastgoed_contract_heeft FOREIGN KEY (`heeft_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- heeft (0..* to 1, Connector_ID: 11340)

ALTER TABLE `mjop_item` ADD CONSTRAINT fk_mjop_item_betreft FOREIGN KEY (`betreft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- betreft (0..* to 1, Connector_ID: 11346)

ALTER TABLE `mjop_item` ADD CONSTRAINT fk_mjop_item_op_basis_van FOREIGN KEY (`op_basis_van_prijzenboekitem_id`) REFERENCES `prijzenboekitem` (`prijzenboekitem_id`);
-- op_basis_van (0..* to 1, Connector_ID: 11347)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_gerealiseerd_door FOREIGN KEY (`gerealiseerd_door_mjop_id`) REFERENCES `mjop` (`mjop_id`);
-- gerealiseerd_door (1 to 0..*, Connector_ID: 11348)

ALTER TABLE `mjop` ADD CONSTRAINT fk_mjop_betreft FOREIGN KEY (`betreft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- betreft (0..* to 1, Connector_ID: 11349)

ALTER TABLE `mjop_item` ADD CONSTRAINT fk_mjop_item_bestaat_uit FOREIGN KEY (`bestaat_uit_mjop_id`) REFERENCES `mjop` (`mjop_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 11350)

ALTER TABLE `inspectie` ADD CONSTRAINT fk_inspectie_betreft FOREIGN KEY (`betreft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- betreft (1 to 0..*, Connector_ID: 11359)

ALTER TABLE `inspectie` ADD CONSTRAINT fk_inspectie_leidt_tot FOREIGN KEY (`leidt_tot_mjop_id`) REFERENCES `mjop` (`mjop_id`);
-- leidt_tot (0..1 to 0..1, Connector_ID: 11360)

ALTER TABLE `mjop_item` ADD CONSTRAINT fk_mjop_item_betreft_2 FOREIGN KEY (`betreft_bouwdeelelement_id`) REFERENCES `bouwdeelelement` (`bouwdeelelement_id`);
-- betreft (0..* to 0..1, Connector_ID: 11367)

ALTER TABLE `mjop_item` ADD CONSTRAINT fk_mjop_item_betreft_3 FOREIGN KEY (`betreft_bouwdeel_id`) REFERENCES `bouwdeel` (`bouwdeel_id`);
-- betreft (0..* to 0..1, Connector_ID: 11369)

ALTER TABLE `bouwdeel` ADD CONSTRAINT fk_bouwdeel_bestaat_uit FOREIGN KEY (`bestaat_uit_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 11371)

ALTER TABLE `bouwdeelelement` ADD CONSTRAINT fk_bouwdeelelement_bestaat_uit FOREIGN KEY (`bestaat_uit_bouwdeel_id`) REFERENCES `bouwdeel` (`bouwdeel_id`);
-- bestaat_uit (1 to 0..*, Connector_ID: 11372)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_afgesproken_conditiescore_enum_id FOREIGN KEY (`afgesproken_conditiescore_enum_id`) REFERENCES `nen2767_conditiescore_enum` (`nen2767_conditiescore_enum_id`);
-- afgesproken_conditiescore_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_conditiescore_enum_id FOREIGN KEY (`conditiescore_enum_id`) REFERENCES `nen2767_conditiescore_enum` (`nen2767_conditiescore_enum_id`);
-- conditiescore_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_energielabel_enum_id FOREIGN KEY (`energielabel_enum_id`) REFERENCES `energielabel_gebouwen_enum` (`energielabel_gebouwen_enum_id`);
-- energielabel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_soort_enum_id FOREIGN KEY (`soort_enum_id`) REFERENCES `zakelijk_recht_14195_enum` (`zakelijk_recht_14195_enum_id`);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

