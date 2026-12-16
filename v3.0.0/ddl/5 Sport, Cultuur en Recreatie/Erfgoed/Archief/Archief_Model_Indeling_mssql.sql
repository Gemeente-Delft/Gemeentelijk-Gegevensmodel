CREATE TABLE [archiefcategorie] (
    [archiefcategorie_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX)
);

CREATE TABLE [nadere_toegang] (
    [nadere_toegang_id] INT PRIMARY KEY
);

CREATE TABLE [ordeningsschema] (
    [ordeningsschema_id] INT PRIMARY KEY,
    [naam] NVARCHAR(80),
    [text] NVARCHAR(MAX)
);

CREATE TABLE [periode] (
    [periode_id] INT PRIMARY KEY,
    [datum_einde] DATE,
    [datum_start] DATE,
    [omschrijving] NVARCHAR(255)
);

CREATE TABLE [rechthebbende] (
    [rechthebbende_id] INT PRIMARY KEY
);

CREATE TABLE [index] (
    [index_id] INT PRIMARY KEY,
    [indexnaam] NVARCHAR(80),
    [indexwaarde] NVARCHAR(80),
    [wordt_beschreven_nadere_toegang_id] INT
);

CREATE TABLE [archief] (
    [archief_id] INT PRIMARY KEY,
    [archiefnummer] NVARCHAR(20),
    [heeft_rechthebbende_id] INT,
    [naam] NVARCHAR(80),
    [omschrijving] NVARCHAR(MAX),
    [openbaarheidsbeperking] INT
);

CREATE TABLE [indeling] (
    [indeling_id] INT PRIMARY KEY,
    [hoort_bij_archief_id] INT,
    [indelingsoort] NVARCHAR(20),
    [naam] NVARCHAR(80),
    [nummer] NVARCHAR(20),
    [omschrijving] NVARCHAR(MAX),
    [valt_binnen_indeling_id] INT
);

CREATE TABLE [kp_archf_archfctgr] (
    [kp_archf_archfctgr_id] INT PRIMARY KEY,
    [archief_id] INT,
    [archiefcategorie_id] INT
);

CREATE TABLE [kp_archf_prd] (
    [kp_archf_prd_id] INT PRIMARY KEY,
    [archief_id] INT,
    [periode_id] INT
);

CREATE TABLE [archiefstuk] (
    [archiefstuk_id] INT PRIMARY KEY,
    [beschrijving] NVARCHAR(MAX),
    [heeft_nadere_toegang_id] INT,
    [inventarisnummer] NVARCHAR(20),
    [is_onderdeel_van_archief_id] INT,
    [omvang] NVARCHAR(40),
    [openbaarheidsbeperking] BIT,
    [trefwoorden] NVARCHAR(200),
    [uiterlijke_vorm] NVARCHAR(40),
    [valt_binnen_indeling_id] INT
);

CREATE TABLE [kp_archfstk_ordnngsschm] (
    [kp_archfstk_ordnngsschm_id] INT PRIMARY KEY,
    [archiefstuk_id] INT,
    [ordeningsschema_id] INT
);

CREATE TABLE [kp_archfstk_prd] (
    [kp_archfstk_prd_id] INT PRIMARY KEY,
    [archiefstuk_id] INT,
    [periode_id] INT
);

ALTER TABLE [kp_archfstk_prd] ADD CONSTRAINT fk_kp_archfstk_prd_1 FOREIGN KEY ([archiefstuk_id]) REFERENCES [archiefstuk] ([archiefstuk_id]);
-- archiefstuk (many-to-many junction, Connector_ID: 12103)

ALTER TABLE [kp_archfstk_prd] ADD CONSTRAINT fk_kp_archfstk_prd_2 FOREIGN KEY ([periode_id]) REFERENCES [periode] ([periode_id]);
-- periode (many-to-many junction, Connector_ID: 12103)

ALTER TABLE [kp_archfstk_ordnngsschm] ADD CONSTRAINT fk_kp_archfstk_ordnngsschm_1 FOREIGN KEY ([archiefstuk_id]) REFERENCES [archiefstuk] ([archiefstuk_id]);
-- archiefstuk (many-to-many junction, Connector_ID: 12105)

ALTER TABLE [kp_archfstk_ordnngsschm] ADD CONSTRAINT fk_kp_archfstk_ordnngsschm_2 FOREIGN KEY ([ordeningsschema_id]) REFERENCES [ordeningsschema] ([ordeningsschema_id]);
-- ordeningsschema (many-to-many junction, Connector_ID: 12105)

ALTER TABLE [kp_archf_prd] ADD CONSTRAINT fk_kp_archf_prd_1 FOREIGN KEY ([archief_id]) REFERENCES [archief] ([archief_id]);
-- archief (many-to-many junction, Connector_ID: 12113)

ALTER TABLE [kp_archf_prd] ADD CONSTRAINT fk_kp_archf_prd_2 FOREIGN KEY ([periode_id]) REFERENCES [periode] ([periode_id]);
-- periode (many-to-many junction, Connector_ID: 12113)

ALTER TABLE [kp_archf_archfctgr] ADD CONSTRAINT fk_kp_archf_archfctgr_1 FOREIGN KEY ([archief_id]) REFERENCES [archief] ([archief_id]);
-- archief (many-to-many junction, Connector_ID: 12115)

ALTER TABLE [kp_archf_archfctgr] ADD CONSTRAINT fk_kp_archf_archfctgr_2 FOREIGN KEY ([archiefcategorie_id]) REFERENCES [archiefcategorie] ([archiefcategorie_id]);
-- archiefcategorie (many-to-many junction, Connector_ID: 12115)

ALTER TABLE [index] ADD CONSTRAINT fk_index_wordt_beschreven FOREIGN KEY ([wordt_beschreven_nadere_toegang_id]) REFERENCES [nadere_toegang] ([nadere_toegang_id]);
-- wordt_beschreven (1 to 1..*, Connector_ID: 12096)

ALTER TABLE [indeling] ADD CONSTRAINT fk_indeling_valt_binnen FOREIGN KEY ([valt_binnen_indeling_id]) REFERENCES [indeling] ([indeling_id]);
-- valt_binnen (1 to 0..*, Connector_ID: 12097)

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_valt_binnen FOREIGN KEY ([valt_binnen_indeling_id]) REFERENCES [indeling] ([indeling_id]);
-- valt_binnen (0..1 to 0..*, Connector_ID: 12102)

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_heeft FOREIGN KEY ([heeft_nadere_toegang_id]) REFERENCES [nadere_toegang] ([nadere_toegang_id]);
-- heeft (1 to 0..1, Connector_ID: 12104)

ALTER TABLE [indeling] ADD CONSTRAINT fk_indeling_hoort_bij FOREIGN KEY ([hoort_bij_archief_id]) REFERENCES [archief] ([archief_id]);
-- hoort_bij (0..* to 1, Connector_ID: 12111)

ALTER TABLE [archiefstuk] ADD CONSTRAINT fk_archiefstuk_is_onderdeel_van FOREIGN KEY ([is_onderdeel_van_archief_id]) REFERENCES [archief] ([archief_id]);
-- is_onderdeel_van (0..* to 1, Connector_ID: 12112)

ALTER TABLE [archief] ADD CONSTRAINT fk_archief_heeft FOREIGN KEY ([heeft_rechthebbende_id]) REFERENCES [rechthebbende] ([rechthebbende_id]);
-- heeft (0..* to 0..1, Connector_ID: 12114)

