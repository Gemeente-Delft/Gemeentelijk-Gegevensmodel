CREATE TABLE [cmdb_item] (
    [cmdb_item_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [naam] NVARCHAR(255)
);

CREATE TABLE [hardware] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [inventaris] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [licentie] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [netwerkcomponent] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [software] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [toegangsmiddel] (
    [cmdb_item_id] INT PRIMARY KEY
);

CREATE TABLE [vervoersmiddel] (
    [cmdb_item_id] INT PRIMARY KEY
);

ALTER TABLE [hardware] ADD CONSTRAINT fk_hardware_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [inventaris] ADD CONSTRAINT fk_inventaris_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [licentie] ADD CONSTRAINT fk_licentie_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [netwerkcomponent] ADD CONSTRAINT fk_netwerkcomponent_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [software] ADD CONSTRAINT fk_software_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [toegangsmiddel] ADD CONSTRAINT fk_toegangsmiddel_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

ALTER TABLE [vervoersmiddel] ADD CONSTRAINT fk_vervoersmiddel_gen_cmdb_item FOREIGN KEY ([cmdb_item_id]) REFERENCES [cmdb_item] ([cmdb_item_id]);
-- Generalization to cmdb_item

