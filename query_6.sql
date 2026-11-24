DELETE FROM warehouses_no_september
WHERE warehouse_id IN (
    SELECT warehouse_id
    FROM warehouses
    WHERE manager IS NULL OR TRIM(manager) = ''
);