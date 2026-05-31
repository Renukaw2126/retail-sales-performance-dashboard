SELECT column_name
FROM information_schema.columns
WHERE table_name = 'retail_clean';

SELECT order_no, COUNT(*)
FROM retail_clean
GROUP BY order_no
HAVING COUNT(*) > 1;

CREATE VIEW vw_retail_sales AS
SELECT * 
FROM retail_clean;