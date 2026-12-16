CREATE TABLE `aanvraag_of_melding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `afgehandeld` BOOLEAN,
    `categorie` VARCHAR(200),
    `categoriecode` VARCHAR(80),
    `datum_aanmaak` DATE,
    `datum_afhandeling` DATE,
    `datum_begin_status` DATE,
    `datum_eerste_reactie` DATETIME,
    `datum_einde_status` DATE,
    `datum_norm_afhandeling` DATETIME,
    `hoofdcategorie` VARCHAR(80),
    `hoofdcategoriecode` VARCHAR(80),
    `identificatie` VARCHAR(40),
    `indicatie_hoge_prioriteit` BOOLEAN,
    `kanaal` VARCHAR(80),
    `onderwerp` VARCHAR(200),
    `onderwerpcode` VARCHAR(80),
    `resultaat` VARCHAR(80),
    `soort` VARCHAR(80),
    `status` VARCHAR(80),
    `statuscode` VARCHAR(80),
    `status_volgorde` VARCHAR(80),
    `subcategorie` VARCHAR(200),
    `subcategoriecode` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `client` (
    `client_id` INT PRIMARY KEY,
    `code` VARCHAR(80),
    `gezagsdrager_gekend` BOOLEAN,
    `juridische_status` VARCHAR(80),
    `wettelijke_vertegenwoordiging` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `aom_melding_wmo_jeugd` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `aanmelder` VARCHAR(100),
    `aanmelding_door` VARCHAR(100),
    `aanmelding_door_landelijk` VARCHAR(100),
    `aanmeldwijze` VARCHAR(80),
    `deskundigheid` VARCHAR(80),
    `heeft_client_id` INT,
    `is_client_op_de_hoogte` VARCHAR(50),
    `onderzoekswijze` VARCHAR(50),
    `reden_afsluiting` VARCHAR(80),
    `vervolg` VARCHAR(50),
    `verwezen` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `aom_aanvraag_wmo_jeugd` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `client_reactie` VARCHAR(100),
    `datum_beschikking` DATE,
    `datum_eerste_afspraak` DATE,
    `datum_einde` DATE,
    `datum_plan_vastgesteld` DATE,
    `datum_start_aanvraag` DATE,
    `deskundigheid` VARCHAR(50),
    `doorloopmethodiek` VARCHAR(50),
    `heeft_client_id` INT,
    `maximale_doorlooptijd` VARCHAR(20),
    `reden_afsluiting` VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE `beschikking` (
    `beschikking_id` INT PRIMARY KEY,
    `client_id` INT,
    `code` VARCHAR(20),
    `commentaar` VARCHAR(200),
    `datum_afgifte` DATE,
    `grondslagen` INT,
    `leidt_tot_aom_aanvraag_wmo_jeugd_id` INT,
    `wet` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_bschkkng_ammldngwmjgd` (
    `kp_bschkkng_ammldngwmjgd_id` INT PRIMARY KEY,
    `beschikking_id` INT,
    `aom_melding_wmo_jeugd_id` INT
) ENGINE=InnoDB;

ALTER TABLE `aom_aanvraag_wmo_jeugd` ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `aom_melding_wmo_jeugd` ADD CONSTRAINT fk_aom_melding_wmo_jeugd_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `kp_bschkkng_ammldngwmjgd` ADD CONSTRAINT fk_kp_bschkkng_ammldngwmjgd_1 FOREIGN KEY (`beschikking_id`) REFERENCES `beschikking` (`beschikking_id`);
-- beschikking (many-to-many junction, Connector_ID: 12005)

ALTER TABLE `kp_bschkkng_ammldngwmjgd` ADD CONSTRAINT fk_kp_bschkkng_ammldngwmjgd_2 FOREIGN KEY (`aom_melding_wmo_jeugd_id`) REFERENCES `aom_melding_wmo_jeugd` (`aanvraag_of_melding_id`);
-- aom_melding_wmo_jeugd (many-to-many junction, Connector_ID: 12005)

ALTER TABLE `beschikking` ADD CONSTRAINT fk_beschikking_client FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);
-- unnamed (0..* to 1, Connector_ID: 12000)

ALTER TABLE `aom_melding_wmo_jeugd` ADD CONSTRAINT fk_aom_melding_wmo_jeugd_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (0..* to 1, Connector_ID: 12006)

ALTER TABLE `beschikking` ADD CONSTRAINT fk_beschikking_leidt_tot FOREIGN KEY (`leidt_tot_aom_aanvraag_wmo_jeugd_id`) REFERENCES `aom_aanvraag_wmo_jeugd` (`aanvraag_of_melding_id`);
-- leidt_tot (0..1 to 0..*, Connector_ID: 12009)

ALTER TABLE `aom_aanvraag_wmo_jeugd` ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_heeft FOREIGN KEY (`heeft_client_id`) REFERENCES `client` (`client_id`);
-- heeft (0..* to 1, Connector_ID: 12010)

