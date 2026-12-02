# Docker — WAF reverse proxy

## Topologi

```text
Internet -> container WAF -> BACKEND
```

Backend dapat berupa container lain atau layanan native di host. Untuk backend host pada Linux, Compose menyediakan alias `host.docker.internal:host-gateway`.

## Menjalankan

```bash
cd docker
cp .env.example .env
$EDITOR .env
docker compose config
docker compose pull
docker compose up -d
docker compose logs -f waf
```

Default menggunakan `DetectionOnly` dan port host `8080`.

## Produksi

- Ganti `WAF_IMAGE` dari rolling tag menjadi tag immutable atau digest yang benar-benar tersedia.
- Jangan simpan `.env`, sertifikat, private key, atau audit log di Git.
- Terminasi TLS dapat dilakukan di WAF atau reverse proxy terluar; dokumentasikan hanya satu sumber redirect HTTPS.
- Mount custom rules secara read-only.

## Mengaktifkan blocking

Setelah fase tuning:

```env
MODSEC_RULE_ENGINE=On
BLOCKING_PARANOIA=1
```

Kemudian:

```bash
docker compose up -d --force-recreate waf
```
