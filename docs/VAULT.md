# Ansible Vault — secrets

Do not commit SSH keys or restic passwords in plain text.

## One-time setup

```bash
./scripts/vault-init.sh
ansible-vault edit inventory/group_vars/all/98-secrets.yml
```

## Running playbooks

```bash
ansible-playbook playbooks/site.yml --limit local --ask-vault-pass
# or
export ANSIBLE_VAULT_PASSWORD_FILE=~/.config/ansible-vault-personal-server
ansible-playbook playbooks/site.yml --limit local
```

With vault, run bootstrap the same way:

```bash
ansible-playbook playbooks/site.yml --limit local --ask-vault-pass
```

## What goes where

| Variable | Suggested file |
| --- | --- |
| `vault_restic_password` | `98-secrets.yml` (encrypted) |
| `ssh_authorized_keys` (override) | same file |
| Hostname, firewall IPs | `host_vars/localhost.yml` (plain OK) |

`98-secrets.yml` loads after `01-identity.yml` and overrides variables defined in both.

## Gitignore

Do not commit:

- `98-secrets.yml` (only the `.example` is tracked)
- `*.vault_pass`, `.vault_pass`