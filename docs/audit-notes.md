# Sanitized audit notes

## Operating system
Reported Server 2008 R2 Standard SP1, build 7601, x64, standalone WORKGROUP, 4 GB RAM, two hotfixes KB3134760 and KB976902. Limited patch inventory is not proof of missing patches. Actual runtime is PowerShell Core on Linux.

## Identity
Four accounts listed; current training user is in Users, password last set in 2017 and no expiry reported. A listed account could not be queried (error 2221); likely simulation inconsistency, not proof of an orphan account. Administrators includes the built-in Administrator and sshd_server. Service identity not established.

## Services and processes
Simulated net start returned legacy software and remote management services. Actual Get-Process listed five Linux processes: SSH listener/session, shell script and PowerShell. No Windows service-to-process mapping verified.

## Network
Reported /24 IPv4 network and gateway outside its subnet, with different address from SSH endpoint. IPv6 link-local and disconnected Teredo reported. 42 unique IPv4 wildcard TCP listeners, one loopback TCP listener, additional IPv6 and UDP endpoints and loopback connections. Three default shares: C$, IPC$, ADMIN$. Firewall and reachability unknown.

## Methodological observations
Initial command invocation failed; absolute paths worked. The simulated and runtime inventories differ. Treat findings as case-study observations, not live Windows vulnerabilities.
