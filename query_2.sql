SELECT *
FROM warehouses
WHERE address ILIKE '%Москва%'
  AND (manager IS NULL OR TRIM(manager) = '');