# nextcloud_stack

Déploie Nextcloud avec :

- Nextcloud official Docker image
- PostgreSQL
- Redis
- cron container
- exposition HTTP locale pour reverse proxy externe

Ce rôle ne configure pas Caddy. Le reverse proxy est géré par l'infrastructure staging/production existante.

## Exemple staging

```yaml
nextcloud_domain: nextcloud.staging.local
nextcloud_http_port: 18080
nextcloud_trusted_domains:
  - nextcloud.staging.local
nextcloud_trusted_proxies:
  - 192.168.1.50
nextcloud_overwrite_protocol: https
