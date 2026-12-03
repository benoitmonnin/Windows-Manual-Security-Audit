# Scope and limitations

Authorized Jedha `manual-audit` Docker lab, December 2026. Four requested areas: OS, users/groups, services/processes, network. Read-only enumeration only. SSH host key was accepted on first use; independent fingerprint verification was not documented. No network scans, remote service reachability checks, exploitation, privilege changes, or remediation were performed. Instructor sign-off remains outstanding.

PowerShell Core 7.2.6 reported Linux/Unix. Simulated Windows commands returned legacy Windows information; native Get-Process showed SSH and PowerShell Linux processes. The findings concern represented configurations, not the security posture of the Docker host. Patch inventory, service identities, firewall rules and effective permissions were not independently verified. The screenshots do not prove exhaustive enumeration of all endpoints. No external targets were assessed.
