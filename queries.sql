-- Подготовка данных (вакантные заведующие и записи за 2008 год и сентябрь)
ALTER TABLE warehouses ALTER COLUMN manager DROP NOT NULL;

INSERT INTO warehouses (capacity, address, manager) VALUES
(4000, 'г. Москва, ул. Тверская, д. 10', NULL),
(2200, 'г. Москва, Ленинский проспект, д. 50', NULL);

INSERT INTO placement (warehouse_id, product_code, packages_count, shipment_date, weight, is_received) VALUES
(1, 2001, 20, '2008-05-15', 500.00, TRUE),
(2, 2002, 35, '2008-08-20', 850.50, TRUE),
(3, 2003, 15, '2026-09-10', 300.00, TRUE);

-- Запрос 1. Номера складов, которые не получали товар в сентябре
SELECT warehouse_id
FROM warehouses w
WHERE NOT EXISTS (
    SELECT 1
    FROM placement p
    WHERE p.warehouse_id = w.warehouse_id
      AND EXTRACT(MONTH FROM p.shipment_date) = 9
      AND p.is_received = TRUE
);

-- Запрос 2. Склады в Москве с вакантной должностью заведующего
SELECT *
FROM warehouses
WHERE address ILIKE '%Москва%'
  AND (manager IS NULL OR TRIM(manager) = '');

-- Запрос 3. Создать таблицу с данными 1 запроса, адресами и вместимостью
SELECT w.warehouse_id, w.address, w.capacity
INTO warehouses_no_september
FROM warehouses w
WHERE NOT EXISTS (
    SELECT 1
    FROM placement p
    WHERE p.warehouse_id = w.warehouse_id
      AND EXTRACT(MONTH FROM p.shipment_date) = 9
      AND p.is_received = TRUE
);

-- Запрос 4. Добавить склады не в Москве
INSERT INTO warehouses_no_september (warehouse_id, address, capacity)
SELECT warehouse_id, address, capacity
FROM warehouses
WHERE address NOT ILIKE '%Москва%';

-- Запрос 5. Увеличить вместимость в 3 раза для чётных номеров складов
UPDATE warehouses_no_september
SET capacity = capacity * 3
WHERE warehouse_id % 2 = 0;

-- Запрос 6. Удалить записи для складов без заведующего
DELETE FROM warehouses_no_september
WHERE warehouse_id IN (
    SELECT warehouse_id
    FROM warehouses
    WHERE manager IS NULL OR TRIM(manager) = ''
);

-- Запрос 7. Суммарный вес товара по каждому складу за 2008 год
SELECT warehouse_id, SUM(weight) AS total_weight_2008
FROM placement
WHERE EXTRACT(YEAR FROM shipment_date) = 2008
GROUP BY warehouse_id
ORDER BY warehouse_id;
