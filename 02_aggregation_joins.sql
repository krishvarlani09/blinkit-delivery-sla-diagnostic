TASK 3-
A.

SELECT ROUND(sum(within_sla) * 100.0 / count(delivery_minutes),2)
    AS overall_compliance FROM orders;

SELECT round(count (*) * 100.0 / (SELECT count(delivery_minutes)FROM orders),2)
	AS exclusive_compliance FROM orders
	WHERE delivery_minutes < 10;

B.

SELECT a.city,round(sum(b.within_sla) * 100.0 / count(b.delivery_minutes),2)
	AS city_compliance FROM orders b
	INNER JOIN dark_stores a
	ON a.store_id = b.store_id
	GROUP BY a.city
	ORDER BY city_compliance DESC;

SELECT a.cluster,round(sum(b.within_sla) * 100.0 / count(b.delivery_minutes),2)
	AS cluster_compliance FROM orders b
	INNER JOIN dark_stores a
	ON a.store_id = b.store_id
	GROUP BY a.cluster
	ORDER BY cluster_compliance ASC;
C.

SELECT a.band, ROUND(sum(b.within_sla) * 100.0 / count(b.delivery_minutes),2)
 as band_compliance from orders b
 inner join hour_bands a
 on strftime('%H' , b.order_ts) = a.hour_text
 GROUP by a.band
 order by band_compliance asc;


D.

SELECT category, ROUND(sum(within_sla) * 100.0 / count(delivery_minutes),2)
 as category_compliance from orders
 GROUP by category
 HAVING COUNT (delivery_minutes) >1000
 order by category_compliance ASC;

E.

 select a.store_name ,COUNT(b.order_id) as orders_handled
 from dark_stores a left join orders b
 on a.store_id = b.store_id 
 group by a.store_name,a.store_id
order by orders_handled ASC;