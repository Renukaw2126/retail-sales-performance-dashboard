USE retail_project;

SELECT * FROM retail LIMIT 10;

CREATE TABLE retail_raw AS 
SELECT * FROM retail;

CREATE TABLE retail_clean AS 
SELECT * FROM retail_raw;

SHOW TABLES;

DESC retail_clean;

SELECT column_name 
FROM information_schema.columns
WHERE table_schema = 'retail_project'
AND table_name = 'retail_clean'
AND column_name LIKE "% %";