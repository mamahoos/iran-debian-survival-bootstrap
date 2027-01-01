# Playbooks

| فایل | کار |
| --- | --- |
| `site.yml` | converge کامل |
| `verify.yml` | چک بعد از نصب |

## تگ‌ها (دسته‌ها)

| تگ | محتوا |
| --- | --- |
| `mirror`, `apt` | میرور APT |
| `dns`, `network` | DNS |
| `hostname` | نام میزبان |
| `packages` | پکیج‌ها |
| `time`, `chrony` | زمان |
| `sysctl`, `hardening`, `security` | سخت‌سازی |
| `user`, `ssh` | کاربر و SSH |
| `docker` | Docker |
| `monitoring`, `prometheus` | node_exporter |
| `firewall`, `ufw` | UFW |
| `fail2ban` | fail2ban |
| `dotfiles` | dot-files |
| `backup`, `restic` | restic timer |

مثال: فقط Docker و میرور — `ansible-playbook playbooks/site.yml --limit local --tags docker,apt,mirror`