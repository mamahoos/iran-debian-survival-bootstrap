# host_vars

یک فایل به ازای هر سرور در inventory:

| Host در `hosts.yml` | فایل |
| --- | --- |
| `localhost` | `localhost.yml` |
| `edge-01` | `edge-01.yml` |

نمونه‌ها: `localhost.yml.example`, `example.yml.example`.

حداقل توصیه‌شده برای هر سرور واقعی:

```yaml
system_hostname: my-server
ufw_ssh_restrict_networks:
  - YOUR.IP.ADDRESS/32
```