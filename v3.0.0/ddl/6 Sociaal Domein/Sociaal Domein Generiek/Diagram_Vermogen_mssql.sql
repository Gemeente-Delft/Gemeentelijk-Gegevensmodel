CREATE TABLE [waardepeiling] (
    [waardepeiling_id] INT PRIMARY KEY,
    [bijgevoegd_bewijs] BIT,
    [brontype] NVARCHAR(255),
    [datum_aanspraak_vermogenscomponent] DATE,
    [link_naar_bewijs] NVARCHAR(MAX),
    [peilmoment] DATE,
    [waarde_soort_vermogenscomponent] NVARCHAR(255),
    [waarde_vermogenscomponent] DECIMAL(10,2)
);

CREATE TABLE [vermogenscomponent] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [code_soort_vermogenscomponent] NVARCHAR(255),
    [datum_vaststelling_vermogencomponent] DATE,
    [identificatie] INT,
    [nog_aan_te_spreken_vermogen] DECIMAL(10,2),
    [vermogenscomponent_is_gewaardeerd_met_waardepeiling_waardepeiling_id] INT,
    [vrij_te_laten_vermogen] DECIMAL(10,2)
);

CREATE TABLE [bankrekening] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [bankrekeningnummer] NVARCHAR(MAX),
    [brontype] NVARCHAR(255),
    [datum_aanvang_bankrekening] DATE,
    [datum_einde_bankrekening] DATE,
    [iban] NVARCHAR(MAX),
    [rekeningtype] NVARCHAR(255),
    [tenaamstelling] NVARCHAR(MAX),
    [voorkeur_bankrekening] BIT
);

CREATE TABLE [hypotheek] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [overwaarde] DECIMAL(10,2)
);

CREATE TABLE [motorvoertuig] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [kenteken] NVARCHAR(MAX),
    [soort_motorvoertuig] NVARCHAR(255)
);

CREATE TABLE [onroerend_goed] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [hypotheek_rust_op_onroerend_goed_hypotheek_id] INT,
    [overwaarde] DECIMAL(10,2)
);

ALTER TABLE [bankrekening] ADD CONSTRAINT fk_bankrekening_gen_vermogenscomponent FOREIGN KEY ([vermogenscomponent_id]) REFERENCES [vermogenscomponent] ([vermogenscomponent_id]);
-- Generalization to vermogenscomponent

ALTER TABLE [hypotheek] ADD CONSTRAINT fk_hypotheek_gen_vermogenscomponent FOREIGN KEY ([vermogenscomponent_id]) REFERENCES [vermogenscomponent] ([vermogenscomponent_id]);
-- Generalization to vermogenscomponent

ALTER TABLE [motorvoertuig] ADD CONSTRAINT fk_motorvoertuig_gen_vermogenscomponent FOREIGN KEY ([vermogenscomponent_id]) REFERENCES [vermogenscomponent] ([vermogenscomponent_id]);
-- Generalization to vermogenscomponent

ALTER TABLE [onroerend_goed] ADD CONSTRAINT fk_onroerend_goed_gen_vermogenscomponent FOREIGN KEY ([vermogenscomponent_id]) REFERENCES [vermogenscomponent] ([vermogenscomponent_id]);
-- Generalization to vermogenscomponent

ALTER TABLE [vermogenscomponent] ADD CONSTRAINT fk_vermogenscomponent_vermogenscomponent_is_gewaardeerd_met_waardepeiling FOREIGN KEY ([vermogenscomponent_is_gewaardeerd_met_waardepeiling_waardepeiling_id]) REFERENCES [waardepeiling] ([waardepeiling_id]);
-- vermogenscomponent_is_gewaardeerd_met_waardepeiling (0..* to 1..1, Connector_ID: 11664)

ALTER TABLE [onroerend_goed] ADD CONSTRAINT fk_onroerend_goed_hypotheek_rust_op_onroerend_goed FOREIGN KEY ([hypotheek_rust_op_onroerend_goed_hypotheek_id]) REFERENCES [hypotheek] ([vermogenscomponent_id]);
-- hypotheek_rust_op_onroerend_goed (1..1 to 0..*, Connector_ID: 11667)

