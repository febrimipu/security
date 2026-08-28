# Ubuntu 22.04+ — Nginx, ModSecurity v3, dan OWASP CRS

## Dukungan

| Ubuntu | Status | Jalur yang disarankan |
|---|---|---|
| 22.04 LTS | Kompatibilitas terbatas | Docker atau build connector terkontrol |
| 24.04 LTS | Didukung | Paket Ubuntu jika tersedia |
| 26.04 LTS | Eksperimental | Paket Ubuntu setelah preflight |

Ubuntu 22.04 memperoleh standard security maintenance sampai Mei 2027, sedangkan Ubuntu 24.04 sampai Mei 2029. Untuk server baru, prioritaskan 24.04 LTS atau LTS yang telah diuji aplikasi.

## Mengapa installer tidak selalu mengompilasi otomatis?

ModSecurity-nginx adalah connector. Dynamic module harus dibangun untuk versi source Nginx yang sama dengan binary Nginx. Mengompilasi atau mengganti Nginx secara otomatis berisiko merusak virtual host dan module ABI. Karena itu installer menggunakan paket Ubuntu yang kompatibel atau berhenti tanpa mengubah server.

## Tahapan

### 1. Preflight tanpa perubahan

```bash
./native-vps/ubuntu/preflight.sh
```

### 2. Backup

```bash
sudo ./native-vps/ubuntu/backup.sh
```

### 3. Instalasi paket dan CRS

```bash
sudo ./native-vps/ubuntu/install.sh
```

Installer memanggil installer generik `native-vps/install.sh` setelah engine dan connector tersedia. Konfigurasi dimulai dalam `DetectionOnly`.

### 4. Aktifkan per virtual host

```nginx
modsecurity on;
modsecurity_rules_file /etc/nginx/modsec/main.conf;
```

Kemudian:

```bash
sudo nginx -t
sudo systemctl reload nginx
```

### 5. Validasi

```bash
sudo ./native-vps/ubuntu/check.sh
./scripts/smoke-test.sh https://staging.example.com
```

### 6. Rollback

CRS:

```bash
sudo ./native-vps/rollback.sh
```

Konfigurasi sistem:

```bash
sudo ./native-vps/ubuntu/restore-backup.sh /var/backups/security-waf/<timestamp>
```

Restore hanya menyalin konfigurasi. Selalu jalankan `nginx -t` sebelum reload.

## Ubuntu 22.04

Jika `apt-cache policy libnginx-mod-http-modsecurity` tidak memiliki Candidate, installer akan berhenti. Jangan menambahkan PPA tidak dikenal. Gunakan deployment Docker atau bangun libmodsecurity dan connector di mesin build yang identik, lalu uji paket hasil build.
