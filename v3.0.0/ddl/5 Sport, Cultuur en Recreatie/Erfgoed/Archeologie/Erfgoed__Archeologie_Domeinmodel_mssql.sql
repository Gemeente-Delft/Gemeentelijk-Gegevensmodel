CREATE TABLE [artefactsoort] (
    [artefactsoort_id] INT PRIMARY KEY,
    [code] NVARCHAR(8),
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [document] (
    [document_id] INT PRIMARY KEY,
    [datum_creatie_document] DATE,
    [datum_ontvangstdocument] DATE,
    [datum_verzending_document] DATE,
    [document_auteur] NVARCHAR(200),
    [document_beschrijving] NVARCHAR(1000),
    [document_identificatie] NVARCHAR(40),
    [document_titel] NVARCHAR(200),
    [vertrouwelijk_aanduiding] NVARCHAR(20)
);

CREATE TABLE [kaart] (
    [kaart_id] INT PRIMARY KEY,
    [content] VARBINARY(MAX),
    [naam] NVARCHAR(200),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [locatie] (
    [locatie_id] INT PRIMARY KEY,
    [locatie_punt] GEOMETRY
);

CREATE TABLE [stelling] (
    [stelling_id] INT PRIMARY KEY,
    [inhoud] NVARCHAR(MAX),
    [stellingcode] NVARCHAR(2)
);

CREATE TABLE [project] (
    [project_id] INT PRIMARY KEY,
    [coordinaten] GEOMETRY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [jaar_tot] INT,
    [jaar_van] INT,
    [locatie] GEOMETRY,
    [naam] NVARCHAR(80),
    [naamcode] NVARCHAR(40),
    [project_cd] NVARCHAR(40),
    [toponiem] NVARCHAR(80),
    [trefwoorden] NVARCHAR(250),
    [vastlegging_document_id] INT
);

CREATE TABLE [magazijnlocatie] (
    [magazijnlocatie_id] INT PRIMARY KEY,
    [heeft_stelling_id] INT,
    [key] NVARCHAR(20),
    [stelling] NVARCHAR(8),
    [vaknummer] NVARCHAR(8),
    [volgletter] NVARCHAR(8)
);

CREATE TABLE [archeologiebesluit] (
    [archeologiebesluit_id] INT PRIMARY KEY,
    [heeft_project_id] INT
);

CREATE TABLE [boring] (
    [boring_id] INT PRIMARY KEY,
    [heeft_project_id] INT
);

CREATE TABLE [kp_prjct_lct] (
    [kp_prjct_lct_id] INT PRIMARY KEY,
    [project_id] INT,
    [locatie_id] INT
);

CREATE TABLE [put] (
    [put_id] INT PRIMARY KEY,
    [heeft_project_id] INT,
    [key] NVARCHAR(40),
    [project_cd] NVARCHAR(40),
    [putnummer] NVARCHAR(40)
);

CREATE TABLE [vindplaats] (
    [vindplaats_id] INT PRIMARY KEY,
    [aard] NVARCHAR(20),
    [begindatering] NVARCHAR(40),
    [beschrijving] NVARCHAR(MAX),
    [bibliografie] NVARCHAR(200),
    [datering] NVARCHAR(40),
    [depot] NVARCHAR(40),
    [documentatie] NVARCHAR(200),
    [einddatering] NVARCHAR(40),
    [gemeente] NVARCHAR(40),
    [hoort_bij_project_id] INT,
    [locatie] GEOMETRY,
    [mobilia] NVARCHAR(40),
    [onderzoek] NVARCHAR(MAX),
    [projectcode] NVARCHAR(20),
    [vindplaats_omschrijving] NVARCHAR(40)
);

CREATE TABLE [magazijnplaatsing] (
    [magazijnplaatsing_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [datum_geplaatst] DATE,
    [herkomst] NVARCHAR(250),
    [hoort_bij_project_id] INT,
    [key] NVARCHAR(40),
    [key_doos] NVARCHAR(40),
    [key_magazijnlocatie] NVARCHAR(40),
    [project_cd] NVARCHAR(40),
    [staat_op_magazijnlocatie_id] INT,
    [uitgeleend] BIT
);

CREATE TABLE [kp_put_lct] (
    [kp_put_lct_id] INT PRIMARY KEY,
    [put_id] INT,
    [locatie_id] INT
);

CREATE TABLE [vlak] (
    [vlak_id] INT PRIMARY KEY,
    [diepte_tot] INT,
    [diepte_van] INT,
    [heeft_put_id] INT,
    [key] NVARCHAR(40),
    [key_put] NVARCHAR(40),
    [project_cd] NVARCHAR(20),
    [putnummer] NVARCHAR(20),
    [vlaknummer] NVARCHAR(20)
);

CREATE TABLE [doos] (
    [doos_id] INT PRIMARY KEY,
    [doosnummer] NVARCHAR(40),
    [herkomst] NVARCHAR(200),
    [inhoud] NVARCHAR(MAX),
    [key] NVARCHAR(40),
    [key_magazijnlocatie] NVARCHAR(40),
    [project_cd] NVARCHAR(40),
    [staat_op_magazijnlocatie_id] INT,
    [zit_in_magazijnplaatsing_id] INT
);

CREATE TABLE [spoor] (
    [spoor_id] INT PRIMARY KEY,
    [aard] NVARCHAR(80),
    [beschrijving] NVARCHAR(MAX),
    [datering] NVARCHAR(20),
    [datum] DATE,
    [heeft_vlak_id] INT,
    [hoogte_boven] NVARCHAR(20),
    [hoogte_onder] NVARCHAR(20),
    [key] NVARCHAR(40),
    [key_vlak] NVARCHAR(40),
    [project_cd] NVARCHAR(40),
    [putnummer] NVARCHAR(40),
    [spoornummer] NVARCHAR(40),
    [vlaknummer] NVARCHAR(40),
    [vorm] NVARCHAR(20)
);

CREATE TABLE [vulling] (
    [vulling_id] INT PRIMARY KEY,
    [grondsoort] NVARCHAR(80),
    [heeft_spoor_id] INT,
    [key] NVARCHAR(40),
    [key_spoor] NVARCHAR(40),
    [kleur] NVARCHAR(80),
    [project_cd] NVARCHAR(20),
    [putnummer] NVARCHAR(20),
    [spoornummer] NVARCHAR(20),
    [structuur] NVARCHAR(80),
    [vlaknummer] NVARCHAR(20),
    [vullingnummer] NVARCHAR(20)
);

CREATE TABLE [vondst] (
    [vondst_id] INT PRIMARY KEY,
    [datum] DATE,
    [heeft_vulling_id] INT,
    [key] NVARCHAR(40),
    [key_vulling] NVARCHAR(40),
    [omschrijving] NVARCHAR(MAX),
    [omstandigheden] NVARCHAR(MAX),
    [project_cd] NVARCHAR(20),
    [putnummer] NVARCHAR(20),
    [spoornummer] NVARCHAR(20),
    [vlaknummer] NVARCHAR(20),
    [vondstnummer] NVARCHAR(20),
    [vullingnummer] NVARCHAR(20),
    [x_coordinaat] INT,
    [y_coordinaat] INT
);

CREATE TABLE [artefact] (
    [artefact_id] INT PRIMARY KEY,
    [artefectnummer] NVARCHAR(20),
    [beschrijving] NVARCHAR(MAX),
    [bevat_vondst_id] INT,
    [conserveren] BIT,
    [datering] NVARCHAR(40),
    [datering_complex] NVARCHAR(20),
    [determinatieniveau] NVARCHAR(40),
    [dianummer] NVARCHAR(200),
    [doosnummer] NVARCHAR(40),
    [exposabel] BIT,
    [fotonummer] NVARCHAR(200),
    [functie] NVARCHAR(80),
    [herkomst] NVARCHAR(80),
    [is_van_soort_artefactsoort_id] INT,
    [key] NVARCHAR(40),
    [key_doos] NVARCHAR(40),
    [key_magazijnplaatsing] NVARCHAR(40),
    [key_put] NVARCHAR(40),
    [key_vondst] NVARCHAR(40),
    [literatuur] NVARCHAR(200),
    [maten] NVARCHAR(80),
    [naam] NVARCHAR(40),
    [opmerkingen] NVARCHAR(MAX),
    [origine] NVARCHAR(80),
    [project_cd] NVARCHAR(20),
    [putnummer] NVARCHAR(20),
    [restauratie_wenselijk] BIT,
    [tekeningnummer] NVARCHAR(200),
    [type] NVARCHAR(80),
    [vindbaar_op_magazijnplaatsing_id] INT,
    [vondstnummer] NVARCHAR(20),
    [zit_in_doos_id] INT
);

ALTER TABLE [kp_prjct_lct] ADD CONSTRAINT fk_kp_prjct_lct_1 FOREIGN KEY ([project_id]) REFERENCES [project] ([project_id]);
-- project (many-to-many junction, Connector_ID: 12127)

ALTER TABLE [kp_prjct_lct] ADD CONSTRAINT fk_kp_prjct_lct_2 FOREIGN KEY ([locatie_id]) REFERENCES [locatie] ([locatie_id]);
-- locatie (many-to-many junction, Connector_ID: 12127)

ALTER TABLE [kp_put_lct] ADD CONSTRAINT fk_kp_put_lct_1 FOREIGN KEY ([put_id]) REFERENCES [put] ([put_id]);
-- put (many-to-many junction, Connector_ID: 12128)

ALTER TABLE [kp_put_lct] ADD CONSTRAINT fk_kp_put_lct_2 FOREIGN KEY ([locatie_id]) REFERENCES [locatie] ([locatie_id]);
-- locatie (many-to-many junction, Connector_ID: 12128)

ALTER TABLE [project] ADD CONSTRAINT fk_project_vastlegging FOREIGN KEY ([vastlegging_document_id]) REFERENCES [document] ([document_id]);
-- vastlegging (None to None, Connector_ID: 10895)

ALTER TABLE [vondst] ADD CONSTRAINT fk_vondst_heeft FOREIGN KEY ([heeft_vulling_id]) REFERENCES [vulling] ([vulling_id]);
-- heeft (1 to 0..*, Connector_ID: 12118)

ALTER TABLE [spoor] ADD CONSTRAINT fk_spoor_heeft FOREIGN KEY ([heeft_vlak_id]) REFERENCES [vlak] ([vlak_id]);
-- heeft (1 to 0..*, Connector_ID: 12119)

ALTER TABLE [vulling] ADD CONSTRAINT fk_vulling_heeft FOREIGN KEY ([heeft_spoor_id]) REFERENCES [spoor] ([spoor_id]);
-- heeft (1 to 0..*, Connector_ID: 12120)

ALTER TABLE [vlak] ADD CONSTRAINT fk_vlak_heeft FOREIGN KEY ([heeft_put_id]) REFERENCES [put] ([put_id]);
-- heeft (1 to 0..*, Connector_ID: 12121)

ALTER TABLE [vindplaats] ADD CONSTRAINT fk_vindplaats_hoort_bij FOREIGN KEY ([hoort_bij_project_id]) REFERENCES [project] ([project_id]);
-- hoort_bij (0..1 to 1, Connector_ID: 12122)

ALTER TABLE [put] ADD CONSTRAINT fk_put_heeft FOREIGN KEY ([heeft_project_id]) REFERENCES [project] ([project_id]);
-- heeft (1 to 0..*, Connector_ID: 12123)

ALTER TABLE [magazijnplaatsing] ADD CONSTRAINT fk_magazijnplaatsing_hoort_bij FOREIGN KEY ([hoort_bij_project_id]) REFERENCES [project] ([project_id]);
-- hoort_bij (0..* to 0..1, Connector_ID: 12124)

ALTER TABLE [magazijnlocatie] ADD CONSTRAINT fk_magazijnlocatie_heeft FOREIGN KEY ([heeft_stelling_id]) REFERENCES [stelling] ([stelling_id]);
-- heeft (1 to 0..*, Connector_ID: 12125)

ALTER TABLE [magazijnplaatsing] ADD CONSTRAINT fk_magazijnplaatsing_staat_op FOREIGN KEY ([staat_op_magazijnlocatie_id]) REFERENCES [magazijnlocatie] ([magazijnlocatie_id]);
-- staat_op (0..* to 0..1, Connector_ID: 12126)

ALTER TABLE [doos] ADD CONSTRAINT fk_doos_zit_in FOREIGN KEY ([zit_in_magazijnplaatsing_id]) REFERENCES [magazijnplaatsing] ([magazijnplaatsing_id]);
-- zit_in (0..1 to 0..*, Connector_ID: 12129)

ALTER TABLE [doos] ADD CONSTRAINT fk_doos_staat_op FOREIGN KEY ([staat_op_magazijnlocatie_id]) REFERENCES [magazijnlocatie] ([magazijnlocatie_id]);
-- staat_op (0..* to 1, Connector_ID: 12130)

ALTER TABLE [boring] ADD CONSTRAINT fk_boring_heeft FOREIGN KEY ([heeft_project_id]) REFERENCES [project] ([project_id]);
-- heeft (1 to 0..*, Connector_ID: 12131)

ALTER TABLE [artefact] ADD CONSTRAINT fk_artefact_bevat FOREIGN KEY ([bevat_vondst_id]) REFERENCES [vondst] ([vondst_id]);
-- bevat (0..1 to 0..*, Connector_ID: 12132)

ALTER TABLE [artefact] ADD CONSTRAINT fk_artefact_is_van_soort FOREIGN KEY ([is_van_soort_artefactsoort_id]) REFERENCES [artefactsoort] ([artefactsoort_id]);
-- is_van_soort (0..* to 1, Connector_ID: 12133)

ALTER TABLE [artefact] ADD CONSTRAINT fk_artefact_zit_in FOREIGN KEY ([zit_in_doos_id]) REFERENCES [doos] ([doos_id]);
-- zit_in (0..* to 0..1, Connector_ID: 12134)

ALTER TABLE [artefact] ADD CONSTRAINT fk_artefact_vindbaar_op FOREIGN KEY ([vindbaar_op_magazijnplaatsing_id]) REFERENCES [magazijnplaatsing] ([magazijnplaatsing_id]);
-- vindbaar_op (0..* to 0..1, Connector_ID: 12135)

ALTER TABLE [archeologiebesluit] ADD CONSTRAINT fk_archeologiebesluit_heeft FOREIGN KEY ([heeft_project_id]) REFERENCES [project] ([project_id]);
-- heeft (1 to 0..*, Connector_ID: 12136)

