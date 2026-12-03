# Windows Manual Security Audit

Hands-on, read-only assessment of a simulated legacy Windows environment in an authorized Jedha training lab. Portfolio project 06 — December 2026.

**Status:** All four required enumeration areas completed; nine preliminary risk observations documented. No exploitation, privilege escalation or target configuration changes performed. Instructor sign-off has not been verified.

![Logical audit architecture](docs/architecture.svg)

## Objectives and results

| Metric | Result |
|---|---:|
| Required audit areas | 4/4 |
| Reported local accounts | 4 |
| Reported local groups | 17 |
| IPv4 wildcard TCP listeners | 42 |
| Reported administrative shares | 3 |
| Preliminary findings | 9 (5 high, 4 medium) |
| Public evidence images | 19 |

## Scope and methodology

The lab was launched locally with Jedha CLI and Docker on Kali Linux in VMware Workstation. SSH provided access to PowerShell Core 7.2.6. Windows-style commands were discoverable but initially failed by name; invoking their absolute simulated System32 paths resolved the problem. The Linux kernel and actual process list show that this is a simulation, not a native Windows Server installation.

| Phase | Observed result | Evidence |
|---|---|---|
| Environment | Container running, SSH host key accepted, PowerShell on Linux | [Startup](evidence/01-docker-lab-startup.png), [runtime](evidence/04-environment-identification.png) |
| OS | Windows Server 2008 R2 SP1 represented; two hotfixes reported | [System information](evidence/15-system-information.png) |
| Identity | Four accounts, 17 groups; apparent SSH service account in Administrators | [Groups](evidence/07-local-users-and-groups.png), [privileged membership](evidence/09-administrators-group-analysis.png) |
| Services and processes | Legacy application services reported; actual runtime shows five Linux processes | [Services](evidence/10a-running-services.png), [processes](evidence/11-running-processes.png) |
| Network | 42 IPv4 wildcard TCP listeners and three administrative shares reported | [Listeners](evidence/13a-network-connections.png), [shares](evidence/14-smb-share-enumeration.png) |

## Preliminary security findings

| ID | Finding | Conditional priority |
|---|---|---|
| AUD-01 | Credential management concerns | Medium |
| AUD-02 | Potentially overprivileged service account | High |
| AUD-03 | Legacy application software | High |
| AUD-04 | Potentially unnecessary services | Medium |
| AUD-05 | Remote administration services | Medium |
| AUD-06 | Broad data-service bindings | High |
| AUD-07 | Potential exposure of management interfaces | High |
| AUD-08 | Large reported network attack surface | Medium |
| AUD-09 | Unsupported represented operating system | High |

The priorities describe a hypothetical real deployment, not confirmed vulnerabilities or CVSS scores. Wildcard bindings do not prove remote reachability. Several findings overlap and should be addressed together.

## Documentation

- [Audit scope](docs/audit-scope.md)
- [Sanitized audit notes](docs/audit-notes.md)
- [Security findings and recommendations](docs/security-findings.md)
- [Service inventory](docs/service-inventory.md)
- [Network exposure assessment](docs/network-exposure-assessment.md)
- [Hardening roadmap](docs/hardening-recommendations.md)
- [Command reference](docs/command-reference.md)
- [Evidence inventory](docs/evidence-checklist.md)
- [Read-only enumeration script](scripts/read-only-enumeration.ps1) (derived from manually tested commands; not executed as a complete script)

## Ethics

This educational exercise was limited to the assigned local lab. No exploitation or remediation was attempted. Private audit notes and credentials are excluded from this repository. Evidence uses opaque redactions; review before public release.
