#!/usr/bin/env bash
# S4-DBA-06: Restore template — TEST DATABASE ONLY.
# Never point this at production unless there is explicit approval
# and a verified rollback plan.

set -euo pipefail
: "${DATABASE_URL:?Set TEST DATABASE_URL in your environment first}"
: "${BACKUP_FILE:?Set BACKUP_FILE to the dump file}"

if [[ "${ALLOW_RESTORE:-}" != "YES_I_CHECKED_THE_TARGET" ]]; then
  echo "Refusing to restore. Set ALLOW_RESTORE=YES_I_CHECKED_THE_TARGET after verifying a TEST target."
  exit 1
fi

pg_restore \
  --clean \
  --if-exists \
  --no-owner \
  --no-acl \
  --dbname="$DATABASE_URL" \
  "$BACKUP_FILE"

echo "Restore command completed. Validate the restored test database."
