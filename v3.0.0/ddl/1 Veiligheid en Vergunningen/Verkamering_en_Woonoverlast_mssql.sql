CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [afgehandeld_enum_id] INT,
    [behandelaar_medewerker_id] INT,
    [categorie] NVARCHAR(200),
    [categoriecode] NVARCHAR(80),
    [datum_aanmaak] DATE,
    [datum_afhandeling] DATE,
    [datum_begin_status] DATE,
    [datum_eerste_reactie] DATETIME2,
    [datum_einde_status] DATE,
    [datum_norm_afhandeling] DATETIME2,
    [hoofdcategorie] NVARCHAR(80),
    [hoofdcategoriecode] NVARCHAR(80),
    [identificatie] NVARCHAR(40),
    [indicatie_hoge_prioriteit_enum_id] INT,
    [ingediend_door_indiener_id] INT,
    [kanaal] NVARCHAR(80),
    [melder_rechtspersoon_id] INT,
    [onderwerp] NVARCHAR(200),
    [onderwerpcode] NVARCHAR(80),
    [resultaat] NVARCHAR(80),
    [soort] NVARCHAR(80),
    [status] NVARCHAR(80),
    [statuscode] NVARCHAR(80),
    [status_volgorde] NVARCHAR(80),
    [subcategorie] NVARCHAR(200),
    [subcategoriecode] NVARCHAR(80)
);

CREATE TABLE [activiteit_omgevingswet] (
    [activiteit_omgevingswet_id] INT PRIMARY KEY,
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [adresseerbaar_object] (
    [object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [benoemd_object] (
    [object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [geometrie_punt] GEOMETRY,
    [geometrie_vlak] GEOMETRY,
    [identificatie] NVARCHAR(100)
);

CREATE TABLE [besluit] (
    [besluit_id] INT PRIMARY KEY,
    [besluitidentificatie] NVARCHAR(50),
    [besluittoelichting] NVARCHAR(1000),
    [datum_besluit] DATE,
    [datum_publicatie] DATE,
    [datum_start] DATE,
    [datum_uiterlijke_reactie] DATE,
    [datum_verval] DATE,
    [datum_verzending] DATE,
    [is_uitkomst_van_zaak_id] INT,
    [is_van_besluittype_id] INT,
    [omschrijving] NVARCHAR(200),
    [reden_verval] NVARCHAR(40)
);

CREATE TABLE [besluittype] (
    [besluittype_id] INT PRIMARY KEY,
    [besluitcategorie] NVARCHAR(40),
    [besluittype_omschrijving] NVARCHAR(80),
    [besluittype_omschrijving_generiek] NVARCHAR(80),
    [datum_begin_geldigheid_besluittype] CHAR(8),
    [datum_einde_geldigheid_besluittype] CHAR(8),
    [indicatie_publicatie] NVARCHAR(1),
    [publicatietekst] NVARCHAR(1000),
    [publicatietermijn] INT,
    [reactietermijn] INT
);

CREATE TABLE [betrokkene] (
    [rechtspersoon_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [identificatie] NVARCHAR(50),
    [is_medewerker_id] INT,
    [naam] NVARCHAR(200)
);

CREATE TABLE [bevinding] (
    [bevinding_id] INT PRIMARY KEY,
    [aangemaakt_door] NVARCHAR(40),
    [activiteit] NVARCHAR(50),
    [bevinding_self_id] INT,
    [controle_element] NVARCHAR(50),
    [controleniveau] NVARCHAR(50),
    [datum_aanmaak] DATE,
    [datum_mutatie] DATE,
    [diepte] NVARCHAR(20),
    [fase] NVARCHAR(20),
    [gemuteerd_door] NVARCHAR(40),
    [heeft_inspectie_id] INT,
    [resultaat] NVARCHAR(50),
    [risico] NVARCHAR(50)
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

CREATE TABLE [debiteur] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [factuur] (
    [factuur_id] INT PRIMARY KEY,
    [betaalbaar_per] DATE,
    [betaaltermijn] INT,
    [code] NVARCHAR(40),
    [datum_factuur] DATE,
    [factuurbedrag_btw] DECIMAL(10,2),
    [factuurbedrag_exclusief_btw] DECIMAL(10,2),
    [factuurstatus] NVARCHAR(MAX),
    [geaccordeerd_op] DATE,
    [geexporteerd_op] DATE,
    [heeft_debiteur_id] INT,
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [factuurregel] (
    [factuurregel_id] INT PRIMARY KEY,
    [aantal] INT,
    [bedrag_btw] DECIMAL(10,2),
    [bedrag_ex_btw] DECIMAL(10,2),
    [btw_percentage] INT,
    [heeft_factuur_id] INT,
    [nummer] INT,
    [omschrijving] NVARCHAR(80)
);

CREATE TABLE [heffing] (
    [heffing_id] INT PRIMARY KEY,
    [aantal_opgegeven] DECIMAL(12,2),
    [aantal_vastgesteld] DECIMAL(12,2),
    [bedrag] DECIMAL(10,2),
    [code] NVARCHAR(80),
    [datum_indiening] DATE,
    [gefactureerd_enum_id] INT,
    [heeft_grondslag_heffinggrondslag_id] INT,
    [heeft_zaak_id] INT,
    [inrekening] DECIMAL(10,2),
    [in_rekening_gebracht_op_factuurregel_id] INT,
    [nummer] INT,
    [runnummer] INT,
    [soort_enum_id] INT
);

CREATE TABLE [heffinggrondslag] (
    [heffinggrondslag_id] INT PRIMARY KEY,
    [artikel] NVARCHAR(20),
    [artikel_type] NVARCHAR(50),
    [bedrag] DECIMAL(10,2),
    [domein] NVARCHAR(80),
    [eenheid] NVARCHAR(MAX),
    [externe_code] NVARCHAR(50),
    [heeft_zaaktype_id] INT,
    [hoofdstuk] INT,
    [omschrijving] NVARCHAR(250),
    [paragraaf] NVARCHAR(8),
    [tarief] NVARCHAR(MAX),
    [vermeld_in_heffingsverordening_id] INT
);

CREATE TABLE [heffingsoort_enum] (
    [heffingsoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [heffingsoort_enum] ([heffingsoort_enum_id], value) VALUES
    (1, 'KADEGELDEN'),
    (2, 'LEGES'),
    (3, 'PRECARIO'),
    (4, 'RECLAMEBELASTING');

CREATE TABLE [heffingsverordening] (
    [heffingsverordening_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_verordening] DATE,
    [datum_einde_geldigheid_verordening] DATE
);

CREATE TABLE [indiener] (
    [rechtspersoon_id] INT PRIMARY KEY
);

CREATE TABLE [inspectie] (
    [inspectie_id] INT PRIMARY KEY,
    [aangemaakt_door] NVARCHAR(50),
    [datum_aanmaak] DATE,
    [datum_gepland] DATE,
    [datum_inspectie] DATE,
    [datum_mutatie] DATE,
    [gemuteerd_door] NVARCHAR(50),
    [heeft_vth_zaak_id] INT,
    [inspectietype] NVARCHAR(50),
    [kenmerk] NVARCHAR(20),
    [omschrijving] NVARCHAR(80),
    [opmerkingen] NVARCHAR(80),
    [status] NVARCHAR(20)
);

CREATE TABLE [kadastrale_onroerende_zaak] (
    [object_id] INT PRIMARY KEY,
    [appartementsrechtvolgnummer] INT,
    [begrenzing] GEOMETRY,
    [cultuurcode_onbebouwd] NVARCHAR(255),
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [gerelateerd_kadastrale_onroerende_zaak_id] INT,
    [identificatie] NVARCHAR(250),
    [is_object_id] INT,
    [kadastrale_gemeente] NVARCHAR(20),
    [kadastrale_gemeentecode] NVARCHAR(20),
    [koopjaar] INT,
    [koopsom] DECIMAL(10,2),
    [land_inrichting_rente_bedrag] DECIMAL(10,2),
    [land_inrichting_rente_eindejaar] INT,
    [ligging] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(1000),
    [oppervlakte] INT,
    [perceelnummer] INT,
    [sectie] NVARCHAR(2),
    [valutacode] NVARCHAR(255)
);

CREATE TABLE [kp_actvtt_omgvngswt_vthzk] (
    [kp_actvtt_omgvngswt_vthzk_id] INT PRIMARY KEY,
    [activiteit_omgevingswet_id] INT,
    [vth_zaak_id] INT
);

CREATE TABLE [kp_bnmdbjct_is_ontstn_uit_ovrggn_in] (
    [kp_bnmdbjct_is_ontstn_uit_ovrggn_in_id] INT PRIMARY KEY,
    [is_ontstaan_uit_overgegaan_in_1_id] INT,
    [is_ontstaan_uit_overgegaan_in_2_id] INT
);

CREATE TABLE [kp_btrkkn_zk] (
    [kp_btrkkn_zk_id] INT PRIMARY KEY,
    [betrokkene_id] INT,
    [zaak_id] INT
);

CREATE TABLE [kp_hffnggrndslg_actvtt_omgvngswt] (
    [kp_hffnggrndslg_actvtt_omgvngswt_id] INT PRIMARY KEY,
    [heffinggrondslag_id] INT,
    [activiteit_omgevingswet_id] INT
);

CREATE TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] (
    [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_id] INT PRIMARY KEY,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id] INT,
    [is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id] INT
);

CREATE TABLE [kp_sbprdcttyp_vthzk] (
    [kp_sbprdcttyp_vthzk_id] INT PRIMARY KEY,
    [sub_producttype_id] INT,
    [vth_zaak_id] INT
);

CREATE TABLE [kp_zk_mdwrkr] (
    [kp_zk_mdwrkr_id] INT PRIMARY KEY,
    [zaak_id] INT,
    [medewerker_id] INT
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

CREATE TABLE [mor_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [crow_enum_id] INT,
    [locatie] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(300),
    [melding_omschrijving] NVARCHAR(40),
    [melding_tekst] NVARCHAR(4000)
);

CREATE TABLE [nummeraanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [einde_geldigheid] DATE,
    [geconstateerd_enum_id] INT,
    [geometrie] GEOMETRY,
    [heeft_als_nevenadres_adresseerbaar_object_id] INT,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [object] (
    [object_id] INT PRIMARY KEY,
    [adres_binnenland] NVARCHAR(255),
    [adres_buitenland] NVARCHAR(200),
    [betreft_zaak_id] INT,
    [domein] NVARCHAR(200),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(50),
    [indicatie_risico_enum_id] INT,
    [is_besluit_id] INT,
    [kadastrale_aanduiding] NVARCHAR(30),
    [naam] NVARCHAR(200),
    [objecttype] NVARCHAR(3),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [onbestemd_adres] (
    [object_id] INT PRIMARY KEY,
    [huisletter] NVARCHAR(1),
    [huisnummer] NVARCHAR(5),
    [huisnummertoevoeging] NVARCHAR(4),
    [postcode] NVARCHAR(6),
    [straatnaam] NVARCHAR(200)
);

CREATE TABLE [producttype] (
    [producttype_id] INT PRIMARY KEY,
    [heeft_vth_zaak_id] INT,
    [omschrijving] NVARCHAR(200)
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

CREATE TABLE [status] (
    [status_id] INT PRIMARY KEY,
    [datum_status_gezet] DATE,
    [heeft_zaak_id] INT,
    [indicatie_iaatst_gezette_status] NVARCHAR(1),
    [is_van_statustype_id] INT,
    [statustoelichting] NVARCHAR(1000)
);

CREATE TABLE [statustype] (
    [statustype_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_statustype] CHAR(8),
    [datum_einde_geldigheid_statustype] CHAR(8),
    [doorlooptijd_status] INT,
    [heeft_zaaktype_id] INT,
    [statustype_omschrijving] NVARCHAR(80),
    [statustype_omschrijving_generiek] NVARCHAR(80),
    [statustype_volgnummer] INT
);

CREATE TABLE [sub_producttype] (
    [sub_producttype_id] INT PRIMARY KEY,
    [heeft_producttype_id] INT,
    [omschrijving] NVARCHAR(200),
    [prioriteit] NVARCHAR(2)
);

CREATE TABLE [vom_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [activiteiten] NVARCHAR(500),
    [adres] NVARCHAR(500),
    [bagid] NVARCHAR(255),
    [dossiernummer] NVARCHAR(200),
    [intaketype] NVARCHAR(80),
    [intern_nummer] NVARCHAR(80),
    [kadastrale_aanduiding] NVARCHAR(30),
    [kenmerk] NVARCHAR(80),
    [locatie] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(300),
    [toelichting] NVARCHAR(MAX)
);

CREATE TABLE [vth_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [omschrijving] NVARCHAR(1000)
);

CREATE TABLE [vth_zaak] (
    [zaak_id] INT PRIMARY KEY,
    [behandelaar] NVARCHAR(20),
    [bevoegd_gezag] NVARCHAR(50),
    [prioritering] INT,
    [team_behandelaar] NVARCHAR(20),
    [uitvoerende_instantie] NVARCHAR(50),
    [verkamering_enum_id] INT
);

CREATE TABLE [wabo_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [bouwkosten] DECIMAL(10,2),
    [olo_nummer] NVARCHAR(80),
    [omschrijving] NVARCHAR(1000),
    [projectkosten] DECIMAL(10,2),
    [registratienummer] NVARCHAR(100)
);

CREATE TABLE [woonfraude_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [adres] NVARCHAR(300),
    [categorie] NVARCHAR(80),
    [locatie_omschrijving] NVARCHAR(300),
    [melding_omschrijving] NVARCHAR(40),
    [melding_tekst] NVARCHAR(4000)
);

CREATE TABLE [woonoverlast_aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [locatie] GEOMETRY,
    [locatie_omschrijving] NVARCHAR(300),
    [melding_omschrijving] NVARCHAR(40),
    [melding_tekst] NVARCHAR(4000)
);

CREATE TABLE [zaak] (
    [zaak_id] INT PRIMARY KEY,
    [archiefnominatie] NVARCHAR(1),
    [datum_einde] DATE,
    [datum_einde_gepland] DATE,
    [datum_einde_uiterlijke_afdoening] DATE,
    [datum_laatste_betaling] DATE,
    [datum_publicatie] DATE,
    [datum_registratie] DATE,
    [datum_start] DATE,
    [datum_vernietiging_dossier] DATE,
    [duur_verlenging] INT,
    [heeft_betrekking_op_andere_zaak_id] INT,
    [heeft_product_producttype_id] INT,
    [indicatie_betaling] NVARCHAR(12),
    [indicatie_deelzaken_enum_id] INT,
    [indicatie_opschorting] NVARCHAR(1),
    [is_deelzaak_van_zaak_id] INT,
    [is_van_zaaktype_id] INT,
    [kan_leiden_tot_aanvraag_of_melding_id] INT,
    [leges] NVARCHAR(100),
    [omschrijving] NVARCHAR(80),
    [omschrijving_resultaat] NVARCHAR(80),
    [reden_opschorting] NVARCHAR(200),
    [reden_verlenging] NVARCHAR(200),
    [toelichting] NVARCHAR(1000),
    [toelichting_resultaat] NVARCHAR(1000),
    [vertrouwelijkheid] NVARCHAR(40),
    [zaakidentificatie] NVARCHAR(40),
    [zaakniveau] INT
);

CREATE TABLE [zaaktype] (
    [zaaktype_id] INT PRIMARY KEY,
    [archiefcode] NVARCHAR(20),
    [datum_begin_geldigheid_zaaktype] CHAR(8),
    [datum_einde_geldigheid_zaaktype] CHAR(8),
    [doorlooptijd_behandeling] INT,
    [heeft_producttype_id] INT,
    [indicatie_publicatie] NVARCHAR(1),
    [is_verantwoordelijke_voor_medewerker_id] INT,
    [publicatietekst] NVARCHAR(1000),
    [servicenorm_behandeling] INT,
    [trefwoord] NVARCHAR(30),
    [vertrouwelijk_aanduiding] NVARCHAR(20),
    [zaakcategorie] NVARCHAR(40),
    [zaaktype_omschrijving] NVARCHAR(80),
    [zaaktype_omschrijving_generiek] NVARCHAR(80)
);

ALTER TABLE [indiener] ADD CONSTRAINT fk_indiener_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [mor_aanvraag_of_melding] ADD CONSTRAINT fk_mor_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [vom_aanvraag_of_melding] ADD CONSTRAINT fk_vom_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [vth_aanvraag_of_melding] ADD CONSTRAINT fk_vth_aanvraag_of_melding_gen_vom_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [vom_aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to vom_aanvraag_of_melding

ALTER TABLE [vth_zaak] ADD CONSTRAINT fk_vth_zaak_gen_zaak FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- Generalization to zaak

ALTER TABLE [wabo_aanvraag_of_melding] ADD CONSTRAINT fk_wabo_aanvraag_of_melding_gen_vom_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [vom_aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to vom_aanvraag_of_melding

ALTER TABLE [woonfraude_aanvraag_of_melding] ADD CONSTRAINT fk_woonfraude_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [woonoverlast_aanvraag_of_melding] ADD CONSTRAINT fk_woonoverlast_aanvraag_of_melding_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [debiteur] ADD CONSTRAINT fk_debiteur_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_gen_object FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- Generalization to object

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_gen_rechtspersoon FOREIGN KEY ([rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- Generalization to rechtspersoon

ALTER TABLE [benoemd_object] ADD CONSTRAINT fk_benoemd_object_gen_object FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- Generalization to object

ALTER TABLE [onbestemd_adres] ADD CONSTRAINT fk_onbestemd_adres_gen_object FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- Generalization to object

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gen_object FOREIGN KEY ([object_id]) REFERENCES [object] ([object_id]);
-- Generalization to object

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_1 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_1_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij] ADD CONSTRAINT fk_kp_kdstrlnrrndzk_is_ontstn_uit_andr_kdstrl_onrz_zk_bij_2 FOREIGN KEY ([is_ontstaan_uit_andere_kadastrale_onroerende_zaak_bij_2_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- kadastrale_onroerende_zaak (many-to-many junction, Connector_ID: 10956)

ALTER TABLE [kp_bnmdbjct_is_ontstn_uit_ovrggn_in] ADD CONSTRAINT fk_kp_bnmdbjct_is_ontstn_uit_ovrggn_in_1 FOREIGN KEY ([is_ontstaan_uit_overgegaan_in_1_id]) REFERENCES [benoemd_object] ([object_id]);
-- benoemd_object (many-to-many junction, Connector_ID: 11005)

ALTER TABLE [kp_bnmdbjct_is_ontstn_uit_ovrggn_in] ADD CONSTRAINT fk_kp_bnmdbjct_is_ontstn_uit_ovrggn_in_2 FOREIGN KEY ([is_ontstaan_uit_overgegaan_in_2_id]) REFERENCES [benoemd_object] ([object_id]);
-- benoemd_object (many-to-many junction, Connector_ID: 11005)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_1 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_zk_mdwrkr] ADD CONSTRAINT fk_kp_zk_mdwrkr_2 FOREIGN KEY ([medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- medewerker (many-to-many junction, Connector_ID: 11046)

ALTER TABLE [kp_btrkkn_zk] ADD CONSTRAINT fk_kp_btrkkn_zk_1 FOREIGN KEY ([betrokkene_id]) REFERENCES [betrokkene] ([rechtspersoon_id]);
-- betrokkene (many-to-many junction, Connector_ID: 11067)

ALTER TABLE [kp_btrkkn_zk] ADD CONSTRAINT fk_kp_btrkkn_zk_2 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11067)

ALTER TABLE [kp_sbprdcttyp_vthzk] ADD CONSTRAINT fk_kp_sbprdcttyp_vthzk_1 FOREIGN KEY ([sub_producttype_id]) REFERENCES [sub_producttype] ([sub_producttype_id]);
-- sub_producttype (many-to-many junction, Connector_ID: 12238)

ALTER TABLE [kp_sbprdcttyp_vthzk] ADD CONSTRAINT fk_kp_sbprdcttyp_vthzk_2 FOREIGN KEY ([vth_zaak_id]) REFERENCES [vth_zaak] ([zaak_id]);
-- vth_zaak (many-to-many junction, Connector_ID: 12238)

ALTER TABLE [kp_hffnggrndslg_actvtt_omgvngswt] ADD CONSTRAINT fk_kp_hffnggrndslg_actvtt_omgvngswt_1 FOREIGN KEY ([heffinggrondslag_id]) REFERENCES [heffinggrondslag] ([heffinggrondslag_id]);
-- heffinggrondslag (many-to-many junction, Connector_ID: 12263)

ALTER TABLE [kp_hffnggrndslg_actvtt_omgvngswt] ADD CONSTRAINT fk_kp_hffnggrndslg_actvtt_omgvngswt_2 FOREIGN KEY ([activiteit_omgevingswet_id]) REFERENCES [activiteit_omgevingswet] ([activiteit_omgevingswet_id]);
-- activiteit_omgevingswet (many-to-many junction, Connector_ID: 12263)

ALTER TABLE [kp_actvtt_omgvngswt_vthzk] ADD CONSTRAINT fk_kp_actvtt_omgvngswt_vthzk_1 FOREIGN KEY ([activiteit_omgevingswet_id]) REFERENCES [activiteit_omgevingswet] ([activiteit_omgevingswet_id]);
-- activiteit_omgevingswet (many-to-many junction, Connector_ID: 12264)

ALTER TABLE [kp_actvtt_omgvngswt_vthzk] ADD CONSTRAINT fk_kp_actvtt_omgvngswt_vthzk_2 FOREIGN KEY ([vth_zaak_id]) REFERENCES [vth_zaak] ([zaak_id]);
-- vth_zaak (many-to-many junction, Connector_ID: 12264)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_gerelateerd FOREIGN KEY ([gerelateerd_kadastrale_onroerende_zaak_id]) REFERENCES [kadastrale_onroerende_zaak] ([object_id]);
-- gerelateerd (1 to 0..*, Connector_ID: 10959)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY ([is_van_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [statustype] ADD CONSTRAINT fk_statustype_heeft FOREIGN KEY ([heeft_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- heeft (1 to 1..*, Connector_ID: 11023)

ALTER TABLE [status] ADD CONSTRAINT fk_status_heeft FOREIGN KEY ([heeft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft (1 to 0..*, Connector_ID: 11024)

ALTER TABLE [status] ADD CONSTRAINT fk_status_is_van FOREIGN KEY ([is_van_statustype_id]) REFERENCES [statustype] ([statustype_id]);
-- is_van (0..* to 1, Connector_ID: 11025)

ALTER TABLE [kadastrale_onroerende_zaak] ADD CONSTRAINT fk_kadastrale_onroerende_zaak_is FOREIGN KEY ([is_object_id]) REFERENCES [object] ([object_id]);
-- IS (0..1 to 0..*, Connector_ID: 11035)

ALTER TABLE [object] ADD CONSTRAINT fk_object_betreft FOREIGN KEY ([betreft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- betreft (0..1 to 1, Connector_ID: 11041)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_is_verantwoordelijke_voor FOREIGN KEY ([is_verantwoordelijke_voor_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- is_verantwoordelijke_voor (0..1 to 0..*, Connector_ID: 11048)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_heeft FOREIGN KEY ([heeft_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft (1 to 0..*, Connector_ID: 11055)

ALTER TABLE [betrokkene] ADD CONSTRAINT fk_betrokkene_is FOREIGN KEY ([is_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- IS (0..1 to 1, Connector_ID: 11063)

ALTER TABLE [object] ADD CONSTRAINT fk_object_is FOREIGN KEY ([is_besluit_id]) REFERENCES [besluit] ([besluit_id]);
-- IS (0..1 to 1.., Connector_ID: 11070)

ALTER TABLE [besluit] ADD CONSTRAINT fk_besluit_is_van FOREIGN KEY ([is_van_besluittype_id]) REFERENCES [besluittype] ([besluittype_id]);
-- is_van (0..* to 1, Connector_ID: 11071)

ALTER TABLE [besluit] ADD CONSTRAINT fk_besluit_is_uitkomst_van FOREIGN KEY ([is_uitkomst_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_uitkomst_van (0..* to 1, Connector_ID: 11072)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_melder FOREIGN KEY ([melder_rechtspersoon_id]) REFERENCES [rechtspersoon] ([rechtspersoon_id]);
-- melder (1..* to 0..1, Connector_ID: 11165)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_kan_leiden_tot FOREIGN KEY ([kan_leiden_tot_aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- kan_leiden_tot (0..1 to 0..*, Connector_ID: 11168)

ALTER TABLE [factuurregel] ADD CONSTRAINT fk_factuurregel_heeft FOREIGN KEY ([heeft_factuur_id]) REFERENCES [factuur] ([factuur_id]);
-- heeft (1 to 1..*, Connector_ID: 11296)

ALTER TABLE [factuur] ADD CONSTRAINT fk_factuur_heeft FOREIGN KEY ([heeft_debiteur_id]) REFERENCES [debiteur] ([rechtspersoon_id]);
-- heeft (1 to 0..*, Connector_ID: 11302)

ALTER TABLE [sub_producttype] ADD CONSTRAINT fk_sub_producttype_heeft FOREIGN KEY ([heeft_producttype_id]) REFERENCES [producttype] ([producttype_id]);
-- heeft (* to 1, Connector_ID: 12239)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_heeft FOREIGN KEY ([heeft_producttype_id]) REFERENCES [producttype] ([producttype_id]);
-- heeft (1 to 1, Connector_ID: 12240)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_product FOREIGN KEY ([heeft_product_producttype_id]) REFERENCES [producttype] ([producttype_id]);
-- heeft_product (1 to 1, Connector_ID: 12241)

ALTER TABLE [producttype] ADD CONSTRAINT fk_producttype_heeft FOREIGN KEY ([heeft_vth_zaak_id]) REFERENCES [vth_zaak] ([zaak_id]);
-- heeft (1 to 1, Connector_ID: 12243)

ALTER TABLE [inspectie] ADD CONSTRAINT fk_inspectie_heeft FOREIGN KEY ([heeft_vth_zaak_id]) REFERENCES [vth_zaak] ([zaak_id]);
-- heeft (1..* to 1.., Connector_ID: 12248)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_ingediend_door FOREIGN KEY ([ingediend_door_indiener_id]) REFERENCES [indiener] ([rechtspersoon_id]);
-- ingediend_door (0..* to 1, Connector_ID: 12249)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_heeft_grondslag FOREIGN KEY ([heeft_grondslag_heffinggrondslag_id]) REFERENCES [heffinggrondslag] ([heffinggrondslag_id]);
-- heeft_grondslag (0..* to 1, Connector_ID: 12252)

ALTER TABLE [heffinggrondslag] ADD CONSTRAINT fk_heffinggrondslag_heeft FOREIGN KEY ([heeft_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- heeft (1 to 0..*, Connector_ID: 12253)

ALTER TABLE [heffinggrondslag] ADD CONSTRAINT fk_heffinggrondslag_vermeld_in FOREIGN KEY ([vermeld_in_heffingsverordening_id]) REFERENCES [heffingsverordening] ([heffingsverordening_id]);
-- vermeld_in (1 to 0..*, Connector_ID: 12254)

ALTER TABLE [bevinding] ADD CONSTRAINT fk_bevinding_bevinding FOREIGN KEY ([bevinding_self_id]) REFERENCES [bevinding] ([bevinding_id]);
-- unnamed (1 to 0..*, Connector_ID: 12260)

ALTER TABLE [bevinding] ADD CONSTRAINT fk_bevinding_heeft FOREIGN KEY ([heeft_inspectie_id]) REFERENCES [inspectie] ([inspectie_id]);
-- heeft (0..* to 1.., Connector_ID: 12261)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_behandelaar FOREIGN KEY ([behandelaar_medewerker_id]) REFERENCES [medewerker] ([medewerker_id]);
-- behandelaar (0..* to 0..1, Connector_ID: 12291)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_in_rekening_gebracht_op FOREIGN KEY ([in_rekening_gebracht_op_factuurregel_id]) REFERENCES [factuurregel] ([factuurregel_id]);
-- in_rekening_gebracht_op (0..1 to 0..1, Connector_ID: 12339)

ALTER TABLE [mor_aanvraag_of_melding] ADD CONSTRAINT fk_mor_aanvraag_of_melding_crow_enum_id FOREIGN KEY ([crow_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- crow_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vth_zaak] ADD CONSTRAINT fk_vth_zaak_verkamering_enum_id FOREIGN KEY ([verkamering_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- verkamering_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_afgehandeld_enum_id FOREIGN KEY ([afgehandeld_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- afgehandeld_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [aanvraag_of_melding] ADD CONSTRAINT fk_aanvraag_of_melding_indicatie_hoge_prioriteit_enum_id FOREIGN KEY ([indicatie_hoge_prioriteit_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_hoge_prioriteit_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_geconstateerd_enum_id FOREIGN KEY ([geconstateerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geconstateerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_gefactureerd_enum_id FOREIGN KEY ([gefactureerd_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- gefactureerd_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [heffing] ADD CONSTRAINT fk_heffing_soort_enum_id FOREIGN KEY ([soort_enum_id]) REFERENCES [heffingsoort_enum] ([heffingsoort_enum_id]);
-- soort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [object] ADD CONSTRAINT fk_object_indicatie_risico_enum_id FOREIGN KEY ([indicatie_risico_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_risico_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_indicatie_deelzaken_enum_id FOREIGN KEY ([indicatie_deelzaken_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_deelzaken_enum_id (1 to 1, Connector_ID: enum_ref)

