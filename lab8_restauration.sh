#!/bin/bash

set -e

MYSQL="/c/Program Files/MySQL/MySQL Server 8.0/bin/mysql.exe"

# Creation de la base de restauration
"$MYSQL" -u root -p -e "CREATE DATABASE IF NOT EXISTS shop_db_restore;"

# Restauration de la structure
"$MYSQL" -u root -p shop_db_restore < backups/shop_db_structure.sql

# Restauration des donnees
"$MYSQL" -u root -p shop_db_restore < backups/shop_db_data.sql
