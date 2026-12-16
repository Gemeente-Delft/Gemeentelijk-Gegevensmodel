CREATE TABLE rechtspersoon (
    rechtspersoon_id INTEGER PRIMARY KEY,
    adres_binnenland VARCHAR(255),
    adres_buitenland VARCHAR(149),
    adres_correspondentie VARCHAR(100),
    emailadres VARCHAR(80),
    faxnummer VARCHAR(20),
    identificatie VARCHAR(17),
    kvk_nummer VARCHAR(20),
    naam VARCHAR(200),
    rechtsvorm VARCHAR(100),
    rekeningnummer VARCHAR(34),
    telefoonnummer VARCHAR(20)
);

CREATE TABLE eigenaar (
    rechtspersoon_id INTEGER PRIMARY KEY
);

CREATE TABLE huurder (
    rechtspersoon_id INTEGER PRIMARY KEY
);

CREATE TABLE leverancier (
    rechtspersoon_id INTEGER PRIMARY KEY,
    naam VARCHAR(200),
    nummer VARCHAR(40)
);

CREATE TABLE pachter (
    rechtspersoon_id INTEGER PRIMARY KEY
);

ALTER TABLE eigenaar ADD CONSTRAINT fk_eigenaar_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE huurder ADD CONSTRAINT fk_huurder_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE pachter ADD CONSTRAINT fk_pachter_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

ALTER TABLE leverancier ADD CONSTRAINT fk_leverancier_gen_rechtspersoon FOREIGN KEY (rechtspersoon_id) REFERENCES rechtspersoon (rechtspersoon_id);
-- Generalization to rechtspersoon

