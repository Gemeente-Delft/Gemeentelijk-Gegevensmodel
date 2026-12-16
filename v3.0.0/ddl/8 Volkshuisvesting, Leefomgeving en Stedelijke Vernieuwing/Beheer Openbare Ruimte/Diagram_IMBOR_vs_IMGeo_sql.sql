CREATE TABLE `boom` (
    `boom_id` INT PRIMARY KEY,
    `beoogde_omloop_boom_regulier` VARCHAR(255),
    `beoogde_omloop_boom_snelgroeiend` VARCHAR(255),
    `beoogde_opkroonhoogte` VARCHAR(255),
    `boombeleidsstatus` VARCHAR(255),
    `boomgrootte` VARCHAR(255),
    `boomhoogteklasse_eindbeeld` VARCHAR(255),
    `boomkroondiameterklasse_eindbeeld` VARCHAR(255),
    `boomkroontype` VARCHAR(255),
    `boomkroonvolume_eindbeeld_bkv_stelpost` INT,
    `boomtype` VARCHAR(255),
    `controlefrequentie_veiligheid` VARCHAR(255),
    `controle_positie_boom` VARCHAR(255),
    `groeiwijze` VARCHAR(255),
    `kiemjaar_boom` INT,
    `omgevingsrisicoklasse_veiligheid` VARCHAR(255),
    `onderstam` VARCHAR(255),
    `specifiek_beheertype` VARCHAR(255),
    `stabiliteitskluitdiameter_eindbeeld` VARCHAR(255),
    `stedelijkheid_buurt` VARCHAR(255),
    `veiligheidsklasse_boom` VARCHAR(255),
    `vereiste_vrije_doorgang_boom` VARCHAR(255),
    `vermeerderingsvorm_boom` VARCHAR(255),
    `vrije_doorrijhoogte` VARCHAR(255),
    `vrije_doorrijhoogte_primair` VARCHAR(255),
    `vrije_doorrijhoogte_secundair` VARCHAR(255),
    `vrije_takval_raw` VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE `inrichtingselement` (
    `inrichtingselement_id` INT PRIMARY KEY,
    `datum_begin_geldigheid_inrichtingselement` DATE,
    `datum_einde_geldigheid_inrichtingselement` DATE,
    `geometrie_inrichtingselement` GEOMETRY,
    `identificatie_inrichtingselement` VARCHAR(255),
    `lod0_geometrie_inrichtingselement` GEOMETRY,
    `plus_type_inrichtingselement` VARCHAR(255),
    `relatieve_hoogteligging_inrichtingselement` INT,
    `status_inrichtingselement` VARCHAR(255),
    `type_inrichtingselement` VARCHAR(255)
) ENGINE=InnoDB;

