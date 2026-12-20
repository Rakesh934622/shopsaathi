#!/usr/bin/env bash
set -euo pipefail

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="./backups"
mkdir -p "${BACKUP_DIR}"

docker compose exec -T postgres pg_dump -U "${POSTGRES_USER:-shopsaathi}" "${POSTGRES_DB:-shopsaathi}" \
  > "${BACKUP_DIR}/shopsaathi_${TIMESTAMP}.sql"

echo "Backup written to ${BACKUP_DIR}/shopsaathi_${TIMESTAMP}.sql"
