#!/bin/bash

# Chemin de mysqldump sous Windows
MYSQLDUMP="/c/Program Files/MySQL/MySQL Server 8.0/bin/mysqldump.exe"

# Sauvegarde complete de shop_db
"$MYSQLDUMP" -u root -p --no-tablespaces --databases shop_db > backups/shop_db_backup.sql# Sauvegarde optimisee pour InnoDB
"$MYSQLDUMP" -u root -p \
    --single-transaction \
    --quick \
    --skip-lock-tables \
    --no-tablespaces \
    --databases shop_db \
    > backups/shop_db_optimized.sql
    # Sauvegarde de la table customers
"$MYSQLDUMP" -u root -p --no-tablespaces shop_db customers > backups/customers_backup.sql

# Sauvegarde de la table orders
"$MYSQLDUMP" -u root -p --no-tablespaces shop_db orders > backups/orders_backup.sql
# Sauvegarde compressee avec gzip
(
    set -o pipefail
    "$MYSQLDUMP" -u root -p --single-transaction --no-tablespaces --databases shop_db | gzip > backups/shop_db_backup.sql.gz
)
# Sauvegarde de la structure uniquement
"$MYSQLDUMP" -u root -p --no-tablespaces --no-data shop_db > backups/shop_db_structure.sql

# Sauvegarde des donnees uniquement
"$MYSQLDUMP" -u root -p --no-tablespaces --no-create-info shop_db > backups/shop_db_data.sql
