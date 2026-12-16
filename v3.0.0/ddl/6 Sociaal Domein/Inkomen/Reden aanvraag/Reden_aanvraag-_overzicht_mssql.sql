CREATE TABLE [diensten_aanvraag] (
    [diensten_aanvraag_id] INT PRIMARY KEY
);

CREATE TABLE [levenssituatie_levenssituatie] (
    [levenssituatie_levenssituatie_id] INT PRIMARY KEY
);

CREATE TABLE [reden_afwijkende_startdatum] (
    [reden_afwijkende_startdatum_id] INT PRIMARY KEY,
    [reden_afwijkende_startdatum_type] NVARCHAR(255),
    [reden_afwijking_aanwezig] NVARCHAR(255),
    [reden_niet_eerder_aanvragen] NVARCHAR(MAX)
);

CREATE TABLE [diensten_aanvraag_levensonderhoud] (
    [diensten_aanvraag_id] INT PRIMARY KEY
);

CREATE TABLE [reden_aanvraag] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [diensttype] NVARCHAR(MAX),
    [gewenste_ingangsdatum] DATE,
    [is_reden_tot_levenssituatie_levenssituatie_id] INT
);

CREATE TABLE [andere_reden_afwijkende_startdatum] (
    [reden_afwijkende_startdatum_id] INT PRIMARY KEY,
    [omschrijving_bijzondere_reden] NVARCHAR(MAX)
);

CREATE TABLE [opname_instelling] (
    [reden_afwijkende_startdatum_id] INT PRIMARY KEY,
    [einddatum_opname] DATE,
    [startdatum_opname] DATE
);

CREATE TABLE [wachten_beslissing_instantie] (
    [reden_afwijkende_startdatum_id] INT PRIMARY KEY,
    [ontvangstdatum_beslissing_instantie] DATE
);

CREATE TABLE [wachten_digi_d] (
    [reden_afwijkende_startdatum_id] INT PRIMARY KEY,
    [aanvraagdatum_digi_d] DATE
);

CREATE TABLE [ingang_bijstandsuitkering] (
    [ingang_bijstandsuitkering_id] INT PRIMARY KEY,
    [afwijkende_ingangsdatum] DATE,
    [bevat_diensten_aanvraag_levensonderhoud_id] INT,
    [bevat_reden_afwijkende_startdatum_id] INT,
    [datum_melding_bij_gemeente] DATE,
    [gewenste_startdatum_uitkering] DATE,
    [na_melding_gemeente_digitaal_verwezen] NVARCHAR(255)
);

CREATE TABLE [andere_reden_verzoek] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [opgave_financiële_ondersteuning] NVARCHAR(MAX),
    [specificatie_geldtekort] NVARCHAR(MAX)
);

CREATE TABLE [gestopte_bijstanduitkering] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [reden_einde_bijstandsuitkering] NVARCHAR(255),
    [situatie_gewijzigd] NVARCHAR(255),
    [specificatie_reden_einde_bijstand] NVARCHAR(MAX),
    [specificatie_wijziging_situatie] NVARCHAR(MAX)
);

CREATE TABLE [gestopte_detentie] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [duur_detentie] NVARCHAR(MAX),
    [einddatum_detentie] DATE,
    [soort_uitkering_voor_detentie] NVARCHAR(MAX),
    [specificatie_uitkering_voor_detentie] NVARCHAR(MAX),
    [uitkering_voor_detentie] NVARCHAR(255)
);

CREATE TABLE [gestopte_of_verlaagde_alimentatie] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [einddatum_alimentatie] DATE,
    [lbio_ingeschakeld] NVARCHAR(255),
    [nabestaandeuitkering_aangevraagd] NVARCHAR(255),
    [opgave_financiële_ondersteuning] NVARCHAR(255),
    [reden_einde_of_verlaagde_alimentatie] NVARCHAR(MAX)
);

CREATE TABLE [gestopte_studiefinanciering] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [einddatum_studiefinanciering] DATE,
    [specificatie_studiefinanciering] NVARCHAR(MAX)
);

CREATE TABLE [gestopte_uitkering] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [einddatum_uitkering] DATE,
    [einde_uitkering_in_bezwaar] NVARCHAR(255),
    [gedeeltelijk_arbeidsongeschikt_na_50e] NVARCHAR(255),
    [ingangsdatum_wga_binnen_periode] NVARCHAR(255),
    [ioaw_uitkering_ontvangen] NVARCHAR(255),
    [minder_dan35_ao] NVARCHAR(255),
    [reden_einde_uitkering] NVARCHAR(255),
    [specificatie_andere_uitkering] NVARCHAR(MAX),
    [specificatie_reden_einde_uitkering] NVARCHAR(MAX),
    [startdatum_ww_of_wga_uitkering] DATE,
    [uitkering] NVARCHAR(255),
    [werkloosperiode] NVARCHAR(255)
);

CREATE TABLE [gestopt_betaald_werk] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [afwijsreden_ww_aanvraag] NVARCHAR(255),
    [bedrijfsadres] NVARCHAR(MAX),
    [bedrijfstelefoonnummer] NVARCHAR(10),
    [contractperiode] NVARCHAR(255),
    [laatste_salarisdatum] DATE,
    [minimaal_26_weken_van_36_gewerkt] NVARCHAR(255),
    [naam_bedrijf] NVARCHAR(MAX),
    [ontslagbrief_ontvangen] NVARCHAR(255),
    [ontslagvergoeding_ontvangen] NVARCHAR(255),
    [reden_einde_werk] NVARCHAR(255),
    [specificatie_reden_einde_werk] NVARCHAR(MAX),
    [wettelijke_stappen_gezet] NVARCHAR(255),
    [ww_uitkering_aangevraagd] NVARCHAR(255),
    [ziektewet_uitkering_aangevraagd] NVARCHAR(255)
);

CREATE TABLE [gestopt_of_verkocht_eigen_bedrijf] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [datum_gestopt_met_eigen_bedrijf] DATE,
    [kvk_inschrijfnummer] NVARCHAR(8),
    [reden_eigen_bedrijfs_gestopt] NVARCHAR(255),
    [uitgeschreven_bij_kamer_van_koophandel] NVARCHAR(255),
    [verkoopbedrag] DECIMAL(10,2)
);

CREATE TABLE [kp_dnstn_anvrg_rdn_anvrg] (
    [kp_dnstn_anvrg_rdn_anvrg_id] INT PRIMARY KEY,
    [diensten_aanvraag_id] INT,
    [reden_aanvraag_id] INT
);

CREATE TABLE [overleden_partner] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [meer_dan_45_arbeidsongeschikt] NVARCHAR(255),
    [nabestaandeuitkering_aangevraagd] NVARCHAR(255),
    [reden_anw_afgewezen] NVARCHAR(255)
);

CREATE TABLE [reden_aanvraag_levensonderhoud] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [onvoldoende_inkomen] NVARCHAR(255),
    [reden] NVARCHAR(255),
    [verblijfstatus] NVARCHAR(255),
    [wijziging_gezin] NVARCHAR(255),
    [zelfstandige] NVARCHAR(255)
);

CREATE TABLE [verbroken_relatie] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [afspraak_onderhoudsbijdrage_gemaakt] NVARCHAR(255),
    [datum_relatie_verbroken] DATE,
    [geregistreerde_partner] NVARCHAR(255),
    [opgave_financiële_ondersteuning] NVARCHAR(255)
);

CREATE TABLE [vertrek_uit_asielzoekerscentrum] (
    [reden_aanvraag_id] INT PRIMARY KEY,
    [bedrag_weekgeld_coa] DECIMAL(10,2),
    [einddatum_weekgeld_coa] DATE,
    [ingangsdatum_huurcontract] DATE,
    [weekgeld_coa] NVARCHAR(255),
    [weekgeld_coa_stopt] NVARCHAR(255)
);

ALTER TABLE [andere_reden_afwijkende_startdatum] ADD CONSTRAINT fk_andere_reden_afwijkende_startdatum_gen_reden_afwijkende_startdatum FOREIGN KEY ([reden_afwijkende_startdatum_id]) REFERENCES [reden_afwijkende_startdatum] ([reden_afwijkende_startdatum_id]);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE [andere_reden_verzoek] ADD CONSTRAINT fk_andere_reden_verzoek_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [diensten_aanvraag_levensonderhoud] ADD CONSTRAINT fk_diensten_aanvraag_levensonderhoud_gen_diensten_aanvraag FOREIGN KEY ([diensten_aanvraag_id]) REFERENCES [diensten_aanvraag] ([diensten_aanvraag_id]);
-- Generalization to diensten_aanvraag

ALTER TABLE [gestopt_betaald_werk] ADD CONSTRAINT fk_gestopt_betaald_werk_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopt_of_verkocht_eigen_bedrijf] ADD CONSTRAINT fk_gestopt_of_verkocht_eigen_bedrijf_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopte_bijstanduitkering] ADD CONSTRAINT fk_gestopte_bijstanduitkering_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopte_detentie] ADD CONSTRAINT fk_gestopte_detentie_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopte_of_verlaagde_alimentatie] ADD CONSTRAINT fk_gestopte_of_verlaagde_alimentatie_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopte_studiefinanciering] ADD CONSTRAINT fk_gestopte_studiefinanciering_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [gestopte_uitkering] ADD CONSTRAINT fk_gestopte_uitkering_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [opname_instelling] ADD CONSTRAINT fk_opname_instelling_gen_reden_afwijkende_startdatum FOREIGN KEY ([reden_afwijkende_startdatum_id]) REFERENCES [reden_afwijkende_startdatum] ([reden_afwijkende_startdatum_id]);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE [overleden_partner] ADD CONSTRAINT fk_overleden_partner_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [reden_aanvraag_levensonderhoud] ADD CONSTRAINT fk_reden_aanvraag_levensonderhoud_gen_reden_aanvraag FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag

ALTER TABLE [verbroken_relatie] ADD CONSTRAINT fk_verbroken_relatie_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [vertrek_uit_asielzoekerscentrum] ADD CONSTRAINT fk_vertrek_uit_asielzoekerscentrum_gen_reden_aanvraag_levensonderhoud FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag_levensonderhoud] ([reden_aanvraag_id]);
-- Generalization to reden_aanvraag_levensonderhoud

ALTER TABLE [wachten_beslissing_instantie] ADD CONSTRAINT fk_wachten_beslissing_instantie_gen_reden_afwijkende_startdatum FOREIGN KEY ([reden_afwijkende_startdatum_id]) REFERENCES [reden_afwijkende_startdatum] ([reden_afwijkende_startdatum_id]);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE [wachten_digi_d] ADD CONSTRAINT fk_wachten_digi_d_gen_reden_afwijkende_startdatum FOREIGN KEY ([reden_afwijkende_startdatum_id]) REFERENCES [reden_afwijkende_startdatum] ([reden_afwijkende_startdatum_id]);
-- Generalization to reden_afwijkende_startdatum

ALTER TABLE [kp_dnstn_anvrg_rdn_anvrg] ADD CONSTRAINT fk_kp_dnstn_anvrg_rdn_anvrg_1 FOREIGN KEY ([diensten_aanvraag_id]) REFERENCES [diensten_aanvraag] ([diensten_aanvraag_id]);
-- diensten_aanvraag (many-to-many junction, Connector_ID: 11865)

ALTER TABLE [kp_dnstn_anvrg_rdn_anvrg] ADD CONSTRAINT fk_kp_dnstn_anvrg_rdn_anvrg_2 FOREIGN KEY ([reden_aanvraag_id]) REFERENCES [reden_aanvraag] ([reden_aanvraag_id]);
-- reden_aanvraag (many-to-many junction, Connector_ID: 11865)

ALTER TABLE [reden_aanvraag] ADD CONSTRAINT fk_reden_aanvraag_is_reden_tot FOREIGN KEY ([is_reden_tot_levenssituatie_levenssituatie_id]) REFERENCES [levenssituatie_levenssituatie] ([levenssituatie_levenssituatie_id]);
-- is_reden_tot (0..1 to 0..*, Connector_ID: 11854)

ALTER TABLE [ingang_bijstandsuitkering] ADD CONSTRAINT fk_ingang_bijstandsuitkering_bevat FOREIGN KEY ([bevat_reden_afwijkende_startdatum_id]) REFERENCES [reden_afwijkende_startdatum] ([reden_afwijkende_startdatum_id]);
-- bevat (0..1 to 0..1, Connector_ID: 11855)

ALTER TABLE [ingang_bijstandsuitkering] ADD CONSTRAINT fk_ingang_bijstandsuitkering_bevat_2 FOREIGN KEY ([bevat_diensten_aanvraag_levensonderhoud_id]) REFERENCES [diensten_aanvraag_levensonderhoud] ([diensten_aanvraag_id]);
-- bevat (0..* to 1, Connector_ID: 11863)

