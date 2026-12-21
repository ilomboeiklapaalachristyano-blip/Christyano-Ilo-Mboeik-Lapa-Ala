# Panduan Cadangan dan Pemulihan

## Docker Compose
Buat cadangan (hasil disimpan di folder `backup/`):
```
docker compose exec db sh /scripts/backup.sh
```
Pulihkan dari cadangan (ganti nama berkas):
```
gunzip -c backup/backup_TANGGAL_WAKTU.sql.gz | docker compose exec -T db psql -U maria_user -d maria_db
```

## Kubernetes
CronJob `db-backup` berjalan setiap hari pukul 02.00 (Asia/Makassar) dan
menyimpan hasil di PersistentVolumeClaim `backup-pvc`. Jalankan manual:
```
kubectl create job --from=cronjob/db-backup backup-manual -n mini-platform
kubectl logs job/backup-manual -n mini-platform
```
