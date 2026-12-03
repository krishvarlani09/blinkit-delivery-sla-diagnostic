
-- Part B - Task 2:

-- Query 1: Count rows in dark_stores
SELECT COUNT(*) FROM dark_stores;

-- Result: [13 stores appeared]


-- Query 2: Count rows in hour_bands
SELECT COUNT(*) FROM hour_bands;

-- Result: [17 hour-bands appeared]


-- Query 3: Count rows in orders
SELECT COUNT(*) FROM orders;

-- Result: [Total there are 6000 orders which have delivered and cancelled both values]


-- Query 4: Count orders by status
SELECT status, COUNT(*)
FROM orders
GROUP BY status;

-- Expected results:
-- Delivered: 5616
-- Cancelled: 384
