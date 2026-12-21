#!/bin/sh
# Cadangan database PostgreSQL (dijalankan di dalam kontainer db)
DATE=$(date +%Y%m%d_%H%M%S)
FILE="/backup/backup_$DATE.sql.gz"
echo ">>> $(date) - memulai pencadangan..."
if pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB" | gzip > "$FILE"; then
  echo "Berhasil: $FILE"
else
  echo "Gagal membuat cadangan!"
  exit 1
fi
