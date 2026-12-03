-- Part B - Task 2:
-- A. WHERE: Stores located in Mumbai
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';

-- Result: [7 stores appeared]


-- B. DISTINCT: List of unique clusters
SELECT DISTINCT cluster
FROM dark_stores;

-- Result: [6 clusters appeared]


-- C. LIKE with %: Store names starting with Powai
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';

-- Result: [3 stores name appeared in which one is not live yet]


-- D. ORDER BY + LIMIT: Five slowest delivered orders
SELECT *
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

-- Result: [5 order_id appeared - 616,762,2565,3337 and 602]


-- E. BETWEEN: Delivered orders taking 11 to 15 minutes inclusive
SELECT *
FROM orders
WHERE status = 'Delivered'
  AND delivery_minutes BETWEEN 11 AND 15;

-- Result: [Total 1079 orders appeared]


-- F. IS NULL: Orders with no delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;

-- Result: [Total 384 orders appeared]


-- G. Alias: Calculate minutes over the 10-minute SLA for delivered orders
SELECT order_id,
       delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';

-- Result: [It returns total 5616 orders with some negative and positive values]
