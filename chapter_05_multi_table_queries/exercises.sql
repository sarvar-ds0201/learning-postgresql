--Упражнение 5.1
SELECT c.first_name, c.last_name, a.address, ct.city
FROM customer AS c
	INNER JOIN address AS a
	ON c.address_id = a.address_id
	INNER JOIN city ct
	ON a.city_id = ct.city_id
WHERE a.district = 'California';

--Упражнение 5.2
SELECT f.title
FROM film AS f
	INNER JOIN film_actor AS fa
	ON f.film_id = fa.film_id
	INNER JOIN actor a
	ON fa.actor_id = a.actor_id
WHERE a.first_name = 'JOHN';

--Упражнение 5.3
SELECT a1.address addr1, a2.address addr2, a1.city_id
FROM address a1
	INNER JOIN address a2
	ON a1.city_id = a2.city_id
  	AND a1.address_id != a2.address_id;
