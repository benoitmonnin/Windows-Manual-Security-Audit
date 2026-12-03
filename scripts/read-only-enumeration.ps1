# For the authorized Jedha manual-audit simulation only.
# Derived from commands run manually; complete script not execution-tested.
$PSVersionTable
$root = '/C/Windows/System32'
if (-not (Test-Path "$root/systeminfo")) { throw 'Expected simulation utilities not found.' }
& "$root/systeminfo"
& "$root/net" user
& "$root/net" localgroup
& "$root/net" localgroup Administrators
& "$root/net" start
Get-Process
& "$root/ipconfig" /all
& "$root/netstat" -ano
& "$root/net" share
