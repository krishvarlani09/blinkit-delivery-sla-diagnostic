TASK 4-

 WITH cell_summary AS (
    SELECT
        a.city,
        a.cluster,
        c.band,
        a.cluster || ' - ' || c.band AS cell_label,
        COUNT(b.delivery_minutes) AS delivered_orders,
        SUM(b.within_sla) AS within_sla_orders,
        ROUND(SUM(b.within_sla) * 100.0 /
        COUNT(b.delivery_minutes), 2) AS compliance_pct,
        ROUND(AVG(b.delivery_minutes), 2) AS avg_minutes
    FROM orders b
    JOIN dark_stores a ON b.store_id = a.store_id
    JOIN hour_bands c ON STRFTIME('%H', b.order_ts) = c.hour_text
    WHERE b.status = 'Delivered'
    GROUP BY a.city, a.cluster, c.band
    HAVING COUNT(b.delivery_minutes) >= 150
)
SELECT *,
    RANK() OVER (PARTITION BY city ORDER BY compliance_pct) AS rank_in_city,
    RANK() OVER (ORDER BY compliance_pct) AS rank_overall
FROM cell_summary
ORDER BY rank_overall;