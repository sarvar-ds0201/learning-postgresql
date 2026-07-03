--Упражнение 6.1
-- A union B = {L,M,N,O,P,Q,R,S,T}
-- A union all B = {L,M,N,O,P,P,Q,R,S,T}
-- A intersect B = {P}
-- A except B = {L,M,N,O}

--Упражнение 6.2
SELECT a.first_name, a.last_name
FROM actor AS a
WHERE a.last_name LIKE 'L%'
UNION 
SELECT c.first_name, c.last_name
FROM customer AS c
WHERE c.last_name LIKE 'L%';

--Упражнение 6.3
SELECT a.first_name, a.last_name
FROM actor AS a
WHERE a.last_name LIKE 'L%'
UNION 
SELECT c.first_name, c.last_name
FROM customer AS c
WHERE c.last_name LIKE 'L%'
ORDER BY last_name;
