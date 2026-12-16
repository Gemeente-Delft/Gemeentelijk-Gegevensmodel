CREATE TABLE [im_geo_object] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [geometrie_soort] NVARCHAR(40),
    [identificatie] NVARCHAR(255)
);

CREATE TABLE [begroeid_terreindeel] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [fysiek_voorkomen] NVARCHAR(255),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(255),
    [kruinlijngeometrie] GEOMETRY,
    [lod0_geometrie] GEOMETRY,
    [op_talud] BIT,
    [plus_fysiek_voorkomen] NVARCHAR(255),
    [relatieve_hoogteligging] INT,
    [status] NVARCHAR(255)
);

CREATE TABLE [functioneel_gebied] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_functioneel_gebied] DATE,
    [datum_einde_geldigheid_functioneel_gebied] DATE,
    [geometrie_functioneel_gebied] GEOMETRY,
    [identificatie_functioneel_gebied] NVARCHAR(255),
    [naam_functioneel_gebied] NVARCHAR(40),
    [status_functioneel_gebied] NVARCHAR(255)
);

CREATE TABLE [gebouwinstallatie] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_gebouwinstallatie] DATE,
    [datum_einde_geldigheid_gebouwinstallatie] DATE,
    [geometrie_gebouwinstallatie] GEOMETRY,
    [identificatie_gebouwinstallatie] NVARCHAR(255),
    [lod0_geometrie_gebouwinstallatie] GEOMETRY,
    [relatieve_hoogteligging_gebouwinstallatie] INT,
    [status_gebouwinstallatie] NVARCHAR(255),
    [type_gebouwinstallatie] NVARCHAR(255)
);

CREATE TABLE [inrichtingselement] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_inrichtingselement] DATE,
    [datum_einde_geldigheid_inrichtingselement] DATE,
    [geometrie_inrichtingselement] GEOMETRY,
    [identificatie_inrichtingselement] NVARCHAR(255),
    [lod0_geometrie_inrichtingselement] GEOMETRY,
    [plus_type_inrichtingselement] NVARCHAR(255),
    [relatieve_hoogteligging_inrichtingselement] INT,
    [status_inrichtingselement] NVARCHAR(255),
    [type_inrichtingselement] NVARCHAR(255)
);

CREATE TABLE [onbegroeid_terreindeel] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid] DATE,
    [datum_einde_geldigheid] DATE,
    [fysiek_voorkomen] NVARCHAR(255),
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(255),
    [kruinlijngeometrie] GEOMETRY,
    [onbegroeid_terreindeel_op_talud] BIT,
    [plus_fysiek_voorkomen] NVARCHAR(255),
    [relatieve_hoogteligging] INT,
    [status] NVARCHAR(255)
);

CREATE TABLE [overig_bouwwerk] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_overig_bouwwerk] DATE,
    [datum_einde_geldigheid_overig_bouwwerk] DATE,
    [geometrie_overig_bouwwerk] GEOMETRY,
    [identificatie_overig_bouwwerk] NVARCHAR(255),
    [lod0_geometrie_overig_bouwwerk] GEOMETRY,
    [lod1_geometrie_overig_bouwwerk] GEOMETRY,
    [lod2_geometrie_overig_bouwwerk] GEOMETRY,
    [lod3_geometrie_overig_bouwwerk] GEOMETRY,
    [relatieve_hoogteligging_overig_bouwwerk] INT,
    [status_overig_bouwwerk] NVARCHAR(255)
);

CREATE TABLE [overige_scheiding] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_overige_scheiding] DATE,
    [datum_einde_geldigheid_overige_scheiding] DATE,
    [geometrie_overige_scheiding] GEOMETRY,
    [identificatie_overige_scheiding] NVARCHAR(255),
    [lod0_geometrie_overige_scheiding] GEOMETRY,
    [lod1_geometrie_overige_scheiding] GEOMETRY,
    [lod2_geometrie_overige_scheiding] GEOMETRY,
    [lod3_geometrie_overige_scheiding] GEOMETRY,
    [relatieve_hoogteligging_overige_scheiding] INT,
    [status_overige_scheiding] NVARCHAR(255),
    [type_overige_scheiding] NVARCHAR(255)
);

CREATE TABLE [scheiding] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_scheiding] DATE,
    [datum_einde_geldigheid_scheiding] DATE,
    [geometrie_scheiding] GEOMETRY,
    [identificatie_scheiding] NVARCHAR(255),
    [lod0_geometrie_scheiding] GEOMETRY,
    [lod1_geometrie_scheiding] GEOMETRY,
    [lod2_geometrie_scheiding] GEOMETRY,
    [lod3_geometrie_scheiding] GEOMETRY,
    [relatieve_hoogteligging_scheiding] INT,
    [status_scheiding] NVARCHAR(255)
);

CREATE TABLE [vegetatieobject] (
    [im_geo_object_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_vegetatieobject] DATE,
    [datum_einde_geldigheid_vegetatieobject] DATE,
    [geometrie_vegetatieobject] GEOMETRY,
    [identificatie_vegetatieobject] NVARCHAR(255),
    [lod0_geometrie_vegetatieobject] GEOMETRY,
    [relatieve_hoogteligging_vegetatieobject] INT,
    [status_vegetatieobject] NVARCHAR(255),
    [type_vegetatieobject] NVARCHAR(255)
);

ALTER TABLE [begroeid_terreindeel] ADD CONSTRAINT fk_begroeid_terreindeel_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [functioneel_gebied] ADD CONSTRAINT fk_functioneel_gebied_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [gebouwinstallatie] ADD CONSTRAINT fk_gebouwinstallatie_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [inrichtingselement] ADD CONSTRAINT fk_inrichtingselement_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [onbegroeid_terreindeel] ADD CONSTRAINT fk_onbegroeid_terreindeel_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [overig_bouwwerk] ADD CONSTRAINT fk_overig_bouwwerk_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [overige_scheiding] ADD CONSTRAINT fk_overige_scheiding_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [scheiding] ADD CONSTRAINT fk_scheiding_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

ALTER TABLE [vegetatieobject] ADD CONSTRAINT fk_vegetatieobject_gen_im_geo_object FOREIGN KEY ([im_geo_object_id]) REFERENCES [im_geo_object] ([im_geo_object_id]);
-- Generalization to im_geo_object

