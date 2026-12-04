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

Gör mer EDA själv
*/

--1. Hur många customers finns det? Lista några customers
SELECT 
    COUNT(DISTINCT (first_name, last_name))
FROM customer;

SELECT DISTINCT first_name, last_name
FROM customer LIMIT 5;

--2. Hur många staff finns det? Lista alla staff
SELECT COUNT(DISTINCT staff_id) FROM staff AS number_staff;
SELECT first_name, last_name FROM staff;

--3. Hur många affärer finns det? Lista alla affärer
SELECT 
    store.store_id, 
    address.address
FROM 
    store
    JOIN address
    ON store.address_id = address.address_id;

--4. Kika på barnfilmer som är billiga att hyra
SELECT * FROM film WHERE rating = 'G' AND rental_rate = 0.99;

--5. Hitta längsta filmer och kortaste filmer
SELECT
    title, description, release_year, length AS length_minutes
FROM film
WHERE
    length = (SELECT MAX(length) FROM film)
    OR length = (SELECT MIN(length) FROM film)
ORDER BY length DESC;

--6. Statistik på rental_rate -> minsta, medel, median, max
SELECT
    MIN(rental_rate) AS min_rental_rate,
    ROUND(AVG(rental_rate), 2) AS average_rental_rate,
    MEDIAN(rental_rate) AS median_rental_rate,
    MAX(rental_rate) AS max_rental_rate
FROM film;