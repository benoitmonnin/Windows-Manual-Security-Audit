# Network exposure assessment

42 distinct reported IPv4 wildcard TCP listeners, counted across overlapping screenshots 13a and 13b (duplicates removed):

`22, 135, 445, 1617, 3000, 3306, 3389, 3700, 4848, 5985, 7676, 8009, 8019, 8020, 8022, 8027, 8028, 8031, 8032, 8080, 8181, 8282, 8383, 8443, 8444, 8484, 8585, 8686, 9200, 9300, 47001, 49152, 49153, 49154, 49155, 49162, 49200, 49201, 49212, 49213, 49257, 49258`

One additional TCP listener on loopback (8005), established loopback connections, IPv6 listeners and UDP endpoints are also visible. These are reported simulation data, not verified live endpoints.

| Port examples | Conventional association (inferred) |
|---|---|
| 22, 135, 445, 3389, 5985 | SSH, RPC, SMB, RDP, WinRM |
| 3306 | MySQL |
| 9200, 9300 | Elasticsearch |
| 4848, 8009, 8080, 8181, 8282, 8443 | Application and management interfaces |

Wildcard bindings do not prove reachability. Service mapping, firewall policy, authentication, and network segmentation require independent verification. C$, ADMIN$ and IPC$ are expected administrative shares, not vulnerabilities by themselves. No share access test performed.
