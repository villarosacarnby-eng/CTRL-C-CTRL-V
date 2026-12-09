
#!/bin/bash

# S3-DBA-06: PostgreSQL Database Restore

set -euo pipefail

if [ -z "${DATABASE_URL:-}" ]; then
    echo "ERROR: Set DATABASE_URL first."
    exit 1
fi

if [ -z "${1:-}" ]; then
    echo "Usage: ./S3-DBA-06-restore.sh backup_file.dump"
    exit 1
fi

BACKUP_FILE="$1"

if [ ! -f "$BACKUP_FILE" ]; then
    echo "ERROR: Backup file not found."
    exit 1
fi

echo "WARNING: Restore may overwrite existing database objects."
read -r -p "Continue? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Restore cancelled."
    exit 0
fi

pg_restore \
    --dbname="$DATABASE_URL" \
    --no-owner \
    --no-acl \
    "$BACKUP_FILE"

echo "Restore process completed."
