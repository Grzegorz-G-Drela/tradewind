CREATE TABLE vessel_type_categories (
    tens int PRIMARY KEY,
    category varchar(30) NOT NULL
);

INSERT INTO vessel_type_categories VALUES
    ('0','Unknown'),
    ('1','Reserved'),
    ('2','Wing in ground'),
    ('3','Fishing/Towing/SpecOp'),
    ('4','High Speed Craft'),
    ('5','Port & Service Craft'),
    ('6','Passenger'),
    ('7','Cargo'),
    ('8','Tanker'),
    ('9','Other')
;

