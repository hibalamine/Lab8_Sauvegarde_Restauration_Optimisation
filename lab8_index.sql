USE shop_db;

-- 1. Verification des index existants
SHOW INDEX FROM orders;

-- 2. Analyse avant optimisation
EXPLAIN
SELECT * FROM orders
WHERE total > 100;

-- 3. Creation d'un index simple
CREATE INDEX idx_orders_total
ON orders(total);

-- 4. Analyse apres optimisation
EXPLAIN
SELECT * FROM orders
WHERE total > 100;

-- 5. Analyse avant index composite
EXPLAIN
SELECT * FROM orders
WHERE customer_id = 1
AND status = 'delivered';

-- 6. Creation d'un index composite
CREATE INDEX idx_orders_customer_status
ON orders(customer_id, status);

-- 7. Analyse apres index composite
EXPLAIN
SELECT * FROM orders
WHERE customer_id = 1
AND status = 'delivered';

-- 8. Verification des index
SHOW INDEX FROM orders;

-- 9. Actualisation des statistiques
ANALYZE TABLE orders;
