CREATE TABLE strooidag (
    strooidag_id INTEGER PRIMARY KEY,
    datum DATE,
    maximumtemperatuur DECIMAL(18,6),
    minimumtemperatuur DECIMAL(18,6),
    tijd_maximumtemperatuur TIME,
    tijd_minimumtemperatuur TIME
);

CREATE TABLE strooiroute (
    strooiroute_id INTEGER PRIMARY KEY,
    route GEOMETRY
);

CREATE TABLE strooiroute_uitvoering (
    strooiroute_uitvoering_id INTEGER PRIMARY KEY,
    gepland_einde TIMESTAMP,
    gepland_start TIMESTAMP,
    route GEOMETRY,
    uitvoering_op_strooidag_id INTEGER,
    volgens_strooiroute_id INTEGER,
    werkelijk_einde TIMESTAMP,
    werkelijke_start TIMESTAMP
);

ALTER TABLE strooiroute_uitvoering ADD CONSTRAINT fk_strooiroute_uitvoering_volgens FOREIGN KEY (volgens_strooiroute_id) REFERENCES strooiroute (strooiroute_id);
-- volgens (0..* to 1, Connector_ID: 12218)

ALTER TABLE strooiroute_uitvoering ADD CONSTRAINT fk_strooiroute_uitvoering_uitvoering_op FOREIGN KEY (uitvoering_op_strooidag_id) REFERENCES strooidag (strooidag_id);
-- uitvoering_op (0..* to 0..1, Connector_ID: 12219)

