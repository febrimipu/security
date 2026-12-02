# Ubuntu native addon

Addon ini ditambahkan ke root repository `security` yang sudah berisi `native-vps/`, `shared/`, dan `vendor/coreruleset-4.29.0/`.

Target:

- Ubuntu Server 22.04 LTS: preflight didukung; native package mungkin tidak tersedia, sehingga installer berhenti aman dan merekomendasikan Docker atau build module terkontrol.
- Ubuntu Server 24.04 LTS: jalur paket native didukung jika `apt-cache` menyediakan `libnginx-mod-http-modsecurity`.
- Ubuntu Server 26.04 LTS: didukung secara eksperimental sampai diuji runtime.

Tidak ada konfigurasi CentOS dalam addon ini.

## Menyalin ke repository

Salin folder `native-vps/ubuntu/` dan `docs/UBUNTU-NATIVE.md` ke root repository, lalu:

```bash
./native-vps/ubuntu/preflight.sh
./native-vps/ubuntu/validate-addon.sh
```

Jangan menjalankan `install.sh` di produksi sebelum backup dan staging tersedia.
