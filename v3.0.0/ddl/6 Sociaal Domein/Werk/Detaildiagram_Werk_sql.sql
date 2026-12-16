CREATE TABLE `arbeidsmarktkwalificaties` (
    `arbeidsmarktkwalificaties_id` INT PRIMARY KEY,
    `code_taalbeheersing_mondeling_enum_id` INT,
    `code_taalbeheersing_schriftelijk_enum_id` INT,
    `code_werk_en_denkniveau_enum_id` INT,
    `klant_typering` TEXT,
    `toelichting_arbeidsmarkt_kwalificaties` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `arbeidsperiode` (
    `arbeidsperiode_id` INT PRIMARY KEY,
    `arbeidsverhouding_id` INT,
    `contact_email` TEXT,
    `contact_persoon` TEXT,
    `contact_telefoon` VARCHAR(10),
    `datum_aanvang_arbeidsperiode` DATE,
    `datum_einde_arbeidsperiode` DATE,
    `functienaam` TEXT,
    `functieomschrijving` TEXT,
    `gemiddeld_aantal_uur_per_week` INT
) ENGINE=InnoDB;

CREATE TABLE `arbeidsverhouding` (
    `arbeidsverhouding_id` INT PRIMARY KEY,
    `datum_aanvraag_arbeidsverhouding` DATE,
    `datum_einde_arbeidsverhouding` DATE,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `arbeidsvermogen` (
    `arbeidsvermogen_id` INT PRIMARY KEY,
    `code_arbeidsvermogen` VARCHAR(255),
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `bemiddelingsactiviteit` (
    `bemiddelingsactiviteit_id` INT PRIMARY KEY,
    `datum_bemiddeling` DATE,
    `datum_verwijzing_vacature` DATE,
    `indicatie_plaatsing` BOOLEAN,
    `omschrijving_resultaatbemiddeling` TEXT,
    `omschrijving_soort_contactbemiddeling_enum_id` INT,
    `omschrijving_statusbemiddeling` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `bemiddelingsberoep` (
    `bemiddelingsberoep_id` INT PRIMARY KEY,
    `toelichtingberoep` VARCHAR(255),
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `beschikbaar_voor_arbeid` (
    `beschikbaar_voor_arbeid_id` INT PRIMARY KEY,
    `aantal_urenpw_beschikbaar` INT,
    `dagbeschikbaarheid_enum_id` INT,
    `einddatum_beschikbaarheid` DATE,
    `eindtijd_dag_beschikbaarheid` DATETIME,
    `indicatie_nog_werkzaam` BOOLEAN,
    `interval_opzegtermijn_enum_id` INT,
    `startdag_beschikbaarheid` DATE,
    `startdatum_beschikbaarheid` DATE,
    `toelichting_beschikbaarheid` TEXT,
    `waarde_opzegtermijn` INT
) ENGINE=InnoDB;

CREATE TABLE `beschikbaar_voor_bemiddeling` (
    `beschikbaar_voor_bemiddeling_id` INT PRIMARY KEY,
    `datum_einde` DATE,
    `indicatie_direct_bemiddelbaar` BOOLEAN,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `code_leerweg_mbo_enum` (
    `code_leerweg_mbo_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_leerweg_mbo_enum` (`code_leerweg_mbo_enum_id`, value) VALUES
    (1, 'BBL_BEROEPSBEGELEIDENDE_LEERWEG'),
    (2, 'BOL_BEROEPSOPLEIDENDE_LEERWEG'),
    (3, 'CBL_COMBINATIE_BEROEPSBEGELEIDENDE_LEERWEG'),
    (4, 'COL_COMBINATIE_BEROEPSOPLEIDENDE_LEERWEG'),
    (5, 'OVO_OVERIG_ONDERWIJS_NIET_BEKOSTIGD_');

CREATE TABLE `code_niveau_opleiding_enum` (
    `code_niveau_opleiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_niveau_opleiding_enum` (`code_niveau_opleiding_enum_id`, value) VALUES
    (1, 'BASISONDERWIJS'),
    (2, 'HAVO_VWO'),
    (3, 'HBO_BACHELOR'),
    (4, 'MBO'),
    (5, 'VMBO_MBO_1'),
    (6, 'WO_MASTER');

CREATE TABLE `code_opleidingsnaam_enum` (
    `code_opleidingsnaam_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_opleidingsnaam_enum` (`code_opleidingsnaam_enum_id`, value) VALUES
    (1, 'REFERENTIEOPLEIDING'),
    (2, 'SYNONIEM');

CREATE TABLE `code_status_opleiding_enum` (
    `code_status_opleiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_status_opleiding_enum` (`code_status_opleiding_enum_id`, value) VALUES
    (1, 'AFGEBROKEN'),
    (2, 'LOPEND'),
    (3, 'ONBEKEND'),
    (4, 'SUCCESVOL_AFGEROND');

CREATE TABLE `code_arbeidsvermogen_enum` (
    `code_arbeidsvermogen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_arbeidsvermogen_enum` (`code_arbeidsvermogen_enum_id`, value) VALUES
    (1, 'MET_HULP_WML_OF_HOGER'),
    (2, 'NOG_NIET_BEKEND'),
    (3, 'ONDER_WML'),
    (4, 'TIJDELIJK_GEEN_ARBEIDSVERMOGEN'),
    (5, 'ZELFSTANDIG_WML_OF_HOGER');

CREATE TABLE `code_mtschppljk_context_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum` (
    `code_mtschppljk_cntxt_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_mtschppljk_context_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum` (`code_mtschppljk_cntxt_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum_id`, value) VALUES
    (1, 'WERKZAAMHEDEN_ALS_FREELANCER'),
    (2, 'WERKZAAMHEDEN_ALS_MANTELZORGER'),
    (3, 'WERKZAAMHEDEN_ALS_VRIJWILLIGER'),
    (4, 'WERKZAAMHEDEN_ALS_ZELFSTANDIGE'),
    (5, 'WERKZAAMHEDEN_IN_EEN_NIET_NADER_GESPECIFICEERDE_CONTEXT_NIET_ZIJNDE_EEN_ARBEIDSVERHOUDING'),
    (6, 'WERKZAAMHEDEN_IN_EEN_POLITIEKE_FUNCTIE');

CREATE TABLE `code_opleidingsniveau_cliënt_enum` (
    `code_opleidingsniveau_cliënt_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_opleidingsniveau_cliënt_enum` (`code_opleidingsniveau_cliënt_enum_id`, value) VALUES
    (1, 'BASISNIVEAU'),
    (2, 'GEEN_BASISOPLEIDING'),
    (3, 'HBO_NIVEAU'),
    (4, 'LBO_MAVO_NIVEAU'),
    (5, 'MBO_HAVO_VWO_NIVEAU'),
    (6, 'NIET_VAN_TOEPASSING'),
    (7, 'WETENSCHAPPELIJK_ONDERWIJS'),
    (8, '_NOG_NIET_BEKEND');

CREATE TABLE `code_tijdsbeslag_opleiding_enum` (
    `code_tijdsbeslag_opleiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `code_tijdsbeslag_opleiding_enum` (`code_tijdsbeslag_opleiding_enum_id`, value) VALUES
    (1, 'ANDERS'),
    (2, 'AVONDOPLEIDING'),
    (3, 'DAGOPLEIDING'),
    (4, 'DAG_AVONDOPLEIDING'),
    (5, 'ONBEKEND'),
    (6, 'SCHRIFTELIJK');

CREATE TABLE `dag_beschikbaarheid_enum` (
    `dag_beschikbaarheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `dag_beschikbaarheid_enum` (`dag_beschikbaarheid_enum_id`, value) VALUES
    (1, 'DINSDAG'),
    (2, 'DONDERDAG'),
    (3, 'MAANDAG'),
    (4, 'VRIJDAG'),
    (5, 'WOENSDAG'),
    (6, 'ZATERDAG'),
    (7, 'ZONDAG');

CREATE TABLE `doelgroepenregister` (
    `doelgroepenregister_id` INT PRIMARY KEY,
    `advies_uwv` VARCHAR(255),
    `baanafspraak_enum_id` INT,
    `indicatie_doelgroepen_register_enum_id` INT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `doel_reintegratievoorziening` (
    `doel_reintegratievoorziening_id` INT PRIMARY KEY,
    `code_doel_reintegratievoorziening` INT
) ENGINE=InnoDB;

CREATE TABLE `domein_van_zelfredzaamheid_enum` (
    `domein_van_zelfredzaamheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `domein_van_zelfredzaamheid_enum` (`domein_van_zelfredzaamheid_enum_id`, value) VALUES
    (1, 'BASALE_ADL_ACTIVITEITEN_DAGELIJKS_LEVEN_'),
    (2, 'FINANCIËN'),
    (3, 'GEESTELIJKE_GEZONDHEID'),
    (4, 'HUISELIJKE_RELATIES'),
    (5, 'HUISVESTING'),
    (6, 'INSTRUMENTELE_ADL'),
    (7, 'JUSTITIE'),
    (8, 'LICHAMELIJKE_GEZONDHEID'),
    (9, 'MAATSCHAPPELIJKE_PARTICIPATIE'),
    (10, 'MIDDELENGEBRUIK'),
    (11, 'SOCIAAL_NETWERK'),
    (12, 'TIJDSBESTEDING'),
    (13, 'WERK_OPLEIDING');

CREATE TABLE `flexibiliteit` (
    `flexibiliteit_id` INT PRIMARY KEY,
    `indicatie_bereid_buiten_beroepswens` BOOLEAN,
    `indicatie_bereidheid_onregelmatig_werk` BOOLEAN,
    `indicatie_bereidheid_zoeken_onder_niveau` BOOLEAN,
    `indicatie_bereidheid_zwaar_werk` BOOLEAN,
    `ingeschrevenbij_uitzendbureau` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `hulp_aanwezig_enum` (
    `hulp_aanwezig_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `hulp_aanwezig_enum` (`hulp_aanwezig_enum_id`, value) VALUES
    (1, 'JA_FORMEEL'),
    (2, 'JA_INFORMEEL'),
    (3, 'NEE');

CREATE TABLE `indicatie_doelgroepenregister_enum` (
    `indicatie_doelgroepenregister_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `indicatie_doelgroepenregister_enum` (`indicatie_doelgroepenregister_enum_id`, value) VALUES
    (1, 'JA'),
    (2, 'NEE'),
    (3, 'VERMOEDELIJK');

CREATE TABLE `indicatie_mate_van_vaardigheid_enum` (
    `indicatie_mate_van_vaardigheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `indicatie_mate_van_vaardigheid_enum` (`indicatie_mate_van_vaardigheid_enum_id`, value) VALUES
    (1, 'GOED'),
    (2, 'NIET'),
    (3, 'NIET_VAN_TOEPASSING'),
    (4, 'ONDERZOEK_NOODZAKELIJK'),
    (5, 'ONVOLDOENDE'),
    (6, 'VOLDOENDE');

CREATE TABLE `interval_opzegtermijn_enum` (
    `interval_opzegtermijn_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `interval_opzegtermijn_enum` (`interval_opzegtermijn_enum_id`, value) VALUES
    (1, 'DAG'),
    (2, 'MAAND'),
    (3, 'UUR'),
    (4, 'WEEK');

CREATE TABLE `kanaal_contactmoment_enum` (
    `kanaal_contactmoment_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `kanaal_contactmoment_enum` (`kanaal_contactmoment_enum_id`, value) VALUES
    (1, 'BERICHTEN_VIA_THOMAS'),
    (2, 'FYSIEK_GESPREK'),
    (3, 'MAIL'),
    (4, 'ONTVANGEN_CORRESPONDENTIE'),
    (5, 'TELEFONISCH_GESPREK');

CREATE TABLE `loonkostensubsidie` (
    `loonkostensubsidie_id` INT PRIMARY KEY,
    `percentage_loonwaarde_wml` DECIMAL(5,2)
) ENGINE=InnoDB;

CREATE TABLE `mobiliteit` (
    `mobiliteit_id` INT PRIMARY KEY,
    `code_vervoermiddel_enum_id` INT,
    `indicatie_bereidheid_verhuizen` BOOLEAN,
    `maximale_reistijd` INT,
    `toelichting_maximale_reistijd` TEXT,
    `toelichting_vervoermiddel` TEXT
) ENGINE=InnoDB;

CREATE TABLE `ontheffing` (
    `ontheffing_id` INT PRIMARY KEY,
    `aanvraagdatum_ontheffing` DATE,
    `bijlagen_bij_aanvraag` VARCHAR(255),
    `bijlagen_bij_herzieningsbesluit` VARCHAR(255),
    `bijlagen_bij_ontheffingsbesluit` VARCHAR(255),
    `einddatum_ontheffing` DATE,
    `herzieningsdatum_ontheffing` DATE,
    `ingangsdatum_ontheffing` DATE,
    `motivatie_herzieningsbesluit` VARCHAR(255),
    `motivatie_ontheffingsbesluit` VARCHAR(255),
    `ontheffen_verplichtingen_enum_id` INT,
    `ontheffingsbesluit` VARCHAR(255),
    `reden_aanvraag` TEXT,
    `resultaat_instrumentbeoordeling` VARCHAR(255),
    `soort_ontheffing` VARCHAR(255),
    `versie_nummer_aanvraag` INT
) ENGINE=InnoDB;

CREATE TABLE `ontheffingsverplichting_enum` (
    `ontheffingsverplichting_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `ontheffingsverplichting_enum` (`ontheffingsverplichting_enum_id`, value) VALUES
    (1, 'A_'),
    (2, 'A_B_C'),
    (3, 'A_C_');

CREATE TABLE `opleiding` (
    `opleiding_id` INT PRIMARY KEY,
    `aantal_jaren_opleiding` INT,
    `code_leerweg_mbo_enum_id` INT,
    `code_niveau_opleiding_enum_id` INT,
    `code_status_opleiding_enum_id` INT,
    `code_tijds_beslag_opleiding_enum_id` INT,
    `datum_aanvang` DATE,
    `datum_diploma` DATE,
    `datum_einde` DATE,
    `indicatiebuitenlandseopleiding` BOOLEAN,
    `indicatie_deeltijdopleiding` BOOLEAN,
    `indicatie_diploma` BOOLEAN,
    `instituutnaam` TEXT,
    `opleidingsnaam_id` INT,
    `opleidingsniveau_id` INT,
    `opleidingsrichting_enum_id` INT,
    `opleidingstype_enum_id` INT,
    `toelichting_beeindigen_opleiding` TEXT,
    `toelichting_opleiding` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opleidingsnaam` (
    `opleidingsnaam_id` INT PRIMARY KEY,
    `naam_opleiding` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opleidingsnaam_gecodeerd` (
    `opleidingsnaam_id` INT PRIMARY KEY,
    `code_opleidingsnaam_enum_id` INT,
    `code_soort_opleidingsnaam` VARCHAR(255),
    `heeft_synoniem_opleidingsnaam_gecodeerd_id` INT,
    `indicatie_opleidingsnaam_actief` BOOLEAN,
    `omschrijving_opleidingsnaam` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opleidingsnaam_ongecodeerd` (
    `opleidingsnaam_id` INT PRIMARY KEY,
    `naam_opleiding_ongecodeerd` TEXT
) ENGINE=InnoDB;

CREATE TABLE `opleidingsniveau` (
    `opleidingsniveau_id` INT PRIMARY KEY,
    `code_opleidingsniveau_client_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `opleidingsrichting_enum` (
    `opleidingsrichting_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `opleidingsrichting_enum` (`opleidingsrichting_enum_id`, value) VALUES
    (1, 'HOGER_ONDERWIJS_DERDE_FASE'),
    (2, 'HOGER_ONDERWIJS_EERSTE_FASE'),
    (3, 'HOGER_ONDERWIJS_TWEEDE_FASE'),
    (4, 'ONDERWIJS_AAN_KLEUTERS'),
    (5, 'PRIMAIR_ONDERWIJS'),
    (6, 'SECUNDAIR_ONDERWIJS_EERSTE_FASE'),
    (7, 'SECUNDAIR_ONDERWIJS_TWEEDE_FASE');

CREATE TABLE `reintegratievoorziening` (
    `reintegratievoorziening_id` INT PRIMARY KEY,
    `code_type` INT,
    `datum_einde` DATE,
    `datum_einde_verlengde_beslistermijn` DATE,
    `datum_ingebruikname` DATE,
    `datum_inname` DATE,
    `datum_start` DATE,
    `datum_start_voorlopige_toekenning` DATE,
    `datum_verwacht_einde` DATE,
    `loonkostensubsidie_id` INT,
    `omschrijving` TEXT,
    `omschrijving_type` TEXT,
    `registratienummer_reintegratievoorziening` INT,
    `toelichting_omschrijving` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `rijbewijs_certificaat` (
    `rijbewijs_certificaat_id` INT PRIMARY KEY,
    `beschrijving` TEXT,
    `code_soort_rijbewijs` VARCHAR(12),
    `geldig_tot` DATE,
    `geldig_vanaf` DATE,
    `indicatie_geldigheid_rijbewijs` BOOLEAN,
    `naam_certificaat` VARCHAR(255),
    `nummer_certificaat` TEXT,
    `verstrekkende_partij` VARCHAR(255),
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `setu_job_category_enum` (
    `setu_job_category_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `setu_job_category_enum` (`setu_job_category_enum_id`, value) VALUES
    (1, 'ADMINISTRATIEVE_SECRETARIAT'),
    (2, 'AGRICULTURAL_CATTLE_BREEDING_ANIMAL_CARE_NATURE_CONSERVATION'),
    (3, 'BUILDING_INDUSTRY'),
    (4, 'BUSINESS_SERVICES_RETAIL_TRADE'),
    (5, 'CATERING_TOURISM'),
    (6, 'CLEANING_HOUSEKEEING_CLEAN_UP'),
    (7, 'CONSULTING_STAFF_POLICY'),
    (8, 'CULTURE_ARTS_CREATIVE'),
    (9, 'CUSTOMER_SERVICE_CALL_CENTRE_RECEPTION'),
    (10, 'DESIGN_ARCHITECTURE_GRAPHICAL'),
    (11, 'EDITIOR_JOURNALISM'),
    (12, 'EDUCATION_TRAINING'),
    (13, 'FINANCIAL_ADMINISTRATIEVE_ACCOUNTING'),
    (14, 'GOVERNMENT_SERVICE_GOVERNMENT'),
    (15, 'HEALTH_CARE_MEDICAL_NURSING_PARAMEDICAL'),
    (16, 'IT_ICT_SOFTWARE_DEVELOPMENT_INTERNET'),
    (17, 'LEGAL'),
    (18, 'MARKETING_ADVERTISEMENT_PUBLIC_RELATIONS_COMMUNICATION'),
    (19, 'PERSONAL_HEALTH_CAR'),
    (20, 'PERSONNEL_MATTERS_HUMAN_RESOURCES_EMPLOYMENT_FINDING'),
    (21, 'PRODUCTION_CRAFTS'),
    (22, 'RESEARCH_SCIENCE_LABORATORY'),
    (23, 'SALES_COMMERCIAL'),
    (24, 'SECURITY_DEFENCE_AUXILIARY_SERVICE'),
    (25, 'SPORT_RELAXATION'),
    (26, 'TECHNOLOGY_ENGINEERING');

CREATE TABLE `soort_werk_enum` (
    `soort_werk_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_werk_enum` (`soort_werk_enum_id`, value) VALUES
    (1, 'AANPAKKEN'),
    (2, 'HELPEN'),
    (3, 'MAKEN'),
    (4, 'VERKOPEN'),
    (5, 'VERVOEREN');

CREATE TABLE `soort_ontheffing_enum` (
    `soort_ontheffing_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_ontheffing_enum` (`soort_ontheffing_enum_id`, value) VALUES
    (1, 'OUDER_MET_KIND_5'),
    (2, 'SOCIAAL_MEDISCH_PERMANENT_'),
    (3, 'SOCIAAL_MEDISCH_TIJDELIJK_');

CREATE TABLE `taalbeheersing` (
    `taalbeheersing_id` INT PRIMARY KEY,
    `leesvaardigheid_enum_id` INT,
    `moedertaal` BOOLEAN,
    `schrijfvaardigheid_enum_id` INT,
    `spreekvaardigheid_enum_id` INT,
    `taalcode` TEXT,
    `taalnaam` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `taalbeheersing_nederlands` (
    `taalbeheersing_nederlands_id` INT PRIMARY KEY,
    `gespreksvaardigheid_nederlands_enum_id` INT,
    `leesvaardigheid_nederlands_enum_id` INT,
    `luistervaardigheid_nederlands_enum_id` INT,
    `ontheffing_taaleis` BOOLEAN,
    `schrijfvaardigheid_nederlands_enum_id` INT,
    `spreeksvaardigheid_nederlands_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `taalvaardigheid_enum` (
    `taalvaardigheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `taalvaardigheid_enum` (`taalvaardigheid_enum_id`, value) VALUES
    (1, 'ARM'),
    (2, 'GOED'),
    (3, 'MIDDELMATIG'),
    (4, 'UITSTEKEND'),
    (5, 'VOLDOENDE');

CREATE TABLE `vaardigheidsvaststelling` (
    `vaardigheidsvaststelling_id` INT PRIMARY KEY,
    `datum_laatste_vaststelling` DATE,
    `indicatie_mate_van_vaardigheid_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `vervoermiddel_enum` (
    `vervoermiddel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `vervoermiddel_enum` (`vervoermiddel_enum_id`, value) VALUES
    (1, 'ANDERS'),
    (2, 'AUTO'),
    (3, 'BROMFIETS_SCOOTER'),
    (4, 'FIETS'),
    (5, 'GEEN'),
    (6, 'LOPEN'),
    (7, 'MOTORFIETS'),
    (8, 'OPENBAAR_VERVOER'),
    (9, 'OPENBAAR_VERVOER_WEEKEND_OV_'),
    (10, 'OPENBAAR_VERVOER_WEEK_OV_');

CREATE TABLE `vervoersmogelijkheden_enum` (
    `vervoersmogelijkheden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `vervoersmogelijkheden_enum` (`vervoersmogelijkheden_enum_id`, value) VALUES
    (1, 'ANDERS'),
    (2, 'AUTO'),
    (3, 'BROMFIETS_SCOOTER'),
    (4, 'FIETS'),
    (5, 'GEEN'),
    (6, 'LOPEN'),
    (7, 'MOTORFIETS'),
    (8, 'OPENBAAR_VERVOER'),
    (9, 'OPENBAAR_VERVOER_WEEKEND_OV_'),
    (10, 'OPENBAAR_VERVOER_WEEK_OV_');

CREATE TABLE `voorkeur` (
    `voorkeur_id` INT PRIMARY KEY,
    `bezit_persoonlijke_ov_kaart` BOOLEAN,
    `branche_code` INT,
    `branche_naam` TEXT,
    `gegevens_werklocatie` VARCHAR(255),
    `nummer_ovk` INT,
    `soort_baan_enum_id` INT,
    `soort_werk_enum_id` INT,
    `toelichting_vervoersmiddel` TEXT,
    `verloopdatum_ovk` DATE,
    `vervoermiddel_enum_id` INT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `vrijstelling_arbeidsplicht` (
    `vrijstelling_arbeidsplicht_id` INT PRIMARY KEY,
    `code_reden_vrijheidstelling` INT,
    `code_vrijstelling` INT,
    `datum_einde` DATE,
    `datum_start` DATE,
    `indicatie_vrijstelling` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `werkervaring` (
    `werkervaring_id` INT PRIMARY KEY,
    `aantal_jaren_werkzaam_in_beroep` INT,
    `toelichting_beroep` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `werkzaamheden_als_mantelzorger` (
    `werkzaamheden_anders_dan_in_arbeidsverhouding_id` INT PRIMARY KEY,
    `andere_mantelzorgtaken` BOOLEAN,
    `hulp_bij_medicatie` BOOLEAN,
    `mantelzorgovereenkomst_afgesloten` BOOLEAN,
    `mantelzorgverkalring_verstrekt` BOOLEAN,
    `omschrijving_andere_mantelzorgtaken` TEXT,
    `te_bespreken_mantelzorgtaken` TEXT,
    `toezicht_houden` BOOLEAN,
    `vervoer_en_begeleiding` BOOLEAN,
    `verzorgde_actviteiten` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `werkzaamheden_anders_dan_in_arbeidsverhouding` (
    `werkzaamheden_anders_dan_in_arbeidsverhouding_id` INT PRIMARY KEY,
    `aantal_uren_gemiddeld_week` INT,
    `bedrag_netto_inkomsten_uit_wadia` DECIMAL(10,2),
    `code_maatschappelijke_context_enum_id` INT,
    `datum_aanvang_werkzaamheden` DATE,
    `datum_einde_werkzaamheden` DATE,
    `functienaam` TEXT,
    `omschrijving_reden_einde_werkzaamheden` TEXT,
    `omschrijving_werkzaamheden` TEXT,
    `persoon_organisatie_waarbij` TEXT,
    `werkzoekende_id` INT
) ENGINE=InnoDB;

CREATE TABLE `werkzoekende` (
    `werkzoekende_id` INT PRIMARY KEY,
    `beschikbaar_voor_arbeid_id` INT,
    `datum_aanvang_werkzoekende` DATE,
    `datum_einde_werkzoekende` DATE,
    `doel_reintegratievoorziening_id` INT,
    `flexibiliteit_id` INT,
    `mobiliteit_id` INT,
    `ontheffing_id` INT,
    `opleidingsniveau_id` INT,
    `taalbeheersing_nederlands_id` INT,
    `vrijstelling_arbeidsplicht_id` INT
) ENGINE=InnoDB;

CREATE TABLE `zelfredzaamheid_score` (
    `zelfredzaamheid_score_id` INT PRIMARY KEY,
    `datum_beoordeling` DATE,
    `domein_van_zelfredzaamheid_enum_id` INT,
    `indicatie_hulp_aanwezig` BOOLEAN,
    `kenmerk_beoordelaar` VARCHAR(200),
    `werkzoekende_id` INT,
    `woongemeente` VARCHAR(255),
    `zrm_score` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `zrm_score_enum` (
    `zrm_score_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `zrm_score_enum` (`zrm_score_enum_id`, value) VALUES
    (1, 'ACUTE_PROBLEMATIEK'),
    (2, 'BEPERKT_ZELFREDZAAM'),
    (3, 'NIET_ZELFREDZAAM'),
    (4, 'VOLDOENDE_ZELFREDZAAM'),
    (5, 'VOLLEDIG_ZELFREDZAAM');

ALTER TABLE `opleidingsnaam_gecodeerd` ADD CONSTRAINT fk_opleidingsnaam_gecodeerd_gen_opleidingsnaam FOREIGN KEY (`opleidingsnaam_id`) REFERENCES `opleidingsnaam` (`opleidingsnaam_id`);
-- Generalization to opleidingsnaam

ALTER TABLE `opleidingsnaam_ongecodeerd` ADD CONSTRAINT fk_opleidingsnaam_ongecodeerd_gen_opleidingsnaam FOREIGN KEY (`opleidingsnaam_id`) REFERENCES `opleidingsnaam` (`opleidingsnaam_id`);
-- Generalization to opleidingsnaam

ALTER TABLE `werkzaamheden_als_mantelzorger` ADD CONSTRAINT fk_wrkzmhdn_als_mntlzrgr_gen_wrkzmhdn_anders_dan_in_arbdsvrhdng FOREIGN KEY (`werkzaamheden_anders_dan_in_arbeidsverhouding_id`) REFERENCES `werkzaamheden_anders_dan_in_arbeidsverhouding` (`werkzaamheden_anders_dan_in_arbeidsverhouding_id`);
-- Generalization to werkzaamheden_anders_dan_in_arbeidsverhouding

ALTER TABLE `zelfredzaamheid_score` ADD CONSTRAINT fk_zelfredzaamheid_score_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 1..*, Connector_ID: 11625)

ALTER TABLE `werkzaamheden_anders_dan_in_arbeidsverhouding` ADD CONSTRAINT fk_werkzaamheden_anders_dan_in_arbeidsverhouding_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11627)

ALTER TABLE `werkervaring` ADD CONSTRAINT fk_werkervaring_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11629)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_vrijstelling_arbeidsplicht FOREIGN KEY (`vrijstelling_arbeidsplicht_id`) REFERENCES `vrijstelling_arbeidsplicht` (`vrijstelling_arbeidsplicht_id`);
-- unnamed (1 to 0..1, Connector_ID: 11630)

ALTER TABLE `voorkeur` ADD CONSTRAINT fk_voorkeur_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11631)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_taalbeheersing_nederlands FOREIGN KEY (`taalbeheersing_nederlands_id`) REFERENCES `taalbeheersing_nederlands` (`taalbeheersing_nederlands_id`);
-- unnamed (1 to 1, Connector_ID: 11632)

ALTER TABLE `taalbeheersing` ADD CONSTRAINT fk_taalbeheersing_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 1..*, Connector_ID: 11633)

ALTER TABLE `rijbewijs_certificaat` ADD CONSTRAINT fk_rijbewijs_certificaat_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11634)

ALTER TABLE `reintegratievoorziening` ADD CONSTRAINT fk_reintegratievoorziening_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11635)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_opleidingsniveau FOREIGN KEY (`opleidingsniveau_id`) REFERENCES `opleidingsniveau` (`opleidingsniveau_id`);
-- unnamed (1 to 0..1, Connector_ID: 11636)

ALTER TABLE `opleidingsnaam_gecodeerd` ADD CONSTRAINT fk_opleidingsnaam_gecodeerd_heeft_synoniem FOREIGN KEY (`heeft_synoniem_opleidingsnaam_gecodeerd_id`) REFERENCES `opleidingsnaam_gecodeerd` (`opleidingsnaam_id`);
-- heeft_synoniem (0..* to 1, Connector_ID: 11638)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_opleidingsniveau FOREIGN KEY (`opleidingsniveau_id`) REFERENCES `opleidingsniveau` (`opleidingsniveau_id`);
-- unnamed (1 to 0..*, Connector_ID: 11640)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_opleidingsnaam FOREIGN KEY (`opleidingsnaam_id`) REFERENCES `opleidingsnaam` (`opleidingsnaam_id`);
-- unnamed (1 to 1, Connector_ID: 11641)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_ontheffing FOREIGN KEY (`ontheffing_id`) REFERENCES `ontheffing` (`ontheffing_id`);
-- unnamed (1 to 0..1, Connector_ID: 11642)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_mobiliteit FOREIGN KEY (`mobiliteit_id`) REFERENCES `mobiliteit` (`mobiliteit_id`);
-- unnamed (1 to 0..1, Connector_ID: 11643)

ALTER TABLE `reintegratievoorziening` ADD CONSTRAINT fk_reintegratievoorziening_loonkostensubsidie FOREIGN KEY (`loonkostensubsidie_id`) REFERENCES `loonkostensubsidie` (`loonkostensubsidie_id`);
-- unnamed (0..1 to 0..1, Connector_ID: 11644)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_flexibiliteit FOREIGN KEY (`flexibiliteit_id`) REFERENCES `flexibiliteit` (`flexibiliteit_id`);
-- unnamed (1 to 0..1, Connector_ID: 11645)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_doel_reintegratievoorziening FOREIGN KEY (`doel_reintegratievoorziening_id`) REFERENCES `doel_reintegratievoorziening` (`doel_reintegratievoorziening_id`);
-- unnamed (1 to 0..1, Connector_ID: 11646)

ALTER TABLE `doelgroepenregister` ADD CONSTRAINT fk_doelgroepenregister_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 1..*, Connector_ID: 11647)

ALTER TABLE `beschikbaar_voor_bemiddeling` ADD CONSTRAINT fk_beschikbaar_voor_bemiddeling_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11648)

ALTER TABLE `werkzoekende` ADD CONSTRAINT fk_werkzoekende_beschikbaar_voor_arbeid FOREIGN KEY (`beschikbaar_voor_arbeid_id`) REFERENCES `beschikbaar_voor_arbeid` (`beschikbaar_voor_arbeid_id`);
-- unnamed (1 to 0..1, Connector_ID: 11649)

ALTER TABLE `bemiddelingsactiviteit` ADD CONSTRAINT fk_bemiddelingsactiviteit_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 0..*, Connector_ID: 11650)

ALTER TABLE `bemiddelingsberoep` ADD CONSTRAINT fk_bemiddelingsberoep_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (0..* to 1, Connector_ID: 11651)

ALTER TABLE `arbeidsvermogen` ADD CONSTRAINT fk_arbeidsvermogen_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 1..*, Connector_ID: 11652)

ALTER TABLE `arbeidsverhouding` ADD CONSTRAINT fk_arbeidsverhouding_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (0..* to 1, Connector_ID: 11653)

ALTER TABLE `arbeidsperiode` ADD CONSTRAINT fk_arbeidsperiode_arbeidsverhouding FOREIGN KEY (`arbeidsverhouding_id`) REFERENCES `arbeidsverhouding` (`arbeidsverhouding_id`);
-- unnamed (1 to 1..*, Connector_ID: 11654)

ALTER TABLE `arbeidsmarktkwalificaties` ADD CONSTRAINT fk_arbeidsmarktkwalificaties_werkzoekende FOREIGN KEY (`werkzoekende_id`) REFERENCES `werkzoekende` (`werkzoekende_id`);
-- unnamed (1 to 1..*, Connector_ID: 11655)

ALTER TABLE `arbeidsmarktkwalificaties` ADD CONSTRAINT fk_arbdsmrktkwlfcts_code_taalbeheersing_mondeling_enum_id FOREIGN KEY (`code_taalbeheersing_mondeling_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- code_taalbeheersing_mondeling_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `arbeidsmarktkwalificaties` ADD CONSTRAINT fk_arbdsmrktkwlfcts_code_taalbeheersing_schriftelijk_enum_id FOREIGN KEY (`code_taalbeheersing_schriftelijk_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- code_taalbeheersing_schriftelijk_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `arbeidsmarktkwalificaties` ADD CONSTRAINT fk_arbeidsmarktkwalificaties_code_werk_en_denkniveau_enum_id FOREIGN KEY (`code_werk_en_denkniveau_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- code_werk_en_denkniveau_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `bemiddelingsactiviteit` ADD CONSTRAINT fk_bmddlngsctvtt_omschrijving_soort_contactbemiddeling_enum_id FOREIGN KEY (`omschrijving_soort_contactbemiddeling_enum_id`) REFERENCES `kanaal_contactmoment_enum` (`kanaal_contactmoment_enum_id`);
-- omschrijving_soort_contactbemiddeling_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikbaar_voor_arbeid` ADD CONSTRAINT fk_beschikbaar_voor_arbeid_dagbeschikbaarheid_enum_id FOREIGN KEY (`dagbeschikbaarheid_enum_id`) REFERENCES `dag_beschikbaarheid_enum` (`dag_beschikbaarheid_enum_id`);
-- dagbeschikbaarheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `beschikbaar_voor_arbeid` ADD CONSTRAINT fk_beschikbaar_voor_arbeid_interval_opzegtermijn_enum_id FOREIGN KEY (`interval_opzegtermijn_enum_id`) REFERENCES `interval_opzegtermijn_enum` (`interval_opzegtermijn_enum_id`);
-- interval_opzegtermijn_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `doelgroepenregister` ADD CONSTRAINT fk_doelgroepenregister_baanafspraak_enum_id FOREIGN KEY (`baanafspraak_enum_id`) REFERENCES `soort_werk_enum` (`soort_werk_enum_id`);
-- baanafspraak_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `doelgroepenregister` ADD CONSTRAINT fk_doelgroepenregister_indicatie_doelgroepen_register_enum_id FOREIGN KEY (`indicatie_doelgroepen_register_enum_id`) REFERENCES `indicatie_doelgroepenregister_enum` (`indicatie_doelgroepenregister_enum_id`);
-- indicatie_doelgroepen_register_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `mobiliteit` ADD CONSTRAINT fk_mobiliteit_code_vervoermiddel_enum_id FOREIGN KEY (`code_vervoermiddel_enum_id`) REFERENCES `vervoermiddel_enum` (`vervoermiddel_enum_id`);
-- code_vervoermiddel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ontheffing` ADD CONSTRAINT fk_ontheffing_ontheffen_verplichtingen_enum_id FOREIGN KEY (`ontheffen_verplichtingen_enum_id`) REFERENCES `ontheffingsverplichting_enum` (`ontheffingsverplichting_enum_id`);
-- ontheffen_verplichtingen_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_code_leerweg_mbo_enum_id FOREIGN KEY (`code_leerweg_mbo_enum_id`) REFERENCES `code_leerweg_mbo_enum` (`code_leerweg_mbo_enum_id`);
-- code_leerweg_mbo_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_code_niveau_opleiding_enum_id FOREIGN KEY (`code_niveau_opleiding_enum_id`) REFERENCES `code_niveau_opleiding_enum` (`code_niveau_opleiding_enum_id`);
-- code_niveau_opleiding_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_code_status_opleiding_enum_id FOREIGN KEY (`code_status_opleiding_enum_id`) REFERENCES `code_status_opleiding_enum` (`code_status_opleiding_enum_id`);
-- code_status_opleiding_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_code_tijds_beslag_opleiding_enum_id FOREIGN KEY (`code_tijds_beslag_opleiding_enum_id`) REFERENCES `code_tijdsbeslag_opleiding_enum` (`code_tijdsbeslag_opleiding_enum_id`);
-- code_tijds_beslag_opleiding_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_opleidingsrichting_enum_id FOREIGN KEY (`opleidingsrichting_enum_id`) REFERENCES `opleidingsrichting_enum` (`opleidingsrichting_enum_id`);
-- opleidingsrichting_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleiding` ADD CONSTRAINT fk_opleiding_opleidingstype_enum_id FOREIGN KEY (`opleidingstype_enum_id`) REFERENCES `opleidingsrichting_enum` (`opleidingsrichting_enum_id`);
-- opleidingstype_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleidingsnaam_gecodeerd` ADD CONSTRAINT fk_opleidingsnaam_gecodeerd_code_opleidingsnaam_enum_id FOREIGN KEY (`code_opleidingsnaam_enum_id`) REFERENCES `code_opleidingsnaam_enum` (`code_opleidingsnaam_enum_id`);
-- code_opleidingsnaam_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `opleidingsniveau` ADD CONSTRAINT fk_opleidingsniveau_code_opleidingsniveau_client_enum_id FOREIGN KEY (`code_opleidingsniveau_client_enum_id`) REFERENCES `code_opleidingsniveau_cliënt_enum` (`code_opleidingsniveau_cliënt_enum_id`);
-- code_opleidingsniveau_client_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing` ADD CONSTRAINT fk_taalbeheersing_leesvaardigheid_enum_id FOREIGN KEY (`leesvaardigheid_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- leesvaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing` ADD CONSTRAINT fk_taalbeheersing_schrijfvaardigheid_enum_id FOREIGN KEY (`schrijfvaardigheid_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- schrijfvaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing` ADD CONSTRAINT fk_taalbeheersing_spreekvaardigheid_enum_id FOREIGN KEY (`spreekvaardigheid_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- spreekvaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing_nederlands` ADD CONSTRAINT fk_taalbeheersing_nederlands_gsprksvrdghd_nederlands_enum_id FOREIGN KEY (`gespreksvaardigheid_nederlands_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- gespreksvaardigheid_nederlands_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing_nederlands` ADD CONSTRAINT fk_taalbeheersing_nederlands_leesvaardigheid_nederlands_enum_id FOREIGN KEY (`leesvaardigheid_nederlands_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- leesvaardigheid_nederlands_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing_nederlands` ADD CONSTRAINT fk_taalbeheersing_nederlands_lstrvrdghd_nederlands_enum_id FOREIGN KEY (`luistervaardigheid_nederlands_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- luistervaardigheid_nederlands_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing_nederlands` ADD CONSTRAINT fk_taalbeheersing_nederlands_schrjfvrdghd_nederlands_enum_id FOREIGN KEY (`schrijfvaardigheid_nederlands_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- schrijfvaardigheid_nederlands_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalbeheersing_nederlands` ADD CONSTRAINT fk_taalbeheersing_nederlands_sprksvrdghd_nederlands_enum_id FOREIGN KEY (`spreeksvaardigheid_nederlands_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- spreeksvaardigheid_nederlands_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vaardigheidsvaststelling` ADD CONSTRAINT fk_vrdghdsvststllng_indicatie_mate_van_vaardigheid_enum_id FOREIGN KEY (`indicatie_mate_van_vaardigheid_enum_id`) REFERENCES `taalvaardigheid_enum` (`taalvaardigheid_enum_id`);
-- indicatie_mate_van_vaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `voorkeur` ADD CONSTRAINT fk_voorkeur_soort_baan_enum_id FOREIGN KEY (`soort_baan_enum_id`) REFERENCES `setu_job_category_enum` (`setu_job_category_enum_id`);
-- soort_baan_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `voorkeur` ADD CONSTRAINT fk_voorkeur_soort_werk_enum_id FOREIGN KEY (`soort_werk_enum_id`) REFERENCES `soort_werk_enum` (`soort_werk_enum_id`);
-- soort_werk_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `voorkeur` ADD CONSTRAINT fk_voorkeur_vervoermiddel_enum_id FOREIGN KEY (`vervoermiddel_enum_id`) REFERENCES `vervoermiddel_enum` (`vervoermiddel_enum_id`);
-- vervoermiddel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `werkzaamheden_anders_dan_in_arbeidsverhouding` ADD CONSTRAINT fk_wrkzmhdn_andrs_dan_in_arbdsvrhdng_cd_mtschppljk_cntxt_enum_id FOREIGN KEY (`code_maatschappelijke_context_enum_id`) REFERENCES `code_mtschppljk_context_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum` (`code_mtschppljk_cntxt_wrkzmhdn_anders_dan_in_arbdsvrhdng_enum_id`);
-- code_maatschappelijke_context_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `zelfredzaamheid_score` ADD CONSTRAINT fk_zelfredzaamheid_score_domein_van_zelfredzaamheid_enum_id FOREIGN KEY (`domein_van_zelfredzaamheid_enum_id`) REFERENCES `domein_van_zelfredzaamheid_enum` (`domein_van_zelfredzaamheid_enum_id`);
-- domein_van_zelfredzaamheid_enum_id (1 to 1, Connector_ID: enum_ref)

