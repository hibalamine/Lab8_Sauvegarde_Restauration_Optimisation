USE shop_db;

-- 1. Verification de la configuration initiale
SHOW GLOBAL VARIABLES LIKE 'slow_query_log';
SHOW GLOBAL VARIABLES LIKE 'long_query_time';
SHOW GLOBAL VARIABLES LIKE 'slow_query_log_file';
SHOW GLOBAL VARIABLES LIKE 'log_output';

-- 2. Sauvegarde de la configuration initiale
SET @old_slow_log = @@GLOBAL.slow_query_log;
SET @old_query_time = @@SESSION.long_query_time;
SET @old_log_output = @@GLOBAL.log_output;

-- 3. Activation du Slow Query Log
SET GLOBAL log_output = 'TABLE';
SET GLOBAL slow_query_log = ON;

-- 4. Definition du seuil a 1 seconde
SET SESSION long_query_time = 1;

-- 5. Verification de la configuration
SHOW GLOBAL VARIABLES LIKE 'slow_query_log';
SHOW SESSION VARIABLES LIKE 'long_query_time';

-- 6. Simulation d'une requete lente
SELECT SLEEP(2);

-- 7. Analyse d'une requete
EXPLAIN
SELECT * FROM orders
WHERE total > 100
ORDER BY order_date DESC;

-- 8. Execution de la requete
SELECT * FROM orders
WHERE total > 100
ORDER BY order_date DESC;

-- 9. Consultation des requetes lentes
SELECT start_time, query_time, rows_examined, sql_text
FROM mysql.slow_log
ORDER BY start_time DESC
LIMIT 5;