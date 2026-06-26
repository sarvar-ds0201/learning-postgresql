-- Упражнение 3.1
SELECT a.actor_id, a.first_name, a.last_name
FROM actor as a
ORDER BY a.last_name, a.first_name;

-- Упражнение 3.2
SELECT a.actor_id, a.first_name, a.last_name
FROM actor as a
WHERE a.last_name = 'WILLIAMS' OR a.last_name = 'DAVIS';

-- Упражнение 3.3
SELECT  DISTINCT r.customer_id 
FROM rental AS r
WHERE r.rental_date::date = '2005-07-05';

-- Упражнение 3.4
SELECT c.email, r.return_date
FROM customer c
	INNER JOIN rental r
	ON c.customer_id = r.customer_id
WHERE r.rental_date::date = '2005-06-14'
ORDER BY r.return_date desc;
