# Rekomendasi commit Git

Gunakan commit kecil agar review dan rollback mudah.

```text
chore(repo): archive legacy CRS and CentOS 7 guides
chore(crs): vendor OWASP CRS 4.29.0
feat(native): add versioned CRS installer and atomic symlink
feat(native): add nginx ModSecurity configuration and rollback
feat(docker): add ModSecurity CRS reverse-proxy compose stack
feat(waf): add local exclusion and custom rule layers
feat(test): add configuration checks and WAF smoke tests
docs: add phased rollout and rollback guide
docs: document WordPress REST and GraphQL tuning
ci: validate shell scripts and compose configuration
```

Untuk satu PR besar:

```text
feat(security): modernize WAF toolkit for CRS 4.29.0
```

Contoh deskripsi PR:

```text
- replace unsupported CRS 3.x material with CRS 4.29.0
- add native VPS and Docker deployment paths
- default rollout to DetectionOnly
- separate upstream rules from local exclusions
- add validation, smoke tests, update, and rollback procedures
```

Tag setelah produksi stabil:

```bash
git tag -a security-toolkit-v4.29.0-1 -m "Security toolkit with OWASP CRS 4.29.0"
git push origin security-toolkit-v4.29.0-1
```
