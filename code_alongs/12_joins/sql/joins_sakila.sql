-- 1. Vilka skådisar har spelat i vilka filmer och vilka genrer?
SELECT 
    a.first_name,
    a.last_name,
    f.title,
    f.release_year,
    c.name
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
;

-- Frequency count
SELECT 
    c.name,
    COUNT(*) AS occurences
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name
ORDER BY occurences DESC;

-- 2. Personalen 
-- a) Vart bor dem? (Adress, stad och land)


-- b) Vilken affär jobbar personalen på?


-- 3. Kunder som betalar mest


-- 4. Vilka städer gillar vilka genrer?