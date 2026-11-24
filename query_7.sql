SELECT warehouse_id, SUM(weight) AS total_weight_2008
FROM placement
WHERE EXTRACT(YEAR FROM shipment_date) = 2008
GROUP BY warehouse_id
ORDER BY warehouse_id;