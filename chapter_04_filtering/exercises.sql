-- УПРАЖНЕНИЕ 4.1
-- Ответ: 101, 107

-- УПРАЖНЕНИЕ 4.2
-- Ответ: все от 108 до 120, кроме 109 и 114

-- УПРАЖНЕНИЕ 4.3
SELECT p.payment_id, p.amount, p.payment_date
FROM payment AS p
WHERE p.amount IN (1.98, 7.98) OR p.amount = 9.98

-- УПРАЖНЕНИЕ 4.4
SELECT c.last_name
FROM customer AS c
WHERE c.last_name LIKE '_A%W%'; 

