# Mini Platform Catatan - UAS Teknologi Platform

Nama: CHRISTYANO LAPA ALA | NIM: 26110034 | Sistem Informasi | Kelas B

Aplikasi web sederhana (Nginx + PHP-FPM + PostgreSQL) yang dijalankan dengan
Docker Compose (lokal) dan Kubernetes (Docker Desktop).

## Struktur
```
MariaTrifenaDewiRohiRiwu/
|-- app/ (health.html, index.html, tampilkan.php)
|-- backup/
|-- db/ (init-db.sql)
|-- k8s/ (00 sampai 06)
|-- nginx/ (default.conf)
|-- scripts/ (backup.sh)
|-- secrets/ (db_password.txt)
|-- .gitignore
|-- BACKUP-GUIDE.md
|-- docker-compose.yml
|-- Dockerfile.php
|-- RBAC.md
`-- README.md
```

## Docker Compose (jalankan dari folder utama)
```
docker compose up -d --build
docker compose ps
# buka http://localhost:8080 lalu klik "Lihat Data dari Database"
docker compose logs db
docker compose logs web
docker compose logs php
docker compose down
```

## Kubernetes (jalankan dari folder k8s)
```
kubectl apply -f 00-namespace.yaml
kubectl get namespaces
kubectl apply -f 01-secrets.yaml
kubectl get secret -n mini-platform
kubectl apply -f 02-db-deployment.yaml
kubectl apply -f 03-web-deployment.yaml
kubectl apply -f 04-php-deployment.yaml
kubectl apply -f 05-backup-cronjob.yaml
kubectl apply -f 06-rbac-roles.yaml
kubectl get all -n mini-platform
kubectl get pods -n mini-platform
kubectl get svc -n mini-platform
# buka http://localhost:30080
kubectl logs <nama-pod-postgres> -n mini-platform
```
Pod php butuh 1-3 menit sebelum Ready (memasang ekstensi pgsql saat start).
Jika localhost:30080 tidak terbuka:
`kubectl port-forward svc/web-service -n mini-platform 8081:80` lalu buka http://localhost:8081

Bersihkan: `kubectl delete namespace mini-platform`

## Git
```
git init
git add .
git commit -m "UAS Teknologi Platform - Mini Platform Catatan"
git branch -M main
git remote add origin <URL-REPOSITORI>
git push -u origin main
```
Folder secrets/ tidak ikut diunggah (ada di .gitignore). Kata sandi di proyek ini
hanya contoh untuk ujian.
