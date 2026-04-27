USE sakila;

-- 1
SELECT 
	s.staff_id,
    s.first_name,
    s.last_name,
    SUM(p.amount) AS ingresos,
    
ROUND(
	SUM(p.amount) / (
		SELECT SUM(amount) FROM payment
    ) * 100,
2) AS porcentaje_participación

FROM staff AS s
JOIN payment AS p
	ON s.staff_id = p.staff_id
    
GROUP BY
	s.staff_id, s.first_name, s.last_name
    
ORDER BY ingresos DESC;

-- 2

SELECT
	title,
    length
FROM film

WHERE length > (
	SELECT AVG(length)
    FROM film
);

-- 3 

SELECT
	c.first_name,
    c.last_name,
    p.amount
    
FROM customer AS c
JOIN payment AS p
	ON c.customer_id = p.customer_id

WHERE p.amount > (
	SELECT AVG(amount)
    FROM payment
);

-- 4

SELECT
	c.first_name,
    c.last_name,
    p.amount
    
FROM customer AS c
JOIN payment AS p
	ON c.customer_id = p.customer_id

WHERE p.amount = (
	SELECT MAX(amount)
    FROM payment
);

-- 5 

SELECT
	title,
    length
FROM film

WHERE length = (
	SELECT MIN(length)
    FROM film
);











