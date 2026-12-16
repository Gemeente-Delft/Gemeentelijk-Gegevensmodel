CREATE TABLE [begroting] (
    [begroting_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [hoofdrekening] (
    [hoofdrekening_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(8),
    [omschrijving] NVARCHAR(200),
    [pia_hoofcategorie_omschrijving] NVARCHAR(80),
    [pia_hoofdcategorie_code] NVARCHAR(20),
    [subcode] NVARCHAR(20),
    [subcode_omschrijving] NVARCHAR(80),
    [valt_binnen_hoofdrekening_id] INT
);

CREATE TABLE [hoofdstuk] (
    [hoofdstuk_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [opdrachtgever] (
    [opdrachtgever_id] INT PRIMARY KEY,
    [clustercode] NVARCHAR(20),
    [cluster_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [opdrachtnemer] (
    [opdrachtnemer_id] INT PRIMARY KEY,
    [clustercode] NVARCHAR(20),
    [clustercode_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(80)
);

CREATE TABLE [periode] (
    [periode_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [omschrijving] NVARCHAR(255)
);

CREATE TABLE [taakveld] (
    [taakveld_id] INT PRIMARY KEY,
    [functiecode_iv3] NVARCHAR(20),
    [functieomschrijving_iv3] NVARCHAR(80),
    [hoofdfunctie] NVARCHAR(50),
    [hoofdfunctie_omschrijving] NVARCHAR(100),
    [subtaakveld_code] NVARCHAR(20),
    [subtaakveld_omschrijving] NVARCHAR(80),
    [taakveldcode] NVARCHAR(20),
    [taakveld_omschrijving] NVARCHAR(100)
);

CREATE TABLE [doelstelling] (
    [doelstelling_id] INT PRIMARY KEY,
    [heeft_hoofdstuk_id] INT,
    [is_opdrachtgever_opdrachtgever_id] INT,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [kostenplaats] (
    [kostenplaats_id] INT PRIMARY KEY,
    [btw_code] NVARCHAR(40),
    [btw_omschrijving] NVARCHAR(80),
    [indicatie_hulpkostenplaats] BIT,
    [is_budgetverantwoordelijk_opdrachtnemer_id] INT,
    [kostenplaatssoort_code] NVARCHAR(20),
    [kostenplaatssoort_omschrijving] NVARCHAR(80),
    [kostenplaatstype_code] NVARCHAR(20),
    [kostenplaatstype_omschrijving] NVARCHAR(80),
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [kp_bgrtng_prd] (
    [kp_bgrtng_prd_id] INT PRIMARY KEY,
    [begroting_id] INT,
    [periode_id] INT
);

CREATE TABLE [kp_hfdstk_prd] (
    [kp_hfdstk_prd_id] INT PRIMARY KEY,
    [hoofdstuk_id] INT,
    [periode_id] INT
);

CREATE TABLE [kp_hfdrknng_kstnplts] (
    [kp_hfdrknng_kstnplts_id] INT PRIMARY KEY,
    [hoofdrekening_id] INT,
    [kostenplaats_id] INT
);

CREATE TABLE [kp_kstnplts_tkvld] (
    [kp_kstnplts_tkvld_id] INT PRIMARY KEY,
    [kostenplaats_id] INT,
    [taakveld_id] INT
);

CREATE TABLE [product] (
    [product_id] INT PRIMARY KEY,
    [heeft_doelstelling_id] INT,
    [heeft_kostenplaats_id] INT,
    [is_opdrachtgever_opdrachtgever_id] INT,
    [is_opdrachtnemer_opdrachtnemer_id] INT,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [begrotingregel] (
    [begrotingregel_id] INT PRIMARY KEY,
    [baten_lasten] NVARCHAR(20),
    [bedrag] DECIMAL(10,2),
    [betreft_doelstelling_id] INT,
    [betreft_hoofdrekening_id] INT,
    [betreft_hoofdstuk_id] INT,
    [betreft_kostenplaats_id] INT,
    [betreft_product_id] INT,
    [heeft_begroting_id] INT,
    [soort_regel] NVARCHAR(50)
);

ALTER TABLE [kp_kstnplts_tkvld] ADD CONSTRAINT fk_kp_kstnplts_tkvld_1 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11274)

ALTER TABLE [kp_kstnplts_tkvld] ADD CONSTRAINT fk_kp_kstnplts_tkvld_2 FOREIGN KEY ([taakveld_id]) REFERENCES [taakveld] ([taakveld_id]);
-- taakveld (many-to-many junction, Connector_ID: 11274)

ALTER TABLE [kp_hfdstk_prd] ADD CONSTRAINT fk_kp_hfdstk_prd_1 FOREIGN KEY ([hoofdstuk_id]) REFERENCES [hoofdstuk] ([hoofdstuk_id]);
-- hoofdstuk (many-to-many junction, Connector_ID: 11286)

ALTER TABLE [kp_hfdstk_prd] ADD CONSTRAINT fk_kp_hfdstk_prd_2 FOREIGN KEY ([periode_id]) REFERENCES [periode] ([periode_id]);
-- periode (many-to-many junction, Connector_ID: 11286)

ALTER TABLE [kp_hfdrknng_kstnplts] ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_1 FOREIGN KEY ([hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- hoofdrekening (many-to-many junction, Connector_ID: 11293)

ALTER TABLE [kp_hfdrknng_kstnplts] ADD CONSTRAINT fk_kp_hfdrknng_kstnplts_2 FOREIGN KEY ([kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- kostenplaats (many-to-many junction, Connector_ID: 11293)

ALTER TABLE [kp_bgrtng_prd] ADD CONSTRAINT fk_kp_bgrtng_prd_1 FOREIGN KEY ([begroting_id]) REFERENCES [begroting] ([begroting_id]);
-- begroting (many-to-many junction, Connector_ID: 11309)

ALTER TABLE [kp_bgrtng_prd] ADD CONSTRAINT fk_kp_bgrtng_prd_2 FOREIGN KEY ([periode_id]) REFERENCES [periode] ([periode_id]);
-- periode (many-to-many junction, Connector_ID: 11309)

ALTER TABLE [product] ADD CONSTRAINT fk_product_is_opdrachtnemer FOREIGN KEY ([is_opdrachtnemer_opdrachtnemer_id]) REFERENCES [opdrachtnemer] ([opdrachtnemer_id]);
-- is_opdrachtnemer (0..1 to 0..*, Connector_ID: 11266)

ALTER TABLE [product] ADD CONSTRAINT fk_product_is_opdrachtgever FOREIGN KEY ([is_opdrachtgever_opdrachtgever_id]) REFERENCES [opdrachtgever] ([opdrachtgever_id]);
-- is_opdrachtgever (0..1 to 0..*, Connector_ID: 11268)

ALTER TABLE [product] ADD CONSTRAINT fk_product_heeft FOREIGN KEY ([heeft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- heeft (0..* to 1, Connector_ID: 11270)

ALTER TABLE [kostenplaats] ADD CONSTRAINT fk_kostenplaats_is_budgetverantwoordelijk FOREIGN KEY ([is_budgetverantwoordelijk_opdrachtnemer_id]) REFERENCES [opdrachtnemer] ([opdrachtnemer_id]);
-- is_budgetverantwoordelijk (1..* to 1, Connector_ID: 11275)

ALTER TABLE [hoofdrekening] ADD CONSTRAINT fk_hoofdrekening_valt_binnen FOREIGN KEY ([valt_binnen_hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- valt_binnen (1 to 0..*, Connector_ID: 11292)

ALTER TABLE [doelstelling] ADD CONSTRAINT fk_doelstelling_heeft FOREIGN KEY ([heeft_hoofdstuk_id]) REFERENCES [hoofdstuk] ([hoofdstuk_id]);
-- heeft (1 to 0..*, Connector_ID: 11299)

ALTER TABLE [doelstelling] ADD CONSTRAINT fk_doelstelling_is_opdrachtgever FOREIGN KEY ([is_opdrachtgever_opdrachtgever_id]) REFERENCES [opdrachtgever] ([opdrachtgever_id]);
-- is_opdrachtgever (1..* to 1, Connector_ID: 11300)

ALTER TABLE [product] ADD CONSTRAINT fk_product_heeft_2 FOREIGN KEY ([heeft_doelstelling_id]) REFERENCES [doelstelling] ([doelstelling_id]);
-- heeft (1 to 0..*, Connector_ID: 11301)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_betreft FOREIGN KEY ([betreft_hoofdstuk_id]) REFERENCES [hoofdstuk] ([hoofdstuk_id]);
-- betreft (0..* to 1, Connector_ID: 11304)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_betreft_2 FOREIGN KEY ([betreft_hoofdrekening_id]) REFERENCES [hoofdrekening] ([hoofdrekening_id]);
-- betreft (0..* to 0..1, Connector_ID: 11305)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_betreft_3 FOREIGN KEY ([betreft_kostenplaats_id]) REFERENCES [kostenplaats] ([kostenplaats_id]);
-- betreft (0..* to 0..1, Connector_ID: 11306)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_betreft_4 FOREIGN KEY ([betreft_product_id]) REFERENCES [product] ([product_id]);
-- betreft (0..* to 0..1, Connector_ID: 11307)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_betreft_5 FOREIGN KEY ([betreft_doelstelling_id]) REFERENCES [doelstelling] ([doelstelling_id]);
-- betreft (0..* to 0..1, Connector_ID: 11308)

ALTER TABLE [begrotingregel] ADD CONSTRAINT fk_begrotingregel_heeft FOREIGN KEY ([heeft_begroting_id]) REFERENCES [begroting] ([begroting_id]);
-- heeft (1 to 0..*, Connector_ID: 11310)

