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
SELECT
    s.first_name,
    s.last_name,
    a.address,
    c.city,
    co.country
FROM staff s
LEFT JOIN address a ON a.address_id = s.address_id
LEFT JOIN city c ON c.city_id = a.city_id
LEFT JOIN country co ON co.country_id = c.country_id;

-- b) Vilken affär jobbar personalen på?
SELECT
    s.first_name,
    s.last_name,
    st.store_id
FROM staff s
LEFT JOIN store st ON st.store_id = s.store_id;

-- 3. Kunder som betalar mest
SELECT
    c.first_name,
    c.last_name,
    ROUND(SUM(p.amount), 2) AS total_amount
FROM customer c
LEFT JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.first_name, c.last_name
ORDER BY total_amount DESC
LIMIT 5;

-- 4. Vilka städer gillar vilka genrer? (Top 3 genrer per stad)
SELECT
    ci.city AS city,
    c.name AS genre,
    COUNT(r.rental_id) AS total_rentals,
    
    /*
    With RANK(), tied rankings stay the same, next spot takes rows into account.
    E.g. Three tied number 1 spots followed by the next in line would get rank 4, not 2.
    DENSE_RANK() can be used instead for next in line entries to follow a regular order after tied spots, e.g. 1, 1, 2, ...
    */
    RANK() OVER ( 
        PARTITION BY city
        ORDER BY total_rentals DESC
    ) AS ranking
FROM rental r

-- Genre
LEFT JOIN inventory i ON i.inventory_id = r.inventory_id
LEFT JOIN film f ON f.film_id = i.film_id
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id

-- City
LEFT JOIN customer cu ON cu.customer_id = r.customer_id
LEFT JOIN address a ON a.address_id = cu.address_id
LEFT JOIN city ci ON ci.city_id = a.city_id

GROUP BY city, genre
QUALIFY ranking <= 3 -- Use QUALIFY instead of WHERE for window functions, e.g. RANK() due to execution order
ORDER BY city, ranking ASC;