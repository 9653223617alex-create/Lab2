ALTER TABLE warehouses ALTER COLUMN manager DROP NOT NULL;

INSERT INTO warehouses (capacity, address, manager) VALUES
(4000, 'г. Москва, ул. Тверская, д. 10', NULL),
(2200, 'г. Москва, Ленинский проспект, д. 50', NULL);

INSERT INTO placement (warehouse_id, product_code, packages_count, shipment_date, weight, is_received) VALUES
(1, 2001, 20, '2008-05-15', 500.00, TRUE),
(2, 2002, 35, '2008-08-20', 850.50, TRUE),
(3, 2003, 15, '2026-09-10', 300.00, TRUE);