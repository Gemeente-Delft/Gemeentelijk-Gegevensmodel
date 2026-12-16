CREATE TABLE [leverancier] (
    [leverancier_id] INT PRIMARY KEY,
    [naam] NVARCHAR(200),
    [nummer] NVARCHAR(40)
);

CREATE TABLE [omzetgroep] (
    [omzetgroep_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [productgroep] (
    [productgroep_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [product] (
    [product_id] INT PRIMARY KEY,
    [code_museumjaarkaart] NVARCHAR(40),
    [datum_einde_geldigheid] DATE,
    [datum_start] DATE,
    [entreekaart] INT,
    [leverancier_leverancier_id] INT,
    [omschrijving] NVARCHAR(80),
    [prijs] DECIMAL(10,2)
);

CREATE TABLE [balieverkoop] (
    [balieverkoop_id] INT PRIMARY KEY,
    [aantal] INT,
    [betreft_product_id] INT,
    [kanaal] NVARCHAR(80),
    [verkooptijd] DATETIME2
);

CREATE TABLE [entreekaart] (
    [product_id] INT PRIMARY KEY,
    [rondleiding] BIT
);

CREATE TABLE [kp_prdct_omztgrp] (
    [kp_prdct_omztgrp_id] INT PRIMARY KEY,
    [product_id] INT,
    [omzetgroep_id] INT
);

CREATE TABLE [kp_prdct_prdctgrp] (
    [kp_prdct_prdctgrp_id] INT PRIMARY KEY,
    [product_id] INT,
    [productgroep_id] INT
);

CREATE TABLE [winkelvoorraaditem] (
    [winkelvoorraaditem_id] INT PRIMARY KEY,
    [aantal] INT,
    [aantal_in_bestelling] INT,
    [betreft_product_id] INT,
    [datum_levering_bestelling] DATE,
    [locatie] NVARCHAR(80)
);

CREATE TABLE [balieverkoop_entreekaart] (
    [balieverkoop_id] INT PRIMARY KEY,
    [datum_einde_geldigheid] DATETIME2,
    [datum_start] DATETIME2,
    [gebruikt_op] DATETIME2,
    [rondleiding] BIT
);

ALTER TABLE [balieverkoop_entreekaart] ADD CONSTRAINT fk_balieverkoop_entreekaart_gen_balieverkoop FOREIGN KEY ([balieverkoop_id]) REFERENCES [balieverkoop] ([balieverkoop_id]);
-- Generalization to balieverkoop

ALTER TABLE [entreekaart] ADD CONSTRAINT fk_entreekaart_gen_product FOREIGN KEY ([product_id]) REFERENCES [product] ([product_id]);
-- Generalization to product

ALTER TABLE [kp_prdct_prdctgrp] ADD CONSTRAINT fk_kp_prdct_prdctgrp_1 FOREIGN KEY ([product_id]) REFERENCES [product] ([product_id]);
-- product (many-to-many junction, Connector_ID: 12044)

ALTER TABLE [kp_prdct_prdctgrp] ADD CONSTRAINT fk_kp_prdct_prdctgrp_2 FOREIGN KEY ([productgroep_id]) REFERENCES [productgroep] ([productgroep_id]);
-- productgroep (many-to-many junction, Connector_ID: 12044)

ALTER TABLE [kp_prdct_omztgrp] ADD CONSTRAINT fk_kp_prdct_omztgrp_1 FOREIGN KEY ([product_id]) REFERENCES [product] ([product_id]);
-- product (many-to-many junction, Connector_ID: 12046)

ALTER TABLE [kp_prdct_omztgrp] ADD CONSTRAINT fk_kp_prdct_omztgrp_2 FOREIGN KEY ([omzetgroep_id]) REFERENCES [omzetgroep] ([omzetgroep_id]);
-- omzetgroep (many-to-many junction, Connector_ID: 12046)

ALTER TABLE [winkelvoorraaditem] ADD CONSTRAINT fk_winkelvoorraaditem_betreft FOREIGN KEY ([betreft_product_id]) REFERENCES [product] ([product_id]);
-- betreft (0..1 to 1, Connector_ID: 12042)

ALTER TABLE [product] ADD CONSTRAINT fk_product_leverancier FOREIGN KEY ([leverancier_leverancier_id]) REFERENCES [leverancier] ([leverancier_id]);
-- leverancier (0..* to 0..1, Connector_ID: 12043)

ALTER TABLE [balieverkoop] ADD CONSTRAINT fk_balieverkoop_betreft FOREIGN KEY ([betreft_product_id]) REFERENCES [product] ([product_id]);
-- betreft (0..* to 1, Connector_ID: 12065)

