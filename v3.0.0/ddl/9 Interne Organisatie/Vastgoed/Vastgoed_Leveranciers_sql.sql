CREATE TABLE `aanbesteding` (
    `aanbesteding_id` INT PRIMARY KEY,
    `datum_publicatie` DATETIME,
    `datum_start` DATE,
    `digitaal` BOOLEAN,
    `naam` VARCHAR(200),
    `procedure` VARCHAR(255),
    `referentienummer` VARCHAR(80),
    `score_maximaal` INT,
    `status` VARCHAR(80),
    `tenderned_kenmerk` VARCHAR(80),
    `type` VARCHAR(255),
    `volgende_sluiting` DATETIME
) ENGINE=InnoDB;

CREATE TABLE `objectrelatierol_enum` (
    `objectrelatierol_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `objectrelatierol_enum` (`objectrelatierol_enum_id`, value) VALUES
    (1, 'ACCOUNTMANAGER'),
    (2, 'ACCOUNTMANAGER_VERKOOP_JURIST_'),
    (3, 'BEHEERDER'),
    (4, 'SERVICE_PROVIDER'),
    (5, 'TAXATEUR'),
    (6, 'TECHNISCH_BEHEERDER');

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
    `afgesproken_conditiescore` VARCHAR(255),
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
    `conditiescore` VARCHAR(255),
    `datum_afstoten` DATE,
    `datum_berekening_oppervlak` DATE,
    `datum_eigendom` DATE,
    `datum_verkoop` DATE,
    `deelportefeuille` VARCHAR(80),
    `energiekosten` DECIMAL(10,2),
    `energielabel` VARCHAR(255),
    `energieverbruik` INT,
    `fiscale_waarde` DECIMAL(10,2),
    `foto` LONGBLOB,
    `gearchiveerd` BOOLEAN,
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

CREATE TABLE `aanbesteding_vastgoed` (
    `aanbesteding_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `leverancier` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `naam` VARCHAR(200),
    `nummer` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `objectrelatie` (
    `objectrelatie_id` INT PRIMARY KEY,
    `heeft_rechtspersoon_id` INT,
    `heeft_vastgoedobject_id` INT,
    `rol_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_lvrncr_anbstdng_vstgd` (
    `kp_lvrncr_anbstdng_vstgd_id` INT PRIMARY KEY,
    `leverancier_id` INT,
    `aanbesteding_vastgoed_id` INT
) ENGINE=InnoDB;

CREATE TABLE `werkbon` (
    `werkbon_id` INT PRIMARY KEY,
    `betreft_vastgoedobject_id` INT,
    `uitvoering_van_aanbesteding_vastgoed_id` INT,
    `voert_werk_uit_conform_leverancier_id` INT
) ENGINE=InnoDB;

ALTER TABLE `aanbesteding_vastgoed` ADD CONSTRAINT fk_aanbesteding_vastgoed_gen_aanbesteding FOREIGN KEY (`aanbesteding_id`) REFERENCES `aanbesteding` (`aanbesteding_id`);
-- Generalization to aanbesteding

ALTER TABLE `leverancier` ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_lvrncr_anbstdng_vstgd` ADD CONSTRAINT fk_kp_lvrncr_anbstdng_vstgd_1 FOREIGN KEY (`leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- leverancier (many-to-many junction, Connector_ID: 11374)

ALTER TABLE `kp_lvrncr_anbstdng_vstgd` ADD CONSTRAINT fk_kp_lvrncr_anbstdng_vstgd_2 FOREIGN KEY (`aanbesteding_vastgoed_id`) REFERENCES `aanbesteding_vastgoed` (`aanbesteding_id`);
-- aanbesteding_vastgoed (many-to-many junction, Connector_ID: 11374)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_voert_werk_uit_conform FOREIGN KEY (`voert_werk_uit_conform_leverancier_id`) REFERENCES `leverancier` (`rechtspersoon_id`);
-- voert_werk_uit_conform (1 to 0..*, Connector_ID: 11326)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_betreft FOREIGN KEY (`betreft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- betreft (0..* to 1, Connector_ID: 11330)

ALTER TABLE `objectrelatie` ADD CONSTRAINT fk_objectrelatie_heeft FOREIGN KEY (`heeft_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11343)

ALTER TABLE `objectrelatie` ADD CONSTRAINT fk_objectrelatie_heeft_2 FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 0..*, Connector_ID: 11344)

ALTER TABLE `werkbon` ADD CONSTRAINT fk_werkbon_uitvoering_van FOREIGN KEY (`uitvoering_van_aanbesteding_vastgoed_id`) REFERENCES `aanbesteding_vastgoed` (`aanbesteding_id`);
-- uitvoering_van (0..1 to 0..*, Connector_ID: 11375)

ALTER TABLE `objectrelatie` ADD CONSTRAINT fk_objectrelatie_rol_enum_id FOREIGN KEY (`rol_enum_id`) REFERENCES `objectrelatierol_enum` (`objectrelatierol_enum_id`);
-- rol_enum_id (1 to 1, Connector_ID: enum_ref)

