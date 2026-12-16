CREATE TABLE [aanvraag_of_melding] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [afgehandeld] BIT,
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
    [indicatie_hoge_prioriteit] BIT,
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

CREATE TABLE [client] (
    [client_id] INT PRIMARY KEY,
    [code] NVARCHAR(80),
    [gezagsdrager_gekend] BIT,
    [juridische_status] NVARCHAR(80),
    [wettelijke_vertegenwoordiging] NVARCHAR(80)
);

CREATE TABLE [aom_melding_wmo_jeugd] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [aanmelder] NVARCHAR(100),
    [aanmelding_door] NVARCHAR(100),
    [aanmelding_door_landelijk] NVARCHAR(100),
    [aanmeldwijze] NVARCHAR(80),
    [deskundigheid] NVARCHAR(80),
    [heeft_client_id] INT,
    [is_client_op_de_hoogte] NVARCHAR(50),
    [onderzoekswijze] NVARCHAR(50),
    [reden_afsluiting] NVARCHAR(80),
    [vervolg] NVARCHAR(50),
    [verwezen] NVARCHAR(50)
);

CREATE TABLE [aom_aanvraag_wmo_jeugd] (
    [aanvraag_of_melding_id] INT PRIMARY KEY,
    [client_reactie] NVARCHAR(100),
    [datum_beschikking] DATE,
    [datum_eerste_afspraak] DATE,
    [datum_einde] DATE,
    [datum_plan_vastgesteld] DATE,
    [datum_start_aanvraag] DATE,
    [deskundigheid] NVARCHAR(50),
    [doorloopmethodiek] NVARCHAR(50),
    [heeft_client_id] INT,
    [maximale_doorlooptijd] NVARCHAR(20),
    [reden_afsluiting] NVARCHAR(50)
);

CREATE TABLE [beschikking] (
    [beschikking_id] INT PRIMARY KEY,
    [client_id] INT,
    [code] NVARCHAR(20),
    [commentaar] NVARCHAR(200),
    [datum_afgifte] DATE,
    [grondslagen] INT,
    [leidt_tot_aom_aanvraag_wmo_jeugd_id] INT,
    [wet] NVARCHAR(255)
);

CREATE TABLE [kp_bschkkng_ammldngwmjgd] (
    [kp_bschkkng_ammldngwmjgd_id] INT PRIMARY KEY,
    [beschikking_id] INT,
    [aom_melding_wmo_jeugd_id] INT
);

ALTER TABLE [aom_aanvraag_wmo_jeugd] ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [aom_melding_wmo_jeugd] ADD CONSTRAINT fk_aom_melding_wmo_jeugd_gen_aanvraag_of_melding FOREIGN KEY ([aanvraag_of_melding_id]) REFERENCES [aanvraag_of_melding] ([aanvraag_of_melding_id]);
-- Generalization to aanvraag_of_melding

ALTER TABLE [kp_bschkkng_ammldngwmjgd] ADD CONSTRAINT fk_kp_bschkkng_ammldngwmjgd_1 FOREIGN KEY ([beschikking_id]) REFERENCES [beschikking] ([beschikking_id]);
-- beschikking (many-to-many junction, Connector_ID: 12005)

ALTER TABLE [kp_bschkkng_ammldngwmjgd] ADD CONSTRAINT fk_kp_bschkkng_ammldngwmjgd_2 FOREIGN KEY ([aom_melding_wmo_jeugd_id]) REFERENCES [aom_melding_wmo_jeugd] ([aanvraag_of_melding_id]);
-- aom_melding_wmo_jeugd (many-to-many junction, Connector_ID: 12005)

ALTER TABLE [beschikking] ADD CONSTRAINT fk_beschikking_client FOREIGN KEY ([client_id]) REFERENCES [client] ([client_id]);
-- unnamed (0..* to 1, Connector_ID: 12000)

ALTER TABLE [aom_melding_wmo_jeugd] ADD CONSTRAINT fk_aom_melding_wmo_jeugd_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (0..* to 1, Connector_ID: 12006)

ALTER TABLE [beschikking] ADD CONSTRAINT fk_beschikking_leidt_tot FOREIGN KEY ([leidt_tot_aom_aanvraag_wmo_jeugd_id]) REFERENCES [aom_aanvraag_wmo_jeugd] ([aanvraag_of_melding_id]);
-- leidt_tot (0..1 to 0..*, Connector_ID: 12009)

ALTER TABLE [aom_aanvraag_wmo_jeugd] ADD CONSTRAINT fk_aom_aanvraag_wmo_jeugd_heeft FOREIGN KEY ([heeft_client_id]) REFERENCES [client] ([client_id]);
-- heeft (0..* to 1, Connector_ID: 12010)

