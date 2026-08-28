# Native VPS — Ubuntu + Nginx + ModSecurity v3

## Prasyarat

- Ubuntu 22.04/24.04 LTS.
- Nginx aktif.
- ModSecurity **v3** dan konektor Nginx kompatibel sudah terpasang.
- Perintah `nginx -V` menunjukkan modul ModSecurity tersedia, atau modul dinamis telah di-load.

Toolkit ini sengaja tidak mengompilasi ulang Nginx secara otomatis karena module ABI harus sama dengan build Nginx yang digunakan. Gunakan paket distro yang kompatibel atau prosedur build resmi.

## Instalasi

```bash
sudo native-vps/install.sh
sudo native-vps/check.sh
```

Installer akan:

1. menyalin CRS ke `/opt/owasp-crs/releases/4.29.0`;
2. membuat symlink `/opt/owasp-crs/current`;
3. memasang konfigurasi lokal di `/etc/modsecurity.d/local`;
4. membuat `/etc/nginx/modsec/main.conf`;
5. menjalankan `nginx -t` sebelum reload.

Aktifkan pada server/location Nginx:

```nginx
modsecurity on;
modsecurity_rules_file /etc/nginx/modsec/main.conf;
```

Mulai dengan `SecRuleEngine DetectionOnly` di `/etc/modsecurity.d/local/modsecurity-override.conf`.

## Update dan rollback

```bash
sudo native-vps/update-crs.sh 4.29.0 ./vendor/coreruleset-4.29.0
sudo native-vps/rollback.sh
```

`update-crs.sh` menerima folder CRS yang sudah diverifikasi. Konfigurasi lokal tidak ditimpa.
