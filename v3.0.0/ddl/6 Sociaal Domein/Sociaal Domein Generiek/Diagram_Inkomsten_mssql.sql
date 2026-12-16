CREATE TABLE [draagkrachtregime] (
    [draagkrachtregime_id] INT PRIMARY KEY,
    [initiele_draagkracht] DECIMAL(10,2),
    [naam] NVARCHAR(MAX),
    [peildatum] DATE,
    [resterende_draagkracht] DECIMAL(10,2)
);

CREATE TABLE [inkomstencomponent] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [bijgevoegd_bewijs] BIT,
    [boekingsdatum] DATE,
    [bruto_netto] NVARCHAR(255),
    [inkomsten] DECIMAL(10,2),
    [inkomstencomponenttype] NVARCHAR(255),
    [link_naar_bewijs] NVARCHAR(MAX),
    [peilmoment] DATE,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE
);

CREATE TABLE [kostencomponent] (
    [kostencomponent_id] INT PRIMARY KEY,
    [bedrag] DECIMAL(10,2)
);

CREATE TABLE [onderhoudsplicht] (
    [onderhoudsplicht_id] INT PRIMARY KEY,
    [bijdrage] DECIMAL(10,2),
    [boekingsdatum] DATE,
    [onderhoudsplichttype] NVARCHAR(255),
    [peilmoment] DATE,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE
);

CREATE TABLE [vrijlating_inkomsten] (
    [vrijlating_inkomsten_id] INT PRIMARY KEY,
    [doelgroep] NVARCHAR(255),
    [medisch] BIT,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE,
    [soort_vrijlating] NVARCHAR(255),
    [vrijgelaten_bedrag] DECIMAL(10,2)
);

CREATE TABLE [draagkracht] (
    [draagkracht_id] INT PRIMARY KEY,
    [draagkracht_heeft_draagkrachtregime_draagkrachtregime_id] INT,
    [einddatum] DATE,
    [startdatum] DATE
);

CREATE TABLE [alimentatie] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [bedrag_aan_andere_rekeningen] DECIMAL(10,2),
    [bedrag_in_convenant] BIT,
    [bijdrage_ex_partner_andere_rekeningen] BIT,
    [inkomstensoort_alimentatie] NVARCHAR(255),
    [juiste_bedrag_betaald_door_ex_partner] BIT,
    [lbio_ingeschakeld] BIT
);

CREATE TABLE [ander_inkomen] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [beschrijving_ander_inkomen] NVARCHAR(MAX),
    [categorie] NVARCHAR(255)
);

CREATE TABLE [dertiende_maand_eindejaarsuitkering] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [eigen_bedrijf] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [aantal_uren_per_week_besteed_aan_werk] INT,
    [ingeschreven_bij_kvk] BIT,
    [recht_op_zelfstandigenaftrek] BIT,
    [soort_bedrijf] NVARCHAR(MAX),
    [toestemming_gemeente_parttime_ondernemen] BIT
);

CREATE TABLE [heffingskorting] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [algemene_heffingskorting] BIT,
    [inkomensafhankelijke_combinatiekorting] BIT
);

CREATE TABLE [hobby] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [aantal_uren_per_week_besteed_aan_hobby] INT,
    [beschrijving_hobby] NVARCHAR(MAX)
);

CREATE TABLE [inkomstenverhouding] (
    [inkomstenverhouding_id] INT PRIMARY KEY,
    [categorie_inkomsten] NVARCHAR(255),
    [inkomstenverhouding_bevat_primair_inkomstencomponent_primair_inkomstencomponent_id] INT,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE
);

CREATE TABLE [inkomstenvermindering] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [loonbeslag] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [maaltijdvergoeding] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [onkostenvergoeding] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [primair_inkomstencomponent] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [reiskostenvergoeding] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [secundair_inkomstencomponent] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [studiefinanciering] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [daadwerkelijk_genoten] BIT,
    [inkomstensoort_studiefinanciering] NVARCHAR(255)
);

CREATE TABLE [vakantiegeld] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [vergoeding] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [vergoeding_in_natura] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [verlaging_door_boete] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [verlaging_door_maatregel] (
    [inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [beslag_op_inkomen] (
    [kostencomponent_id] INT PRIMARY KEY,
    [soort] NVARCHAR(MAX)
);

CREATE TABLE [eigen_bijdrage] (
    [kostencomponent_id] INT PRIMARY KEY,
    [soort] NVARCHAR(MAX)
);

CREATE TABLE [reiskosten_naar_het_werk] (
    [kostencomponent_id] INT PRIMARY KEY,
    [soort] NVARCHAR(MAX)
);

CREATE TABLE [te_betalen_alimentatie] (
    [kostencomponent_id] INT PRIMARY KEY,
    [soort] NVARCHAR(MAX)
);

CREATE TABLE [onderhoudsverhouding] (
    [onderhoudsverhouding_id] INT PRIMARY KEY,
    [onderhoudsverhoudingtype] NVARCHAR(MAX),
    [onderhoudsverhouding_bevat_onderhoudsplicht_onderhoudsplicht_id] INT,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE
);

CREATE TABLE [betaald_werk] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [arbeidscontract] BIT,
    [begindatum_contract] DATE,
    [betaald_werk_heeft_dertiende_maand_eindejaarsuitkering_dertiende_maand_eindejaarsuitkering_id] INT,
    [betaald_werk_heeft_heffingskorting_heffingskorting_id] INT,
    [betaald_werk_heeft_loonbeslag_loonbeslag_id] INT,
    [betaald_werk_heeft_maaltijdvergoeding_maaltijdvergoeding_id] INT,
    [betaald_werk_heeft_onkostenvergoeding_onkostenvergoeding_id] INT,
    [betaald_werk_heeft_reiskostenvergoeding_reiskostenvergoeding_id] INT,
    [betaald_werk_heeft_vakantiegeld_vakantiegeld_id] INT,
    [einddatum_contract] DATE,
    [inkomstensoort_betaald_werk] NVARCHAR(255),
    [inkomsten_uit_ikb_regeling] BIT,
    [loondienst] BIT,
    [loonheffingsnummer] INT,
    [periodiciteit_uitbetaling_loon] NVARCHAR(255),
    [soort_contract] NVARCHAR(255),
    [urenvermindering] INT
);

CREATE TABLE [pensioen] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [beslag_op_pensioen] BIT,
    [inkomstensoort_pensioen] NVARCHAR(255),
    [loonheffingskorting] BIT,
    [pensioen_heeft_loonbeslag_loonbeslag_id] INT,
    [pensioen_heeft_vakantiegeld_vakantiegeld_id] INT,
    [periodiciteit_uitbetaling_pensioen] NVARCHAR(255),
    [uitbetaling_vakantiegeld_pensioen] NVARCHAR(MAX)
);

CREATE TABLE [stage] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [maaltijdvergoeding] BIT,
    [onkostenvergoeding] BIT,
    [periodiciteit_uitbetaling_loon] NVARCHAR(255),
    [reiskostenvergoeding] BIT,
    [stage_heeft_maaltijdvergoeding_maaltijdvergoeding_id] INT,
    [stage_heeft_onkostenvergoeding_onkostenvergoeding_id] INT,
    [stage_heeft_reiskostenvergoeding_reiskostenvergoeding_id] INT,
    [stage_heeft_vergoeding_in_natura_vergoeding_in_natura_id] INT,
    [vergoeding_in_natura] BIT
);

CREATE TABLE [uitkering] (
    [inkomstencomponent_id] INT PRIMARY KEY,
    [beslag_op_uitkering] BIT,
    [inkomstensoort_uitkering] NVARCHAR(255),
    [loonheffingskorting] BIT,
    [periodiciteit_uitbetaling_uitkering] NVARCHAR(255),
    [toeslag_op_uitkering] BIT,
    [uitkering_heeft_loonbeslag_loonbeslag_id] INT,
    [uitkering_heeft_vakantiegeld_vakantiegeld_id] INT,
    [uitkering_heeft_verlaging_door_boete_verlaging_door_boete_id] INT,
    [uitkering_heeft_verlaging_door_maatregel_verlaging_door_maatregel_id] INT,
    [uitkering_verlaagd_door_boete] BIT,
    [uitkering_verlaagd_door_maatregel] BIT,
    [vakantiegeld_jaarlijks_ontvangen] BIT
);

ALTER TABLE [alimentatie] ADD CONSTRAINT fk_alimentatie_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [ander_inkomen] ADD CONSTRAINT fk_ander_inkomen_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [beslag_op_inkomen] ADD CONSTRAINT fk_beslag_op_inkomen_gen_kostencomponent FOREIGN KEY ([kostencomponent_id]) REFERENCES [kostencomponent] ([kostencomponent_id]);
-- Generalization to kostencomponent

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [dertiende_maand_eindejaarsuitkering] ADD CONSTRAINT fk_dertiende_maand_eindejaarsuitkering_gen_secundair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [secundair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE [eigen_bedrijf] ADD CONSTRAINT fk_eigen_bedrijf_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [eigen_bijdrage] ADD CONSTRAINT fk_eigen_bijdrage_gen_kostencomponent FOREIGN KEY ([kostencomponent_id]) REFERENCES [kostencomponent] ([kostencomponent_id]);
-- Generalization to kostencomponent

ALTER TABLE [heffingskorting] ADD CONSTRAINT fk_heffingskorting_gen_secundair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [secundair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE [hobby] ADD CONSTRAINT fk_hobby_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [inkomstenvermindering] ADD CONSTRAINT fk_inkomstenvermindering_gen_secundair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [secundair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE [loonbeslag] ADD CONSTRAINT fk_loonbeslag_gen_inkomstenvermindering FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [inkomstenvermindering] ([inkomstencomponent_id]);
-- Generalization to inkomstenvermindering

ALTER TABLE [maaltijdvergoeding] ADD CONSTRAINT fk_maaltijdvergoeding_gen_vergoeding FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [vergoeding] ([inkomstencomponent_id]);
-- Generalization to vergoeding

ALTER TABLE [onkostenvergoeding] ADD CONSTRAINT fk_onkostenvergoeding_gen_vergoeding FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [vergoeding] ([inkomstencomponent_id]);
-- Generalization to vergoeding

ALTER TABLE [pensioen] ADD CONSTRAINT fk_pensioen_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [primair_inkomstencomponent] ADD CONSTRAINT fk_primair_inkomstencomponent_gen_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to inkomstencomponent

ALTER TABLE [reiskosten_naar_het_werk] ADD CONSTRAINT fk_reiskosten_naar_het_werk_gen_kostencomponent FOREIGN KEY ([kostencomponent_id]) REFERENCES [kostencomponent] ([kostencomponent_id]);
-- Generalization to kostencomponent

ALTER TABLE [reiskostenvergoeding] ADD CONSTRAINT fk_reiskostenvergoeding_gen_vergoeding FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [vergoeding] ([inkomstencomponent_id]);
-- Generalization to vergoeding

ALTER TABLE [secundair_inkomstencomponent] ADD CONSTRAINT fk_secundair_inkomstencomponent_gen_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to inkomstencomponent

ALTER TABLE [stage] ADD CONSTRAINT fk_stage_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [studiefinanciering] ADD CONSTRAINT fk_studiefinanciering_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [te_betalen_alimentatie] ADD CONSTRAINT fk_te_betalen_alimentatie_gen_kostencomponent FOREIGN KEY ([kostencomponent_id]) REFERENCES [kostencomponent] ([kostencomponent_id]);
-- Generalization to kostencomponent

ALTER TABLE [uitkering] ADD CONSTRAINT fk_uitkering_gen_primair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to primair_inkomstencomponent

ALTER TABLE [vakantiegeld] ADD CONSTRAINT fk_vakantiegeld_gen_secundair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [secundair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE [vergoeding] ADD CONSTRAINT fk_vergoeding_gen_secundair_inkomstencomponent FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [secundair_inkomstencomponent] ([inkomstencomponent_id]);
-- Generalization to secundair_inkomstencomponent

ALTER TABLE [vergoeding_in_natura] ADD CONSTRAINT fk_vergoeding_in_natura_gen_vergoeding FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [vergoeding] ([inkomstencomponent_id]);
-- Generalization to vergoeding

ALTER TABLE [verlaging_door_boete] ADD CONSTRAINT fk_verlaging_door_boete_gen_inkomstenvermindering FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [inkomstenvermindering] ([inkomstencomponent_id]);
-- Generalization to inkomstenvermindering

ALTER TABLE [verlaging_door_maatregel] ADD CONSTRAINT fk_verlaging_door_maatregel_gen_inkomstenvermindering FOREIGN KEY ([inkomstencomponent_id]) REFERENCES [inkomstenvermindering] ([inkomstencomponent_id]);
-- Generalization to inkomstenvermindering

ALTER TABLE [uitkering] ADD CONSTRAINT fk_uitkering_uitkering_heeft_verlaging_door_boete FOREIGN KEY ([uitkering_heeft_verlaging_door_boete_verlaging_door_boete_id]) REFERENCES [verlaging_door_boete] ([inkomstencomponent_id]);
-- uitkering_heeft_verlaging_door_boete (0..* to 1..1, Connector_ID: 11675)

ALTER TABLE [uitkering] ADD CONSTRAINT fk_uitkering_uitkering_heeft_vakantiegeld FOREIGN KEY ([uitkering_heeft_vakantiegeld_vakantiegeld_id]) REFERENCES [vakantiegeld] ([inkomstencomponent_id]);
-- uitkering_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11676)

ALTER TABLE [uitkering] ADD CONSTRAINT fk_uitkering_uitkering_heeft_verlaging_door_maatregel FOREIGN KEY ([uitkering_heeft_verlaging_door_maatregel_verlaging_door_maatregel_id]) REFERENCES [verlaging_door_maatregel] ([inkomstencomponent_id]);
-- uitkering_heeft_verlaging_door_maatregel (0..* to 1..1, Connector_ID: 11677)

ALTER TABLE [stage] ADD CONSTRAINT fk_stage_stage_heeft_vergoeding_in_natura FOREIGN KEY ([stage_heeft_vergoeding_in_natura_vergoeding_in_natura_id]) REFERENCES [vergoeding_in_natura] ([inkomstencomponent_id]);
-- stage_heeft_vergoeding_in_natura (0..* to 1..1, Connector_ID: 11681)

ALTER TABLE [stage] ADD CONSTRAINT fk_stage_stage_heeft_reiskostenvergoeding FOREIGN KEY ([stage_heeft_reiskostenvergoeding_reiskostenvergoeding_id]) REFERENCES [reiskostenvergoeding] ([inkomstencomponent_id]);
-- stage_heeft_reiskostenvergoeding (0..* to 1..1, Connector_ID: 11684)

ALTER TABLE [pensioen] ADD CONSTRAINT fk_pensioen_pensioen_heeft_vakantiegeld FOREIGN KEY ([pensioen_heeft_vakantiegeld_vakantiegeld_id]) REFERENCES [vakantiegeld] ([inkomstencomponent_id]);
-- pensioen_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11688)

ALTER TABLE [stage] ADD CONSTRAINT fk_stage_stage_heeft_onkostenvergoeding FOREIGN KEY ([stage_heeft_onkostenvergoeding_onkostenvergoeding_id]) REFERENCES [onkostenvergoeding] ([inkomstencomponent_id]);
-- stage_heeft_onkostenvergoeding (0..* to 1..1, Connector_ID: 11690)

ALTER TABLE [onderhoudsverhouding] ADD CONSTRAINT fk_onderhoudsverhouding_onderhoudsverhouding_bevat_onderhoudsplicht FOREIGN KEY ([onderhoudsverhouding_bevat_onderhoudsplicht_onderhoudsplicht_id]) REFERENCES [onderhoudsplicht] ([onderhoudsplicht_id]);
-- onderhoudsverhouding_bevat_onderhoudsplicht (0..* to 1..1, Connector_ID: 11692)

ALTER TABLE [stage] ADD CONSTRAINT fk_stage_stage_heeft_maaltijdvergoeding FOREIGN KEY ([stage_heeft_maaltijdvergoeding_maaltijdvergoeding_id]) REFERENCES [maaltijdvergoeding] ([inkomstencomponent_id]);
-- stage_heeft_maaltijdvergoeding (0..* to 1..1, Connector_ID: 11693)

ALTER TABLE [uitkering] ADD CONSTRAINT fk_uitkering_uitkering_heeft_loonbeslag FOREIGN KEY ([uitkering_heeft_loonbeslag_loonbeslag_id]) REFERENCES [loonbeslag] ([inkomstencomponent_id]);
-- uitkering_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11695)

ALTER TABLE [pensioen] ADD CONSTRAINT fk_pensioen_pensioen_heeft_loonbeslag FOREIGN KEY ([pensioen_heeft_loonbeslag_loonbeslag_id]) REFERENCES [loonbeslag] ([inkomstencomponent_id]);
-- pensioen_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11696)

ALTER TABLE [inkomstenverhouding] ADD CONSTRAINT fk_inkomstenverhouding_inkomstenverhouding_bevat_primair_inkomstencomponent FOREIGN KEY ([inkomstenverhouding_bevat_primair_inkomstencomponent_primair_inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([inkomstencomponent_id]);
-- inkomstenverhouding_bevat_primair_inkomstencomponent (1..* to 0..1, Connector_ID: 11699)

ALTER TABLE [draagkracht] ADD CONSTRAINT fk_draagkracht_draagkracht_heeft_draagkrachtregime FOREIGN KEY ([draagkracht_heeft_draagkrachtregime_draagkrachtregime_id]) REFERENCES [draagkrachtregime] ([draagkrachtregime_id]);
-- draagkracht_heeft_draagkrachtregime (1..* to 1..1, Connector_ID: 11704)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_maaltijdvergoeding FOREIGN KEY ([betaald_werk_heeft_maaltijdvergoeding_maaltijdvergoeding_id]) REFERENCES [maaltijdvergoeding] ([inkomstencomponent_id]);
-- betaald_werk_heeft_maaltijdvergoeding (0..* to 1..1, Connector_ID: 11706)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_dertiende_maand_eindejaarsuitkering FOREIGN KEY ([betaald_werk_heeft_dertiende_maand_eindejaarsuitkering_dertiende_maand_eindejaarsuitkering_id]) REFERENCES [dertiende_maand_eindejaarsuitkering] ([inkomstencomponent_id]);
-- betaald_werk_heeft_dertiende_maand_eindejaarsuitkering (0..* to 1..1, Connector_ID: 11707)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_reiskostenvergoeding FOREIGN KEY ([betaald_werk_heeft_reiskostenvergoeding_reiskostenvergoeding_id]) REFERENCES [reiskostenvergoeding] ([inkomstencomponent_id]);
-- betaald_werk_heeft_reiskostenvergoeding (0..* to 1..1, Connector_ID: 11708)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_onkostenvergoeding FOREIGN KEY ([betaald_werk_heeft_onkostenvergoeding_onkostenvergoeding_id]) REFERENCES [onkostenvergoeding] ([inkomstencomponent_id]);
-- betaald_werk_heeft_onkostenvergoeding (0..* to 1..1, Connector_ID: 11709)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_loonbeslag FOREIGN KEY ([betaald_werk_heeft_loonbeslag_loonbeslag_id]) REFERENCES [loonbeslag] ([inkomstencomponent_id]);
-- betaald_werk_heeft_loonbeslag (0..* to 1..1, Connector_ID: 11710)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_heffingskorting FOREIGN KEY ([betaald_werk_heeft_heffingskorting_heffingskorting_id]) REFERENCES [heffingskorting] ([inkomstencomponent_id]);
-- betaald_werk_heeft_heffingskorting (0..* to 1..1, Connector_ID: 11711)

ALTER TABLE [betaald_werk] ADD CONSTRAINT fk_betaald_werk_betaald_werk_heeft_vakantiegeld FOREIGN KEY ([betaald_werk_heeft_vakantiegeld_vakantiegeld_id]) REFERENCES [vakantiegeld] ([inkomstencomponent_id]);
-- betaald_werk_heeft_vakantiegeld (0..* to 1..1, Connector_ID: 11712)

