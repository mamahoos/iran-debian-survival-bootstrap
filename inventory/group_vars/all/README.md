# تنظیمات سرور (دسته‌بندی)

Ansible همهٔ فایل‌های این پوشه را با هم merge می‌کند. **فقط سرورهای خاص** → `inventory/host_vars/<نام-host>.yml`.

| فایل | دسته | نقش Ansible / تگ |
| --- | --- | --- |
| `01-identity.yml` | ضروری | کاربر، کلید SSH |
| `10-ssh.yml` | SSH | `ssh`, `hardening` |
| `20-apt-mirror.yml` | میرور | `apt`, `mirror` |
| `25-dns.yml` | شبکه | `dns` |
| `30-locale-time.yml` | زمان | `chrony`, `time` |
| `40-packages.yml` | نصب‌کردنی | `packages` |
| `45-backup.yml` | بکاپ restic | `backup`, `restic` |
| `98-secrets.yml.example` | Vault (رمزها) | — |
| `50-docker.yml` | Docker | `docker` |
| `60-firewall.yml` | فایروال | `firewall`, `ufw` |
| `70-fail2ban.yml` | امنیت | `fail2ban` |
| `80-security.yml` | سخت‌سازی | `sysctl`, `security` |
| `90-monitoring.yml` | مانیتور | `monitoring` |
| `95-dotfiles.yml` | dotfiles | `dotfiles` |

## اجرای فقط یک دسته

```bash
ansible-playbook playbooks/site.yml --limit local --tags docker
ansible-playbook playbooks/site.yml --limit local --tags packages,ssh
```

راهنمای فارسی کامل: [docs/CONFIG.fa.md](../../docs/CONFIG.fa.md).