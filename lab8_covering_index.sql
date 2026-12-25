USE shop_db;

-- 1. Analyse avant optimisation
EXPLAIN
SELECT total, order_date
FROM orders
WHERE total > 100;

-- 2. Creation d'un index couvrant
CREATE INDEX idx_orders_total_date
ON orders(total, order_date);

-- 3. Actualisation des statistiques
ANALYZE TABLE orders;

-- 4. Analyse apres optimisation
EXPLAIN
SELECT total, order_date
FROM orders
WHERE total > 100;

-- 5. Analyse detaillee
EXPLAIN FORMAT=JSON
SELECT total, order_date
FROM orders
WHERE total > 100;

-- 6. Verification des resultats
SELECT total, order_date
FROM orders
WHERE total > 100;

-- 7. Verification des index
SHOW INDEX FROM orders;
