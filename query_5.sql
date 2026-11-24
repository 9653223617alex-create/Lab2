UPDATE warehouses_no_september
SET capacity = capacity * 3
WHERE warehouse_id % 2 = 0;