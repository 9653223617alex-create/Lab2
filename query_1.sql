SELECT warehouse_id
FROM warehouses w
WHERE NOT EXISTS (
    SELECT 1
    FROM placement p
    WHERE p.warehouse_id = w.warehouse_id
      AND EXTRACT(MONTH FROM p.shipment_date) = 9
      AND p.is_received = TRUE
);