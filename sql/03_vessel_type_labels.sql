SELECT c.category, COUNT(*)
FROM vessels v
LEFT JOIN vessel_type_categories c
    ON c.tens = NULLIF(v.vessel_type, '')::int / 10
GROUP BY c.category;