CREATE TABLE `inhoudstype` (
    `inhoudstype_id` INT PRIMARY KEY,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kolom` (
    `kolom_id` INT PRIMARY KEY,
    `datatype` VARCHAR(80),
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `mailbox` (
    `mailbox_id` INT PRIMARY KEY,
    `emailadres` VARCHAR(254)
) ENGINE=InnoDB;

CREATE TABLE `medewerker` (
    `medewerker_id` INT PRIMARY KEY,
    `achternaam` VARCHAR(200),
    `datum_in_dienst` DATE,
    `datum_uit_dienst` DATE,
    `emailadres` VARCHAR(254),
    `extern` TEXT,
    `functie` VARCHAR(50),
    `geslachtsaanduiding` VARCHAR(1),
    `medewerker_identificatie` VARCHAR(24),
    `medewerker_toelichting` VARCHAR(1000),
    `roepnaam` VARCHAR(30),
    `telefoonnummer` VARCHAR(20),
    `voorletters` VARCHAR(20),
    `voorvoegsel_achternaam` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `teamrol_enum` (
    `teamrol_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `teamrol_enum` (`teamrol_enum_id`, value) VALUES
    (1, 'EIGENAAR'),
    (2, 'GAST'),
    (3, 'LID');

CREATE TABLE `kp_inhdstyp_klm` (
    `kp_inhdstyp_klm_id` INT PRIMARY KEY,
    `inhoudstype_id` INT,
    `kolom_id` INT
) ENGINE=InnoDB;

CREATE TABLE `agenda_item` (
    `agenda_item_id` INT PRIMARY KEY,
    `datum_tijd_begin` DATETIME,
    `datum_tijd_einde` DATETIME,
    `heeft_agenda_items_mailbox_id` INT,
    `locatie` VARCHAR(200),
    `onderwerp` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `emailbericht` (
    `emailbericht_id` INT PRIMARY KEY,
    `afzender` VARCHAR(254),
    `datum_verzonden` DATETIME,
    `heeft_emailberichten_mailbox_id` INT,
    `onderwerp` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `team` (
    `team_id` INT PRIMARY KEY,
    `heeft_mailbox_mailbox_id` INT,
    `indicatie_hoofdteam` BOOLEAN,
    `naam` VARCHAR(200),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `teamlid` (
    `teamlid_id` INT PRIMARY KEY,
    `emailadres` VARCHAR(254),
    `is_medewerker_medewerker_id` INT,
    `naam` VARCHAR(200),
    `organisatorische_eenheid` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `samenwerkomgeving` (
    `samenwerkomgeving_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `datum_creatie` DATETIME,
    `datum_laatst_gebruikt` DATE,
    `grootte` DECIMAL(18,6),
    `heeft_samenwerkomgevingen_team_id` INT,
    `soort` VARCHAR(80),
    `titel` VARCHAR(200),
    `url` VARCHAR(2048)
) ENGINE=InnoDB;

CREATE TABLE `teamlidmaatschap` (
    `teamlidmaatschap_id` INT PRIMARY KEY,
    `datum_toetreding` DATE,
    `in_team_team_id` INT,
    `rol_enum_id` INT,
    `van_teamlid_teamlid_id` INT
) ENGINE=InnoDB;

CREATE TABLE `teamtaak` (
    `teamtaak_id` INT PRIMARY KEY,
    `datum_gereed` DATE,
    `heeft_taken_mailbox_id` INT,
    `status` VARCHAR(80),
    `titel` VARCHAR(200),
    `toegewezen_aan_teamlid_id` INT
) ENGINE=InnoDB;

CREATE TABLE `bibliotheek` (
    `bibliotheek_id` INT PRIMARY KEY,
    `heeft_bibliotheken_samenwerkomgeving_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `kanaal` (
    `kanaal_id` INT PRIMARY KEY,
    `heeft_kanalen_samenwerkomgeving_id` INT,
    `naam` VARCHAR(200),
    `omschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `lijst` (
    `lijst_id` INT PRIMARY KEY,
    `heeft_lijsten_samenwerkomgeving_id` INT,
    `naam` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `bestand` (
    `bestand_id` INT PRIMARY KEY,
    `aangemaakt_door_teamlid_id` INT,
    `bestandstype` VARCHAR(100),
    `datum_creatie` DATETIME,
    `datum_laatste_wijziging` DATETIME,
    `gewijzigd_door_teamlid_id` INT,
    `grootte` DECIMAL(18,6),
    `heeft_bestanden_bibliotheek_id` INT,
    `naam` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `chatbericht` (
    `chatbericht_id` INT PRIMARY KEY,
    `bevat_chatberichten_kanaal_id` INT,
    `datum_creatie` DATETIME,
    `datum_laatste_wijziging` DATETIME,
    `geschreven_door_teamlid_id` INT,
    `inhoud` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_ljst_inhdstyp` (
    `kp_ljst_inhdstyp_id` INT PRIMARY KEY,
    `lijst_id` INT,
    `inhoudstype_id` INT
) ENGINE=InnoDB;

CREATE TABLE `lijstitem` (
    `lijstitem_id` INT PRIMARY KEY,
    `heeft_items_lijst_id` INT,
    `waarde` TEXT
) ENGINE=InnoDB;

CREATE TABLE `kp_klm_ljsttm` (
    `kp_klm_ljsttm_id` INT PRIMARY KEY,
    `kolom_id` INT,
    `lijstitem_id` INT
) ENGINE=InnoDB;

ALTER TABLE `kp_ljst_inhdstyp` ADD CONSTRAINT fk_kp_ljst_inhdstyp_1 FOREIGN KEY (`lijst_id`) REFERENCES `lijst` (`lijst_id`);
-- lijst (many-to-many junction, Connector_ID: 12310)

ALTER TABLE `kp_ljst_inhdstyp` ADD CONSTRAINT fk_kp_ljst_inhdstyp_2 FOREIGN KEY (`inhoudstype_id`) REFERENCES `inhoudstype` (`inhoudstype_id`);
-- inhoudstype (many-to-many junction, Connector_ID: 12310)

ALTER TABLE `kp_inhdstyp_klm` ADD CONSTRAINT fk_kp_inhdstyp_klm_1 FOREIGN KEY (`inhoudstype_id`) REFERENCES `inhoudstype` (`inhoudstype_id`);
-- inhoudstype (many-to-many junction, Connector_ID: 12312)

ALTER TABLE `kp_inhdstyp_klm` ADD CONSTRAINT fk_kp_inhdstyp_klm_2 FOREIGN KEY (`kolom_id`) REFERENCES `kolom` (`kolom_id`);
-- kolom (many-to-many junction, Connector_ID: 12312)

ALTER TABLE `kp_klm_ljsttm` ADD CONSTRAINT fk_kp_klm_ljsttm_1 FOREIGN KEY (`kolom_id`) REFERENCES `kolom` (`kolom_id`);
-- kolom (many-to-many junction, Connector_ID: 12313)

ALTER TABLE `kp_klm_ljsttm` ADD CONSTRAINT fk_kp_klm_ljsttm_2 FOREIGN KEY (`lijstitem_id`) REFERENCES `lijstitem` (`lijstitem_id`);
-- lijstitem (many-to-many junction, Connector_ID: 12313)

ALTER TABLE `samenwerkomgeving` ADD CONSTRAINT fk_samenwerkomgeving_heeft_samenwerkomgevingen FOREIGN KEY (`heeft_samenwerkomgevingen_team_id`) REFERENCES `team` (`team_id`);
-- heeft_samenwerkomgevingen (0..1 to 1..*, Connector_ID: 12293)

ALTER TABLE `team` ADD CONSTRAINT fk_team_heeft_mailbox FOREIGN KEY (`heeft_mailbox_mailbox_id`) REFERENCES `mailbox` (`mailbox_id`);
-- heeft_mailbox (0..1 to 1, Connector_ID: 12294)

ALTER TABLE `kanaal` ADD CONSTRAINT fk_kanaal_heeft_kanalen FOREIGN KEY (`heeft_kanalen_samenwerkomgeving_id`) REFERENCES `samenwerkomgeving` (`samenwerkomgeving_id`);
-- heeft_kanalen (1 to 1..*, Connector_ID: 12295)

ALTER TABLE `bibliotheek` ADD CONSTRAINT fk_bibliotheek_heeft_bibliotheken FOREIGN KEY (`heeft_bibliotheken_samenwerkomgeving_id`) REFERENCES `samenwerkomgeving` (`samenwerkomgeving_id`);
-- heeft_bibliotheken (1 to 0..*, Connector_ID: 12296)

ALTER TABLE `lijst` ADD CONSTRAINT fk_lijst_heeft_lijsten FOREIGN KEY (`heeft_lijsten_samenwerkomgeving_id`) REFERENCES `samenwerkomgeving` (`samenwerkomgeving_id`);
-- heeft_lijsten (1 to 0..*, Connector_ID: 12297)

ALTER TABLE `chatbericht` ADD CONSTRAINT fk_chatbericht_bevat_chatberichten FOREIGN KEY (`bevat_chatberichten_kanaal_id`) REFERENCES `kanaal` (`kanaal_id`);
-- bevat_chatberichten (1 to 0..*, Connector_ID: 12298)

ALTER TABLE `chatbericht` ADD CONSTRAINT fk_chatbericht_geschreven_door FOREIGN KEY (`geschreven_door_teamlid_id`) REFERENCES `teamlid` (`teamlid_id`);
-- geschreven_door (0..* to 1, Connector_ID: 12299)

ALTER TABLE `teamlidmaatschap` ADD CONSTRAINT fk_teamlidmaatschap_van_teamlid FOREIGN KEY (`van_teamlid_teamlid_id`) REFERENCES `teamlid` (`teamlid_id`);
-- van_teamlid (0..* to 1, Connector_ID: 12300)

ALTER TABLE `teamlidmaatschap` ADD CONSTRAINT fk_teamlidmaatschap_in_team FOREIGN KEY (`in_team_team_id`) REFERENCES `team` (`team_id`);
-- in_team (0..* to 1, Connector_ID: 12301)

ALTER TABLE `teamlid` ADD CONSTRAINT fk_teamlid_is_medewerker FOREIGN KEY (`is_medewerker_medewerker_id`) REFERENCES `medewerker` (`medewerker_id`);
-- is_medewerker (0..1 to 0..1, Connector_ID: 12302)

ALTER TABLE `emailbericht` ADD CONSTRAINT fk_emailbericht_heeft_emailberichten FOREIGN KEY (`heeft_emailberichten_mailbox_id`) REFERENCES `mailbox` (`mailbox_id`);
-- heeft_emailberichten (1 to 0..*, Connector_ID: 12303)

ALTER TABLE `agenda_item` ADD CONSTRAINT fk_agenda_item_heeft_agenda_items FOREIGN KEY (`heeft_agenda_items_mailbox_id`) REFERENCES `mailbox` (`mailbox_id`);
-- heeft_agenda_items (1 to 0..*, Connector_ID: 12304)

ALTER TABLE `teamtaak` ADD CONSTRAINT fk_teamtaak_heeft_taken FOREIGN KEY (`heeft_taken_mailbox_id`) REFERENCES `mailbox` (`mailbox_id`);
-- heeft_taken (1 to 0..*, Connector_ID: 12305)

ALTER TABLE `teamtaak` ADD CONSTRAINT fk_teamtaak_toegewezen_aan FOREIGN KEY (`toegewezen_aan_teamlid_id`) REFERENCES `teamlid` (`teamlid_id`);
-- toegewezen_aan (0..* to 0..1, Connector_ID: 12306)

ALTER TABLE `bestand` ADD CONSTRAINT fk_bestand_heeft_bestanden FOREIGN KEY (`heeft_bestanden_bibliotheek_id`) REFERENCES `bibliotheek` (`bibliotheek_id`);
-- heeft_bestanden (1 to 0..*, Connector_ID: 12307)

ALTER TABLE `bestand` ADD CONSTRAINT fk_bestand_aangemaakt_door FOREIGN KEY (`aangemaakt_door_teamlid_id`) REFERENCES `teamlid` (`teamlid_id`);
-- aangemaakt_door (0..* to 1, Connector_ID: 12308)

ALTER TABLE `bestand` ADD CONSTRAINT fk_bestand_gewijzigd_door FOREIGN KEY (`gewijzigd_door_teamlid_id`) REFERENCES `teamlid` (`teamlid_id`);
-- gewijzigd_door (0..* to 0..1, Connector_ID: 12309)

ALTER TABLE `lijstitem` ADD CONSTRAINT fk_lijstitem_heeft_items FOREIGN KEY (`heeft_items_lijst_id`) REFERENCES `lijst` (`lijst_id`);
-- heeft_items (1 to 0..*, Connector_ID: 12311)

ALTER TABLE `teamlidmaatschap` ADD CONSTRAINT fk_teamlidmaatschap_rol_enum_id FOREIGN KEY (`rol_enum_id`) REFERENCES `teamrol_enum` (`teamrol_enum_id`);
-- rol_enum_id (1 to 1, Connector_ID: enum_ref)

