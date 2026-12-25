USE shop_db;

-- 1. Requete avant optimisation
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 2. Analyse avant optimisation
EXPLAIN
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 3. Creation d'un index composite couvrant
CREATE INDEX idx_orders_status_customer
ON orders(status, customer_id, total);

-- 4. Actualisation des statistiques
ANALYZE TABLE orders;

-- 5. Analyse apres optimisation
EXPLAIN
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 6. Analyse detaillee
EXPLAIN FORMAT=JSON
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 7. Verification des index
SHOW INDEX FROM orders;

-- 8. Verification des resultats
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;
