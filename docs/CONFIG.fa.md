# راهنمای تنظیمات (config-friendly)

شروع سریع: [START.fa.md](START.fa.md) · رازها: [VAULT.fa.md](VAULT.fa.md)

## سه جا برای ویرایش

| کجا | چه چیزی |
| --- | --- |
| `inventory/group_vars/all/*.yml` | **پیش‌فرض همهٔ سرورها** — دسته‌بندی شده |
| `inventory/host_vars/<host>.yml` | **این سرور خاص** — hostname، IP فایروال، NTP |
| `playbooks/site.yml` + `--tags` | **فقط یک لایه** را دوباره اجرا کن |

نام `<host>` = همان کلید در `inventory/hosts.yml` (`localhost` یا `edge-01`).

---

## دسته‌ها (لایه‌ها)

### ضروری

- کاربر `mamahoos`، sudo، کلیدها → `01-identity.yml`
- APT میرور آروان → `20-apt-mirror.yml`
- DNS → `25-dns.yml`
- پکیج‌های حداقلی (curl, git, python3, needrestart, …) → `40-packages.yml` → `packages_essential`

```bash
ansible-playbook playbooks/site.yml --limit local --tags packages,apt,dns,mirror
```

### SSH

`10-ssh.yml` + نقش‌های `user`, `ssh`, `hardening`.

پیشنهاد در `host_vars`: محدود کردن IP (`ufw_ssh_restrict_networks` در `60-firewall.yml`).

### نصب‌کردنی (ابزارها)

`40-packages.yml`:

- `packages_cli_tools` — tree, fzf, tmux, nvim, bat, …
- `packages_optional` — eza, btop, … (best-effort)

چیزی را نمی‌خواهی؟ از لیست حذف کن.

### میرور

فقط `20-apt-mirror.yml`. سوئیچ اولیه بدون Ansible: `scripts/apply-arvan-apt-prebootstrap.sh`.

### Docker

`50-docker.yml` — `docker_install: false` اگر نمی‌خواهی.

### فایروال و ban

- UFW → `60-firewall.yml`
- fail2ban → `70-fail2ban.yml`

### مانیتورینگ

`90-monitoring.yml` — `node_exporter_public_networks` برای Prometheus.

### dotfiles

`95-dotfiles.yml` — submodule `vendor/dot-files`.

### سخت‌سازی (sysctl، AppArmor)

`80-security.yml`

---

## hostname

فقط در host_vars:

```yaml
# inventory/host_vars/localhost.yml
system_hostname: atlas
```

---

## نسخهٔ این ریپو

فایل `VERSION` (SemVer). برای انتشار:

```bash
./scripts/release.sh patch   # یا minor / major
```

تگ `v*` → GitHub Release + فایل `tar.gz` (همراه submodule dot-files).