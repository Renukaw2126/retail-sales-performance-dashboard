SELECT COUNT(*)
FROM retail_clean;

SELECT order_no,
COUNT(*) AS duplicate_count
FROM retail_clean
GROUP BY order_no
HAVING COUNT(*) > 1;

SELECT order_no, COUNT(*)
FROM retail_clean
GROUP BY order_no
HAVING COUNT(DISTINCT customer_name) > 1;

SELECT r.*
FROM retail_clean r
JOIN (
    SELECT order_no
    FROM retail_clean
    GROUP BY order_no
    HAVING COUNT(DISTINCT customer_name) > 1
) x
ON r.order_no = x.order_no
ORDER BY r.order_no
LIMIT 5000;

SHOW TABLES;

DESC retail_conflicts;

SELECT * FROM retail_conflicts LIMIT 10;