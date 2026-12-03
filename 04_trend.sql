Task 5 -
A.
SELECT order_date, COUNT(delivery_minutes) as delivered_orders,
round(sum(within_sla) * 100.0 / count(delivery_minutes),2)as compliance_pct
from orders group by order_date order by order_date ASC;



B.
SELECT 'First 7 days' as Period,
round(sum(within_sla) * 100.0 / count(delivery_minutes),2)as compliance_pct
from orders
where (order_date BETWEEN '2026-10-05' and '2026-10-11')

UNION ALL

SELECT 'Last 7 days' as Period,
round(sum(within_sla) * 100.0 / count(delivery_minutes),2)as compliance_pct
from orders
where (order_date BETWEEN '2026-10-26' and '2026-11-01');