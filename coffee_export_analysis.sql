select * from coffee_exports_practice limit 5;
select * from suppliers_practice limit 5;

SELECT
    suppliers_practice.supplier_name,
    SUM(coffee_exports_practice.quantity_kg) AS total_quantity_exported,
    SUM(coffee_exports_practice.gross_profit) AS total_gross_profit
FROM coffee_exports_practice
INNER JOIN suppliers_practice
    ON coffee_exports_practice.lot_id = suppliers_practice.lot_id
GROUP BY suppliers_practice.supplier_name
ORDER BY total_gross_profit DESC;

SELECT
    s.supplier_name,
    SUM(c.quantity_kg) AS total_quantity_exported,
    SUM(c.gross_profit) AS total_gross_profit,
    SUM(c.gross_profit) / NULLIF(SUM(c.quantity_kg), 0)
        AS gross_profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
GROUP BY s.supplier_name
ORDER BY gross_profit_per_kg DESC;

SELECT
    s.supplier_name,
    c.grade,
    SUM(c.quantity_kg) AS total_quantity,
    SUM(c.gross_profit) AS total_gross_profit,
    ROUND(
        SUM(c.gross_profit) / NULLIF(SUM(c.quantity_kg), 0),
        2
    ) AS profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
GROUP BY
    s.supplier_name,
    c.grade
ORDER BY
    s.supplier_name,
    profit_per_kg DESC;

SELECT
    s.supplier_name,
    c.grade,
    SUM(c.quantity_kg) AS total_quantity,
    SUM(c.gross_profit) AS total_gross_profit,
    ROUND(
        SUM(c.gross_profit)::numeric /
        NULLIF(SUM(c.quantity_kg), 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
GROUP BY
    s.supplier_name,
    c.grade
ORDER BY
    s.supplier_name,
    profit_per_kg DESC;

SELECT
    grade,
    COUNT(*) AS total_lots,
    SUM(quantity_kg) AS total_quantity,
    SUM(gross_profit) AS total_gross_profit,
    ROUND(
        SUM(gross_profit)::numeric /
        NULLIF(SUM(quantity_kg), 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice
GROUP BY grade
ORDER BY profit_per_kg DESC;

SELECT
    c.lot_id,
    c.region,
    c.grade,
    c.quantity_kg,
    c.gross_profit,
    ROUND(
        c.gross_profit::numeric /
        NULLIF(c.quantity_kg, 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
WHERE s.supplier_name = 'Sunrise Farmers Group'
ORDER BY profit_per_kg ASC;

SELECT
    COUNT(*) AS total_lots,
    SUM(quantity_kg) AS total_quantity,
    SUM(gross_profit) AS total_gross_profit,
    ROUND(
        SUM(gross_profit)::numeric /
        NULLIF(SUM(quantity_kg), 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice;

SELECT
    c.lot_id,
    c.quantity_kg,
    c.gross_profit
FROM coffee_exports_practice AS c
LEFT JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
WHERE s.lot_id IS NULL;

SELECT
    COUNT(*) AS total_supplier_records,
    COUNT(DISTINCT lot_id) AS unique_lots,
    COUNT(DISTINCT supplier_name) AS unique_suppliers
FROM suppliers_practice;


SELECT *
FROM suppliers_practice
LIMIT 15;

SELECT *
FROM suppliers_practice
ORDER BY lot_id;

TRUNCATE TABLE suppliers_practice;

SELECT
    COUNT(*) AS unmatched_lots
FROM coffee_exports_practice AS c
LEFT JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
WHERE s.lot_id IS NULL;

SELECT
    s.supplier_name,
    COUNT(c.lot_id) AS total_lots,
    SUM(c.quantity_kg) AS total_quantity,
    SUM(c.gross_profit) AS total_gross_profit,
    ROUND(
        SUM(c.gross_profit)::numeric /
        NULLIF(SUM(c.quantity_kg), 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
GROUP BY s.supplier_name
ORDER BY profit_per_kg DESC;

SELECT
    s.supplier_name,
    c.grade,
    COUNT(c.lot_id) AS total_lots,
    SUM(c.quantity_kg) AS total_quantity,
    SUM(c.gross_profit) AS total_gross_profit,
    ROUND(
        SUM(c.gross_profit)::numeric /
        NULLIF(SUM(c.quantity_kg), 0)::numeric,
        2
    ) AS profit_per_kg
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
GROUP BY
    s.supplier_name,
    c.grade
ORDER BY
    s.supplier_name,
    profit_per_kg DESC;

SELECT
    grade,
    SUM(quantity_kg) AS total_quantity,
    SUM(gross_profit) AS total_gross_profit,
    ROUND(
        SUM(gross_profit)::numeric /
        NULLIF(SUM(quantity_kg), 0)::numeric,
        2
    ) AS current_profit_per_kg
FROM coffee_exports_practice
WHERE grade = 'C'
GROUP BY grade;

SELECT
    s.supplier_name,
    c.grade,
    COUNT(*) AS total_lots,
    SUM(c.quantity_kg) AS total_quantity,
    ROUND(
        SUM(c.quantity_kg)::numeric /
        COUNT(*),
        2
    ) AS average_quantity_per_lot
FROM coffee_exports_practice AS c
INNER JOIN suppliers_practice AS s
    ON c.lot_id = s.lot_id
WHERE c.grade IN ('AA', 'AB')
GROUP BY
    s.supplier_name,
    c.grade
ORDER BY
    c.grade,
    total_quantity DESC;