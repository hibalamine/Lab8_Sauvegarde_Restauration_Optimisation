USE shop_db;

-- Verification du nombre de lignes
SELECT COUNT(*) AS nombre_clients FROM customers;

SELECT COUNT(*) AS nombre_commandes FROM orders;

-- Analyse d'une recherche par client
EXPLAIN
SELECT * FROM orders
WHERE customer_id = 1;

-- Analyse d'une recherche par montant
EXPLAIN
SELECT * FROM orders
WHERE total > 100;

-- Analyse d'une jointure
EXPLAIN
SELECT c.name, o.total, o.status
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Analyse du tri et du regroupement
EXPLAIN
SELECT customer_id, SUM(total) AS total_spent
FROM orders
WHERE status = 'delivered'
GROUP BY customer_id
ORDER BY total_spent DESC;

-- Analyse detaillee au format JSON
EXPLAIN FORMAT=JSON
SELECT * FROM orders
WHERE customer_id = 1;

-- Verification des index existants
SHOW INDEX FROM orders;
