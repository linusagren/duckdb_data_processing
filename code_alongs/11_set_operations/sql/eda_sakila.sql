DESC;

FROM actor LIMIT 5;

-- Bridge table or junction table
FROM film_actor LIMIT 2;

FROM film LIMIT 2;

FROM film_category LIMIT 2;

FROM category LIMIT 6;

-- 16 categories
SELECT COUNT(*) FROM category;

-- 1000 films
SELECT 
    COUNT(*),
    COUNT(DISTINCT title)     
FROM film;

DESC TABLE film;

SELECT
    first_name,
    last_name
FROM customer
WHERE first_name ILIKE 'd%' AND last_name ILIKE 't%';

/*
More EDAs
Uppgift: Gör mer EDA
1. Hur många customers finns det? Lista några customers
2. Hur många staff finns det? Lista alla staff
3. Hur många affärer finns det? Lista alla affärer
4. Kika på barnfilmer som är billiga att hyra
5. Hitta längsta filmer och kortaste filmer
6. Statistik på rental_rate -> minsta, medel, median, max
Gör mer EDA själv