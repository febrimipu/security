# Changelog

## 4.29.0-toolkit.1 - 2026-08-28

### Diperbarui
- Mengganti basis CRS lama 3.0–3.2 dengan upstream OWASP CRS 4.29.0.
- Menghapus ketergantungan terhadap panduan CentOS 7 yang sudah usang.
- Memisahkan aturan upstream dan aturan lokal agar update aman.

### Ditambahkan
- Deployment native VPS dengan release directory dan symlink atomik.
- Deployment Docker Compose menggunakan image resmi ModSecurity CRS.
- Konfigurasi awal WordPress, REST API, GraphQL, dan upload tanpa whitelist global.
- Skrip instalasi, update, rollback, validasi, dan smoke test.
- Rencana update bertahap dan saran commit Git.

### Tidak digunakan
- Varian `OWASP crs trusted spider`; perubahan tidak terdokumentasi dan terlalu luas.
