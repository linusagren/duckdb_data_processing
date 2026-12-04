FROM plants;

FROM plant_care;

-- LEFT JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plants p
LEFT JOIN plant_care pc ON pc.plant_id = p.plant_id;

-- RIGHT JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plants p
RIGHT JOIN plant_care pc ON pc.plant_id = p.plant_id;

-- INNER JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plants p
INNER JOIN plant_care pc ON pc.plant_id = p.plant_id;

-- JOIN = INNER JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plants p
JOIN plant_care pc ON pc.plant_id = p.plant_id;

-- FULL JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plants p
FULL JOIN plant_care pc ON pc.plant_id = p.plant_id;

-- CROSS JOIN
SELECT
    p.plant_id,
    p.plant_name,
    p.type,
    pc.water_schedule,
    pc.sunlight
FROM plant_care pc
CROSS JOIN plants p;