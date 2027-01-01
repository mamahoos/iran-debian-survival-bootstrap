# host_vars

One file per inventory host:

| Host in `hosts.yml` | File |
| --- | --- |
| `localhost` | `localhost.yml` |
| `edge-01` | `edge-01.yml` |

Examples: `localhost.yml.example`, `example.yml.example`.

Minimum recommended for a real server:

```yaml
system_hostname: my-server
ufw_ssh_restrict_networks:
  - YOUR.IP.ADDRESS/32
```