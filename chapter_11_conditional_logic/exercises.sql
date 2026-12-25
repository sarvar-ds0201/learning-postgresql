--Упражнение 11.1
SELECT name,
  CASE 
    WHEN name IN ('English', 'Italian', 'French', 'German') 
	  THEN 'latin1'
	WHEN name IN ('Japanese', 'Mandarin')
	  THEN 'utf8'
	ELSE 'Unknown'
  END character_set
FROM language;

--Упражнение 11.2
SELECT 
  COUNT(CASE WHEN rating = 'G' THEN 1
  			 END) G,
  COUNT(CASE WHEN rating = 'PG' THEN 1
  			 END) PG,
  COUNT(CASE WHEN rating = 'PG-13' THEN 1
  			 END) PG_13,
  COUNT(CASE WHEN rating = 'R' THEN 1
  			 END) R,
  COUNT(CASE WHEN rating = 'NC-17' THEN 1
  			 END) NC_17
FROM film;
