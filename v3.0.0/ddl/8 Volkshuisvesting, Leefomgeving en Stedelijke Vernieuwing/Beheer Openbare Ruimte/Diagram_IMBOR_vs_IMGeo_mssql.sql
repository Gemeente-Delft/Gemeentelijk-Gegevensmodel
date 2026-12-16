CREATE TABLE [boom] (
    [boom_id] INT PRIMARY KEY,
    [beoogde_omloop_boom_regulier] NVARCHAR(255),
    [beoogde_omloop_boom_snelgroeiend] NVARCHAR(255),
    [beoogde_opkroonhoogte] NVARCHAR(255),
    [boombeleidsstatus] NVARCHAR(255),
    [boomgrootte] NVARCHAR(255),
    [boomhoogteklasse_eindbeeld] NVARCHAR(255),
    [boomkroondiameterklasse_eindbeeld] NVARCHAR(255),
    [boomkroontype] NVARCHAR(255),
    [boomkroonvolume_eindbeeld_bkv_stelpost] INT,
    [boomtype] NVARCHAR(255),
    [controlefrequentie_veiligheid] NVARCHAR(255),
    [controle_positie_boom] NVARCHAR(255),
    [groeiwijze] NVARCHAR(255),
    [kiemjaar_boom] INT,
    [omgevingsrisicoklasse_veiligheid] NVARCHAR(255),
    [onderstam] NVARCHAR(255),
    [specifiek_beheertype] NVARCHAR(255),
    [stabiliteitskluitdiameter_eindbeeld] NVARCHAR(255),
    [stedelijkheid_buurt] NVARCHAR(255),
    [veiligheidsklasse_boom] NVARCHAR(255),
    [vereiste_vrije_doorgang_boom] NVARCHAR(255),
    [vermeerderingsvorm_boom] NVARCHAR(255),
    [vrije_doorrijhoogte] NVARCHAR(255),
    [vrije_doorrijhoogte_primair] NVARCHAR(255),
    [vrije_doorrijhoogte_secundair] NVARCHAR(255),
    [vrije_takval_raw] NVARCHAR(255)
);

CREATE TABLE [inrichtingselement] (
    [inrichtingselement_id] INT PRIMARY KEY,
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

