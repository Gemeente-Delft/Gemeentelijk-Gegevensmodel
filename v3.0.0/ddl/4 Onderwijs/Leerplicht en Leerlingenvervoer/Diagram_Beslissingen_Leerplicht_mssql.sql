CREATE TABLE [aanvraag_of_melding_13127] (
    [aanvraag_of_melding_14298_id] INT PRIMARY KEY,
    [betreft_leerling_id] INT,
    [betreft_school_id] INT,
    [datum] DATE,
    [leidt_tot_beslissing_id] INT,
    [opmerkingen] NVARCHAR(300),
    [reden] NVARCHAR(300),
    [soort_verzuim_of_aanvraag_enum_id] INT
);

CREATE TABLE [aanvraag_of_melding_14298] (
    [aanvraag_of_melding_14298_id] INT PRIMARY KEY,
    [afgehandeld_enum_id] INT,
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
    [kanaal] NVARCHAR(80),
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

CREATE TABLE [aanvraag_vrijstelling] (
    [aanvraag_of_melding_14298_id] INT PRIMARY KEY,
    [buitenlandse_schoollocatie] NVARCHAR(300),
    [datum_aanvraag] DATE
);

CREATE TABLE [beschikking_leerlingenvervoer] (
    [beslissing_id] INT PRIMARY KEY
);

CREATE TABLE [beslissing] (
    [beslissing_id] INT PRIMARY KEY,
    [behandelaar_leerplichtambtenaar_id] INT,
    [betreft_leerling_id] INT,
    [betreft_school_id] INT,
    [datum] DATE,
    [opmerkingen] NVARCHAR(MAX),
    [reden] NVARCHAR(200)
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

CREATE TABLE [doorgeleiding_om] (
    [beslissing_id] INT PRIMARY KEY,
    [afdoening] NVARCHAR(300)
);

CREATE TABLE [halt_verwijzing] (
    [beslissing_id] INT PRIMARY KEY,
    [afdoening] NVARCHAR(300),
    [datum_mutatie] DATE,
    [datum_retour] DATE,
    [memo] NVARCHAR(MAX)
);

CREATE TABLE [klacht_leerlingenvervoer] (
    [klacht_leerlingenvervoer_id] INT PRIMARY KEY,
    [betreft_leerling_id] INT,
    [betreft_vervoerder_id] INT
);

CREATE TABLE [kp_bschkkng_lrlngnvrvr_vrvrdr] (
    [kp_bschkkng_lrlngnvrvr_vrvrdr_id] INT PRIMARY KEY,
    [beschikking_leerlingenvervoer_id] INT,
    [vervoerder_id] INT
);

CREATE TABLE [kp_drgldng_om_odr_of_vrzrgr] (
    [kp_drgldng_om_odr_of_vrzrgr_id] INT PRIMARY KEY,
    [doorgeleiding_om_id] INT,
    [ouder_of_verzorger_id] INT
);

CREATE TABLE [kp_prcsvrbl_ondrwjs_odr_of_vrzrgr] (
    [kp_prcsvrbl_ondrwjs_odr_of_vrzrgr_id] INT PRIMARY KEY,
    [procesverbaal_onderwijs_id] INT,
    [ouder_of_verzorger_id] INT
);

CREATE TABLE [leerling] (
    [leerling_id] INT PRIMARY KEY,
    [kwetsbare_jongere_enum_id] INT
);

CREATE TABLE [leerplichtambtenaar] (
    [leerplichtambtenaar_id] INT PRIMARY KEY
);

CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [ouder_of_verzorger] (
    [ouder_of_verzorger_id] INT PRIMARY KEY
);

CREATE TABLE [procesverbaal_onderwijs] (
    [beslissing_id] INT PRIMARY KEY,
    [betreft_leerling_leerling_id] INT,
    [datum_afgehandeld] DATE,
    [datum_einde_proeftijd] DATE,
    [datum_ingelicht] DATE,
    [datum_uitspraak] DATE,
    [datum_zitting] DATE,
    [geldboete] DECIMAL(10,2),
    [geldboete_voorwaardelijk_enum_id] INT,
    [opgelegd_door_leerplichtambtenaar_id] INT,
    [opmerkingen] NVARCHAR(1000),
    [proeftijd] INT,
    [reden] NVARCHAR(255),
    [sanctiesoort] NVARCHAR(100),
    [uitspraak] NVARCHAR(500),
    [verzuimsoort_enum_id] INT
);

CREATE TABLE [school] (
    [school_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200)
);

CREATE TABLE [verlofaanvraag] (
    [aanvraag_of_melding_14298_id] INT PRIMARY KEY,
    [datum_start] DATE,
    [datum_tot] DATE,
    [soort_verlof] NVARCHAR(200)
);

CREATE TABLE [vervoerder] (
    [leverancier_id] INT PRIMARY KEY
);

CREATE TABLE [verzuimmelding] (
    [aanvraag_of_melding_14298_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [heeft_leerling_id] INT,
    [heeft_school_id] INT,
    [voorstel_school] NVARCHAR(300)
);

CREATE TABLE [verzuimsoort_enum] (
    [verzuimsoort_enum_id] INT PRIMARY KEY,
    value NVARCHAR(255)
);

INSERT INTO [verzuimsoort_enum] ([verzuimsoort_enum_id], value) VALUES
    (1, 'ABSOLUUT'),
    (2, 'RELATIEF');

CREATE TABLE [vrijstelling] (
    [beslissing_id] INT PRIMARY KEY,
    [aanvraag_toegekend_enum_id] INT,
    [buitenlandse_schoollocatie] NVARCHAR(500),
    [datum_einde] DATE,
    [datum_start] DATE,
    [heeft_leerling_id] INT,
    [heeft_school_id] INT,
    [verzuimsoort_enum_id] INT
);

CREATE TABLE [ziekmelding_leerlingenvervoer] (
    [ziekmelding_leerlingenvervoer_id] INT PRIMARY KEY,
    [betreft_leerling_id] INT
);

ALTER TABLE [aanvraag_of_melding_13127] ADD CONSTRAINT fk_aanvraag_of_melding_13127_gen_aanvraag_of_melding_14298 FOREIGN KEY ([aanvraag_of_melding_14298_id]) REFERENCES [aanvraag_of_melding_14298] ([aanvraag_of_melding_14298_id]);
-- Generalization to aanvraag_of_melding_14298

ALTER TABLE [aanvraag_vrijstelling] ADD CONSTRAINT fk_aanvraag_vrijstelling_gen_aanvraag_of_melding_13127 FOREIGN KEY ([aanvraag_of_melding_14298_id]) REFERENCES [aanvraag_of_melding_13127] ([aanvraag_of_melding_14298_id]);
-- Generalization to aanvraag_of_melding_13127

ALTER TABLE [beschikking_leerlingenvervoer] ADD CONSTRAINT fk_beschikking_leerlingenvervoer_gen_beslissing FOREIGN KEY ([beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- Generalization to beslissing

ALTER TABLE [doorgeleiding_om] ADD CONSTRAINT fk_doorgeleiding_om_gen_beslissing FOREIGN KEY ([beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- Generalization to beslissing

ALTER TABLE [halt_verwijzing] ADD CONSTRAINT fk_halt_verwijzing_gen_beslissing FOREIGN KEY ([beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- Generalization to beslissing

ALTER TABLE [procesverbaal_onderwijs] ADD CONSTRAINT fk_procesverbaal_onderwijs_gen_beslissing FOREIGN KEY ([beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- Generalization to beslissing

ALTER TABLE [verlofaanvraag] ADD CONSTRAINT fk_verlofaanvraag_gen_aanvraag_of_melding_13127 FOREIGN KEY ([aanvraag_of_melding_14298_id]) REFERENCES [aanvraag_of_melding_13127] ([aanvraag_of_melding_14298_id]);
-- Generalization to aanvraag_of_melding_13127

ALTER TABLE [vervoerder] ADD CONSTRAINT fk_vervoerder_gen_leverancier FOREIGN KEY ([leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- Generalization to leverancier

ALTER TABLE [verzuimmelding] ADD CONSTRAINT fk_verzuimmelding_gen_aanvraag_of_melding_13127 FOREIGN KEY ([aanvraag_of_melding_14298_id]) REFERENCES [aanvraag_of_melding_13127] ([aanvraag_of_melding_14298_id]);
-- Generalization to aanvraag_of_melding_13127

ALTER TABLE [vrijstelling] ADD CONSTRAINT fk_vrijstelling_gen_beslissing FOREIGN KEY ([beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- Generalization to beslissing

ALTER TABLE [kp_prcsvrbl_ondrwjs_odr_of_vrzrgr] ADD CONSTRAINT fk_kp_prcsvrbl_ondrwjs_odr_of_vrzrgr_1 FOREIGN KEY ([procesverbaal_onderwijs_id]) REFERENCES [procesverbaal_onderwijs] ([beslissing_id]);
-- procesverbaal_onderwijs (many-to-many junction, Connector_ID: 12163)

ALTER TABLE [kp_prcsvrbl_ondrwjs_odr_of_vrzrgr] ADD CONSTRAINT fk_kp_prcsvrbl_ondrwjs_odr_of_vrzrgr_2 FOREIGN KEY ([ouder_of_verzorger_id]) REFERENCES [ouder_of_verzorger] ([ouder_of_verzorger_id]);
-- ouder_of_verzorger (many-to-many junction, Connector_ID: 12163)

ALTER TABLE [kp_drgldng_om_odr_of_vrzrgr] ADD CONSTRAINT fk_kp_drgldng_om_odr_of_vrzrgr_1 FOREIGN KEY ([doorgeleiding_om_id]) REFERENCES [doorgeleiding_om] ([beslissing_id]);
-- doorgeleiding_om (many-to-many junction, Connector_ID: 12170)

ALTER TABLE [kp_drgldng_om_odr_of_vrzrgr] ADD CONSTRAINT fk_kp_drgldng_om_odr_of_vrzrgr_2 FOREIGN KEY ([ouder_of_verzorger_id]) REFERENCES [ouder_of_verzorger] ([ouder_of_verzorger_id]);
-- ouder_of_verzorger (many-to-many junction, Connector_ID: 12170)

ALTER TABLE [kp_bschkkng_lrlngnvrvr_vrvrdr] ADD CONSTRAINT fk_kp_bschkkng_lrlngnvrvr_vrvrdr_1 FOREIGN KEY ([beschikking_leerlingenvervoer_id]) REFERENCES [beschikking_leerlingenvervoer] ([beslissing_id]);
-- beschikking_leerlingenvervoer (many-to-many junction, Connector_ID: 12175)

ALTER TABLE [kp_bschkkng_lrlngnvrvr_vrvrdr] ADD CONSTRAINT fk_kp_bschkkng_lrlngnvrvr_vrvrdr_2 FOREIGN KEY ([vervoerder_id]) REFERENCES [vervoerder] ([leverancier_id]);
-- vervoerder (many-to-many junction, Connector_ID: 12175)

ALTER TABLE [ziekmelding_leerlingenvervoer] ADD CONSTRAINT fk_ziekmelding_leerlingenvervoer_betreft FOREIGN KEY ([betreft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- betreft (1 to 0..*, Connector_ID: 12153)

ALTER TABLE [vrijstelling] ADD CONSTRAINT fk_vrijstelling_heeft FOREIGN KEY ([heeft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- heeft (1 to 0..*, Connector_ID: 12154)

ALTER TABLE [vrijstelling] ADD CONSTRAINT fk_vrijstelling_heeft_2 FOREIGN KEY ([heeft_school_id]) REFERENCES [school] ([school_id]);
-- heeft (0..* to 1, Connector_ID: 12155)

ALTER TABLE [verzuimmelding] ADD CONSTRAINT fk_verzuimmelding_heeft FOREIGN KEY ([heeft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- heeft (1 to 0..*, Connector_ID: 12157)

ALTER TABLE [verzuimmelding] ADD CONSTRAINT fk_verzuimmelding_heeft_2 FOREIGN KEY ([heeft_school_id]) REFERENCES [school] ([school_id]);
-- heeft (0..* to 1, Connector_ID: 12158)

ALTER TABLE [procesverbaal_onderwijs] ADD CONSTRAINT fk_procesverbaal_onderwijs_betreft_leerling FOREIGN KEY ([betreft_leerling_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- betreft_leerling (1 to 0..*, Connector_ID: 12162)

ALTER TABLE [procesverbaal_onderwijs] ADD CONSTRAINT fk_procesverbaal_onderwijs_opgelegd_door FOREIGN KEY ([opgelegd_door_leerplichtambtenaar_id]) REFERENCES [leerplichtambtenaar] ([leerplichtambtenaar_id]);
-- opgelegd_door (1 to 0..*, Connector_ID: 12165)

ALTER TABLE [klacht_leerlingenvervoer] ADD CONSTRAINT fk_klacht_leerlingenvervoer_betreft FOREIGN KEY ([betreft_vervoerder_id]) REFERENCES [vervoerder] ([leverancier_id]);
-- betreft (0..* to 1, Connector_ID: 12167)

ALTER TABLE [klacht_leerlingenvervoer] ADD CONSTRAINT fk_klacht_leerlingenvervoer_betreft_2 FOREIGN KEY ([betreft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- betreft (0..* to 1, Connector_ID: 12168)

ALTER TABLE [beslissing] ADD CONSTRAINT fk_beslissing_betreft FOREIGN KEY ([betreft_school_id]) REFERENCES [school] ([school_id]);
-- betreft (0..* to 0..1, Connector_ID: 12172)

ALTER TABLE [beslissing] ADD CONSTRAINT fk_beslissing_behandelaar FOREIGN KEY ([behandelaar_leerplichtambtenaar_id]) REFERENCES [leerplichtambtenaar] ([leerplichtambtenaar_id]);
-- behandelaar (0..* to 1, Connector_ID: 12173)

ALTER TABLE [beslissing] ADD CONSTRAINT fk_beslissing_betreft_2 FOREIGN KEY ([betreft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- betreft (0..* to 1, Connector_ID: 12174)

ALTER TABLE [aanvraag_of_melding_13127] ADD CONSTRAINT fk_aanvraag_of_melding_13127_betreft FOREIGN KEY ([betreft_school_id]) REFERENCES [school] ([school_id]);
-- betreft (0..* to 0..1, Connector_ID: 12178)

ALTER TABLE [aanvraag_of_melding_13127] ADD CONSTRAINT fk_aanvraag_of_melding_13127_leidt_tot FOREIGN KEY ([leidt_tot_beslissing_id]) REFERENCES [beslissing] ([beslissing_id]);
-- leidt_tot (0..1 to 0..1, Connector_ID: 12179)

ALTER TABLE [aanvraag_of_melding_13127] ADD CONSTRAINT fk_aanvraag_of_melding_13127_betreft_2 FOREIGN KEY ([betreft_leerling_id]) REFERENCES [leerling] ([leerling_id]);
-- betreft (0..* to 1, Connector_ID: 12180)

ALTER TABLE [aanvraag_of_melding_13127] ADD CONSTRAINT fk_aanvraag_of_melding_13127_soort_verzuim_of_aanvraag_enum_id FOREIGN KEY ([soort_verzuim_of_aanvraag_enum_id]) REFERENCES [verzuimsoort_enum] ([verzuimsoort_enum_id]);
-- soort_verzuim_of_aanvraag_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [procesverbaal_onderwijs] ADD CONSTRAINT fk_procesverbaal_onderwijs_geldboete_voorwaardelijk_enum_id FOREIGN KEY ([geldboete_voorwaardelijk_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- geldboete_voorwaardelijk_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [procesverbaal_onderwijs] ADD CONSTRAINT fk_procesverbaal_onderwijs_verzuimsoort_enum_id FOREIGN KEY ([verzuimsoort_enum_id]) REFERENCES [verzuimsoort_enum] ([verzuimsoort_enum_id]);
-- verzuimsoort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vrijstelling] ADD CONSTRAINT fk_vrijstelling_aanvraag_toegekend_enum_id FOREIGN KEY ([aanvraag_toegekend_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- aanvraag_toegekend_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [vrijstelling] ADD CONSTRAINT fk_vrijstelling_verzuimsoort_enum_id FOREIGN KEY ([verzuimsoort_enum_id]) REFERENCES [verzuimsoort_enum] ([verzuimsoort_enum_id]);
-- verzuimsoort_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [leerling] ADD CONSTRAINT fk_leerling_kwetsbare_jongere_enum_id FOREIGN KEY ([kwetsbare_jongere_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- kwetsbare_jongere_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [aanvraag_of_melding_14298] ADD CONSTRAINT fk_aanvraag_of_melding_14298_afgehandeld_enum_id FOREIGN KEY ([afgehandeld_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- afgehandeld_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [aanvraag_of_melding_14298] ADD CONSTRAINT fk_aanvraag_of_melding_14298_indicatie_hoge_prioriteit_enum_id FOREIGN KEY ([indicatie_hoge_prioriteit_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_hoge_prioriteit_enum_id (1 to 1, Connector_ID: enum_ref)

