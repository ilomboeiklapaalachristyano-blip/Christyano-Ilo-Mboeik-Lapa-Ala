# PHP-FPM + ekstensi PostgreSQL (pgsql) agar pg_connect() berfungsi
FROM php:8.2-fpm-alpine
RUN apk add --no-cache postgresql-dev \
    && docker-php-ext-install pgsql pdo_pgsql
WORKDIR /var/www/html
