--Упражнение 7.1
SELECT SUBSTRING('Please find the substring in this string',
	17, 9) AS result_string;

--Упражнение 7.2
SELECT ABS(-25.76823) AS absolute_value,
	SIGN(-25.76823) AS number_sign,
	ROUND(-25.76823, 2) AS rounded_value;

--Упражнение 7.3
SELECT EXTRACT(MONTH FROM CURRENT_DATE) AS month_number;
