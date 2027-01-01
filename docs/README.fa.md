# راه‌اندازی سرور شخصی دبیان (ایران / ملی)

این ریپو با Ansible سرور Debian را برای سناریوی **قطع اینترنت بین‌الملل** آماده می‌کند: APT از میرور آروان، DNS داخلی، SSH سخت‌شده، UFW، Docker با چند registry داخلی، `node_exporter` و dot-files (`install-standard`).

## نام میزبان (hostname)

نام سرور را **برای هر machine** در `inventory/host_vars/` می‌گذاری؛ اسم فایل باید با نام host در `inventory/hosts.yml` یکی باشد:

| نحوه اجرا | فایل |
| --- | --- |
| `./bootstrap.sh` روی خود سرور (`--limit local`) | `inventory/host_vars/localhost.yml` |
| از لپتاپ با `servers.edge-01` | `inventory/host_vars/edge-01.yml` |

نمونه:

```yaml
system_hostname: atlas
system_hostname_fqdn: atlas.internal   # اختیاری
```

کپی از `inventory/host_vars/localhost.yml.example`.

## امنیت (UFW / fail2ban / SSH)

پیش‌فرض‌ها در `inventory/group_vars/all.yml`:

- SSH فقط با کلید؛ فوروارد TCP خاموش
- UFW: ورودی deny؛ SSH با `ufw limit` مگر اینکه IP ثابت بدهی
- برای امنیت جدی: `ufw_ssh_restrict_networks: ["IP/32"]` در همان `host_vars`
- fail2ban با `banaction=ufw` + jail `recidive`
- به‌روزرسانی خودکار فقط security pocket

## روی خود سرور

```bash
git clone --recurse-submodules git@github.com:mamahoos/personal-debian-bootstrap.git
cd personal-debian-bootstrap
./bootstrap.sh
```

اگر `apt update` خطای 403 داد، اسکریپت خودکار به میرور آروان سوئیچ می‌کند؛ یا دستی:

```bash
./scripts/apply-arvan-apt-prebootstrap.sh bookworm
sudo apt update
./bootstrap.sh
```

## بدون GitHub (فقط شبکه داخلی)

از لپتاپ:

```bash
./scripts/sync-repo-to-server.sh mamahoos@SERVER /home/mamahoos/src/personal-debian-bootstrap
```

روی سرور:

```bash
cd ~/src/personal-debian-bootstrap && ./bootstrap.sh
```

## مانیتورینگ

در `inventory/group_vars/all.yml` یا `host_vars`:

```yaml
node_exporter_public_networks:
  - 10.0.0.0/8
```

UFW پورت 9100 را فقط از همان شبکه‌ها باز می‌کند؛ Prometheus خارج از آن CIDR نمی‌بیند مگر دستی تغییر دهی.

## NTP

با قطع بین‌الملل، `chrony_ntp_servers` را روی NTP داخلی/ارائه‌دهنده ست کن؛ پیش‌فرض فقط `rtcsync` (ساعت سخت‌افزاری).

## سخت‌گیری بعد از اولین لاگین

1. `ssh_permit_root_login: "no"` در group_vars
2. `ssh_authorize_root_keys: false`
3. حذف `/etc/sudoers.d/mamahoos-ansible` اگر NOPASSWD نمی‌خواهی