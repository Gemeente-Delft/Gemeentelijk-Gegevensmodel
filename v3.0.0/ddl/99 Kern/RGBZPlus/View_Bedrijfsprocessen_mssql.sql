CREATE TABLE [bedrijfsproces] (
    [bedrijfsproces_id] INT PRIMARY KEY,
    [afgerond_enum_id] INT,
    [datum_eind] DATE,
    [datum_start] DATE,
    [is_van_bedrijfsprocestype_id] INT,
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [bedrijfsprocestype] (
    [bedrijfsprocestype_id] INT PRIMARY KEY,
    [omschrijving] NVARCHAR(200)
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

CREATE TABLE [deelproces] (
    [deelproces_id] INT PRIMARY KEY,
    [datum_afgehandeld] DATE,
    [datum_gepland] DATE,
    [is_deel_van_bedrijfsproces_id] INT,
    [is_van_deelprocestype_id] INT
);

CREATE TABLE [deelprocestype] (
    [deelprocestype_id] INT PRIMARY KEY,
    [is_deel_van_bedrijfsprocestype_id] INT,
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [kp_bdrjfsprcstyp_is_ondrdl_van] (
    [kp_bdrjfsprcstyp_is_ondrdl_van_id] INT PRIMARY KEY,
    [is_onderdeel_van_1_id] INT,
    [is_onderdeel_van_2_id] INT
);

CREATE TABLE [kp_bdrjfsprcs_zk] (
    [kp_bdrjfsprcs_zk_id] INT PRIMARY KEY,
    [bedrijfsproces_id] INT,
    [zaak_id] INT
);

CREATE TABLE [producttype] (
    [producttype_id] INT PRIMARY KEY,
    [heeft_bedrijfsprocestype_id] INT,
    [omschrijving] NVARCHAR(200)
);

CREATE TABLE [zaak] (
    [zaak_id] INT PRIMARY KEY,
    [archiefnominatie] NVARCHAR(1),
    [datum_einde] DATE,
    [datum_einde_gepland] DATE,
    [datum_einde_uiterlijke_afdoening] DATE,
    [datum_laatste_betaling] DATE,
    [datum_publicatie] DATE,
    [datum_registratie] DATE,
    [datumstart] DATE,
    [datum_vernietiging_dossier] DATE,
    [duur_verlenging] INT,
    [heeft_betrekking_op_andere_zaak_id] INT,
    [heeft_product_producttype_id] INT,
    [indicatie_betaling] NVARCHAR(12),
    [indicatie_deelzaken_enum_id] INT,
    [indicatie_opschorting] NVARCHAR(1),
    [is_deelzaak_van_zaak_id] INT,
    [is_van_zaaktype_id] INT,
    [leges] NVARCHAR(100),
    [omschrijving] NVARCHAR(80),
    [omschrijving_resultaat] NVARCHAR(80),
    [reden_opschorting] NVARCHAR(200),
    [reden_verlenging] NVARCHAR(200),
    [toelichting] NVARCHAR(1000),
    [toelichting_resultaat] NVARCHAR(1000),
    [vertrouwelijkheid] NVARCHAR(40),
    [zaakidentificatie] NVARCHAR(40),
    [zaakniveau] INT
);

CREATE TABLE [zaaktype] (
    [zaaktype_id] INT PRIMARY KEY,
    [archiefcode] NVARCHAR(20),
    [datum_begin_geldigheid_zaaktype] CHAR(8),
    [datum_einde_geldigheid_zaaktype] CHAR(8),
    [doorlooptijd_behandeling] INT,
    [heeft_bedrijfsprocestype_id] INT,
    [heeft_producttype_id] INT,
    [indicatie_publicatie] NVARCHAR(1),
    [publicatietekst] NVARCHAR(1000),
    [servicenorm_behandeling] INT,
    [trefwoord] NVARCHAR(30),
    [vertrouwelijk_aanduiding] NVARCHAR(20),
    [zaakcategorie] NVARCHAR(40),
    [zaaktype_omschrijving] NVARCHAR(80),
    [zaaktype_omschrijving_generiek] NVARCHAR(80)
);

ALTER TABLE [kp_bdrjfsprcstyp_is_ondrdl_van] ADD CONSTRAINT fk_kp_bdrjfsprcstyp_is_ondrdl_van_1 FOREIGN KEY ([is_onderdeel_van_1_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- bedrijfsprocestype (many-to-many junction, Connector_ID: 11076)

ALTER TABLE [kp_bdrjfsprcstyp_is_ondrdl_van] ADD CONSTRAINT fk_kp_bdrjfsprcstyp_is_ondrdl_van_2 FOREIGN KEY ([is_onderdeel_van_2_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- bedrijfsprocestype (many-to-many junction, Connector_ID: 11076)

ALTER TABLE [kp_bdrjfsprcs_zk] ADD CONSTRAINT fk_kp_bdrjfsprcs_zk_1 FOREIGN KEY ([bedrijfsproces_id]) REFERENCES [bedrijfsproces] ([bedrijfsproces_id]);
-- bedrijfsproces (many-to-many junction, Connector_ID: 11080)

ALTER TABLE [kp_bdrjfsprcs_zk] ADD CONSTRAINT fk_kp_bdrjfsprcs_zk_2 FOREIGN KEY ([zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- zaak (many-to-many junction, Connector_ID: 11080)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_betrekking_op_andere FOREIGN KEY ([heeft_betrekking_op_andere_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- heeft_betrekking_op_andere (1 to 0..*, Connector_ID: 11020)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_van FOREIGN KEY ([is_van_zaaktype_id]) REFERENCES [zaaktype] ([zaaktype_id]);
-- is_van (0..* to 1, Connector_ID: 11021)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_is_deelzaak_van FOREIGN KEY ([is_deelzaak_van_zaak_id]) REFERENCES [zaak] ([zaak_id]);
-- is_deelzaak_van (1 to 0..1, Connector_ID: 11022)

ALTER TABLE [deelproces] ADD CONSTRAINT fk_deelproces_is_van FOREIGN KEY ([is_van_deelprocestype_id]) REFERENCES [deelprocestype] ([deelprocestype_id]);
-- is_van (1 to 1, Connector_ID: 11061)

ALTER TABLE [deelprocestype] ADD CONSTRAINT fk_deelprocestype_is_deel_van FOREIGN KEY ([is_deel_van_bedrijfsprocestype_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- is_deel_van (1 to 1, Connector_ID: 11075)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_heeft FOREIGN KEY ([heeft_bedrijfsprocestype_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- heeft (1 to 1..*, Connector_ID: 11077)

ALTER TABLE [deelproces] ADD CONSTRAINT fk_deelproces_is_deel_van FOREIGN KEY ([is_deel_van_bedrijfsproces_id]) REFERENCES [bedrijfsproces] ([bedrijfsproces_id]);
-- is_deel_van (1.. to 1, Connector_ID: 11078)

ALTER TABLE [bedrijfsproces] ADD CONSTRAINT fk_bedrijfsproces_is_van FOREIGN KEY ([is_van_bedrijfsprocestype_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- is_van (1..* to 1.., Connector_ID: 11079)

ALTER TABLE [zaaktype] ADD CONSTRAINT fk_zaaktype_heeft_2 FOREIGN KEY ([heeft_producttype_id]) REFERENCES [producttype] ([producttype_id]);
-- heeft (1 to 1, Connector_ID: 12240)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_heeft_product FOREIGN KEY ([heeft_product_producttype_id]) REFERENCES [producttype] ([producttype_id]);
-- heeft_product (1 to 1, Connector_ID: 12241)

ALTER TABLE [producttype] ADD CONSTRAINT fk_producttype_heeft FOREIGN KEY ([heeft_bedrijfsprocestype_id]) REFERENCES [bedrijfsprocestype] ([bedrijfsprocestype_id]);
-- heeft (1 to 1..*, Connector_ID: 12242)

ALTER TABLE [bedrijfsproces] ADD CONSTRAINT fk_bedrijfsproces_afgerond_enum_id FOREIGN KEY ([afgerond_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- afgerond_enum_id (1 to 1, Connector_ID: enum_ref)

ALTER TABLE [zaak] ADD CONSTRAINT fk_zaak_indicatie_deelzaken_enum_id FOREIGN KEY ([indicatie_deelzaken_enum_id]) REFERENCES [boolean_enum] ([boolean_enum_id]);
-- indicatie_deelzaken_enum_id (1 to 1, Connector_ID: enum_ref)

