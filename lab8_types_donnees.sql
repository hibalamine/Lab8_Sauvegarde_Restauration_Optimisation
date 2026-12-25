USE shop_db;

-- 1. Analyse des types de donnees existants
DESCRIBE customers;
DESCRIBE orders;

-- 2. Analyse detaillee des colonnes
SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE,
       IS_NULLABLE, COLUMN_KEY
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'shop_db'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- 3. Analyse de la longueur des noms
SELECT MAX(CHAR_LENGTH(name)) AS longueur_max_nom
FROM customers;

-- 4. Analyse des montants
SELECT MIN(total) AS montant_min,
       MAX(total) AS montant_max,
       AVG(total) AS montant_moyen
FROM orders;

-- 5. Analyse des statuts
SELECT DISTINCT status
FROM orders;

-- 6. Analyse des dates
SELECT MIN(order_date) AS premiere_commande,
       MAX(order_date) AS derniere_commande
FROM orders;

-- 7. Analyse de l'espace de stockage
SELECT TABLE_NAME,
       TABLE_ROWS,
       ROUND(DATA_LENGTH / 1024, 2) AS data_KB,
       ROUND(INDEX_LENGTH / 1024, 2) AS index_KB,
       ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024, 2)
       AS total_KB
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'shop_db';
