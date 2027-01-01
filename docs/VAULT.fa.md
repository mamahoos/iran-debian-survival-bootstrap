# Ansible Vault — رازها (P0)

کلید SSH و پسورد restic را **در git به‌صورت plain** نگذار.

## راه‌اندازی یک‌بار

```bash
./scripts/vault-init.sh
# ویرایش inventory/group_vars/all/98-secrets.yml (باز می‌شود با ansible-vault)
ansible-vault edit inventory/group_vars/all/98-secrets.yml
```

## اجرای playbook

```bash
ansible-playbook playbooks/site.yml --limit local --ask-vault-pass
# یا
export ANSIBLE_VAULT_PASSWORD_FILE=~/.config/ansible-vault-personal-server
ansible-playbook playbooks/site.yml --limit local
```

`bootstrap.sh` را با vault هماهنگ کن:

```bash
ansible-playbook playbooks/site.yml --limit local --ask-vault-pass
```

## چه چیزی کجا باشد

| متغیر | فایل پیشنهادی |
| --- | --- |
| `vault_restic_password` | `98-secrets.yml` (encrypted) |
| `ssh_authorized_keys` (override) | همان فایل |
| نام سرور، IP فایروال | `host_vars/localhost.yml` (plain OK) |

`98-secrets.yml` بعد از `01-identity.yml` merge می‌شود؛ کلیدهای تعریف‌شده در vault جایگزین می‌شوند.

## `.gitignore`

فایل‌های زیر commit نشوند:

- `98-secrets.yml` (فقط example در git)
- `*.vault_pass`, `.vault_pass`