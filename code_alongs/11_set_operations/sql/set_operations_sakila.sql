SELECT 
    first_name,
    last_name,
    'customer' AS type
FROM customer -- 599

UNION -- 798

SELECT
    first_name,
    last_name,
    'actor'
FROM actor; -- 200

SELECT 
    first_name,
    last_name,
    'customer' AS type
FROM customer -- 599

UNION ALL -- 799

SELECT
    first_name,
    last_name,
    'actor'
FROM actor; -- 200

-- Find what's in common for both actor and customer tables
SELECT 
    first_name,
    last_name,
FROM customer -- 599

INTERSECT

SELECT
    first_name,
    last_name,
FROM actor; -- 200

-- Investigate if JENNIFER DAVIS is in both tables
SELECT 
    first_name,
    last_name,
    'customer' AS type
FROM customer
WHERE first_name ILIKE 'J%' AND last_name ILIKE 'D%s'
UNION
SELECT 
    first_name,
    last_name,
    'actor' AS type
FROM actor
WHERE first_name ILIKE 'J%' AND last_name ILIKE 'D%s';