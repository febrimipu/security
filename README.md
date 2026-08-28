# Security WAF Toolkit

Toolkit deployment OWASP Core Rule Set (CRS) untuk dua skenario:

- **Native VPS:** Nginx + ModSecurity v3 yang sudah terpasang di Ubuntu.
- **Docker:** image resmi `owasp/modsecurity-crs` sebagai reverse proxy ke backend.

Versi CRS yang dipaketkan: **4.29.0**. Folder `vendor/` harus tetap dianggap kode upstream dan tidak diedit. Semua penyesuaian lokal ditempatkan di `shared/`.

> Mulai dengan `DetectionOnly`. Jangan aktifkan blocking sebelum traffic normal, WordPress, REST API, GraphQL, login, dan upload selesai diuji.

## Mulai cepat

### Native VPS

Ambil arsip resmi terlebih dahulu (atau salin folder CRS terverifikasi ke `vendor/`):

```bash
./scripts/fetch-crs.sh 4.29.0
sudo native-vps/install.sh
sudo native-vps/check.sh
sudo scripts/smoke-test.sh https://cms.example.com
```

Lihat [docs/NATIVE-VPS.md](docs/NATIVE-VPS.md).

### Docker

```bash
cd docker
cp .env.example .env
# ubah BACKEND dan SERVER_NAME
docker compose config
docker compose up -d
../scripts/smoke-test.sh http://127.0.0.1:8080
```

Lihat [docs/DOCKER.md](docs/DOCKER.md).

## Kebijakan update

1. Jangan mengubah isi `vendor/coreruleset-*`.
2. Backup konfigurasi dan audit log.
3. Instal rilis baru berdampingan, lalu pindahkan symlink `current`.
4. Jalankan dalam `DetectionOnly` selama observasi.
5. Terapkan pengecualian sempit berdasarkan rule ID dan endpoint.
6. Aktifkan blocking bertahap.
7. Rollback jika error atau false positive tidak terkendali.

Urutan lengkap ada di [docs/UPDATE-PHASES.md](docs/UPDATE-PHASES.md).
