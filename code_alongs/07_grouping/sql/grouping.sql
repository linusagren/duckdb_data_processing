SELECT
    food,
    SUM(number_searches) AS total_searches,
    COUNT(*)
FROM
    cleaned_food
GROUP BY
    food
ORDER BY
    total_searches DESC
LIMIT
    10;

-- Total searches by year
SELECT
    year,
    SUM(number_searches) AS total_searches
FROM
    cleaned_food
GROUP BY
    year
ORDER BY
    year;

-- Total searches by year
-- Filter out searches over 350k
SELECT
    food,
    year,
    SUM(number_searches) AS total_searches
FROM
    cleaned_food
GROUP BY
    food,
    year
HAVING
    food IN ('sushi', 'beer')
ORDER BY
    year,
    food;