#!/bin/bash

set -euo pipefail

# Configuration
MYSQLDUMP="/c/Program Files/MySQL/MySQL Server 8.0/bin/mysqldump.exe"
DB_NAME="shop_db"
BACKUP_DIR="$(cd "$(dirname "$0")" && pwd)/backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_${DATE}.sql.gz"

# Creation du dossier
mkdir -p "$BACKUP_DIR"

# Sauvegarde automatique
if "$MYSQLDUMP" --login-path=lab8 --single-transaction --no-tablespaces --databases "$DB_NAME" | gzip > "$BACKUP_FILE"; then

    echo "Sauvegarde reussie : $BACKUP_FILE"

else

    rm -f "$BACKUP_FILE"
    echo "Echec de la sauvegarde" >&2
    exit 1

fi

