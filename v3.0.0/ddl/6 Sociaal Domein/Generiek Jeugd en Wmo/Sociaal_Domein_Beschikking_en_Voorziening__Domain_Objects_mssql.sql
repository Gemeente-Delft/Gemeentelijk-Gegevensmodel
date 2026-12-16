CREATE TABLE [beschikking] (
    [beschikking_id] INT PRIMARY KEY,
    [client_id] INT,
    [code] NVARCHAR(20),
    [commentaar] NVARCHAR(200),
    [datum_afgifte] DATE,
    [geeft_af_clientbegeleider_id] INT,
    [grondslagen] INT,
    [wet_enum_id] INT
);

CREATE TABLE [beschikte_voorziening] (
    [beschikte_voorziening_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [datum_einde] DATE,
    [datum_einde_oorspronkelijk] DATE,
    [datum_start] DATE,
    [eenheid_enum_id] INT,
    [frequentie_enum_id] INT,
    [heeft_leveringsvorm_id] INT,
    [heeft_voorzieningen_beschikking_id] INT,
    [is_voorziening_voorziening_id] INT,
    [leveringsvorm_enum_id] INT,
    [omvang] INT,
    [reden_einde] NVARCHAR(100),
    [status] NVARCHAR(50),
    [toegewezen_product_toewijzing_id] INT,
    [wet_enum_id] INT
);

CREATE TABLE [boolean_enum] (
    [boolean_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [boolean_enum] ([boolean_enum_id], value) VALUES
    (1, 'JA'),
    (2, 'LEEG'),
    (3, 'NEE'),
    (4, 'ONBEKEND');

CREATE TABLE [budgetuitputting] (
    [budgetuitputting_id] INT PRIMARY KEY,
    [betreft_pgb_toekenning_id] INT,
    [datum] DATE,
    [uitgenut_bedrag] DECIMAL(10,2)
);

CREATE TABLE [client] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend_enum_id] INT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [clientbegeleider] (
    [medewerker_id] INT PRIMARY KEY,
    [begeleiderscode] NVARCHAR(20)
);

CREATE TABLE [contract] (
    [contract_id] INT PRIMARY KEY,
    [autorisatiegroep] NVARCHAR(200),
    [beschrijving] NVARCHAR(MAX),
    [bovenliggend_contract_id] INT,
    [categorie] NVARCHAR(80),
    [classificatie] NVARCHAR(80),
    [contract_revisie] INT,
    [datum_creatie] DATE,
    [datum_einde] DATE,
    [datum_start] DATE,
    [groep] NVARCHAR(80),
    [heeft_leverancier_id] INT,
    [intern_contract_id] NVARCHAR(40),
    [intern_contract_revisie] INT,
    [opmerkingen] NVARCHAR(MAX),
    [status] NVARCHAR(80),
    [type] NVARCHAR(80),
    [voorwaarde] NVARCHAR(80),
    [zoekwoorden] NVARCHAR(300)
);

CREATE TABLE [declaratie] (
    [declaratie_id] INT PRIMARY KEY,
    [datum_declaratie] DATE,
    [declaratie_bedrag] DECIMAL(10,2),
    [declaratie_status] INT,
    [ingediend_door_leverancier_id] INT
);

CREATE TABLE [declaratieregel] (
    [declaratieregel_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [betreft_client_id] INT,
    [code] NVARCHAR(20),
    [datum_einde] DATE,
    [datum_start] DATE,
    [is_op_basis_van_toewijzing_id] INT,
    [is_voor_beschikking_id] INT,
    [valt_binnen_declaratie_id] INT
);

CREATE TABLE [eenheid_enum] (
    [eenheid_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [eenheid_enum] ([eenheid_enum_id], value) VALUES
    (1, 'DAGDEEL_4_UUR_'),
    (2, 'ETMAAL'),
    (3, 'EURO_S'),
    (4, 'LEEG'),
    (5, 'MINUUT'),
    (6, 'ONBEKEND'),
    (7, 'STUKS_INSPANNING_'),
    (8, 'STUKS_OUTPUT_'),
    (9, 'UUR');

CREATE TABLE [enum_leveringsvorm_enum] (
    [enum_leveringsvorm_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [enum_leveringsvorm_enum] ([enum_leveringsvorm_enum_id], value) VALUES
    (1, 'LEEG'),
    (2, 'ONBEKEND'),
    (3, 'PGB'),
    (4, 'ZIN');

CREATE TABLE [frequentie_enum] (
    [frequentie_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [frequentie_enum] ([frequentie_enum_id], value) VALUES
    (1, 'BINNEN_GELDIGHEID_BESCHIKKING'),
    (2, 'LEEG'),
    (3, 'ONBEKEND'),
    (4, 'PER_4_WEKEN'),
    (5, 'PER_DAG'),
    (6, 'PER_JAAR'),
    (7, 'PER_MAAND'),
    (8, 'PER_WEEK');

CREATE TABLE [ingeschreven_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_herkomst] NVARCHAR(1),
    [anummer] NVARCHAR(20),
    [beschrijving_locatie] NVARCHAR(200),
    [buitenlands_reisdocument] NVARCHAR(80),
    [burgerlijke_staat] INT,
    [datum_begin_geldigheid_verblijfplaats] DATE,
    [datum_einde_geldigheid_verblijfsplaats] DATE,
    [datum_inschrijving_gemeente] DATE,
    [datum_opschorting_bijhouding] DATE,
    [datum_vertrek_uit_nederland] CHAR(8),
    [datum_vestiging_nederland] CHAR(8),
    [gemeente_van_inschrijving] NVARCHAR(80),
    [gezinsrelatie] NVARCHAR(255),
    [indicatie_geheim_enum_id] INT,
    [ingezetene_enum_id] INT,
    [land_waarnaar_vertrokken] NVARCHAR(255),
    [land_waarvandaan_ingeschreven] NVARCHAR(255),
    [ouder1] NVARCHAR(40),
    [ouder2] NVARCHAR(40),
    [ouder_1_ingeschreven_persoon_id] INT,
    [ouder_2_ingeschreven_persoon_id] INT,
    [partner_id] NVARCHAR(40),
    [reden_einde_bewoning] NVARCHAR(200),
    [reden_opschorting_bijhouding] NVARCHAR(200),
    [signalering_reisdocument_enum_id] INT,
    [verblijfstitel] NVARCHAR(255)
);

CREATE TABLE [kp_clntbgldr_clnt] (
    [kp_clntbgldr_clnt_id] INT PRIMARY KEY,
    [clientbegeleider_id] INT,
    [client_id] INT
);

CREATE TABLE [leverancier] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [agb_code] NVARCHAR(40),
    [leverancierscode] NVARCHAR(8),
    [naam] NVARCHAR(200),
    [soort_leverancier] NVARCHAR(80),
    [soort_leverancier_code] NVARCHAR(8)
);

CREATE TABLE [levering] (
    [levering_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [datum_start] DATE,
    [datum_stop] DATE,
    [eenheid_enum_id] INT,
    [frequentie_enum_id] INT,
    [geleverde_prestatie_beschikking_id] INT,
    [geleverde_zorg_toewijzing_id] INT,
    [leverde_prestatie_leverancier_id] INT,
    [omvang] INT,
    [prestatie_voor_client_id] INT,
    [stopreden] NVARCHAR(MAX),
    [voorziening_voorziening_id] INT
);

CREATE TABLE [leveringsvorm] (
    [leveringsvorm_id] INT PRIMARY KEY,
    [leveringsvorm_code] NVARCHAR(20),
    [naam] NVARCHAR(3),
    [wet_enum_id] INT
);

CREATE TABLE [medewerker] (
    [medewerker_id] INT PRIMARY KEY,
    [achternaam] NVARCHAR(200),
    [datum_in_dienst] DATE,
    [datum_uit_dienst] DATE,
    [emailadres] NVARCHAR(254),
    [extern] NVARCHAR(MAX),
    [functie] NVARCHAR(50),
    [geslachtsaanduiding] NVARCHAR(1),
    [medewerker_identificatie] NVARCHAR(24),
    [medewerker_toelichting] NVARCHAR(1000),
    [roepnaam] NVARCHAR(30),
    [telefoonnummer] NVARCHAR(20),
    [voorletters] NVARCHAR(20),
    [voorvoegsel_achternaam] NVARCHAR(10)
);

CREATE TABLE [melding_eigen_bijdrage] (
    [melding_eigen_bijdrage_id] INT PRIMARY KEY,
    [betreft_beschikking_id] INT,
    [datum_start] DATE,
    [datum_stop] DATE
);

CREATE TABLE [natuurlijk_persoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [aanduiding_naamgebruik] NVARCHAR(50),
    [aanhef_aanschrijving] NVARCHAR(50),
    [academische_titel] NVARCHAR(80),
    [achternaam] NVARCHAR(100),
    [adellijke_titel_of_predikaat] NVARCHAR(255),
    [anummer] NVARCHAR(20),
    [bijzonder_nederlanderschap] NVARCHAR(50),
    [burgerservicenummer] NVARCHAR(9),
    [datum_geboorte] CHAR(8),
    [datum_overlijden] CHAR(8),
    [geboorteland] NVARCHAR(255),
    [geboorteplaats] NVARCHAR(200),
    [geslachtsaanduiding] NVARCHAR(1),
    [geslachtsnaam] NVARCHAR(200),
    [geslachtsnaam_aanschrijving] NVARCHAR(200),
    [handlichting] NVARCHAR(50),
    [indicatie_afscherming_persoonsgegevens_enum_id] INT,
    [indicatie_overleden_enum_id] INT,
    [land_overlijden] NVARCHAR(255),
    [nationaliteit] NVARCHAR(100),
    [overlijdensplaats] NVARCHAR(200),
    [voorletters_aanschrijving] NVARCHAR(20),
    [voornamen] NVARCHAR(200),
    [voornamen_aanschrijving] NVARCHAR(200),
    [voorvoegsel_geslachtsnaam] NVARCHAR(80)
);

CREATE TABLE [pgb_toekenning] (
    [pgb_toekenning_id] INT PRIMARY KEY,
    [betreft_beschikte_voorziening_id] INT,
    [budget] DECIMAL(10,2),
    [datum_einde] DATE,
    [datum_toekenning] DATE
);

CREATE TABLE [rechtspersoon] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(149),
    [adres_correspondentie] NVARCHAR(100),
    [emailadres] NVARCHAR(80),
    [faxnummer] NVARCHAR(20),
    [identificatie] NVARCHAR(17),
    [kvk_nummer] NVARCHAR(20),
    [naam] NVARCHAR(200),
    [rechtsvorm] NVARCHAR(100),
    [rekeningnummer] NVARCHAR(34),
    [telefoonnummer] NVARCHAR(20)
);

CREATE TABLE [soort_verwijzer_enum] (
    [soort_verwijzer_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [soort_verwijzer_enum] ([soort_verwijzer_enum_id], value) VALUES
    (1, 'GECERTIFICEERDE_INSTELLING'),
    (2, 'GEMEENTE'),
    (3, 'HUISARTS'),
    (4, 'JEUGDARTS'),
    (5, 'LEEG'),
    (6, 'MEDISCH_SPECIALIST'),
    (7, 'ONBEKEND'),
    (8, 'RECHTER_OFFICIER_VAN_JUSTITIE_FUNCTIONARIS_JUSTITIËLE_JEUGDINRICHTING'),
    (9, 'ZELFVERWIJZER_GEEN_VERWIJZER');

CREATE TABLE [tarief] (
    [tarief_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2),
    [bevat_contract_id] INT,
    [datum_einde] DATE,
    [datum_start] DATE,
    [eenheid_enum_id] INT,
    [heeft_leverancier_id] INT,
    [heeft_voorziening_id] INT,
    [wet_enum_id] INT
);

CREATE TABLE [toewijzing] (
    [toewijzing_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [commentaar] NVARCHAR(MAX),
    [datum_aanschaf] DATE,
    [datum_einde_toewijzing] DATE,
    [datum_start_toewijzing] DATE,
    [datum_toewijzing] DATE,
    [eenheid_enum_id] INT,
    [frequentie_enum_id] INT,
    [levert_voorziening_leverancier_id] INT,
    [omvang] INT,
    [reden_wijziging] INT,
    [toewijzingnummer] INT,
    [toewijzing_beschikking_id] INT,
    [wet_enum_id] INT
);

CREATE TABLE [verzoek_om_toewijzing] (
    [verzoek_om_toewijzing_id] INT PRIMARY KEY,
    [beschikkingsnummer] NVARCHAR(40),
    [betreft_client_id] INT,
    [betreft_voorziening_id] INT,
    [commentaar] NVARCHAR(MAX),
    [datum_einde_toewijzing] DATE,
    [datum_ingang_beschikking] DATE,
    [datum_ingang_toewijzing] DATE,
    [datum_ontvangst] DATE,
    [eenheid_enum_id] INT,
    [frequentie_enum_id] INT,
    [leidt_tot_beschikking_id] INT,
    [leverancier_leverancier_id] INT,
    [raamcontract_enum_id] INT,
    [referentie_aanbieder] NVARCHAR(40),
    [soortverwijzer_enum_id] INT,
    [verwijzer] NVARCHAR(200),
    [volume] INT
);

CREATE TABLE [voorziening] (
    [voorziening_id] INT PRIMARY KEY,
    [afhandelwijze] NVARCHAR(200),
    [code] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [productcode] NVARCHAR(5),
    [valt_binnen_voorzieningsoort_id] INT,
    [wet_enum_id] INT
);

CREATE TABLE [voorzieningsoort] (
    [voorzieningsoort_id] INT PRIMARY KEY,
    [code] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [productcategorie] NVARCHAR(200),
    [productcategoriecode] NVARCHAR(20),
    [productcode] NVARCHAR(20),
    [wet_enum_id] INT
);

CREATE TABLE [wet_enum] (
    [wet_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [wet_enum] ([wet_enum_id], value) VALUES
    (1, 'ANDERE_WET'),
    (2, 'BIJZONDERE_BIJSTAND'),
    (3, 'I_O_A_W_I_O_A_Z_'),
    (4, 'JEUGDWET'),
    (5, 'LEEG'),
    (6, 'NIET_VAN_TOEPASSING'),
    (7, 'ONBEKEND'),
    (8, 'PARTICIPATIEWET_PW_I'),
    (9, 'WMO');

ALTER TABLE [client] ADD CONSTRAINT fk_client_gen_ingeschreven_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- Generalization to ingeschreven_persoon

ALTER TABLE [clientbegeleider] ADD CONSTRAINT fk_clientbegeleider_gen_medewerker FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- Generalization to medewerker

ALTER TABLE [leverancier] ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_gen_natuurlijk_persoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [natuurlijk_persoon] ([rechtspersoon_id]);
-- Generalization to natuurlijk_persoon

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_1 FOREIGN KEY ([clientbegeleider_id]) REFERENCES [clientbegeleider] ([medewerker_id]);
-- clientbegeleider (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [kp_clntbgldr_clnt] ADD CONSTRAINT fk_kp_clntbgldr_clnt_2 FOREIGN KEY ([client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- client (many-to-many junction, Connector_ID: 11736)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_1 FOREIGN KEY ([ouder_1_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_1 (1 to 1, Connector_ID: 10948)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ouder_2 FOREIGN KEY ([ouder_2_ingeschreven_persoon_id]) REFERENCES [ingeschreven_persoon] ([rechtspersoon_id]);
-- ouder_2 (1 to 1, Connector_ID: 10949)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_bovenliggend FOREIGN KEY ([bovenliggend_contract_id]) REFERENCES [contract] ([contract_id]);
-- bovenliggend (0..* to 0..1, Connector_ID: 11193)

ALTER TABLE [contract] ADD CONSTRAINT fk_contract_heeft FOREIGN KEY ([heeft_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 11724)

ALTER TABLE [voorziening] ADD CONSTRAINT fk_voorziening_valt_binnen FOREIGN KEY ([valt_binnen_voorzieningsoort_id]) REFERENCES [voorzieningsoort] ([voorzieningsoort_id]);
-- valt_binnen (0..* to 1, Connector_ID: 11962)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_betreft FOREIGN KEY ([betreft_client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- betreft (0..* to 1, Connector_ID: 11963)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_leverancier FOREIGN KEY ([leverancier_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- leverancier (0..* to 1, Connector_ID: 11964)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_betreft_2 FOREIGN KEY ([betreft_voorziening_id]) REFERENCES [voorziening] ([voorziening_id]);
-- betreft (0..* to 1, Connector_ID: 11965)

ALTER TABLE [toewijzing] ADD CONSTRAINT fk_toewijzing_levert_voorziening FOREIGN KEY ([levert_voorziening_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- levert_voorziening (0..* to 0..1, Connector_ID: 11969)

ALTER TABLE [tarief] ADD CONSTRAINT fk_tarief_heeft FOREIGN KEY ([heeft_voorziening_id]) REFERENCES [voorziening] ([voorziening_id]);
-- heeft (1 to 1..*, Connector_ID: 11971)

ALTER TABLE [tarief] ADD CONSTRAINT fk_tarief_bevat FOREIGN KEY ([bevat_contract_id]) REFERENCES [contract] ([contract_id]);
-- bevat (1 to 0..*, Connector_ID: 11972)

ALTER TABLE [tarief] ADD CONSTRAINT fk_tarief_heeft_2 FOREIGN KEY ([heeft_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- heeft (0..* to 1, Connector_ID: 11973)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_leverde_prestatie FOREIGN KEY ([leverde_prestatie_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- leverde_prestatie (1 to 0..*, Connector_ID: 11977)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_voorziening FOREIGN KEY ([voorziening_voorziening_id]) REFERENCES [voorziening] ([voorziening_id]);
-- voorziening (0..* to 1, Connector_ID: 11978)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_geleverde_zorg FOREIGN KEY ([geleverde_zorg_toewijzing_id]) REFERENCES [toewijzing] ([toewijzing_id]);
-- geleverde_zorg (0..* to 0..1, Connector_ID: 11979)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_prestatie_voor FOREIGN KEY ([prestatie_voor_client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- prestatie_voor (0..* to 0..1, Connector_ID: 11980)

ALTER TABLE [declaratieregel] ADD CONSTRAINT fk_declaratieregel_is_op_basis_van FOREIGN KEY ([is_op_basis_van_toewijzing_id]) REFERENCES [toewijzing] ([toewijzing_id]);
-- is_op_basis_van (1 to 0..*, Connector_ID: 11983)

ALTER TABLE [declaratieregel] ADD CONSTRAINT fk_declaratieregel_betreft FOREIGN KEY ([betreft_client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- betreft (0..* to 1, Connector_ID: 11984)

ALTER TABLE [declaratieregel] ADD CONSTRAINT fk_declaratieregel_valt_binnen FOREIGN KEY ([valt_binnen_declaratie_id]) REFERENCES [declaratie] ([declaratie_id]);
-- valt_binnen (0..* to 1, Connector_ID: 11985)

ALTER TABLE [declaratie] ADD CONSTRAINT fk_declaratie_ingediend_door FOREIGN KEY ([ingediend_door_leverancier_id]) REFERENCES [leverancier] ([rechtspersoon_id]);
-- ingediend_door (0..* to 1, Connector_ID: 11986)

ALTER TABLE [budgetuitputting] ADD CONSTRAINT fk_budgetuitputting_betreft FOREIGN KEY ([betreft_pgb_toekenning_id]) REFERENCES [pgb_toekenning] ([pgb_toekenning_id]);
-- betreft (1 to 0..*, Connector_ID: 11987)

ALTER TABLE [pgb_toekenning] ADD CONSTRAINT fk_pgb_toekenning_betreft FOREIGN KEY ([betreft_beschikte_voorziening_id]) REFERENCES [beschikte_voorziening] ([beschikte_voorziening_id]);
-- betreft (0..* to 1, Connector_ID: 11989)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_heeft FOREIGN KEY ([heeft_leveringsvorm_id]) REFERENCES [leveringsvorm] ([leveringsvorm_id]);
-- heeft (0..* to 1, Connector_ID: 11990)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_toegewezen_product FOREIGN KEY ([toegewezen_product_toewijzing_id]) REFERENCES [toewijzing] ([toewijzing_id]);
-- toegewezen_product (1..* to 0..1, Connector_ID: 11991)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_is_voorziening FOREIGN KEY ([is_voorziening_voorziening_id]) REFERENCES [voorziening] ([voorziening_id]);
-- is_voorziening (0..* to 1, Connector_ID: 11992)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_leidt_tot FOREIGN KEY ([leidt_tot_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- leidt_tot (0..* to 0..1, Connector_ID: 11993)

ALTER TABLE [declaratieregel] ADD CONSTRAINT fk_declaratieregel_is_voor FOREIGN KEY ([is_voor_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- is_voor (0..* to 1, Connector_ID: 11994)

ALTER TABLE [beschikking] ADD CONSTRAINT fk_beschikking_geeft_af FOREIGN KEY ([geeft_af_clientbegeleider_id]) REFERENCES [clientbegeleider] ([medewerker_id]);
-- geeft_af (1 to 0..*, Connector_ID: 11995)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_geleverde_prestatie FOREIGN KEY ([geleverde_prestatie_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- geleverde_prestatie (0..* to 0..1, Connector_ID: 11996)

ALTER TABLE [melding_eigen_bijdrage] ADD CONSTRAINT fk_melding_eigen_bijdrage_betreft FOREIGN KEY ([betreft_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- betreft (0..* to 1, Connector_ID: 11997)

ALTER TABLE [toewijzing] ADD CONSTRAINT fk_toewijzing_toewijzing FOREIGN KEY ([toewijzing_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- toewijzing (1 to 0..*, Connector_ID: 11998)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_heeft_voorzieningen FOREIGN KEY ([heeft_voorzieningen_beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- heeft_voorzieningen (1 to 1..*, Connector_ID: 11999)

ALTER TABLE [beschikking] ADD CONSTRAINT fk_beschikking_client FOREIGN KEY ([client_id]) REFERENCES [client] ([rechtspersoon_id]);
-- unnamed (0..* to 1, Connector_ID: 12000)

ALTER TABLE [beschikking] ADD CONSTRAINT fk_beschikking_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_eenheid_enum_id FOREIGN KEY ([eenheid_enum_id]) REFERENCES [eenheid_enum] ([eenheid_enum_id]);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_frequentie_enum_id FOREIGN KEY ([frequentie_enum_id]) REFERENCES [frequentie_enum] ([frequentie_enum_id]);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_leveringsvorm_enum_id FOREIGN KEY ([leveringsvorm_enum_id]) REFERENCES [enum_leveringsvorm_enum] ([enum_leveringsvorm_enum_id]);
-- leveringsvorm_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [beschikte_voorziening] ADD CONSTRAINT fk_beschikte_voorziening_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_eenheid_enum_id FOREIGN KEY ([eenheid_enum_id]) REFERENCES [eenheid_enum] ([eenheid_enum_id]);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [levering] ADD CONSTRAINT fk_levering_frequentie_enum_id FOREIGN KEY ([frequentie_enum_id]) REFERENCES [frequentie_enum] ([frequentie_enum_id]);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [leveringsvorm] ADD CONSTRAINT fk_leveringsvorm_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [tarief] ADD CONSTRAINT fk_tarief_eenheid_enum_id FOREIGN KEY ([eenheid_enum_id]) REFERENCES [eenheid_enum] ([eenheid_enum_id]);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [tarief] ADD CONSTRAINT fk_tarief_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [toewijzing] ADD CONSTRAINT fk_toewijzing_eenheid_enum_id FOREIGN KEY ([eenheid_enum_id]) REFERENCES [eenheid_enum] ([eenheid_enum_id]);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [toewijzing] ADD CONSTRAINT fk_toewijzing_frequentie_enum_id FOREIGN KEY ([frequentie_enum_id]) REFERENCES [frequentie_enum] ([frequentie_enum_id]);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [toewijzing] ADD CONSTRAINT fk_toewijzing_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_eenheid_enum_id FOREIGN KEY ([eenheid_enum_id]) REFERENCES [eenheid_enum] ([eenheid_enum_id]);
-- eenheid_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_frequentie_enum_id FOREIGN KEY ([frequentie_enum_id]) REFERENCES [frequentie_enum] ([frequentie_enum_id]);
-- frequentie_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_raamcontract_enum_id FOREIGN KEY ([raamcontract_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- raamcontract_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [verzoek_om_toewijzing] ADD CONSTRAINT fk_verzoek_om_toewijzing_soortverwijzer_enum_id FOREIGN KEY ([soortverwijzer_enum_id]) REFERENCES [soort_verwijzer_enum] ([soort_verwijzer_enum_id]);
-- soortverwijzer_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [voorziening] ADD CONSTRAINT fk_voorziening_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [voorzieningsoort] ADD CONSTRAINT fk_voorzieningsoort_wet_enum_id FOREIGN KEY ([wet_enum_id]) REFERENCES [wet_enum] ([wet_enum_id]);
-- wet_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [client] ADD CONSTRAINT fk_client_gezagsdrager_gekend_enum_id FOREIGN KEY ([gezagsdrager_gekend_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- gezagsdrager_gekend_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_indicatie_geheim_enum_id FOREIGN KEY ([indicatie_geheim_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_geheim_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_ingezetene_enum_id FOREIGN KEY ([ingezetene_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- ingezetene_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [ingeschreven_persoon] ADD CONSTRAINT fk_ingeschreven_persoon_signalering_reisdocument_enum_id FOREIGN KEY ([signalering_reisdocument_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- signalering_reisdocument_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_afscherming_persoonsgegevens_enum_id FOREIGN KEY ([indicatie_afscherming_persoonsgegevens_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_afscherming_persoonsgegevens_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [natuurlijk_persoon] ADD CONSTRAINT fk_natuurlijk_persoon_indicatie_overleden_enum_id FOREIGN KEY ([indicatie_overleden_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_overleden_enum_id (1 to 1, Connector_ID: enum_ref)

