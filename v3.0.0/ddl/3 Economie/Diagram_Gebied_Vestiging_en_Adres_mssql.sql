CREATE TABLE [adresseerbaar_object] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [heeft_als_hoofdadres_nummeraanduiding_id] INT,
    [heeft_winkelvloeroppervlak_id] INT,
    [identificatie] NVARCHAR(MAX),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [buurt] (
    [buurt_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [code] NVARCHAR(2),
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [ligt_in_openbare_ruimte_id] INT,
    [ligt_in_wijk_id] INT,
    [naam] NVARCHAR(40),
    [status] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [gebied] (
    [gebied_id] INT PRIMARY KEY,
    [datum_begin_geldigheid_gebied] DATE,
    [datum_einde_geldigheid_gebied] DATE,
    [gebiedcode] NVARCHAR(2),
    [gebiedsoort] NVARCHAR(80),
    [geometrie] GEOMETRY,
    [identificatie_im_geo_brt] NVARCHAR(255),
    [komt_overeen_buurt_id] INT,
    [naam] NVARCHAR(40)
);

CREATE TABLE [kp_nmmrnddng_gbd] (
    [kp_nmmrnddng_gbd_id] INT PRIMARY KEY,
    [nummeraanduiding_id] INT,
    [gebied_id] INT
);

CREATE TABLE [nummeraanduiding] (
    [nummeraanduiding_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [einde_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [heeft_als_nevenadres_adresseerbaar_object_id] INT,
    [huisletter] NVARCHAR(1),
    [huisnummer] INT,
    [huisnummertoevoeging] NVARCHAR(4),
    [identificatie] NVARCHAR(MAX),
    [ligt_aan_openbare_ruimte_id] INT,
    [ligt_in_buurt_id] INT,
    [postcode] NVARCHAR(6),
    [status] NVARCHAR(255),
    [type_adresseerbaar_object] NVARCHAR(255),
    [versie] INT
);

CREATE TABLE [openbare_ruimte] (
    [openbare_ruimte_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATETIME2,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [huisnummerrange_even_en_oneven_nummers] NVARCHAR(11),
    [huisnummerrange_even_nummers] NVARCHAR(11),
    [huisnummerrange_oneven_nummers] NVARCHAR(11),
    [identificatie] NVARCHAR(MAX),
    [label_naam] NVARCHAR(80),
    [naam_openbareruimte] NVARCHAR(80),
    [status] NVARCHAR(255),
    [straatcode] NVARCHAR(80),
    [straatnaam] NVARCHAR(24),
    [type_openbareruimte] NVARCHAR(255),
    [versie] INT,
    [wegsegment] GEOMETRY
);

CREATE TABLE [verblijfsobject] (
    [adresseerbaar_object_id] INT PRIMARY KEY,
    [aantal_kamers] INT,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [documentdatum] DATE,
    [documentnummer] INT,
    [eind_geldigheid] DATE,
    [gebruiksdoel] NVARCHAR(255),
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [hoogste_bouwlaag] INT,
    [identificatie] NVARCHAR(MAX),
    [laagste_bouwlaag] INT,
    [ontsluiting_verdieping] NVARCHAR(255),
    [oppervlakte] INT,
    [soort_woonobject] NVARCHAR(255),
    [status] NVARCHAR(255),
    [toegang_bouwlaag] INT,
    [versie] INT
);

CREATE TABLE [vestiging] (
    [vestiging_id] INT PRIMARY KEY,
    [commerciele_vestiging] BIT,
    [datum_aanvang] DATE,
    [datum_einde] DATE,
    [datum_voortzetting] DATE,
    [fulltime_werkzame_mannen] INT,
    [fulltime_werkzame_vrouwen] INT,
    [handelsnaam] NVARCHAR(625),
    [heeft_als_locatie_adres_nummeraanduiding_id] INT,
    [heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id] INT,
    [heeft_nevenlocatie_in_of_op_adresseerbaar_object_id] INT,
    [parttime_werkzame_mannen] INT,
    [parttime_werkzame_vrouwen] INT,
    [toevoeging_adres] NVARCHAR(100),
    [totaal_werkzame_personen] INT,
    [verkorte_naam] NVARCHAR(45),
    [vestigingsnummer] NVARCHAR(12)
);

CREATE TABLE [wijk] (
    [wijk_id] INT PRIMARY KEY,
    [begin_geldigheid] DATE,
    [datum_einde] DATE,
    [datum_ingang] DATE,
    [eind_geldigheid] DATE,
    [geconstateerd] BIT,
    [geometrie] GEOMETRY,
    [identificatie] NVARCHAR(MAX),
    [status] NVARCHAR(255),
    [versie] INT,
    [wijkcode] NVARCHAR(2),
    [wijknaam] NVARCHAR(40)
);

CREATE TABLE [winkelvloeroppervlak] (
    [winkelvloeroppervlak_id] INT PRIMARY KEY,
    [aantal_kassa] INT,
    [bron_wvo] NVARCHAR(40),
    [leegstand] BIT,
    [winkelvloeroppervlakte] INT,
    [wvo_klasse] NVARCHAR(40)
);

ALTER TABLE [verblijfsobject] ADD CONSTRAINT fk_verblijfsobject_gen_adresseerbaar_object FOREIGN KEY ([adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- Generalization to adresseerbaar_object

ALTER TABLE [kp_nmmrnddng_gbd] ADD CONSTRAINT fk_kp_nmmrnddng_gbd_1 FOREIGN KEY ([nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- nummeraanduiding (many-to-many junction, Connector_ID: 11134)

ALTER TABLE [kp_nmmrnddng_gbd] ADD CONSTRAINT fk_kp_nmmrnddng_gbd_2 FOREIGN KEY ([gebied_id]) REFERENCES [gebied] ([gebied_id]);
-- gebied (many-to-many junction, Connector_ID: 11134)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_hoofdlocatie_in_of_op FOREIGN KEY ([heeft_hoofdlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_hoofdlocatie_in_of_op (0..* to 0..1, Connector_ID: 11112)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_nevenlocatie_in_of_op FOREIGN KEY ([heeft_nevenlocatie_in_of_op_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_nevenlocatie_in_of_op (0..* to 0..1, Connector_ID: 11113)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_ligt_in FOREIGN KEY ([ligt_in_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_in (1 to 1..*, Connector_ID: 11123)

ALTER TABLE [gebied] ADD CONSTRAINT fk_gebied_komt_overeen FOREIGN KEY ([komt_overeen_buurt_id]) REFERENCES [buurt] ([buurt_id]);
-- komt_overeen (0..1 to 0..1, Connector_ID: 11125)

ALTER TABLE [buurt] ADD CONSTRAINT fk_buurt_ligt_in_2 FOREIGN KEY ([ligt_in_wijk_id]) REFERENCES [wijk] ([wijk_id]);
-- ligt_in (1..* to 1, Connector_ID: 11126)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_heeft_als_nevenadres FOREIGN KEY ([heeft_als_nevenadres_adresseerbaar_object_id]) REFERENCES [adresseerbaar_object] ([adresseerbaar_object_id]);
-- heeft_als_nevenadres (1 to 0..*, Connector_ID: 11127)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft_als_hoofdadres FOREIGN KEY ([heeft_als_hoofdadres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_hoofdadres (1 to 1, Connector_ID: 11130)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_in FOREIGN KEY ([ligt_in_buurt_id]) REFERENCES [buurt] ([buurt_id]);
-- ligt_in (1 to 1, Connector_ID: 11133)

ALTER TABLE [nummeraanduiding] ADD CONSTRAINT fk_nummeraanduiding_ligt_aan FOREIGN KEY ([ligt_aan_openbare_ruimte_id]) REFERENCES [openbare_ruimte] ([openbare_ruimte_id]);
-- ligt_aan (0..* to 1, Connector_ID: 11135)

ALTER TABLE [vestiging] ADD CONSTRAINT fk_vestiging_heeft_als_locatie_adres FOREIGN KEY ([heeft_als_locatie_adres_nummeraanduiding_id]) REFERENCES [nummeraanduiding] ([nummeraanduiding_id]);
-- heeft_als_locatie_adres (1 to 0..*, Connector_ID: 11136)

ALTER TABLE [adresseerbaar_object] ADD CONSTRAINT fk_adresseerbaar_object_heeft FOREIGN KEY ([heeft_winkelvloeroppervlak_id]) REFERENCES [winkelvloeroppervlak] ([winkelvloeroppervlak_id]);
-- heeft (1 to 0..1, Connector_ID: 12182)

