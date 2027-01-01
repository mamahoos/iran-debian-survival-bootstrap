# شروع حیاتی سرور (۵–۱۵ دقیقه)

قبل از هر چیز **این چک‌لیست** را تمام کن؛ بعد `docs/CONFIG.fa.md` برای جزئیات.

## قبل از bootstrap

| ✓ | کار | کجا |
| --- | --- | --- |
| □ | نام سرور | `inventory/host_vars/localhost.yml` → `system_hostname` |
| □ | SSH فقط از IP خودت | همان فایل → `ufw_ssh_restrict_networks: ["IP/32"]` |
| □ | (توصیه) کلید و restic در Vault | `98-secrets.yml.example` → راهنمای `docs/VAULT.fa.md` |
| □ | مقصد بکاپ restic | `inventory/group_vars/all/45-backup.yml` یا secrets |
| □ | clone با submodule | `git clone --recurse-submodules …` یا `sync-repo-to-server.sh` |

```bash
cp inventory/host_vars/localhost.yml.example inventory/host_vars/localhost.yml
# ویرایش hostname + IP
```

## اجرا

```bash
cd personal-debian-bootstrap
./bootstrap.sh
make verify
```

فقط لایه‌های ضروری (بدون dotfiles/docker):

```bash
ansible-playbook playbooks/site.yml --limit local \
  --tags apt,mirror,dns,packages,user,ssh,firewall,fail2ban,backup
```

## بلافاصله بعد از اولین لاگین SSH

| ✓ | کار |
| --- | --- |
| □ | `ssh mamahoos@SERVER` با کلید |
| □ | `fail2ban-client status sshd` — jail فعال |
| □ | `sudo ufw status verbose` — SSH فقط از IP تو (یا limit) |
| □ | `systemctl list-timers \| grep restic` — اگر backup روشن کردی |
| □ | `curl -s localhost:9100/metrics \| head` — node_exporter (لوکال) |

## سخت‌گیری نهایی (قبل از اعتماد کامل)

در `inventory/group_vars/all/10-ssh.yml` یا `host_vars`:

- `ssh_permit_root_login: "no"`
- `ssh_authorize_root_keys: false`

سپس دوباره:

```bash
ansible-playbook playbooks/site.yml --limit local --tags ssh,user
```

حذف NOPASSWD (دستی روی سرور):

```bash
sudo rm /etc/sudoers.d/mamahoos-ansible
```

## اگر apt/update 403 داد

```bash
./scripts/apply-arvan-apt-prebootstrap.sh bookworm
sudo apt update
./bootstrap.sh
```

## نسخهٔ ریپو

`VERSION` و Releases روی GitHub — برای نصب از آرشیو:

`personal-debian-bootstrap-X.Y.Z.tar.gz` از [Releases](https://github.com/mamahoos/personal-debian-bootstrap/releases).