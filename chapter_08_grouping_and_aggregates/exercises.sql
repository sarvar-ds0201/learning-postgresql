--Упражнение 8.1
SELECT COUNT(*)
FROM payment;

--Упражнение 8.2
SELECT p.customer_id, COUNT(*), SUM(amount)
FROM payment AS p
GROUP BY p.customer_id;

--Упражненин 8.3
SELECT p.customer_id, COUNT(*), SUM(amount)
FROM payment AS p
GROUP BY p.customer_id
HAVING COUNT(*) >= 40;
