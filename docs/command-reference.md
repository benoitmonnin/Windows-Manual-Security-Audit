# Command reference

## Kali host

```bash
jedha-cli start manual-audit
docker ps
```

SSH to the assigned endpoint using authorized lab credentials (omitted).

## Inside the SSH PowerShell session

```powershell
whoami
hostname
$PSVersionTable
$PSVersionTable.OS
Get-Command systeminfo -ErrorAction SilentlyContinue
Get-Command net -ErrorAction SilentlyContinue
Get-Command -CommandType Function
& "/C/Windows/System32/systeminfo"
& "/C/Windows/System32/net" user
& "/C/Windows/System32/net" localgroup
& "/C/Windows/System32/net" localgroup Administrators
& "/C/Windows/System32/net" start
Get-Process
& "/C/Windows/System32/ipconfig" /all
& "/C/Windows/System32/netstat" -ano
& "/C/Windows/System32/net" share
```

Account-specific queries were also performed, but lab user identifiers are omitted from this public reference. `clear`, `cls` and initial `systeminfo` invocation failed. Absolute paths were used to invoke simulated utilities. No target state changes were made.
