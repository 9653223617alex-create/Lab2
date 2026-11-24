INSERT INTO warehouses_no_september (warehouse_id, address, capacity)
SELECT warehouse_id, address, capacity
FROM warehouses
WHERE address NOT ILIKE '%Москва%';