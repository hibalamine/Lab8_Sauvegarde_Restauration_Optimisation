USE shop_db;

-- 1. Verification de la structure normalisee
DESCRIBE customers;
DESCRIBE orders;

-- 2. Requete avec jointure avant denormalisation
SELECT o.id, c.name, o.total, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 3. Analyse avant denormalisation
EXPLAIN
SELECT o.id, c.name, o.total, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 4. Ajout d'une colonne redondante
ALTER TABLE orders
ADD COLUMN customer_name VARCHAR(100);

-- 5. Remplissage de la nouvelle colonne
UPDATE orders o
JOIN customers c ON o.customer_id = c.id
SET o.customer_name = c.name;

-- 6. Verification de la nouvelle structure
DESCRIBE orders;

-- 7. Requete sans jointure
SELECT id, customer_name, total, status
FROM orders;

-- 8. Analyse apres denormalisation
EXPLAIN
SELECT id, customer_name, total, status
FROM orders;

-- 9. Verification de la coherence des donnees
SELECT o.id, o.customer_name, c.name
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE NOT (o.customer_name <=> c.name);