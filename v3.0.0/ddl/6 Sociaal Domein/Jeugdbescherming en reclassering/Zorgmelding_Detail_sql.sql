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

CREATE TABLE `zorgmelding` (
    `aanvraag_of_melding_id` INT PRIMARY KEY,
    `nadere_omschrijving` TEXT,
    `omschrijving` TEXT,
    `terugkoppeling_gewenst` BOOLEAN,
    `verzoek` VARCHAR(255),
    `zorgmeldingsoort` INT
) ENGINE=InnoDB;

CREATE TABLE `zorgelijke_situatie` (
    `zorgelijke_situatie_id` INT PRIMARY KEY,
    `naar_aanleiding_van_zorgmelding_id` INT,
    `nadere_omschrijving` TEXT,
    `sitiuatieschets` TEXT
) ENGINE=InnoDB;

CREATE TABLE `incident` (
    `incident_id` INT PRIMARY KEY,
    `berust_op_zorgelijke_situatie_id` INT,
    `datum_tijd_tot` DATETIME,
    `datumtijd_vanaf` DATETIME,
    `locatie` GEOMETRY,
    `omschrijving` TEXT,
    `soort` VARCHAR(255),
    `toelichting` TEXT
) ENGINE=InnoDB;

ALTER TABLE `zorgmelding` ADD CONSTRAINT fk_zorgmelding_gen_aanvraag_of_melding FOREIGN KEY (`aanvraag_of_melding_id`) REFERENCES `aanvraag_of_melding` (`aanvraag_of_melding_id`);
-- Generalization to aanvraag_of_melding

ALTER TABLE `zorgelijke_situatie` ADD CONSTRAINT fk_zorgelijke_situatie_naar_aanleiding_van FOREIGN KEY (`naar_aanleiding_van_zorgmelding_id`) REFERENCES `zorgmelding` (`aanvraag_of_melding_id`);
-- naar_aanleiding_van (1 to 1..*, Connector_ID: 11800)

ALTER TABLE `incident` ADD CONSTRAINT fk_incident_berust_op FOREIGN KEY (`berust_op_zorgelijke_situatie_id`) REFERENCES `zorgelijke_situatie` (`zorgelijke_situatie_id`);
-- berust_op (1 to 0..*, Connector_ID: 11801)

