CREATE TABLE `aflossing` (
    `aflossing_id` INT PRIMARY KEY,
    `aflossingskenmerk` TEXT,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `ontvangstdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `aflossingsafspraak` (
    `aflossingsafspraak_id` INT PRIMARY KEY,
    `aflossingsafspraak_bevat_aflossing_aflossing_id` INT,
    `bedrag` DECIMAL(10,2),
    `einddatum` DATE,
    `indicatie_inclusief_vakantiegeld` VARCHAR(255),
    `periodiek` VARCHAR(255),
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `aflossingsplan` (
    `aflossingsplan_id` INT PRIMARY KEY,
    `aflossingskenmerk` TEXT,
    `aflossingsplan_ondergaat_uitstel_aflossing_uitstel_aflossing_id` INT,
    `bevat_aflossingsafspraak_id` INT,
    `einddatum` DATE,
    `is_gebaseerd_op_invorderingsbasis_id` INT,
    `startdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `afschrijving` (
    `afschrijving_id` INT PRIMARY KEY,
    `aanmaakdatum` DATE,
    `reden_afschrijving` TEXT
) ENGINE=InnoDB;

CREATE TABLE `betaalcomponent` (
    `betaalcomponent_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `boetevordering` (
    `vordering_id` INT PRIMARY KEY,
    `is_gerelateerd_aan_verwijtbare_vordering_id` INT
) ENGINE=InnoDB;

CREATE TABLE `conservatoir_beslag` (
    `conservatoir_beslag_id` INT PRIMARY KEY,
    `aanvraagdatum` DATE,
    `toestemmingsdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `correctie` (
    `correctie_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `reden` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `debiteur` (
    `debiteur_id` INT PRIMARY KEY,
    `debiteur_heeft_aangegaan_leenbijstand_leenbijstand_id` INT,
    `debiteur_heeft_afgesloten_krediethypotheek_krediethypotheek_id` INT,
    `debiteur_heeft_invorderingsbasis_invorderingsbasis_id` INT,
    `debiteur_heeft_vordering_vordering_id` INT,
    `eigen_kenmerk` TEXT,
    `heeft_aflossingsplan_id` INT,
    `opvoerdatum` DATE,
    `soort_debiteur` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `incassokostenvordering` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `interventie` (
    `interventie_id` INT PRIMARY KEY,
    `beslisdatum` DATE,
    `ingangsdatum` DATE,
    `initieert_interventieverzoek_id` INT,
    `interventietype` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `interventieverzoek` (
    `interventieverzoek_id` INT PRIMARY KEY,
    `verzoekdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `invorderingsbasis` (
    `invorderingsbasis_id` INT PRIMARY KEY,
    `aflossingscapaciteit` DECIMAL(10,2),
    `beslagvrije_voet` DECIMAL(10,2),
    `invorderingsmogelijkheid` VARCHAR(255),
    `type_invorderingsmogelijkheid` VARCHAR(255),
    `vaststeldatum_aflossingscapaciteit` DATE,
    `vaststeldatum_beslagvrije_voet` DATE,
    `vaststeldatum_invorderingsmogelijkheid` DATE
) ENGINE=InnoDB;

CREATE TABLE `kp_intrvntvrzk_aflssngsfsprk` (
    `kp_intrvntvrzk_aflssngsfsprk_id` INT PRIMARY KEY,
    `interventieverzoek_id` INT,
    `aflossingsafspraak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `krediethypotheek` (
    `krediethypotheek_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `is_origine_van_krediethypotheekvordering_id` INT,
    `vestigingsdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `krediethypotheekvordering` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `kwijtschelding` (
    `kwijtschelding_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `reden` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `leenbijstand` (
    `leenbijstand_id` INT PRIMARY KEY,
    `aflossingskenmerk` TEXT,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `is_origine_van_leenbijstandvordering_id` INT,
    `ontvangstdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `leenbijstandvordering` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `loonbeslagafspraak` (
    `aflossingsafspraak_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `rechtmaand` (
    `rechtmaand_id` INT PRIMARY KEY,
    `boekjaar` INT,
    `jaar` INT,
    `maand` INT,
    `rechtmaand_bevat_betaalcomponent_betaalcomponent_id` INT
) ENGINE=InnoDB;

CREATE TABLE `rentevordering` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `restitutie` (
    `restitutie_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `betaaldatum` DATE,
    `boekingsdatum` DATE
) ENGINE=InnoDB;

CREATE TABLE `terugvorderingsverzoek` (
    `terugvorderingsverzoek_id` INT PRIMARY KEY,
    `aanmaakdatum` DATE,
    `behandelstatus_verzoek` VARCHAR(255),
    `categorie` VARCHAR(255),
    `fiscaal` VARCHAR(255),
    `leidt_tot_vordering_id` INT,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `priotype` TEXT,
    `regeling` VARCHAR(255),
    `subcategorie` VARCHAR(255),
    `terugvorderingsverzoek_bevat_rechtmaand_rechtmaand_id` INT
) ENGINE=InnoDB;

CREATE TABLE `uitstel_aflossing` (
    `uitstel_aflossing_id` INT PRIMARY KEY,
    `aanmaakdatum` DATE,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `reden_uitstel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `vermindering_terugvordering` (
    `vermindering_terugvordering_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `boekingsdatum` DATE,
    `motivatie_vermindering` TEXT,
    `vaststeldatum` DATE,
    `verminderingtype` TEXT
) ENGINE=InnoDB;

CREATE TABLE `verrekening` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `verwijtbare_vordering` (
    `vordering_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `vordering` (
    `vordering_id` INT PRIMARY KEY,
    `aflossingsafspraak_betreft_vordering_aflossingsafspraak_id` INT,
    `categorie` VARCHAR(255),
    `fiscaal` VARCHAR(255),
    `incsskstnvrdrng_is_gerelateerd_aan_vordering_incsskstnvrdrng_id` INT,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `priotype` TEXT,
    `regeling` VARCHAR(255),
    `rentevordering_is_gerelateerd_aan_vordering_rentevordering_id` INT,
    `stuitingsvoortgangsindicator` TEXT,
    `subcategorie` VARCHAR(255),
    `titel` VARCHAR(255),
    `vaststeldatum_terugvordering` DATE,
    `verjaringsdatum` DATE,
    `verwerkingsstatus` VARCHAR(255),
    `vordering_bevat_aflossing_aflossing_id` INT,
    `vordering_bevat_afschrijving_afschrijving_id` INT,
    `vordering_bevat_correctie_correctie_id` INT,
    `vordering_bevat_kwijtschelding_kwijtschelding_id` INT,
    `vordering_bevat_restitutie_restitutie_id` INT,
    `vordering_bevat_vermindering_trgvrdrng_vermindering_trgvrdrng_id` INT,
    `vordering_bevat_vorderingscomponent_vorderingscomponent_id` INT,
    `vordering_is_gerelateerd_aan_cnsrvtr_beslag_cnsrvtr_beslag_id` INT
) ENGINE=InnoDB;

CREATE TABLE `vorderingscomponent` (
    `vorderingscomponent_id` INT PRIMARY KEY,
    `periode_einddatum` DATE,
    `periode_startdatum` DATE,
    `priotype` TEXT,
    `vorderingscomponent_bevat_rechtmaand_rechtmaand_id` INT
) ENGINE=InnoDB;

ALTER TABLE `boetevordering` ADD CONSTRAINT fk_boetevordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `incassokostenvordering` ADD CONSTRAINT fk_incassokostenvordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `krediethypotheekvordering` ADD CONSTRAINT fk_krediethypotheekvordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `leenbijstandvordering` ADD CONSTRAINT fk_leenbijstandvordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `loonbeslagafspraak` ADD CONSTRAINT fk_loonbeslagafspraak_gen_aflossingsafspraak FOREIGN KEY (`aflossingsafspraak_id`) REFERENCES `aflossingsafspraak` (`aflossingsafspraak_id`);
-- Generalization to aflossingsafspraak

ALTER TABLE `rentevordering` ADD CONSTRAINT fk_rentevordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `verrekening` ADD CONSTRAINT fk_verrekening_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `verwijtbare_vordering` ADD CONSTRAINT fk_verwijtbare_vordering_gen_vordering FOREIGN KEY (`vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- Generalization to vordering

ALTER TABLE `kp_intrvntvrzk_aflssngsfsprk` ADD CONSTRAINT fk_kp_intrvntvrzk_aflssngsfsprk_1 FOREIGN KEY (`interventieverzoek_id`) REFERENCES `interventieverzoek` (`interventieverzoek_id`);
-- interventieverzoek (many-to-many junction, Connector_ID: 11840)

ALTER TABLE `kp_intrvntvrzk_aflssngsfsprk` ADD CONSTRAINT fk_kp_intrvntvrzk_aflssngsfsprk_2 FOREIGN KEY (`aflossingsafspraak_id`) REFERENCES `aflossingsafspraak` (`aflossingsafspraak_id`);
-- aflossingsafspraak (many-to-many junction, Connector_ID: 11840)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_vorderingscomponent FOREIGN KEY (`vordering_bevat_vorderingscomponent_vorderingscomponent_id`) REFERENCES `vorderingscomponent` (`vorderingscomponent_id`);
-- vordering_bevat_vorderingscomponent (0..* to 0..1, Connector_ID: 11805)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_vermindering_terugvordering FOREIGN KEY (`vordering_bevat_vermindering_trgvrdrng_vermindering_trgvrdrng_id`) REFERENCES `vermindering_terugvordering` (`vermindering_terugvordering_id`);
-- vordering_bevat_vermindering_terugvordering (0..* to 1..1, Connector_ID: 11808)

ALTER TABLE `terugvorderingsverzoek` ADD CONSTRAINT fk_terugvorderingsverzoek_leidt_tot FOREIGN KEY (`leidt_tot_vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- leidt_tot (0..1 to 1..1, Connector_ID: 11810)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_restitutie FOREIGN KEY (`vordering_bevat_restitutie_restitutie_id`) REFERENCES `restitutie` (`restitutie_id`);
-- vordering_bevat_restitutie (0..* to 1..1, Connector_ID: 11811)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_rentevordering_is_gerelateerd_aan_vordering FOREIGN KEY (`rentevordering_is_gerelateerd_aan_vordering_rentevordering_id`) REFERENCES `rentevordering` (`vordering_id`);
-- rentevordering_is_gerelateerd_aan_vordering (1..1 to 0..*, Connector_ID: 11812)

ALTER TABLE `vorderingscomponent` ADD CONSTRAINT fk_vorderingscomponent_vorderingscomponent_bevat_rechtmaand FOREIGN KEY (`vorderingscomponent_bevat_rechtmaand_rechtmaand_id`) REFERENCES `rechtmaand` (`rechtmaand_id`);
-- vorderingscomponent_bevat_rechtmaand (0..* to 1..1, Connector_ID: 11814)

ALTER TABLE `terugvorderingsverzoek` ADD CONSTRAINT fk_trgvrdrngsvrzk_terugvorderingsverzoek_bevat_rechtmaand FOREIGN KEY (`terugvorderingsverzoek_bevat_rechtmaand_rechtmaand_id`) REFERENCES `rechtmaand` (`rechtmaand_id`);
-- terugvorderingsverzoek_bevat_rechtmaand (0..* to 1..1, Connector_ID: 11815)

ALTER TABLE `leenbijstand` ADD CONSTRAINT fk_leenbijstand_is_origine_van FOREIGN KEY (`is_origine_van_leenbijstandvordering_id`) REFERENCES `leenbijstandvordering` (`vordering_id`);
-- is_origine_van (0..* to 1..1, Connector_ID: 11818)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_kwijtschelding FOREIGN KEY (`vordering_bevat_kwijtschelding_kwijtschelding_id`) REFERENCES `kwijtschelding` (`kwijtschelding_id`);
-- vordering_bevat_kwijtschelding (0..1 to 1..1, Connector_ID: 11819)

ALTER TABLE `krediethypotheek` ADD CONSTRAINT fk_krediethypotheek_is_origine_van FOREIGN KEY (`is_origine_van_krediethypotheekvordering_id`) REFERENCES `krediethypotheekvordering` (`vordering_id`);
-- is_origine_van (0..* to 1..1, Connector_ID: 11821)

ALTER TABLE `interventie` ADD CONSTRAINT fk_interventie_initieert FOREIGN KEY (`initieert_interventieverzoek_id`) REFERENCES `interventieverzoek` (`interventieverzoek_id`);
-- initieert (0..1 to 1..*, Connector_ID: 11823)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_incassokostenvordering_is_gerelateerd_aan_vordering FOREIGN KEY (`incsskstnvrdrng_is_gerelateerd_aan_vordering_incsskstnvrdrng_id`) REFERENCES `incassokostenvordering` (`vordering_id`);
-- incassokostenvordering_is_gerelateerd_aan_vordering (1..1 to 0..*, Connector_ID: 11824)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_debiteur_heeft_aangegaan_leenbijstand FOREIGN KEY (`debiteur_heeft_aangegaan_leenbijstand_leenbijstand_id`) REFERENCES `leenbijstand` (`leenbijstand_id`);
-- debiteur_heeft_aangegaan_leenbijstand (0..* to 1..2, Connector_ID: 11826)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_debiteur_heeft_afgesloten_krediethypotheek FOREIGN KEY (`debiteur_heeft_afgesloten_krediethypotheek_krediethypotheek_id`) REFERENCES `krediethypotheek` (`krediethypotheek_id`);
-- debiteur_heeft_afgesloten_krediethypotheek (0..1 to 1..2, Connector_ID: 11827)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_debiteur_heeft_vordering FOREIGN KEY (`debiteur_heeft_vordering_vordering_id`) REFERENCES `vordering` (`vordering_id`);
-- debiteur_heeft_vordering (1..* to 1..2, Connector_ID: 11829)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_debiteur_heeft_invorderingsbasis FOREIGN KEY (`debiteur_heeft_invorderingsbasis_invorderingsbasis_id`) REFERENCES `invorderingsbasis` (`invorderingsbasis_id`);
-- debiteur_heeft_invorderingsbasis (1..1 to 1..1, Connector_ID: 11830)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_correctie FOREIGN KEY (`vordering_bevat_correctie_correctie_id`) REFERENCES `correctie` (`correctie_id`);
-- vordering_bevat_correctie (0..* to 1..1, Connector_ID: 11831)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_is_gerelateerd_aan_conservatoir_beslag FOREIGN KEY (`vordering_is_gerelateerd_aan_cnsrvtr_beslag_cnsrvtr_beslag_id`) REFERENCES `conservatoir_beslag` (`conservatoir_beslag_id`);
-- vordering_is_gerelateerd_aan_conservatoir_beslag (0..1 to 1..1, Connector_ID: 11832)

ALTER TABLE `boetevordering` ADD CONSTRAINT fk_boetevordering_is_gerelateerd_aan FOREIGN KEY (`is_gerelateerd_aan_verwijtbare_vordering_id`) REFERENCES `verwijtbare_vordering` (`vordering_id`);
-- is_gerelateerd_aan (0..1 to 0..1, Connector_ID: 11833)

ALTER TABLE `rechtmaand` ADD CONSTRAINT fk_rechtmaand_rechtmaand_bevat_betaalcomponent FOREIGN KEY (`rechtmaand_bevat_betaalcomponent_betaalcomponent_id`) REFERENCES `betaalcomponent` (`betaalcomponent_id`);
-- rechtmaand_bevat_betaalcomponent (1..* to 1..1, Connector_ID: 11835)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_afschrijving FOREIGN KEY (`vordering_bevat_afschrijving_afschrijving_id`) REFERENCES `afschrijving` (`afschrijving_id`);
-- vordering_bevat_afschrijving (0..1 to 1..1, Connector_ID: 11836)

ALTER TABLE `debiteur` ADD CONSTRAINT fk_debiteur_heeft FOREIGN KEY (`heeft_aflossingsplan_id`) REFERENCES `aflossingsplan` (`aflossingsplan_id`);
-- heeft (0..1 to 1..1, Connector_ID: 11837)

ALTER TABLE `aflossingsplan` ADD CONSTRAINT fk_aflossingsplan_is_gebaseerd_op FOREIGN KEY (`is_gebaseerd_op_invorderingsbasis_id`) REFERENCES `invorderingsbasis` (`invorderingsbasis_id`);
-- is_gebaseerd_op (1..1 to 1..1, Connector_ID: 11838)

ALTER TABLE `aflossingsplan` ADD CONSTRAINT fk_aflossingsplan_aflossingsplan_ondergaat_uitstel_aflossing FOREIGN KEY (`aflossingsplan_ondergaat_uitstel_aflossing_uitstel_aflossing_id`) REFERENCES `uitstel_aflossing` (`uitstel_aflossing_id`);
-- aflossingsplan_ondergaat_uitstel_aflossing (0..1 to 1..1, Connector_ID: 11839)

ALTER TABLE `aflossingsplan` ADD CONSTRAINT fk_aflossingsplan_bevat FOREIGN KEY (`bevat_aflossingsafspraak_id`) REFERENCES `aflossingsafspraak` (`aflossingsafspraak_id`);
-- bevat (1..* to 1..1, Connector_ID: 11841)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_aflossingsafspraak_betreft_vordering FOREIGN KEY (`aflossingsafspraak_betreft_vordering_aflossingsafspraak_id`) REFERENCES `aflossingsafspraak` (`aflossingsafspraak_id`);
-- aflossingsafspraak_betreft_vordering (1..1 to 0..*, Connector_ID: 11842)

ALTER TABLE `vordering` ADD CONSTRAINT fk_vordering_vordering_bevat_aflossing FOREIGN KEY (`vordering_bevat_aflossing_aflossing_id`) REFERENCES `aflossing` (`aflossing_id`);
-- vordering_bevat_aflossing (0..* to 1..1, Connector_ID: 11843)

ALTER TABLE `aflossingsafspraak` ADD CONSTRAINT fk_aflossingsafspraak_aflossingsafspraak_bevat_aflossing FOREIGN KEY (`aflossingsafspraak_bevat_aflossing_aflossing_id`) REFERENCES `aflossing` (`aflossing_id`);
-- aflossingsafspraak_bevat_aflossing (0..* to 1..1, Connector_ID: 11844)

