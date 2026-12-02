# Peta perubahan dari arsip lama

| Bagian lama | Tindakan | Pengganti |
|---|---|---|
| `OWASP ModSecurity Core Rule Set/` | Diperbarui | `vendor/coreruleset-4.29.0/` |
| `OWASP crs trusted spider/` | Tidak dibawa | Gunakan pengecualian sempit di `shared/` |
| Panduan CentOS 7 | Diarsipkan | `docs/NATIVE-VPS.md` untuk Ubuntu LTS |
| Panduan instalasi manual campuran | Dipisahkan | Jalur native dan Docker |
| Perubahan langsung pada rules | Dihentikan | `exclusions-before.conf`, `exclusions-after.conf`, `custom-rules.conf` |
| Tanpa rollout plan | Ditambahkan | `docs/UPDATE-PHASES.md` |
