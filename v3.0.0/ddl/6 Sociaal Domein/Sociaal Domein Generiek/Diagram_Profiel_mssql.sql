CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [primair_inkomstencomponent] (
    [primair_inkomstencomponent_id] INT PRIMARY KEY
);

CREATE TABLE [profiel] (
    [profiel_id] INT PRIMARY KEY,
    [datum_aanvang_profiel] DATE,
    [datum_einde_profiel] DATE,
    [heeft_client_id] INT,
    [profieltype] NVARCHAR(200)
);

CREATE TABLE [inkomstenverhouding] (
    [inkomstenverhouding_id] INT PRIMARY KEY,
    [bevat_profiel_id] INT,
    [categorie_inkomsten] NVARCHAR(255),
    [inkomstenverhouding_bevat_primair_inkomstencomponent_primair_inkomstencomponent_id] INT,
    [periode_einddatum] DATE,
    [periode_startdatum] DATE
);

CREATE TABLE [vermogenscomponent] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [bevat_profiel_id] INT,
    [code_soort_vermogenscomponent] NVARCHAR(255),
    [datum_vaststelling_vermogencomponent] DATE,
    [identificatie] INT,
    [nog_aan_te_spreken_vermogen] DECIMAL(10,2),
    [vrij_te_laten_vermogen] DECIMAL(10,2)
);

CREATE TABLE [bankrekening] (
    [vermogenscomponent_id] INT PRIMARY KEY,
    [bankrekeningnummer] NVARCHAR(MAX),
    [bezit_client_id] INT,
    [brontype] NVARCHAR(255),
    [datum_aanvang_bankrekening] DATE,
    [datum_einde_bankrekening] DATE,
    [iban] NVARCHAR(MAX),
    [rekeningtype] NVARCHAR(255),
    [tenaamstelling] NVARCHAR(MAX),
    [voorkeur_bankrekening] BIT
);

ALTER TABLE [bankrekening] ADD CONSTRAINT fk_bankrekening_gen_vermogenscomponent FOREIGN KEY ([vermogenscomponent_id]) REFERENCES [vermogenscomponent] ([vermogenscomponent_id]);
-- Generalization to vermogenscomponent

ALTER TABLE [inkomstenverhouding] ADD CONSTRAINT fk_inkomstenverhouding_inkomstenverhouding_bevat_primair_inkomstencomponent FOREIGN KEY ([inkomstenverhouding_bevat_primair_inkomstencomponent_primair_inkomstencomponent_id]) REFERENCES [primair_inkomstencomponent] ([primair_inkomstencomponent_id]);
-- inkomstenverhouding_bevat_primair_inkomstencomponent (1..* to 0..1, Connector_ID: 11699)

ALTER TABLE [vermogenscomponent] ADD CONSTRAINT fk_vermogenscomponent_bevat FOREIGN KEY ([bevat_profiel_id]) REFERENCES [profiel] ([profiel_id]);
-- bevat (1..2 to 0..*, Connector_ID: 11722)

ALTER TABLE [inkomstenverhouding] ADD CONSTRAINT fk_inkomstenverhouding_bevat FOREIGN KEY ([bevat_profiel_id]) REFERENCES [profiel] ([profiel_id]);
-- bevat (1 to 0..*, Connector_ID: 11723)

ALTER TABLE [bankrekening] ADD CONSTRAINT fk_bankrekening_bezit FOREIGN KEY ([bezit_client_id]) REFERENCES [client] ([client_id]);
-- bezit (1..2 to 0..*, Connector_ID: 11738)

ALTER TABLE [profiel] ADD CONSTRAINT fk_profiel_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (1 to 1..*, Connector_ID: 11739)

