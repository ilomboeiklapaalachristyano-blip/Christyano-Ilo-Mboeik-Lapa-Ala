-- Dijalankan otomatis saat database pertama kali dibuat
CREATE TABLE IF NOT EXISTS catatan (
    id SERIAL PRIMARY KEY,
    judul VARCHAR(100) NOT NULL,
    isi TEXT,
    dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO catatan (judul, isi) VALUES
('Selamat Datang', 'Mini Platform Catatan untuk UAS Teknologi Platform.'),
('Orkestrasi Kontainer', 'Aplikasi ini dijalankan dengan Docker Compose dan Kubernetes.'),
('Catatan Ketiga', 'Data ini dibaca oleh PHP-FPM dari PostgreSQL.');
