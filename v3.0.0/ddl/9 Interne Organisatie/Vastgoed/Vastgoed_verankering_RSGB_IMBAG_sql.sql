CREATE TABLE `aard_zakelijk_recht` (
    `aard_zakelijk_recht_id` INT PRIMARY KEY,
    `code_aard_zakelijk_recht` INT,
    `datum_begin_geldigheid_aard_zakelijk_recht` DATE,
    `datum_einde_geldigheid_aard_zakelijk_recht` DATE,
    `naam_aard_zakelijk_recht` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `adelijke_titel_enum` (
    `adelijke_titel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `adelijke_titel_enum` (`adelijke_titel_enum_id`, value) VALUES
    (1, 'BARON'),
    (2, 'BARONES'),
    (3, 'GRAAF'),
    (4, 'GRAVIN'),
    (5, 'HERTOG'),
    (6, 'HERTOGIN'),
    (7, 'LEEG'),
    (8, 'MARKIES'),
    (9, 'MARKIEZIN'),
    (10, 'ONBEKEND'),
    (11, 'PRINS'),
    (12, 'PRINSES'),
    (13, 'RIDDER');

CREATE TABLE `adresseerbaar_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `heeft_als_hoofdadres_nummeraanduiding_id` INT,
    `identificatie` TEXT,
    `type_adresseerbaar_object_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `appartementsrechtsplitsing` (
    `appartementsrechtsplitsing_id` INT PRIMARY KEY,
    `ddentificatie_appartementsrechtsplitsing` VARCHAR(250),
    `type_splitsing_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `boolean_enum` (
    `boolean_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `boolean_enum` (`boolean_enum_id`, value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE `buurt` (
    `buurt_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `code` VARCHAR(2),
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_openbare_ruimte_id` INT,
    `ligt_in_wijk_id` INT,
    `naam` VARCHAR(40),
    `status_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `cultuurcode_bebouwd` (
    `cultuurcode_bebouwd_id` INT PRIMARY KEY,
    `code` INT,
    `datum_begin_geldigheid_cultuurcode_bebouwd` DATE,
    `datum_einde_geldigheid_cultuurcode_bebouwd` DATE,
    `naam_cultuurcode_bebouwd` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `cultuurcode_onbebouwd` (
    `cultuurcode_onbebouwd_id` INT PRIMARY KEY,
    `code` INT,
    `datum_begin_geldigheid_cultuurcode_onbebouwd` DATE,
    `datum_einde_geldigheid_cultuurcode_onbebouwd` DATE,
    `naam_cultuurcode_onbebouwd` VARCHAR(255)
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

CREATE TABLE `gebruiksdoel_enum` (
    `gebruiksdoel_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `gebruiksdoel_enum` (`gebruiksdoel_enum_id`, value) VALUES
    (1, 'BIJEENKOMSTFUNCTIE'),
    (2, 'CELFUNCTIE_'),
    (3, 'GEZONDHEIDSZORGFUNCTIE'),
    (4, 'INDUSTRIEFUNCTIE'),
    (5, 'KANTOORFUNCTIE'),
    (6, 'LEEG'),
    (7, 'LOGIESFUNCTIE'),
    (8, 'ONBEKEND'),
    (9, 'ONDERWIJSFUNCTIE_'),
    (10, 'OVERIGE_GEBRUIKSFUNCTIE_'),
    (11, 'SPORTFUNCTIE_'),
    (12, 'WINKELFUNCTIE_'),
    (13, 'WOONFUNCTIE_');

CREATE TABLE `gemeente` (
    `gemeente_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `gemeentecode` VARCHAR(4),
    `gemeentenaam` VARCHAR(80),
    `gemeentenaam_nen` VARCHAR(24),
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `geslacht_enum` (
    `geslacht_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `geslacht_enum` (`geslacht_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'MAN'),
    (3, 'ONBEKEND'),
    (4, 'VROUW');

CREATE TABLE `gezinsrelatie_enum` (
    `gezinsrelatie_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `gezinsrelatie_enum` (`gezinsrelatie_enum_id`, value) VALUES
    (1, 'ALLEENSTAAND_SAMENWONEND'),
    (2, 'ECHTGENOTE_BINNEN_GEZIN'),
    (3, 'HOOFD_GEZIN_MET_KIND_EREN_'),
    (4, 'HOOFD_GEZIN_ZONDER_KIND_EREN_'),
    (5, 'HOOFD_HUWELIJK_GELIJK_GESLACHT'),
    (6, 'HOOFD_PARTNERRELATIE'),
    (7, 'KIND'),
    (8, 'LEEG'),
    (9, 'ONBEKEND'),
    (10, 'OUDER_MET_KIND_EREN_');

CREATE TABLE `ingeschreven_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `adres_herkomst` VARCHAR(1),
    `anummer` VARCHAR(20),
    `beschrijving_locatie` VARCHAR(200),
    `buitenlands_reisdocument` VARCHAR(80),
    `burgerlijke_staat` INT,
    `datum_begin_geldigheid_verblijfplaats` DATE,
    `datum_einde_geldigheid_verblijfsplaats` DATE,
    `datum_inschrijving_gemeente` DATE,
    `datum_opschorting_bijhouding` DATE,
    `datum_vertrek_uit_nederland` CHAR(8),
    `datum_vestiging_nederland` CHAR(8),
    `gemeente_van_inschrijving` VARCHAR(80),
    `gezinsrelatie_enum_id` INT,
    `heeft_als_adres_nummeraanduiding_id` INT,
    `indicatie_geheim_enum_id` INT,
    `ingezetene_enum_id` INT,
    `land_waarnaar_vertrokken` VARCHAR(255),
    `land_waarvandaan_ingeschreven` VARCHAR(255),
    `ouder1` VARCHAR(40),
    `ouder2` VARCHAR(40),
    `ouder_1_ingeschreven_persoon_id` INT,
    `ouder_2_ingeschreven_persoon_id` INT,
    `partner_id` VARCHAR(40),
    `reden_einde_bewoning` VARCHAR(200),
    `reden_opschorting_bijhouding` VARCHAR(200),
    `signalering_reisdocument_enum_id` INT,
    `verblijfstitel` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kadastrale_onroerende_zaak` (
    `kadastrale_onroerende_zaak_id` INT PRIMARY KEY,
    `appartementsrechtvolgnummer` INT,
    `begrenzing` GEOMETRY,
    `cultuurcode_onbebouwd` VARCHAR(255),
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `gerelateerd_kadastrale_onroerende_zaak_id` INT,
    `identificatie` VARCHAR(250),
    `kadastrale_gemeente` VARCHAR(20),
    `kadastrale_gemeentecode` VARCHAR(20),
    `koopjaar` INT,
    `koopsom` DECIMAL(10,2),
    `land_inrichting_rente_bedrag` DECIMAL(10,2),
    `land_inrichting_rente_eindejaar` INT,
    `ligging` GEOMETRY,
    `locatie_omschrijving` VARCHAR(1000),
    `oppervlakte` INT,
    `perceelnummer` INT,
    `sectie` VARCHAR(2),
    `valutacode` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `kp_betrokken_bij` (
    `kp_betrokken_bij_id` INT PRIMARY KEY,
    `appartementsrechtsplitsing_id` INT,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `is_betrokken_bij_zakelijk_recht_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_onstaan_uit` (
    `kp_onstaan_uit_id` INT PRIMARY KEY,
    `appartementsrechtsplitsing_id` INT,
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `is_ontstaan_uit_zakelijk_recht_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_gmnt_is_ovrggn_in` (
    `kp_gmnt_is_ovrggn_in_id` INT PRIMARY KEY,
    `is_overgegaan_in_1_id` INT,
    `is_overgegaan_in_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` (
    `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id` INT PRIMARY KEY,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id` INT,
    `is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_ntntrljkprsn_ntrljkprsn` (
    `kp_ntntrljkprsn_ntrljkprsn_id` INT PRIMARY KEY,
    `niet_natuurlijk_persoon_id` INT,
    `natuurlijk_persoon_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vrbljfsbjct_pnd` (
    `kp_vrbljfsbjct_pnd_id` INT PRIMARY KEY,
    `verblijfsobject_id` INT,
    `pand_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_vstgdbjct_kdstrlnrrndzk` (
    `kp_vstgdbjct_kdstrlnrrndzk_id` INT PRIMARY KEY,
    `vastgoedobject_id` INT,
    `kadastrale_onroerende_zaak_id` INT
) ENGINE=InnoDB;

CREATE TABLE `kp_zkljkrcht_tnmstllng` (
    `kp_zkljkrcht_tnmstllng_id` INT PRIMARY KEY,
    `zakelijk_recht_id` INT,
    `tenaamstelling_id` INT
) ENGINE=InnoDB;

CREATE TABLE `ligplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `locatieonroerendezaak` (
    `locatieonroerendezaak_id` INT PRIMARY KEY,
    `adrestype_enum_id` INT,
    `cultuurcode_bebouwd` VARCHAR(255),
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `geometrie` GEOMETRY,
    `heeft_adresseerbaar_object_adresseerbaar_object_id` INT,
    `heeft_adres_kadastrale_onroerende_zaak_id` INT,
    `locatie_omschrijving` VARCHAR(800)
) ENGINE=InnoDB;

CREATE TABLE `monumenttypering_enum` (
    `monumenttypering_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `monumenttypering_enum` (`monumenttypering_enum_id`, value) VALUES
    (1, 'BESCHERMD_STADSGEZICHT'),
    (2, 'DEELS_RIJKSMONUMENT'),
    (3, 'GEEN_MONUMENT'),
    (4, 'GEMEENTELIJK_MONUMENT'),
    (5, 'JA'),
    (6, 'LEEG'),
    (7, 'NEE'),
    (8, 'ONBEKEND'),
    (9, 'RIJKSMONUMENT');

CREATE TABLE `nad_aanvulling_brp` (
    `nummeraanduiding_id` INT PRIMARY KEY,
    `opmerkingen` VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE `natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `aanduiding_naamgebruik` VARCHAR(50),
    `aanhef_aanschrijving` VARCHAR(50),
    `academische_titel` VARCHAR(80),
    `achternaam` VARCHAR(100),
    `adellijke_titel_of_predikaat_enum_id` INT,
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
    `indicatie_afscherming_persoonsgegevens_enum_id` INT,
    `indicatie_overleden_enum_id` INT,
    `land_overlijden` VARCHAR(255),
    `nationaliteit` VARCHAR(100),
    `overlijdensplaats` VARCHAR(200),
    `voorletters_aanschrijving` VARCHAR(20),
    `voornamen` VARCHAR(200),
    `voornamen_aanschrijving` VARCHAR(200),
    `voorvoegsel_geslachtsnaam` VARCHAR(80)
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

CREATE TABLE `niet_natuurlijk_persoon` (
    `rechtspersoon_id` INT PRIMARY KEY,
    `datum_aanvang` DATE,
    `datum_einde` DATE,
    `datum_uitschrijving` DATE,
    `datum_voortzetting` DATE,
    `faxnummer` VARCHAR(20),
    `ingeschreven_enum_id` INT,
    `in_oprichting_enum_id` INT,
    `kvk_nummer` VARCHAR(8),
    `nnpid` INT,
    `rechtsvorm_enum_id` INT,
    `rsin_nummer` VARCHAR(8),
    `statutaire_naam` VARCHAR(500),
    `statutaire_zetel` VARCHAR(40),
    `website_url` VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE `nummeraanduiding` (
    `nummeraanduiding_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `einde_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `heeft_als_nevenadres_adresseerbaar_object_id` INT,
    `huisletter` VARCHAR(1),
    `huisnummer` INT,
    `huisnummertoevoeging` VARCHAR(4),
    `identificatie` TEXT,
    `ligt_aan_openbare_ruimte_id` INT,
    `ligt_in_buurt_id` INT,
    `ligt_in_woonplaats_id` INT,
    `postcode` VARCHAR(6),
    `status_enum_id` INT,
    `type_adresseerbaar_object_enum_id` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `ontsluitingswijze_verdieping_enum` (
    `ontsluitingswijze_verdieping_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `ontsluitingswijze_verdieping_enum` (`ontsluitingswijze_verdieping_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'LIFT'),
    (3, 'ONBEKEND'),
    (4, 'ROLTRAP'),
    (5, 'TRAP');

CREATE TABLE `openbare_ruimte` (
    `openbare_ruimte_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `huisnummerrange_even_en_oneven_nummers` VARCHAR(11),
    `huisnummerrange_even_nummers` VARCHAR(11),
    `huisnummerrange_oneven_nummers` VARCHAR(11),
    `identificatie` TEXT,
    `label_naam` VARCHAR(80),
    `ligt_in_woonplaats_id` INT,
    `naam_openbareruimte` VARCHAR(80),
    `status_enum_id` INT,
    `straatcode` VARCHAR(80),
    `straatnaam` VARCHAR(24),
    `type_openbareruimte_enum_id` INT,
    `versie` INT,
    `wegsegment` GEOMETRY
) ENGINE=InnoDB;

CREATE TABLE `overig_benoemd_terrein` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `gebruiksdoel_overig_benoemd_terrein_enum_id` INT,
    `overig_benoemd_terrein_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `overig_gebouwd_object` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `bouwjaar` INT,
    `indicatie_planobject_enum_id` INT,
    `overig_gebouwd_object_identificatie` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `pand` (
    `pand_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `bruto_inhoud_pand` INT,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATETIME,
    `documentnummer` TEXT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie_bovenaanzicht` GEOMETRY,
    `geometrie_maaiveld` GEOMETRY,
    `geometrie_punt` GEOMETRY,
    `heeft_vastgoedobject_id` INT,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `oorspronkelijk_bouwjaar` INT,
    `oppervlakte` INT,
    `relatieve_hoogteligging` INT,
    `status_voortgang_bouw_enum_id` INT,
    `status_enum_id` INT,
    `versie` INT,
    `zonder_verblijfsobject_ligt_in_buurt_id` INT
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

CREATE TABLE `soort_rechtsvorm_enum` (
    `soort_rechtsvorm_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_rechtsvorm_enum` (`soort_rechtsvorm_enum_id`, value) VALUES
    (1, 'BESLOTEN_VENNOOTSCHAP'),
    (2, 'COMMANDITAIRE_VENNOOTSCHAP'),
    (3, 'COOPERATIE_EUROPEES_ECONOMISCHE_SAMENWERKING'),
    (4, 'EUROPESE_COOPERATIEVE_VENNOOTSCHAP'),
    (5, 'EUROPESE_NAAMLOZE_VENNOOTSCHAP'),
    (6, 'KAPITAALVENNOOTSCHAP_BINNEN_EER'),
    (7, 'KAPITAALVENNOOTSCHAP_BUITEN_EER'),
    (8, 'KERKELIJKE_ORGANISATIE'),
    (9, 'LEEG'),
    (10, 'MAATSCHAP'),
    (11, 'NAAMLOZE_VENNOOTSCHAP'),
    (12, 'ONBEKEND'),
    (13, 'ONDERLINGE_WAARBORG_MAATSCHAPPIJ'),
    (14, 'OVERIGE_BUITENLANDSE_RECHTSPERSOON_VENNOOTSCHAP'),
    (15, 'OVERIG_PRIVAATRECHTELIJKE_RECHTSPERSOON'),
    (16, 'PUBLIEKRECHTELIJKE_RECHTSPERSOON'),
    (17, 'REDERIJ'),
    (18, 'STICHTING'),
    (19, 'VENNOOTSCHAP_ONDER_FIRMA'),
    (20, 'VERENIGING'),
    (21, 'VERENIGING_VAN_EIGENAARS');

CREATE TABLE `soort_woonobject_enum` (
    `soort_woonobject_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `soort_woonobject_enum` (`soort_woonobject_enum_id`, value) VALUES
    (1, 'BIJZONDER_WOONGEBOUW'),
    (2, 'LEEG'),
    (3, 'ONBEKEND'),
    (4, 'OVERIG_WOONVERBLIJF'),
    (5, 'RECREATIEWONING'),
    (6, 'WONING'),
    (7, 'WOONEENHEID');

CREATE TABLE `standplaats` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `status` VARCHAR(255),
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `stat_ligplaats_standplaats_enum` (
    `stat_ligplaats_standplaats_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `stat_ligplaats_standplaats_enum` (`stat_ligplaats_standplaats_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'PLAATS_AANGEWEZEN'),
    (4, 'PLAATS_INGETROKKEN');

CREATE TABLE `status_nummeraanduiding_enum` (
    `status_nummeraanduiding_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_nummeraanduiding_enum` (`status_nummeraanduiding_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NAAMGEVING_INGETROKKEN'),
    (3, 'NAAMGEVING_UITGEGEVEN'),
    (4, 'ONBEKEND');

CREATE TABLE `status_openbare_ruimte_enum` (
    `status_openbare_ruimte_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NAAMGEVING_INGETROKKEN'),
    (3, 'NAAMGEVING_UITGEGEVEN'),
    (4, 'ONBEKEND');

CREATE TABLE `status_pand_enum` (
    `status_pand_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_pand_enum` (`status_pand_enum_id`, value) VALUES
    (1, 'BOUWAANVRAAG_ONTVANGEN'),
    (2, 'BOUWVERGUNNING_VERLEEND'),
    (3, 'BOUW_GESTART'),
    (4, 'LEEG'),
    (5, 'NIET_GEREALISEERD_PAND'),
    (6, 'ONBEKEND'),
    (7, 'PAND_BUITEN_GEBRUIK'),
    (8, 'PAND_GESLOOPT'),
    (9, 'PAND_IN_GEBRUIK'),
    (10, 'PAND_IN_GEBRUIK_NIET_INGEMETEN_'),
    (11, 'PAND_TEN_ONRECHTE_OPGEVOERD'),
    (12, 'SLOOPVERGUNNING_VERLEEND'),
    (13, 'VERBOUWING_PAND');

CREATE TABLE `status_verblijfsobject_enum` (
    `status_verblijfsobject_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_verblijfsobject_enum` (`status_verblijfsobject_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NIET_GEREALISEERD_VERBLIJFSOBJECT'),
    (3, 'ONBEKEND'),
    (4, 'VERBLIJFSOBJECT_BUITEN_GEBRUIK'),
    (5, 'VERBLIJFSOBJECT_GEVORMD'),
    (6, 'VERBLIJFSOBJECT_INGETROKKEN'),
    (7, 'VERBLIJFSOBJECT_IN_GEBRUIK'),
    (8, 'VERBLIJFSOBJECT_IN_GEBRUIK_NIET_INGEMETEN_');

CREATE TABLE `status_voortgang_bouw_enum` (
    `status_voortgang_bouw_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_voortgang_bouw_enum` (`status_voortgang_bouw_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'NIEUWBOUWVERGUNNING_INGETROKKEN'),
    (3, 'NIEUWBOUWVERGUNNING_VERLEEND'),
    (4, 'NIEUWBOUW_GEREED'),
    (5, 'NIEUWBOUW_GESTART'),
    (6, 'ONBEKEND'),
    (7, 'SLOOPVERGUNNING_INGETROKKEN'),
    (8, 'SLOOPVERGUNNING_VERLEEND'),
    (9, 'SLOOP_GEREED'),
    (10, 'SLOOP_GESTART'),
    (11, 'VERBOUWVERGUNNING_INGETROKKEN'),
    (12, 'VERBOUWVERGUNNING_VERLEEND'),
    (13, 'VERBOUW_GEREED'),
    (14, 'VERBOUW_GESTART');

CREATE TABLE `status_woonplaats_enum` (
    `status_woonplaats_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `status_woonplaats_enum` (`status_woonplaats_enum_id`, value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'WOONPLAATS_AANGEWEZEN'),
    (4, 'WOONPLAATS_INGETROKKEN_');

CREATE TABLE `tenaamstelling` (
    `tenaamstelling_id` INT PRIMARY KEY,
    `aandeel_in_recht` VARCHAR(255),
    `burgerlijke_staat_ten_tijde_van_verkrijging` VARCHAR(255),
    `datum_begin_geldigheid` DATE,
    `datum_einde_geldigheid` DATE,
    `exploitantcode` VARCHAR(255),
    `heeft_betrekking_op_zakelijk_recht_id` INT,
    `heeft_rechtspersoon_id` INT,
    `identificatie_tenaamstelling` VARCHAR(255),
    `verklaring_inzake_derden_bescherming` VARCHAR(100),
    `verkregen_namens_samenwerkingsverband_enum_id` INT
) ENGINE=InnoDB;

CREATE TABLE `type_adresseerbaar_object_enum` (
    `type_adresseerbaar_object_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`, value) VALUES
    (1, 'KADBINNENLANDSADRES'),
    (2, 'LEEG'),
    (3, 'LIGPLAATS'),
    (4, 'ONBEKEND'),
    (5, 'STANDPLAATS'),
    (6, 'VERBLIJFSOBJECT');

CREATE TABLE `typering_appartementsrechtsplitsing_enum` (
    `typering_appartementsrechtsplitsing_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `typering_appartementsrechtsplitsing_enum` (`typering_appartementsrechtsplitsing_enum_id`, value) VALUES
    (1, 'HOOFDSPLITSING'),
    (2, 'LEEG'),
    (3, 'ONBEKEND'),
    (4, 'ONDERSPLITSING'),
    (5, 'SPLITSINGAFKOOPERFPACHT');

CREATE TABLE `typering_openbare_ruimte_enum` (
    `typering_openbare_ruimte_enum_id` INT PRIMARY KEY,
    value VARCHAR(255)
) ENGINE=InnoDB;

INSERT INTO `typering_openbare_ruimte_enum` (`typering_openbare_ruimte_enum_id`, value) VALUES
    (1, 'ADMINISTRATIEF_GEBIED'),
    (2, 'FUNCTIONEEL_GEBIED'),
    (3, 'KUNSTWERK'),
    (4, 'LANDSCHAPPELIJK_GEBIED'),
    (5, 'LEEG'),
    (6, 'ONBEKEND'),
    (7, 'SPOORBAAN'),
    (8, 'TERREIN'),
    (9, 'WATER'),
    (10, 'WEG');

CREATE TABLE `vastgoedcontractregel` (
    `vastgoedcontractregel_id` INT PRIMARY KEY,
    `bedrag` DECIMAL(10,2),
    `datum_einde` DATE,
    `datum_start` DATE,
    `frequentie` VARCHAR(80),
    `heeft_vastgoed_contract_id` INT,
    `identificatie` VARCHAR(80),
    `omschrijving` VARCHAR(200),
    `status` VARCHAR(80),
    `type` VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE `vastgoedobject` (
    `vastgoedobject_id` INT PRIMARY KEY,
    `aantal_etages` INT,
    `aantal_parkeerplaatsen` INT,
    `aantal_rioleringen` INT,
    `adresaanduiding` VARCHAR(255),
    `afgekochte_erfpacht_enum_id` INT,
    `afgesproken_conditiescore_enum_id` INT,
    `afkoopwaarde` DECIMAL(10,2),
    `asbestrapportage_aanwezig_enum_id` INT,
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
    `gearchiveerd_enum_id` INT,
    `heeft_vastgoedcontractregel_id` INT,
    `herbouwwaarde` DECIMAL(10,2),
    `hoofdstuk` VARCHAR(80),
    `identificatie` VARCHAR(80),
    `jaar_laatste_renovatie` INT,
    `kostenplaats` VARCHAR(80),
    `locatie` GEOMETRY,
    `marktwaarde` DECIMAL(10,2),
    `monument_enum_id` INT,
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

CREATE TABLE `verblijfsobject` (
    `adresseerbaar_object_id` INT PRIMARY KEY,
    `aantal_kamers` INT,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `gebruiksdoel_enum_id` INT,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `heeft_vastgoedobject_id` INT,
    `hoogste_bouwlaag` INT,
    `identificatie` TEXT,
    `laagste_bouwlaag` INT,
    `ontsluiting_verdieping_enum_id` INT,
    `oppervlakte` INT,
    `soort_woonobject_enum_id` INT,
    `status_enum_id` INT,
    `toegang_bouwlaag` INT,
    `versie` INT
) ENGINE=InnoDB;

CREATE TABLE `verhuurbaar_eenheid` (
    `verhuurbaar_eenheid_id` INT PRIMARY KEY,
    `adres` VARCHAR(350),
    `afmeting` INT,
    `betreft_vastgoedcontractregel_id` INT,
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

CREATE TABLE `wijk` (
    `wijk_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `eind_geldigheid` DATE,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_woonplaats_id` INT,
    `status_enum_id` INT,
    `versie` INT,
    `wijkcode` VARCHAR(2),
    `wijknaam` VARCHAR(40)
) ENGINE=InnoDB;

CREATE TABLE `woonplaats` (
    `woonplaats_id` INT PRIMARY KEY,
    `begin_geldigheid` DATE,
    `datum_einde` DATE,
    `datum_ingang` DATE,
    `documentdatum` DATE,
    `documentnummer` INT,
    `eind_geldigheid` DATE,
    `eind_registratie` DATETIME,
    `geconstateerd_enum_id` INT,
    `geometrie` GEOMETRY,
    `identificatie` TEXT,
    `ligt_in_gemeente_id` INT,
    `status_enum_id` INT,
    `tijdstip_actief` DATETIME,
    `tijdstip_registratie` DATETIME,
    `versie` INT,
    `voorkomen` DATE,
    `woonplaatsnaam` VARCHAR(80),
    `woonplaatsnaam_nen` VARCHAR(24)
) ENGINE=InnoDB;

CREATE TABLE `zakelijk_recht` (
    `zakelijk_recht_id` INT PRIMARY KEY,
    `aard_zakelijk_recht` VARCHAR(255),
    `datum_einde_recht` DATE,
    `datum_ingang_recht` DATE,
    `identificatie_zakelijk_recht` VARCHAR(255),
    `is_belast_met_zakelijk_recht_id` INT,
    `rust_op_kadastrale_onroerende_zaak_id` INT,
    `toelichting_bewaarder` VARCHAR(100)
) ENGINE=InnoDB;

ALTER TABLE `nad_aanvulling_brp` ADD CONSTRAINT fk_nad_aanvulling_brp_gen_nummeraanduiding FOREIGN KEY (`nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- Generalization to nummeraanduiding

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- Generalization to natuurlijk_persoon

ALTER TABLE `overig_benoemd_terrein` ADD CONSTRAINT fk_overig_benoemd_terrein_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `overig_gebouwd_object` ADD CONSTRAINT fk_overig_gebouwd_object_gen_adresseerbaar_object FOREIGN KEY (`adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- Generalization to adresseerbaar_object

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY (`rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- Generalization to rechtspersoon

ALTER TABLE `kp_zkljkrcht_tnmstllng` ADD CONSTRAINT fk_kp_zkljkrcht_tnmstllng_1 FOREIGN KEY (`zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- zakelijk_recht (many-to-many junction, Connector_ID: 10909)

ALTER TABLE `kp_zkljkrcht_tnmstllng` ADD CONSTRAINT fk_kp_zkljkrcht_tnmstllng_2 FOREIGN KEY (`tenaamstelling_id`) REFERENCES `tenaamstelling` (`tenaamstelling_id`);
-- tenaamstelling (many-to-many junction, Connector_ID: 10909)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_1 FOREIGN KEY (`niet_natuurlijk_persoon_id`) REFERENCES `niet_natuurlijk_persoon` (`rechtspersoon_id`);
-- niet_natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_ntntrljkprsn_ntrljkprsn` ADD CONSTRAINT fk_kp_ntntrljkprsn_ntrljkprsn_2 FOREIGN KEY (`natuurlijk_persoon_id`) REFERENCES `natuurlijk_persoon` (`rechtspersoon_id`);
-- natuurlijk_persoon (many-to-many junction, Connector_ID: 10930)

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij` ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY (`is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE `kp_vrbljfsbjct_pnd` ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_1 FOREIGN KEY (`verblijfsobject_id`) REFERENCES `verblijfsobject` (`adresseerbaar_object_id`);
-- verblijfsobject (many-to-many junction, Connector_ID: 11105)

ALTER TABLE `kp_vrbljfsbjct_pnd` ADD CONSTRAINT fk_kp_vrbljfsbjct_pnd_2 FOREIGN KEY (`pand_id`) REFERENCES `pand` (`pand_id`);
-- pand (many-to-many junction, Connector_ID: 11105)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_1 FOREIGN KEY (`is_overgegaan_in_1_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `kp_gmnt_is_ovrggn_in` ADD CONSTRAINT fk_kp_gmnt_is_ovrggn_in_2 FOREIGN KEY (`is_overgegaan_in_2_id`) REFERENCES `gemeente` (`gemeente_id`);
-- gemeente (many-to-many junction, Connector_ID: 11121)

ALTER TABLE `kp_vstgdbjct_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_1 FOREIGN KEY (`vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- vastgoedobject (many-to-many junction, Connector_ID: 11336)

ALTER TABLE `kp_vstgdbjct_kdstrlnrrndzk` ADD CONSTRAINT fk_kp_vstgdbjct_kdstrlnrrndzk_2 FOREIGN KEY (`kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 11336)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_is_belast_met FOREIGN KEY (`is_belast_met_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- is_belast_met (0..1 to 0..*, Connector_ID: 10901)

ALTER TABLE `tenaamstelling` ADD CONSTRAINT fk_tenaamstelling_heeft_betrekking_op FOREIGN KEY (`heeft_betrekking_op_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- heeft_betrekking_op (0..* to 1, Connector_ID: 10911)

ALTER TABLE `tenaamstelling` ADD CONSTRAINT fk_tenaamstelling_heeft FOREIGN KEY (`heeft_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- heeft (1 to 0..*, Connector_ID: 10912)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY (`ouder_1_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY (`ouder_2_ingeschreven_persoon_id`) REFERENCES `ingeschreven_persoon` (`rechtspersoon_id`);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE `zakelijk_recht` ADD CONSTRAINT fk_zakelijk_recht_rust_op FOREIGN KEY (`rust_op_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- rust_op (1..* to 0..1, Connector_ID: 10955)

ALTER TABLE `kadastrale_onroerende_zaak` ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY (`gerelateerd_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (1..* to 1, Connector_ID: 11097)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (1..* to 1, Connector_ID: 11111)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_ligt_in FOREIGN KEY (`ligt_in_gemeente_id`) REFERENCES `gemeente` (`gemeente_id`);
-- ligt_in (1..* to 1.., Connector_ID: 11120)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_zonder_verblijfsobject_ligt_in FOREIGN KEY (`zonder_verblijfsobject_ligt_in_buurt_id`) REFERENCES `buurt` (`buurt_id`);
-- zonder_verblijfsobject_ligt_in (0..* to 0..1, Connector_ID: 11122)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY (`ligt_in_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_ligt_in_2 FOREIGN KEY (`ligt_in_wijk_id`) REFERENCES `wijk` (`wijk_id`);
-- ligt_in (1..* to 1, Connector_ID: 11126)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY (`heeft_als_nevenadres_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_heeft_als_adres FOREIGN KEY (`heeft_als_adres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_adres (0..* to 0..1, Connector_ID: 11129)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY (`heeft_als_hoofdadres_nummeraanduiding_id`) REFERENCES `nummeraanduiding` (`nummeraanduiding_id`);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY (`ligt_in_woonplaats_id`) REFERENCES `woonplaats` (`woonplaats_id`);
-- ligt_in (0..* to 0..1, Connector_ID: 11132)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_in_2 FOREIGN KEY (`ligt_in_buurt_id`) REFERENCES `buurt` (`buurt_id`);
-- ligt_in (1 to 1, Connector_ID: 11133)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY (`ligt_aan_openbare_ruimte_id`) REFERENCES `openbare_ruimte` (`openbare_ruimte_id`);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_heeft FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 1, Connector_ID: 11329)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_heeft FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 1, Connector_ID: 11331)

ALTER TABLE `verhuurbaar_eenheid` ADD CONSTRAINT fk_verhuurbaar_eenheid_heeft FOREIGN KEY (`heeft_vastgoedobject_id`) REFERENCES `vastgoedobject` (`vastgoedobject_id`);
-- heeft (1 to 0..*, Connector_ID: 11335)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_heeft FOREIGN KEY (`heeft_vastgoedcontractregel_id`) REFERENCES `vastgoedcontractregel` (`vastgoedcontractregel_id`);
-- heeft (1.. to 0..1, Connector_ID: 11337)

ALTER TABLE `verhuurbaar_eenheid` ADD CONSTRAINT fk_verhuurbaar_eenheid_betreft FOREIGN KEY (`betreft_vastgoedcontractregel_id`) REFERENCES `vastgoedcontractregel` (`vastgoedcontractregel_id`);
-- betreft (0..1 to 1, Connector_ID: 11338)

ALTER TABLE `vastgoedcontractregel` ADD CONSTRAINT fk_vastgoedcontractregel_heeft FOREIGN KEY (`heeft_vastgoed_contract_id`) REFERENCES `vastgoed_contract` (`vastgoed_contract_id`);
-- heeft (1..* to 1, Connector_ID: 11339)

ALTER TABLE `vastgoed_contract` ADD CONSTRAINT fk_vastgoed_contract_heeft FOREIGN KEY (`heeft_rechtspersoon_id`) REFERENCES `rechtspersoon` (`rechtspersoon_id`);
-- heeft (0..* to 1, Connector_ID: 11340)

ALTER TABLE `locatieonroerendezaak` ADD CONSTRAINT fk_locatieonroerendezaak_heeft_adres FOREIGN KEY (`heeft_adres_kadastrale_onroerende_zaak_id`) REFERENCES `kadastrale_onroerende_zaak` (`kadastrale_onroerende_zaak_id`);
-- heeft_adres (0..* to 1, Connector_ID: 11351)

ALTER TABLE `locatieonroerendezaak` ADD CONSTRAINT fk_locatieonroerendezaak_heeft_adresseerbaar_object FOREIGN KEY (`heeft_adresseerbaar_object_adresseerbaar_object_id`) REFERENCES `adresseerbaar_object` (`adresseerbaar_object_id`);
-- heeft_adresseerbaar_object (0..* to 1, Connector_ID: 11352)

ALTER TABLE `kp_onstaan_uit` ADD CONSTRAINT fk_kp_onstaan_uit_is_ontstaan_uit FOREIGN KEY (`is_ontstaan_uit_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- is_ontstaan_uit (0..* to 1, Connector_ID: 11355)

ALTER TABLE `kp_onstaan_uit` ADD CONSTRAINT fk_kp_onstaan_uit_appartementsrechtsplitsing FOREIGN KEY (`appartementsrechtsplitsing_id`) REFERENCES `appartementsrechtsplitsing` (`appartementsrechtsplitsing_id`);
-- unnamed (0..* to 1, Connector_ID: 11356)

ALTER TABLE `kp_betrokken_bij` ADD CONSTRAINT fk_kp_betrokken_bij_is_betrokken_bij FOREIGN KEY (`is_betrokken_bij_zakelijk_recht_id`) REFERENCES `zakelijk_recht` (`zakelijk_recht_id`);
-- is_betrokken_bij (0..* to 1, Connector_ID: 11357)

ALTER TABLE `kp_betrokken_bij` ADD CONSTRAINT fk_kp_betrokken_bij_appartementsrechtsplitsing FOREIGN KEY (`appartementsrechtsplitsing_id`) REFERENCES `appartementsrechtsplitsing` (`appartementsrechtsplitsing_id`);
-- unnamed (0..* to 1, Connector_ID: 11358)

ALTER TABLE `locatieonroerendezaak` ADD CONSTRAINT fk_locatieonroerendezaak_adrestype_enum_id FOREIGN KEY (`adrestype_enum_id`) REFERENCES `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`);
-- adrestype_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_afgekochte_erfpacht_enum_id FOREIGN KEY (`afgekochte_erfpacht_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- afgekochte_erfpacht_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_afgesproken_conditiescore_enum_id FOREIGN KEY (`afgesproken_conditiescore_enum_id`) REFERENCES `nen2767_conditiescore_enum` (`nen2767_conditiescore_enum_id`);
-- afgesproken_conditiescore_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_asbestrapportage_aanwezig_enum_id FOREIGN KEY (`asbestrapportage_aanwezig_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- asbestrapportage_aanwezig_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_conditiescore_enum_id FOREIGN KEY (`conditiescore_enum_id`) REFERENCES `nen2767_conditiescore_enum` (`nen2767_conditiescore_enum_id`);
-- conditiescore_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_energielabel_enum_id FOREIGN KEY (`energielabel_enum_id`) REFERENCES `energielabel_gebouwen_enum` (`energielabel_gebouwen_enum_id`);
-- energielabel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_gearchiveerd_enum_id FOREIGN KEY (`gearchiveerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- gearchiveerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `vastgoedobject` ADD CONSTRAINT fk_vastgoedobject_monument_enum_id FOREIGN KEY (`monument_enum_id`) REFERENCES `monumenttypering_enum` (`monumenttypering_enum_id`);
-- monument_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_nummeraanduiding_enum` (`status_nummeraanduiding_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `nummeraanduiding` ADD CONSTRAINT fk_nummeraanduiding_type_adresseerbaar_object_enum_id FOREIGN KEY (`type_adresseerbaar_object_enum_id`) REFERENCES `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`);
-- type_adresseerbaar_object_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `buurt` ADD CONSTRAINT fk_buurt_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `gemeente` ADD CONSTRAINT fk_gemeente_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ligplaats` ADD CONSTRAINT fk_ligplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `adresseerbaar_object` ADD CONSTRAINT fk_adresseerbaar_object_type_adresseerbaar_object_enum_id FOREIGN KEY (`type_adresseerbaar_object_enum_id`) REFERENCES `type_adresseerbaar_object_enum` (`type_adresseerbaar_object_enum_id`);
-- type_adresseerbaar_object_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `openbare_ruimte` ADD CONSTRAINT fk_openbare_ruimte_type_openbareruimte_enum_id FOREIGN KEY (`type_openbareruimte_enum_id`) REFERENCES `typering_openbare_ruimte_enum` (`typering_openbare_ruimte_enum_id`);
-- type_openbareruimte_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_status_voortgang_bouw_enum_id FOREIGN KEY (`status_voortgang_bouw_enum_id`) REFERENCES `status_voortgang_bouw_enum` (`status_voortgang_bouw_enum_id`);
-- status_voortgang_bouw_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `pand` ADD CONSTRAINT fk_pand_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_pand_enum` (`status_pand_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `standplaats` ADD CONSTRAINT fk_standplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_gebruiksdoel_enum_id FOREIGN KEY (`gebruiksdoel_enum_id`) REFERENCES `gebruiksdoel_enum` (`gebruiksdoel_enum_id`);
-- gebruiksdoel_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_ontsluiting_verdieping_enum_id FOREIGN KEY (`ontsluiting_verdieping_enum_id`) REFERENCES `ontsluitingswijze_verdieping_enum` (`ontsluitingswijze_verdieping_enum_id`);
-- ontsluiting_verdieping_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_soort_woonobject_enum_id FOREIGN KEY (`soort_woonobject_enum_id`) REFERENCES `soort_woonobject_enum` (`soort_woonobject_enum_id`);
-- soort_woonobject_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `verblijfsobject` ADD CONSTRAINT fk_verblijfsobject_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_verblijfsobject_enum` (`status_verblijfsobject_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `wijk` ADD CONSTRAINT fk_wijk_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_openbare_ruimte_enum` (`status_openbare_ruimte_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_geconstateerd_enum_id FOREIGN KEY (`geconstateerd_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `woonplaats` ADD CONSTRAINT fk_woonplaats_status_enum_id FOREIGN KEY (`status_enum_id`) REFERENCES `status_woonplaats_enum` (`status_woonplaats_enum_id`);
-- status_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `appartementsrechtsplitsing` ADD CONSTRAINT fk_appartementsrechtsplitsing_type_splitsing_enum_id FOREIGN KEY (`type_splitsing_enum_id`) REFERENCES `typering_appartementsrechtsplitsing_enum` (`typering_appartementsrechtsplitsing_enum_id`);
-- type_splitsing_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_gezinsrelatie_enum_id FOREIGN KEY (`gezinsrelatie_enum_id`) REFERENCES `gezinsrelatie_enum` (`gezinsrelatie_enum_id`);
-- gezinsrelatie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_indicatie_geheim_enum_id FOREIGN KEY (`indicatie_geheim_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_geheim_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_ingezetene_enum_id FOREIGN KEY (`ingezetene_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- ingezetene_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `ingeschreven_persoon` ADD CONSTRAINT fk_ingeschreven_persoon_signalering_reisdocument_enum_id FOREIGN KEY (`signalering_reisdocument_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- signalering_reisdocument_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `overig_benoemd_terrein` ADD CONSTRAINT fk_overig_benoemd_terrein_gbrksdl_overig_benoemd_terrein_enum_id FOREIGN KEY (`gebruiksdoel_overig_benoemd_terrein_enum_id`) REFERENCES `gebruiksdoel_enum` (`gebruiksdoel_enum_id`);
-- gebruiksdoel_overig_benoemd_terrein_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_adellijke_titel_of_predikaat_enum_id FOREIGN KEY (`adellijke_titel_of_predikaat_enum_id`) REFERENCES `adelijke_titel_enum` (`adelijke_titel_enum_id`);
-- adellijke_titel_of_predikaat_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_prsnsggvns_enum_id FOREIGN KEY (`indicatie_afscherming_persoonsgegevens_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `natuurlijk_persoon` ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY (`indicatie_overleden_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `overig_gebouwd_object` ADD CONSTRAINT fk_overig_gebouwd_object_indicatie_planobject_enum_id FOREIGN KEY (`indicatie_planobject_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- indicatie_planobject_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_ingeschreven_enum_id FOREIGN KEY (`ingeschreven_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- ingeschreven_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_in_oprichting_enum_id FOREIGN KEY (`in_oprichting_enum_id`) REFERENCES `boolean_enum` (`boolean_enum_id`);
-- in_oprichting_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `niet_natuurlijk_persoon` ADD CONSTRAINT fk_niet_natuurlijk_persoon_rechtsvorm_enum_id FOREIGN KEY (`rechtsvorm_enum_id`) REFERENCES `soort_rechtsvorm_enum` (`soort_rechtsvorm_enum_id`);
-- rechtsvorm_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE `tenaamstelling` ADD CONSTRAINT fk_tenaamstelling_verkregen_namens_samenwerkingsverband_enum_id FOREIGN KEY (`verkregen_namens_samenwerkingsverband_enum_id`) REFERENCES `soort_rechtsvorm_enum` (`soort_rechtsvorm_enum_id`);
-- verkregen_namens_samenwerkingsverband_enum_id (1 to 1, Connector_ID: enum_ref)

