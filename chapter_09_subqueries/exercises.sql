--Упражнение 9.1
SELECT film_id, title
FROM film
WHERE film_id IN (
    SELECT film_id
    FROM film_category
    WHERE category_id = (
        SELECT category_id
        FROM category
        WHERE name = 'Action'
    )
);

--Упражнение 9.2
SELECT film_id, title
FROM film f
WHERE EXISTS
	(SELECT 1 
	FROM film_category fc 
	INNER JOIN category c ON fc.category_id = c.category_id
	WHERE c.name = 'Action'
		AND fc.film_Id = f.film_Id);

--Упражнение 9.3
SELECT act_roles.actor_id, actor_levels.level
FROM 
	(SELECT actor_id, COUNT(*) num_roles
	FROM film_actor
	GROUP BY actor_id
	) act_roles
INNER JOIN 
	(SELECT 'Hollywood Star' level, 30 min_roles, 99999 max_roles
	UNION ALL
	SELECT 'Prolific Actor' level, 20 min_roles, 29 max_roles
	UNION ALL
	SELECT 'Newcomer' level, 1 min_roles, 19 max_roles
	) actor_levels
	ON act_roles.num_roles BETWEEN actor_levels.min_roles AND actor_levels.max_roles;
