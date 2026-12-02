# Fase pembaruan

## Fase 0 — Inventaris dan baseline

- Catat versi OS, Nginx, ModSecurity, CRS, topologi, domain, dan backend.
- Simpan hasil `nginx -V`, `nginx -T`, `docker compose config`, dan backup `/etc/nginx` serta `/etc/modsecurity*`.
- Pastikan tersedia jalur rollback dan akses SSH kedua.

**Gate:** konfigurasi lama dapat dipulihkan dan health check backend lulus.

## Fase 1 — Modernisasi repositori

- Arsipkan materi lama di branch/tag, bukan menghapus histori Git.
- Tambahkan struktur `native-vps/`, `docker/`, `shared/`, `scripts/`, dan `docs/`.
- Vendor CRS 4.29.0 tanpa modifikasi.

**Gate:** tidak ada secret di Git; semua script lolos `bash -n`.

## Fase 2 — Lab/DetectionOnly

- Jalankan WAF di staging atau port alternatif.
- Gunakan `SecRuleEngine DetectionOnly` / `MODSEC_RULE_ENGINE=DetectionOnly`.
- Uji homepage, login, admin, REST, GraphQL, upload, webhook, dan callback.
- Kumpulkan audit log minimal 24–72 jam sesuai volume traffic.

**Gate:** request normal berhasil dan audit log dapat dibaca.

## Fase 3 — Tuning

- Kelompokkan false positive berdasarkan rule ID, URI, parameter, dan metode HTTP.
- Buat pengecualian sempit di `shared/exclusions-before.conf` atau `shared/exclusions-after.conf`.
- Jangan menghapus satu kelompok rule secara global hanya untuk memperbaiki satu endpoint.

**Gate:** semua alur penting lulus dan tidak ada pengecualian global tanpa alasan tertulis.

## Fase 4 — Canary blocking

- Aktifkan blocking pada staging, subdomain canary, atau sebagian traffic.
- Mulai paranoia level 1, inbound threshold 5, outbound threshold 4.
- Pantau rasio 403, latency, CPU, memori, dan audit log.

**Gate:** tidak ada regresi kritis selama jendela observasi.

## Fase 5 — Produksi

- Aktifkan `SecRuleEngine On` atau `MODSEC_RULE_ENGINE=On`.
- Siapkan perintah rollback sebelum perubahan.
- Pantau ketat 24 jam pertama dan pertahankan enhanced logging selama satu minggu.

## Fase 6 — Operasional

- Periksa rilis keamanan CRS secara berkala.
- Update minor/patch melalui PR terpisah.
- Ulangi DetectionOnly dan tuning untuk setiap lompatan versi besar.
- Pin image Docker ke tag immutable atau digest setelah diverifikasi.
