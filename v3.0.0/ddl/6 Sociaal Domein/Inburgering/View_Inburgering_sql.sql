CREATE TABLE `aandachtspunt` (
    `aandachtspunt_id` INT PRIMARY KEY,
    `aandachtspunt_omschrijving_enum_id` INT,
    `eind_datum` DATE,
    `heeft_inburgeraar_id` INT,
    `start_datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `aanvraag_verlenging_inburgeringstermijn` (
    `aanvraag_verlenging_inburgeringstermijn_id` INT PRIMARY KEY,
    `beoordeling_aanvraag_verlenging_enum_id` INT,
    `verlengings_grond` TEXT
) ENGINE=InnoDB;

CREATE TABLE `asiel_statushouder` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `digi_d_aangevraagd` BOOLEAN,
    `emailadres_verblijf_azc` VARCHAR(40),
    `heeft_taalvaardigheid_id` INT,
    `is_gekoppeld_aan` VARCHAR(40),
    `is_gekoppeld_aan_gemeente_id` INT,
    `land_rijbewijs` VARCHAR(50),
    `neemt_deel_voorbereiding_op_inburgering_id` INT,
    `rijbewijs` BOOLEAN,
    `telefoonnummer_verblijf_azc` VARCHAR(10),
    `verblijft_verblijfplaats_azc_id` INT
) ENGINE=InnoDB;

CREATE TABLE `b1_route` (
    `b1_route_id` INT PRIMARY KEY,
    `aantal_gratis_examenpogingen_tegoed` INT,
    `examen_datum` DATE,
    `gevolgde_uren_participatie_taalles` INT,
    `onderdeel_van__leerroute_id` INT,
    `reden_geen_resultaat` TEXT,
    `resultaat` INT
) ENGINE=InnoDB;

CREATE TABLE `beoordeling_aanvraag_verlenging_enum` (
    `beoordeling_aanvraag_verlenging_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `beoordeling_aanvraag_verlenging_enum` (`beoordeling_aanvraag_verlenging_enum_id`, value) VALUES
    (1, 'NIETTOEGESTAAN'),
    (2, 'TOEGESTAAN');

CREATE TABLE `brede_intake` (
    `brede_intake_id` INT PRIMARY KEY,
    `aantal_uren_alfabetiserings_onderwijs` INT,
    `datum_tot_peildatum` DATE,
    `eind_datum` DATE,
    `gevolgde_uren_knm_en_taalles` INT,
    `heeft_leerroute_id` INT,
    `onderdeel_van_inburgeringstraject_id` INT,
    `start_datum` DATE,
    `uren_geoorloofd_verzuim` INT,
    `uren_ongeoorloofd_verzuim` INT
) ENGINE=InnoDB;

CREATE TABLE `classificatie_arm_tot_uitstekend_enum` (
    `classificatie_arm_tot_uitstekend_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`, value) VALUES
    (1, 'ARM'),
    (2, 'GOED'),
    (3, 'MIDDELMATIG'),
    (4, 'UITSTEKEND'),
    (5, 'VOLDOENDE');

CREATE TABLE `classificatie_voldoende_onvoldoende_enum` (
    `classificatie_voldoende_onvoldoende_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `classificatie_voldoende_onvoldoende_enum` (`classificatie_voldoende_onvoldoende_enum_id`, value) VALUES
    (1, 'ONVOLDOENDE'),
    (2, 'VOLDOENDE');

CREATE TABLE `diplomawaardering` (
    `diplomawaardering_id` INT PRIMARY KEY,
    `diploma_waardering_nederlands_niveau` BOOLEAN,
    `diploma_waardering_richting_enum_id` INT,
    `diploma_waardering_voor_enum_id` INT,
    `heeft_aangevraagd_asiel_statushouder_id` INT,
    `niveau_competentie_enum_id` INT,
    `waardering_aangevraagd` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `doelgroep_enum` (
    `doelgroep_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `doelgroep_enum` (`doelgroep_enum_id`, value) VALUES
    (1, 'ARBEIDSMIGRANTEN_MET_VESTIGINGSINTENTIE'),
    (2, 'EU_BURGERS'),
    (3, 'EXPATS_EN_KENNISMIGRANTEN'),
    (4, 'GEZINSMIGRANTEN'),
    (5, 'INTERNATIONALE_STUDENTEN_BLIJVERS_'),
    (6, 'KWETSBARE_NIEUWKOMERS'),
    (7, 'NIEUWKOMERS'),
    (8, 'OUDKOMERS');

CREATE TABLE `doel_enum` (
    `doel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `doel_enum` (`doel_enum_id`, value) VALUES
    (1, 'BETAALD_WERKEN'),
    (2, 'BETAAL_WERKEN_NAAR_VERMOGEN'),
    (3, 'MAATSCHAPPELIJK_FIT_WORDEN'),
    (4, 'ONDERNEMEN'),
    (5, 'OPLEIDING_MET_STUDIEFINANCIERING'),
    (6, 'WERKFIT_WORDEN');

CREATE TABLE `educatie` (
    `educatie_id` INT PRIMARY KEY,
    `educatie_diploma_enum_id` INT,
    `educatie_in_bezit` BOOLEAN,
    `educatie_land` VARCHAR(255),
    `educatie_tot` DATE,
    `educatie_van` DATE,
    `heeft_gevolgd_asiel_statushouder_id` INT,
    `opleiding` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `enum_aandachtspunt_enum` (
    `enum_aandachtspunt_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_aandachtspunt_enum` (`enum_aandachtspunt_enum_id`, value) VALUES
    (1, 'DIGITALE_VAARDIGHEDEN'),
    (2, 'FINANCIEN'),
    (3, 'JUSTITIE'),
    (4, 'LICHAAMELIJKE_GEZONDHEID'),
    (5, 'PSYCHISCHE_GEZONDHEID'),
    (6, 'TAAL'),
    (7, 'VERSLAVING'),
    (8, 'WOONSITUATIE'),
    (9, 'ZORGTAKEN');

CREATE TABLE `enum_ontwikkelwens_enum` (
    `enum_ontwikkelwens_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `enum_ontwikkelwens_enum` (`enum_ontwikkelwens_enum_id`, value) VALUES
    (1, 'BETAALD_WERKEN'),
    (2, 'BETAALD_WERKEN_MET_EEN_OPLEIDING'),
    (3, 'BETAALD_WERKEN_NAAR_VERMOGEN'),
    (4, 'ONDERNEMEN'),
    (5, 'OPLEIDING_VOLGEN'),
    (6, 'PASSENDE_DAGBESTEDING_HEBBEN'),
    (7, 'TAALVAARDIGHEDEN_OPDOEN'),
    (8, 'VRIJWILLIGERSWERK'),
    (9, 'WERKERVARING_OPDOEN'),
    (10, 'WERKNEMERSVAARDIGHEDEN_ONTWIKKELEN');

CREATE TABLE `examen` (
    `examen_id` INT PRIMARY KEY,
    `afgerond_met_inburgeringstraject_id` INT,
    `examen_resultaat` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `examenonderdeel` (
    `examenonderdeel_id` INT PRIMARY KEY,
    `behaalde_score` INT,
    `datum_registratie_uitslag` DATE,
    `examen_onderdeel_specificatie` TEXT,
    `examen_id` INT,
    `ontheffing` BOOLEAN,
    `ontheffing_voor_ontheffing_id` INT,
    `reden_vrijstelling` VARCHAR(200),
    `resultaat` INT
) ENGINE=InnoDB;

CREATE TABLE `gemeente` (
    `gemeente_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_gemeente` DATE,
    `datum_einde_geldigheid_gemeente` DATE,
    `gemeentecode` VARCHAR(4),
    `gemeente_geometrie` GEOMETRY,
    `gemeentenaam` VARCHAR(80),
    `gemeentenaam_nen` VARCHAR(24),
    `identificatie` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `gezins_migrant_en_overige_migrant` (
    `natuurlijk_persoon_id` INT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE `hoofddoel` (
    `hoofddoel_id` INT PRIMARY KEY,
    `doel_enum_id` INT,
    `eind_datum` DATE,
    `heeft_inburgeraar_id` INT,
    `start_datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `ict_vaardigheid` (
    `ict_vaardigheid_id` INT PRIMARY KEY,
    `bezit_asiel_statushouder_id` INT,
    `ictvaardigheid` BOOLEAN,
    `niveau_ict_vaardigheid_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inburgeraar` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `doelgroep` INT,
    `gedetailleerde_doelgroep_enum_id` INT,
    `heeft_aanvraag_verlenging_inburgeringstermijn_id` INT,
    `heeft_een_inburgeringsplicht_id` INT,
    `voor_inburgerings_aanbod_id` INT
) ENGINE=InnoDB;

CREATE TABLE `inburgerings_aanbod` (
    `inburgerings_aanbod_id` INT PRIMARY KEY,
    `contract_id` INT,
    `cursus_instelling` VARCHAR(200),
    `datum_aanvang_taalschakel_traject` DATE,
    `datum_einde_cursus` DATE,
    `datum_inburgerings_aanbod` DATE,
    `datum_taalschakel_diploma` DATE,
    `indicator_alfabetisering_enum_id` INT,
    `participatie_deelname_enum_id` INT,
    `taalschakel_traject` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `inburgeringsplicht` (
    `inburgeringsplicht_id` INT PRIMARY KEY,
    `beschikking_voldaan_inburgeringsplicht` TEXT,
    `datum_eind` DATE,
    `datum_gewijzigd_inburgeringsplicht` DATE,
    `datum_gewijzigd_wordt_behandeld_als` DATE,
    `datum_start` DATE,
    `inburgeraar_specialisatie` TEXT,
    `indicator_inburgeringsplicht` BOOLEAN,
    `reden_geen_inburgeringsplicht` TEXT,
    `uitkomst_leerbaarheidstoets_enum_id` INT,
    `v_nummer` INT,
    `wordt_behandels_als` TEXT
) ENGINE=InnoDB;

CREATE TABLE `inburgeringstermijn` (
    `inburgeringstermijn_id` INT PRIMARY KEY,
    `beoordeling_aanvraag_aanvraag_verlenging_inburgeringstermijn_id` INT,
    `boete_bedrag` DECIMAL(10,2),
    `datum_aanvang_inburgeringstermijn` DATE,
    `datum_boete` DATE,
    `datum_einde_inburgeringstermijn` DATE,
    `heeft_inburgeringsplicht_id` INT,
    `vooraankondiging_boete` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `inburgeringstraject` (
    `inburgeringstraject_id` INT PRIMARY KEY,
    `heeft_inburgeringsplicht_id` INT,
    `uitkomst_leerbaarheidstoets` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `introductiemodule` (
    `introductiemodule_id` INT PRIMARY KEY,
    `bestaat_uit_voorbereiding_op_inburgering_id` INT,
    `deelname_introductie_module` BOOLEAN,
    `module_naam` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_gmnt_is_ovrggn_in` (
    `kp_gmnt_is_ovrggn_in_id` INT PRIMARY KEY,
    `is_overgegaan_in_1_id` INT,
    `is_overgegaan_in_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `leerroute` (
    `leerroute_id` INT PRIMARY KEY,
    `afgesproken_in_pip_id` INT,
    `examen_a2` BOOLEAN,
    `geen_leerbaarheidstoets_zb` BOOLEAN,
    `geschatte_intensiteit_b1_route` VARCHAR(255),
    `indicator_alfabetisering_enum_id` INT,
    `indicator_mag_opleiding_afmaken` BOOLEAN,
    `indicator_toestemming_examen_a2` VARCHAR(255),
    `leerroute_type` VARCHAR(255),
    `niveau` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `map` (
    `map_id` INT PRIMARY KEY,
    `datum_eindgesprek_map` DATE,
    `indicator_verwijtbaar` BOOLEAN,
    `onderdeel_van_leerroute_id` INT,
    `reden_niet_succesvol_voltooid` VARCHAR(200),
    `resultaat` INT
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat` VARCHAR(255),
    `anummer` VARCHAR(20),
    `bijzonder_nederlanderschap` VARCHAR(50),
    `burgerservicenummer` VARCHAR(9),
    `datum_geboorte` CHAR(8),
    `datum_overlijden` CHAR(8),
    `geboorteland` VARCHAR(255),
    `geboorteplaats` VARCHAR(200),
    `geslachtsaanduiding` VARCHAR(1),
    `geslachtsnaam` VARCHAR(200),
    `geslachtsnaam_aanschrijving` VARCHAR(200),
    `handlichting` VARCHAR(50),
    `indicatie_afscherming_persoonsgegevens` BOOLEAN,
    `indicatie_overleden` BOOLEAN,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `ontheffing` (
    `ontheffing_id` INT PRIMARY KEY,
    `beslissing_ontheffing` BOOLEAN,
    `datum_ontheffing` DATE,
    `ontheffing_inburgeringsplicht_id` INT
) ENGINE=InnoDB;

CREATE TABLE `ontwikkelwens` (
    `ontwikkelwens_id` INT PRIMARY KEY,
    `eind_datum` DATE,
    `heeft_inburgeraar_id` INT,
    `ontwikkelwens_omschrijving_enum_id` INT,
    `start_datum` DATE
) ENGINE=InnoDB;

CREATE TABLE `opleidingsniveau_enum` (
    `opleidingsniveau_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `opleidingsniveau_enum` (`opleidingsniveau_enum_id`, value) VALUES
    (1, 'BASISNIVEAU'),
    (2, 'GEEN_BASISOPLEIDING'),
    (3, 'HBO_NIVEAU'),
    (4, 'LBO_MAVO_NIVEAU'),
    (5, 'MBO_HAVO_VWO_NIVEAU'),
    (6, 'NIET_VAN_TOEPASSING'),
    (7, 'WETENSCHAPPELIJK_ONDERWIJS');

CREATE TABLE `participatie_deelname_enum` (
    `participatie_deelname_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `participatie_deelname_enum` (`participatie_deelname_enum_id`, value) VALUES
    (1, 'ONVOLDOENDE'),
    (2, 'VOLDOENDE');

CREATE TABLE `pip` (
    `pip_id` INT PRIMARY KEY,
    `bevat_inburgerings_aanbod_id` INT,
    `dagtekening_initiele_pip` DATE,
    `dagtekening_pip` DATE,
    `email_contact_persoon` TEXT,
    `indicator_mag_opleiding_afmaken` BOOLEAN,
    `naam_contact_persoon` TEXT
) ENGINE=InnoDB;

CREATE TABLE `presentie_taalles_enum` (
    `presentie_taalles_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `presentie_taalles_enum` (`presentie_taalles_enum_id`, value) VALUES
    (1, 'ALTIJD_AANWEZIG'),
    (2, 'NOOIT_AANWEZIG'),
    (3, 'WEL_NIET_AANWEZIG');

CREATE TABLE `pvt` (
    `pvt_id` INT PRIMARY KEY,
    `datum_ondertekening_pvt` DATE,
    `onderdeel_van_leerroute_id` INT,
    `reden_niet_voldaan` VARCHAR(200),
    `resultaat` INT,
    `verwijtbaar_niet_voldaan` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `subdoel_aandachtspunt` (
    `subdoel_aandachtspunt_id` INT PRIMARY KEY,
    `aandachtspunt_id` INT,
    `eind_datum` DATE,
    `start_datum` DATE,
    `subdoel` TEXT
) ENGINE=InnoDB;

CREATE TABLE `subdoel_betaald_werken_enum` (
    `subdoel_betaald_werken_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_betaald_werken_enum` (`subdoel_betaald_werken_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_WERKEN_EN_BEHOUD_MIJN_WERK_SUCCESVOL'),
    (2, 'IK_HEB_MIJN_SOLLICITATIEVAARDIGHEDEN_ONTWIKKELD'),
    (3, 'IK_HEB_URENUITBREIDING_GEKREGEN'),
    (4, 'IK_HEB_WERK_GEVONDEN_WAARMEE_IK_UIT_DE_BIJSTAND_GA'),
    (5, 'IK_WEET_WAT_MIJN_KWALITEITEN_ZIJN'),
    (6, 'IK_WEET_WELK_WERK_BIJ_MIJ_PAST');

CREATE TABLE `subdoel_betaald_werken_met_een_opleiding_enum` (
    `subdoel_betaald_werken_met_een_opleiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_betaald_werken_met_een_opleiding_enum` (`subdoel_betaald_werken_met_een_opleiding_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_EEN_BBL_OPLEIDING_WERKEN_EN_LEREN_'),
    (2, 'IK_VOLG_EEN_OPLEIDING_NAAST_MIJN_PARTTIME_BETAALDE_BAAN'),
    (3, 'IK_WEET_WELKE_OPLEIDING_PAST_BIJ_MIJN_MOGELIJKHEDEN');

CREATE TABLE `subdoel_betaald_werken_naar_vermogen_enum` (
    `subdoel_betaald_werken_naar_vermogen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_betaald_werken_naar_vermogen_enum` (`subdoel_betaald_werken_naar_vermogen_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_WERKEN_EN_BEHOUD_MIJN_WERK_SUCCESVOL'),
    (2, 'IK_HEB_URENUITBREIDING_GEKREGEN'),
    (3, 'IK_HEB_WERK_GEVONDEN_WAARMEE_IK_UIT_DE_BIJSTAND_GA'),
    (4, 'IK_WEET_HOEVEEL_UUR_IK_KAN_WERKEN'),
    (5, 'IK_WEET_WAT_MIJN_KWALITEITEN_ZIJN'),
    (6, 'IK_WEET_WELK_WERK_BIJ_MIJN_PAST');

CREATE TABLE `subdoel_digitale_vaardigheden_enum` (
    `subdoel_digitale_vaardigheden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_digitale_vaardigheden_enum` (`subdoel_digitale_vaardigheden_enum_id`, value) VALUES
    (1, 'IK_HEB_VOLDOENDE_DIGITALE_VAARDIGHEDEN_OM_EEN_STAP_TE_ZETTEN_RICHTING_DE_ARBEIDSMARKT'),
    (2, 'IK_KAN_OMGAAN_MET_COMPUTER_SMARTPHONE_EN_TABLET_EN_KAN_ZELFSTANDIG_MAILEN_EN_ZOEKEN_OP_INTERNET');

CREATE TABLE `subdoel_eenzaamheid_enum` (
    `subdoel_eenzaamheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_eenzaamheid_enum` (`subdoel_eenzaamheid_enum_id`, value) VALUES
    (1, 'IK_HEB_EEN_NETWERK_WAARMEE_IK_SOCIALE_CONTACTEN_HEB'),
    (2, 'IK_HEB_VERTROUWEN_IN_MIJZELF');

CREATE TABLE `subdoel_financien_enum` (
    `subdoel_financien_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_financien_enum` (`subdoel_financien_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_DE_HULP_VOOR_MIJN_SCHULDEN'),
    (2, 'IK_HEB_GEEN_FINANCIELE_BELEMMERINGEN_OM_AAN_HET_WERK_TE_GAAN'),
    (3, 'IK_HEB_HULP_BIJ_HET_REGELEN_VAN_MIJN_FINANCIEN'),
    (4, 'IK_HEB_OVERZICHT_OVER_MIJN_FINANCIELE_SITUATIE_EN_HET_LUKT_MIJ_OM_ROND_TE_KOMEN');

CREATE TABLE `subdoel_justitie_enum` (
    `subdoel_justitie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_justitie_enum` (`subdoel_justitie_enum_id`, value) VALUES
    (1, 'IK_HEB_MIJN_PENITENTAIR_PROGRAMMA_SUCCESVOL_AFGEROND'),
    (2, 'IK_WEET_WAT_MIJN_MOGELIJKHEDEN_ZIJN_MET_MIJN_JUSTITIELE_VERLEDEN');

CREATE TABLE `subdoel_lichamelijke_gezondheid_enum` (
    `subdoel_lichamelijke_gezondheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_lichamelijke_gezondheid_enum` (`subdoel_lichamelijke_gezondheid_enum_id`, value) VALUES
    (1, 'IK_BEN_ONDER_BEHANDELING_VOOR_MIJN_LICHAMELIJKE_KLACHTEN'),
    (2, 'IK_HEB_EEN_BEOORDELING_ARBEIDSVERMOGEN_AANGEVRAAGD_BIJ_HET_UWV'),
    (3, 'IK_HEB_HULP_GEVRAAGD_VOOR_MIJN_LICHAMELIJKE_KLACHTEN'),
    (4, 'IK_HEB_VERTROUWEN_IN_MIJZELF'),
    (5, 'IK_WEET_WAT_MIJN_MOGELIJKHEDEN_ZIJN_ONDANKS_MIJN_LICHAMELIJKE_KLACHTEN');

CREATE TABLE `subdoel_ondernemen_enum` (
    `subdoel_ondernemen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_ondernemen_enum` (`subdoel_ondernemen_enum_id`, value) VALUES
    (1, 'IK_HEB_EEN_ONDERNEMINGSPLAN_GESCHREVEN'),
    (2, 'IK_HEB_MIJN_BBZ_AANVRAAG_INGEDIEND'),
    (3, 'IK_WEET_OF_IK_IN_AANMERKING_KOM_OM_TE_ONDERNEMEN_VANUIT_BIJSTAND'),
    (4, 'MIJN_BBZ_AANVRAAG_IS_TOEGEKEND');

CREATE TABLE `subdoel_ontwikkelwens` (
    `subdoel_ontwikkelwens_id` INT PRIMARY KEY,
    `eind_datum` DATE,
    `ontwikkelwens_id` INT,
    `start_datum` DATE,
    `subdoel` TEXT
) ENGINE=InnoDB;

CREATE TABLE `subdoel_opleiding_volgen_enum` (
    `subdoel_opleiding_volgen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_opleiding_volgen_enum` (`subdoel_opleiding_volgen_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_EEN_OPLEIDING'),
    (2, 'IK_WEET_WELKE_OPLEIDING_PAST_BIJ_MIJN_MOGELIJKHEDEN');

CREATE TABLE `subdoel_passende_dagbesteding_hebben_mtschppljk_fit_worden_enum` (
    `subdoel_passende_dgbstdng_hebben_mtschppljk_fit_worden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_passende_dagbesteding_hebben_mtschppljk_fit_worden_enum` (`subdoel_passende_dgbstdng_hebben_mtschppljk_fit_worden_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_EEN_PASSENDE_DAGBESTEDING');

CREATE TABLE `subdoel_psychische_gezondheid_enum` (
    `subdoel_psychische_gezondheid_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_psychische_gezondheid_enum` (`subdoel_psychische_gezondheid_enum_id`, value) VALUES
    (1, 'IK_BEN_ONDER_BEHANDELING_VOOR_MIJN_PSYCHISCHE_KLACHTEN'),
    (2, 'IK_HEB_EEN_BEOORDELING_ARBEIDSVERMOGEN_AANGEVRAAGD_BIJ_HET_UWV'),
    (3, 'IK_HEB_HULP_GEVRAAGD_VOOR_MIJN_PSYCHISCHE_KLACHTEN'),
    (4, 'IK_HEB_VERTROUWEN_IN_MIJZELF'),
    (5, 'IK_WEET_WAT_MIJN_MOGELIJKKHEDEN_ZIJN_ONDANKS_DE_PSYCHISCHE_KLACHTEN');

CREATE TABLE `subdoel_taalvaardigheden_opdoen_enum` (
    `subdoel_taalvaardigheden_opdoen_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_taalvaardigheden_opdoen_enum` (`subdoel_taalvaardigheden_opdoen_enum_id`, value) VALUES
    (1, 'IK_BEHEERS_DE_NEDERLANDSE_TAAL_VOLDOENDE_OM_AAN_HET_WERK_TE_GAAN_OF_TE_ONDERNEMEN');

CREATE TABLE `subdoel_taal_enum` (
    `subdoel_taal_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_taal_enum` (`subdoel_taal_enum_id`, value) VALUES
    (1, 'IK_BEHEERS_DE_NEDERLANDSE_TAAL_OP_HET_VOOR_MIJ_HOOGST_HAALBARE_NIVEAU'),
    (2, 'IK_BEHEERS_DE_NEDERLANDSE_TAAL_VOLDOENDE_OM_EEN_VOLGENDE_STAP_TE_KUNNEN_ZETTEN'),
    (3, 'IK_WEET_WAT_MIJN_NEDERLANDS_TAALNIVEAU_IS');

CREATE TABLE `subdoel_verslaving_enum` (
    `subdoel_verslaving_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_verslaving_enum` (`subdoel_verslaving_enum_id`, value) VALUES
    (1, 'IK_BEN_ONDER_BEHANDELING_VOOR_MIJN_VERSLAVINGSPROBLEMATIEK'),
    (2, 'IK_HEB_HULP_GEVRAAGD_VOOR_MIJN_VERSLAVINGSPROBLEMATIEK'),
    (3, 'IK_HEB_VERTROUWEN_IN_MIJZELF'),
    (4, 'IK_WEET_WAT_MIJN_MOGELIJKHEDEN_ZIJN_ONDANKS_DE_VERSLAVINGSPROBLEMATIEK');

CREATE TABLE `subdoel_vrijwilligerswerk_doen_maatschappelijk_fit_worden_enum` (
    `subdoel_vrjwllgrswrk_doen_maatschappelijk_fit_worden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_vrijwilligerswerk_doen_maatschappelijk_fit_worden_enum` (`subdoel_vrjwllgrswrk_doen_maatschappelijk_fit_worden_enum_id`, value) VALUES
    (1, 'IK_BEN_GESTART_MET_VRIJWILLIGERSWERK');

CREATE TABLE `subdoel_werkervaring_opdoen_werkfit_worden_enum` (
    `subdoel_werkervaring_opdoen_werkfit_worden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_werkervaring_opdoen_werkfit_worden_enum` (`subdoel_werkervaring_opdoen_werkfit_worden_enum_id`, value) VALUES
    (1, 'IK_HEB_OPGEBOUWD_IN_HET_AANTAL_UREN_WAT_IK_KAN_WERKEN'),
    (2, 'IK_HEB_WERKERVARING_OPGEDAAN_IN_EEN_FUNCTIE'),
    (3, 'IK_WEET_HOEVEEL_UREN_IK_KAN_WERKEN'),
    (4, 'IK_WEET_WAT_MIJN_KWALTITEITEN_ZIJN');

CREATE TABLE `subdoel_werknemersvaardigheden_ontwikkelen_werkfit_worden_enum` (
    `subdoel_wrknmrsvrdghdn_ontwikkelen_werkfit_worden_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_werknemersvaardigheden_ontwikkelen_werkfit_worden_enum` (`subdoel_wrknmrsvrdghdn_ontwikkelen_werkfit_worden_enum_id`, value) VALUES
    (1, 'IK_HEB_EEN_WERKRITME'),
    (2, 'IK_HEB_OPGEBOUWD_IN_HET_AANTAL_UREN_WAT_IK_KAN_WERKEN'),
    (3, 'IK_WEET_HOEVEEL_UREN_IK_KAN_WERKEN'),
    (4, 'IK_WEET_WAT_ER_VAN_MIJN_VERWACHT_WORDT_ALS_WERKNEMER'),
    (5, 'IK_WEET_WAT_MIJN_KWALITEITEN_ZIJN');

CREATE TABLE `subdoel_woonsituatie_enum` (
    `subdoel_woonsituatie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_woonsituatie_enum` (`subdoel_woonsituatie_enum_id`, value) VALUES
    (1, 'IK_HEB_ERVOOR_GEZORGD_DAT_MIJN_WOONSITUATIE_VERBETERD'),
    (2, 'IK_HEB_HULP_GEVRAAGD_OM_MIJN_WOONSITUATIE_TE_VERBETEREN');

CREATE TABLE `subdoel_zorgtaken_enum` (
    `subdoel_zorgtaken_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `subdoel_zorgtaken_enum` (`subdoel_zorgtaken_enum_id`, value) VALUES
    (1, 'IK_HEB_KINDEROPVANG_VOOR_MIJN_KINDEREN'),
    (2, 'IK_KAN_MIJN_ZORGTAKEN_MANTELZORG_OVERDRAGEN_AAN_ANDEREN'),
    (3, 'IK_KRIJG_BETAALD_VOOR_MIJN_WERKZAAMHEDEN_ALS_MANTELZORGER_VANUIT_PGB_'),
    (4, 'IK_WEET_HOE_IK_MIJN_ZORGTAKEN_KAN_COMBINEREN_MET_EEN_BAAN_OPLEIDING_OF_ANDERE_ACTIVITEIT'),
    (5, 'IK_WEET_OF_IK_VANUIT_PGB_BETAALD_KAN_KRIJGEN_VOOR_MIJN_WERKZAAMHEDEN_ALS_MANTELZORGER');

CREATE TABLE `taalvaardigheid` (
    `taalvaardigheid_id` INT PRIMARY KEY,
    `einde_van_taalles_actviteit` DATE,
    `opleidingsniveau_geschat` TEXT,
    `presentie_taalles` TEXT,
    `resultaat_taalles_enum_id` INT,
    `resultaat_toets_spreekvaardigheid` INT,
    `resultaat_toets_taalleerbaarheid` INT,
    `score` INT,
    `start_van_taalles_actviteit` DATE,
    `taalles_activiteit` BOOLEAN,
    `taalvaardigheid_mondeling_enum_id` INT,
    `taalvaardigheid_overall_enum_id` INT,
    `taalvaardigheid_schriftelijk_enum_id` INT,
    `toets_spreekvaardigheid_enum_id` INT,
    `toets_taalleerbaarheid_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `training` (
    `training_id` INT PRIMARY KEY,
    `heeft_gevolgd_asiel_statushouder_id` INT,
    `periode_training` TEXT,
    `resultaat_training_enum_id` INT,
    `training_gevolgd` BOOLEAN
) ENGINE=InnoDB;

CREATE TABLE `uitkomst_leerbaarheidstoets_enum` (
    `uitkomst_leerbaarheidstoets_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `uitkomst_leerbaarheidstoets_enum` (`uitkomst_leerbaarheidstoets_enum_id`, value) VALUES
    (1, 'B1_ROUTE'),
    (2, 'ONDERWIJSROUTE'),
    (3, 'Z_ROUTE');

CREATE TABLE `verblijfplaats_azc` (
    `verblijfplaats_azc_id` INT PRIMARY KEY,
    `huisnummer` TEXT,
    `plaats` VARCHAR(255),
    `straatnummer` TEXT
) ENGINE=InnoDB;

CREATE TABLE `verlengings_grond` (
    `verlengings_grond_id` INT PRIMARY KEY,
    `aanvraag_verlenging_inburgeringstermijn_id` INT,
    `aanwezigheid_aanvraag_verlening` BOOLEAN,
    `datum_aanvang_verlengingsgrond` DATE,
    `datum_beoordeling_verlengingsgrond` DATE,
    `datum_einde_verlengingsgrond` DATE,
    `verlenging_in_weken` INT,
    `verlengingsgrondslag` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `voorbereiding_op_inburgering` (
    `voorbereiding_op_inburgering_id` INT PRIMARY KEY,
    `datum_instemming` DATE,
    `instemming_deelname_voorinburgering` BOOLEAN,
    `reden` TEXT
) ENGINE=InnoDB;

CREATE TABLE `vreemdeling` (
    `natuurlijk_persoon_id` INT PRIMARY KEY,
    `sociaal_referent` VARCHAR(10),
    `v_nummer` VARCHAR(10)
) ENGINE=InnoDB;

CREATE TABLE `vrijstelling` (
    `vrijstelling_id` INT PRIMARY KEY,
    `datum_vrijstelling` DATE,
    `eindoordeel_vrijstelling` TEXT,
    `vrijstelling_inburgeringsplicht_id` INT,
    `vrijstelling_voor_examenonderdeel_id` INT
) ENGINE=InnoDB;

CREATE TABLE `werk` (
    `werk_id` INT PRIMARY KEY,
    `ambitie` TEXT,
    `asiel_statushouder_id` INT,
    `beroep` VARCHAR(255),
    `beroep_tot` DATE,
    `beroep_van` DATE,
    `contact_uaf` TEXT,
    `cv_gemaakt` BOOLEAN,
    `soort_aanstelling` VARCHAR(255),
    `taak` TEXT,
    `taak_tot` DATE,
    `taak_van` DATE,
    `vrije_tekst_besteding` TEXT
) ENGINE=InnoDB;

CREATE TABLE `wordt_behandeld_als_enum` (
    `wordt_behandeld_als_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `wordt_behandeld_als_enum` (`wordt_behandeld_als_enum_id`, value) VALUES
    (1, 'ASIELSTATUSHOUDER'),
    (2, 'GEZINSMIGRANT'),
    (3, 'OVERIGEMIGRANT');

ALTER TABLE `asiel_statushouder` ADD CONSTRAINT fk_asiel_statushouder_gen_inburgeraar FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `inburgeraar` (`natuurlijk_persoon_id`);
-- Generalization to inburgeraar

ALTER TABLE `gezins_migrant_en_overige_migrant` ADD CONSTRAINT fk_gezins_migrant_en_overige_migrant_gen_inburgeraar FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `inburgeraar` (`natuurlijk_persoon_id`);
-- Generalization to inburgeraar

ALTER TABLE `inburgeraar` ADD CONSTRAINT fk_inburgeraar_gen_vreemdeling FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `vreemdeling` (`natuurlijk_persoon_id`);
-- Generalization to vreemdeling

ALTER TABLE `vreemdeling` ADD CONSTRAINT fk_vreemdeling_gen_natuurlijk_persoon FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`natuurlijk_persoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY (`is_overgegaan_in_1_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 10996)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY (`is_overgegaan_in_2_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 10996)

ALTER TABLE `subdoel_ontwikkelwens` ADD CONSTRAINT fk_subdoel_ontwikkelwens_ontwikkelwens FOREIGN KEY (`ontwikkelwens_id`) REFERENCES `ontwikkelwens` (`ontwikkelwens_id`);
-- unnamed (0 to 0..*, Connector_ID: 11922)

ALTER TABLE `map` ADD CONSTRAINT fk_map_onderdeel_van FOREIGN KEY (`onderdeel_van_leerroute_id`) REFERENCES `leerroute` (`leerroute_id`);
-- onderdeel_van (0..1 to 1, Connector_ID: 11924)

ALTER TABLE `pvt` ADD CONSTRAINT fk_pvt_onderdeel_van FOREIGN KEY (`onderdeel_van_leerroute_id`) REFERENCES `leerroute` (`leerroute_id`);
-- onderdeel_van (0..1 to 1, Connector_ID: 11925)

ALTER TABLE `leerroute` ADD CONSTRAINT fk_leerroute_afgesproken_in FOREIGN KEY (`afgesproken_in_pip_id`) REFERENCES `pip` (`pip_id`);
-- afgesproken_in (0..1 to 1, Connector_ID: 11926)

ALTER TABLE `introductiemodule` ADD CONSTRAINT fk_introductiemodule_bestaat_uit FOREIGN KEY (`bestaat_uit_voorbereiding_op_inburgering_id`) REFERENCES `voorbereiding_op_inburgering` (`voorbereiding_op_inburgering_id`);
-- bestaat_uit (1 to 1..*, Connector_ID: 11927)

ALTER TABLE `inburgeringstraject` ADD CONSTRAINT fk_inburgeringstraject_heeft FOREIGN KEY (`heeft_inburgeringsplicht_id`) REFERENCES `inburgeringsplicht` (`inburgeringsplicht_id`);
-- heeft (1 to 1, Connector_ID: 11928)

ALTER TABLE `inburgeringstermijn` ADD CONSTRAINT fk_inburgeringstermijn_heeft FOREIGN KEY (`heeft_inburgeringsplicht_id`) REFERENCES `inburgeringsplicht` (`inburgeringsplicht_id`);
-- heeft (1 to 1..*, Connector_ID: 11929)

ALTER TABLE `vrijstelling` ADD CONSTRAINT fk_vrijstelling_vrijstelling FOREIGN KEY (`vrijstelling_inburgeringsplicht_id`) REFERENCES `inburgeringsplicht` (`inburgeringsplicht_id`);
-- vrijstelling (1 to 0..*, Connector_ID: 11930)

ALTER TABLE `ontheffing` ADD CONSTRAINT fk_ontheffing_ontheffing FOREIGN KEY (`ontheffing_inburgeringsplicht_id`) REFERENCES `inburgeringsplicht` (`inburgeringsplicht_id`);
-- ontheffing (1 to 0..*, Connector_ID: 11931)

ALTER TABLE `pip` ADD CONSTRAINT fk_pip_bevat FOREIGN KEY (`bevat_inburgerings_aanbod_id`) REFERENCES `inburgerings_aanbod` (`inburgerings_aanbod_id`);
-- bevat (1 to 1, Connector_ID: 11932)

ALTER TABLE `inburgeraar` ADD CONSTRAINT fk_inburgeraar_voor FOREIGN KEY (`voor_inburgerings_aanbod_id`) REFERENCES `inburgerings_aanbod` (`inburgerings_aanbod_id`);
-- voor (1 to 1..*, Connector_ID: 11933)

ALTER TABLE `inburgeraar` ADD CONSTRAINT fk_inburgeraar_heeft_een FOREIGN KEY (`heeft_een_inburgeringsplicht_id`) REFERENCES `inburgeringsplicht` (`inburgeringsplicht_id`);
-- heeft_een (1 to 1, Connector_ID: 11934)

ALTER TABLE `ontwikkelwens` ADD CONSTRAINT fk_ontwikkelwens_heeft FOREIGN KEY (`heeft_inburgeraar_id`) REFERENCES `inburgeraar` (`natuurlijk_persoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11935)

ALTER TABLE `hoofddoel` ADD CONSTRAINT fk_hoofddoel_heeft FOREIGN KEY (`heeft_inburgeraar_id`) REFERENCES `inburgeraar` (`natuurlijk_persoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11937)

ALTER TABLE `examenonderdeel` ADD CONSTRAINT fk_examenonderdeel_ontheffing_voor FOREIGN KEY (`ontheffing_voor_ontheffing_id`) REFERENCES `ontheffing` (`ontheffing_id`);
-- ontheffing_voor (1 to 0..*, Connector_ID: 11939)

ALTER TABLE `vrijstelling` ADD CONSTRAINT fk_vrijstelling_vrijstelling_voor FOREIGN KEY (`vrijstelling_voor_examenonderdeel_id`) REFERENCES `examenonderdeel` (`examenonderdeel_id`);
-- vrijstelling_voor (1 to 1, Connector_ID: 11940)

ALTER TABLE `examenonderdeel` ADD CONSTRAINT fk_examenonderdeel_examen FOREIGN KEY (`examen_id`) REFERENCES `examen` (`examen_id`);
-- unnamed (0..* to 1, Connector_ID: 11941)

ALTER TABLE `examen` ADD CONSTRAINT fk_examen_afgerond_met FOREIGN KEY (`afgerond_met_inburgeringstraject_id`) REFERENCES `inburgeringstraject` (`inburgeringstraject_id`);
-- afgerond_met (0..1 to 1, Connector_ID: 11942)

ALTER TABLE `brede_intake` ADD CONSTRAINT fk_brede_intake_onderdeel_van FOREIGN KEY (`onderdeel_van_inburgeringstraject_id`) REFERENCES `inburgeringstraject` (`inburgeringstraject_id`);
-- onderdeel_van (1 to 1, Connector_ID: 11943)

ALTER TABLE `brede_intake` ADD CONSTRAINT fk_brede_intake_heeft FOREIGN KEY (`heeft_leerroute_id`) REFERENCES `leerroute` (`leerroute_id`);
-- heeft (0..1 to 1, Connector_ID: 11944)

ALTER TABLE `b1_route` ADD CONSTRAINT fk_b1_route_onderdeel_van FOREIGN KEY (`onderdeel_van__leerroute_id`) REFERENCES `leerroute` (`leerroute_id`);
-- onderdeel_van_ (0..1 to 1, Connector_ID: 11945)

ALTER TABLE `diplomawaardering` ADD CONSTRAINT fk_diplomawaardering_heeft_aangevraagd FOREIGN KEY (`heeft_aangevraagd_asiel_statushouder_id`) REFERENCES `asiel_statushouder` (`natuurlijk_persoon_id`);
-- heeft_aangevraagd (1 to 0..*, Connector_ID: 11946)

ALTER TABLE `werk` ADD CONSTRAINT fk_werk_asiel_statushouder FOREIGN KEY (`asiel_statushouder_id`) REFERENCES `asiel_statushouder` (`natuurlijk_persoon_id`);
-- unnamed (1 to 0..*, Connector_ID: 11948)

ALTER TABLE `ict_vaardigheid` ADD CONSTRAINT fk_ict_vaardigheid_bezit FOREIGN KEY (`bezit_asiel_statushouder_id`) REFERENCES `asiel_statushouder` (`natuurlijk_persoon_id`);
-- bezit (1 to 0..*, Connector_ID: 11949)

ALTER TABLE `asiel_statushouder` ADD CONSTRAINT fk_asiel_statushouder_verblijft FOREIGN KEY (`verblijft_verblijfplaats_azc_id`) REFERENCES `verblijfplaats_azc` (`verblijfplaats_azc_id`);
-- verblijft (0..* to 0..1, Connector_ID: 11950)

ALTER TABLE `educatie` ADD CONSTRAINT fk_educatie_heeft_gevolgd FOREIGN KEY (`heeft_gevolgd_asiel_statushouder_id`) REFERENCES `asiel_statushouder` (`natuurlijk_persoon_id`);
-- heeft_gevolgd (1 to 0..*, Connector_ID: 11951)

ALTER TABLE `asiel_statushouder` ADD CONSTRAINT fk_asiel_statushouder_heeft FOREIGN KEY (`heeft_taalvaardigheid_id`) REFERENCES `taalvaardigheid` (`taalvaardigheid_id`);
-- heeft (1 to 1, Connector_ID: 11952)

ALTER TABLE `asiel_statushouder` ADD CONSTRAINT fk_asiel_statushouder_is_gekoppeld_aan FOREIGN KEY (`is_gekoppeld_aan_gemeente_id`) REFERENCES `gemeente` (`gemeente_id`);
-- is_gekoppeld_aan_ (0..* to 0..1, Connector_ID: 11953)

ALTER TABLE `training` ADD CONSTRAINT fk_training_heeft_gevolgd FOREIGN KEY (`heeft_gevolgd_asiel_statushouder_id`) REFERENCES `asiel_statushouder` (`natuurlijk_persoon_id`);
-- heeft_gevolgd (1 to 0..*, Connector_ID: 11954)

ALTER TABLE `asiel_statushouder` ADD CONSTRAINT fk_asiel_statushouder_neemt_deel FOREIGN KEY (`neemt_deel_voorbereiding_op_inburgering_id`) REFERENCES `voorbereiding_op_inburgering` (`voorbereiding_op_inburgering_id`);
-- neemt_deel (1 to 1, Connector_ID: 11955)

ALTER TABLE `inburgeraar` ADD CONSTRAINT fk_inburgeraar_heeft FOREIGN KEY (`heeft_aanvraag_verlenging_inburgeringstermijn_id`) REFERENCES `aanvraag_verlenging_inburgeringstermijn` (`aanvraag_verlenging_inburgeringstermijn_id`);
-- heeft (1 to 0..1, Connector_ID: 11957)

ALTER TABLE `verlengings_grond` ADD CONSTRAINT fk_verlengings_grond_aanvraag_verlenging_inburgeringstermijn FOREIGN KEY (`aanvraag_verlenging_inburgeringstermijn_id`) REFERENCES `aanvraag_verlenging_inburgeringstermijn` (`aanvraag_verlenging_inburgeringstermijn_id`);
-- unnamed (1 to 1..*, Connector_ID: 11958)

ALTER TABLE `inburgeringstermijn` ADD CONSTRAINT fk_inburgeringstermijn_beoordeling_aanvraag FOREIGN KEY (`beoordeling_aanvraag_aanvraag_verlenging_inburgeringstermijn_id`) REFERENCES `aanvraag_verlenging_inburgeringstermijn` (`aanvraag_verlenging_inburgeringstermijn_id`);
-- beoordeling_aanvraag (1 to 1..*, Connector_ID: 11959)

ALTER TABLE `aandachtspunt` ADD CONSTRAINT fk_aandachtspunt_heeft FOREIGN KEY (`heeft_inburgeraar_id`) REFERENCES `inburgeraar` (`natuurlijk_persoon_id`);
-- heeft (1 to 0..*, Connector_ID: 11960)

ALTER TABLE `subdoel_aandachtspunt` ADD CONSTRAINT fk_subdoel_aandachtspunt_aandachtspunt FOREIGN KEY (`aandachtspunt_id`) REFERENCES `aandachtspunt` (`aandachtspunt_id`);
-- unnamed (0 to 0..*, Connector_ID: 11961)

ALTER TABLE `aandachtspunt` ADD CONSTRAINT fk_aandachtspunt_aandachtspunt_omschrijving_enum_id FOREIGN KEY (`aandachtspunt_omschrijving_enum_id`) REFERENCES `enum_aandachtspunt_enum` (`enum_aandachtspunt_enum_id`);
-- aandachtspunt_omschrijving_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `aanvraag_verlenging_inburgeringstermijn` ADD CONSTRAINT fk_anvrg_vrlngng_inbrgrngstrmjn_brdlng_aanvraag_vrlngng_enum_id FOREIGN KEY (`beoordeling_aanvraag_verlenging_enum_id`) REFERENCES `beoordeling_aanvraag_verlenging_enum` (`beoordeling_aanvraag_verlenging_enum_id`);
-- beoordeling_aanvraag_verlenging_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `diplomawaardering` ADD CONSTRAINT fk_diplomawaardering_diploma_waardering_richting_enum_id FOREIGN KEY (`diploma_waardering_richting_enum_id`) REFERENCES `opleidingsniveau_enum` (`opleidingsniveau_enum_id`);
-- diploma_waardering_richting_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `diplomawaardering` ADD CONSTRAINT fk_diplomawaardering_diploma_waardering_voor_enum_id FOREIGN KEY (`diploma_waardering_voor_enum_id`) REFERENCES `opleidingsniveau_enum` (`opleidingsniveau_enum_id`);
-- diploma_waardering_voor_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `diplomawaardering` ADD CONSTRAINT fk_diplomawaardering_niveau_competentie_enum_id FOREIGN KEY (`niveau_competentie_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- niveau_competentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `educatie` ADD CONSTRAINT fk_educatie_educatie_diploma_enum_id FOREIGN KEY (`educatie_diploma_enum_id`) REFERENCES `opleidingsniveau_enum` (`opleidingsniveau_enum_id`);
-- educatie_diploma_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `hoofddoel` ADD CONSTRAINT fk_hoofddoel_doel_enum_id FOREIGN KEY (`doel_enum_id`) REFERENCES `doel_enum` (`doel_enum_id`);
-- doel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ict_vaardigheid` ADD CONSTRAINT fk_ict_vaardigheid_niveau_ict_vaardigheid_enum_id FOREIGN KEY (`niveau_ict_vaardigheid_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- niveau_ict_vaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `inburgeraar` ADD CONSTRAINT fk_inburgeraar_gedetailleerde_doelgroep_enum_id FOREIGN KEY (`gedetailleerde_doelgroep_enum_id`) REFERENCES `doelgroep_enum` (`doelgroep_enum_id`);
-- gedetailleerde_doelgroep_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `inburgerings_aanbod` ADD CONSTRAINT fk_inburgerings_aanbod_indicator_alfabetisering_enum_id FOREIGN KEY (`indicator_alfabetisering_enum_id`) REFERENCES `classificatie_voldoende_onvoldoende_enum` (`classificatie_voldoende_onvoldoende_enum_id`);
-- indicator_alfabetisering_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `inburgerings_aanbod` ADD CONSTRAINT fk_inburgerings_aanbod_participatie_deelname_enum_id FOREIGN KEY (`participatie_deelname_enum_id`) REFERENCES `classificatie_voldoende_onvoldoende_enum` (`classificatie_voldoende_onvoldoende_enum_id`);
-- participatie_deelname_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `inburgeringsplicht` ADD CONSTRAINT fk_inburgeringsplicht_uitkomst_leerbaarheidstoets_enum_id FOREIGN KEY (`uitkomst_leerbaarheidstoets_enum_id`) REFERENCES `uitkomst_leerbaarheidstoets_enum` (`uitkomst_leerbaarheidstoets_enum_id`);
-- uitkomst_leerbaarheidstoets_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `leerroute` ADD CONSTRAINT fk_leerroute_indicator_alfabetisering_enum_id FOREIGN KEY (`indicator_alfabetisering_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- indicator_alfabetisering_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ontwikkelwens` ADD CONSTRAINT fk_ontwikkelwens_ontwikkelwens_omschrijving_enum_id FOREIGN KEY (`ontwikkelwens_omschrijving_enum_id`) REFERENCES `enum_ontwikkelwens_enum` (`enum_ontwikkelwens_enum_id`);
-- ontwikkelwens_omschrijving_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_resultaat_taalles_enum_id FOREIGN KEY (`resultaat_taalles_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- resultaat_taalles_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_taalvaardigheid_mondeling_enum_id FOREIGN KEY (`taalvaardigheid_mondeling_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- taalvaardigheid_mondeling_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_taalvaardigheid_overall_enum_id FOREIGN KEY (`taalvaardigheid_overall_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- taalvaardigheid_overall_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_taalvaardigheid_schriftelijk_enum_id FOREIGN KEY (`taalvaardigheid_schriftelijk_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- taalvaardigheid_schriftelijk_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_toets_spreekvaardigheid_enum_id FOREIGN KEY (`toets_spreekvaardigheid_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- toets_spreekvaardigheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `taalvaardigheid` ADD CONSTRAINT fk_taalvaardigheid_toets_taalleerbaarheid_enum_id FOREIGN KEY (`toets_taalleerbaarheid_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- toets_taalleerbaarheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `training` ADD CONSTRAINT fk_training_resultaat_training_enum_id FOREIGN KEY (`resultaat_training_enum_id`) REFERENCES `classificatie_arm_tot_uitstekend_enum` (`classificatie_arm_tot_uitstekend_enum_id`);
-- resultaat_training_enum_id (1 to 1, Connector_ID: enum_ref)

