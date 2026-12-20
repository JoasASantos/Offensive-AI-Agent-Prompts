# Offensive AI Agent Prompts

A comprehensive collection of **prompts, skills, and MCP integrations** for
using AI coding agents (Claude Code, Claude Desktop, Gemini CLI, ChatGPT,
DeepSeek, Cursor, Copilot, opencode) to perform **authorized** security testing
on Kali Linux and other pentest environments.

> ⚠️ **Legal & Ethical Notice**
>
> All content in this repository is intended for **authorized security testing,
> red teaming, penetration testing, bug bounty, and defensive research only**.
> Unauthorized access to computer systems is illegal. You are solely responsible
> for ensuring you have explicit written authorization before testing any
> system. The author assumes no liability for misuse.

---

## Table of Contents

1. [What's Inside](#whats-inside)
2. [Prompt Catalog](#prompt-catalog)
3. [Skills](#skills)
4. [MCP Integrations](#mcp-integrations)
5. [Installation](#installation)
6. [Usage](#usage)
7. [Repository Structure](#repository-structure)
8. [Contributing](#contributing)

---

## What's Inside

| Component | Description |
|-----------|-------------|
| **Prompts** | Ready-to-paste agent prompts covering every offensive security domain |
| **Skills** | Installable `SKILL.md` files that turn your agent into a specialized operator |
| **MCP** | Configurations to connect your agent to real tools (C2s, scanners, RE suites) |
| **Installers** | One-command install scripts for Linux, macOS, and Windows |

---

## Prompt Catalog

### Web Application & API
| Prompt | Description |
|--------|-------------|
| `PenTest/Prompt-Agent-01.md` | Comprehensive pentest master (full-stack methodology) |
| `PenTest/Prompt-Agent-02.md` | OWASP WSTG v4.2 aligned pentest framework |
| `Bug-Hunter/prompt-01.md` | Senior bug bounty hunter / researcher |

### Active Directory & Windows
| Prompt | Description |
|--------|-------------|
| `Active-Directory/prompt-01.md` | AD attack specialist (BloodHound, Kerberos, DACL) |
| `Active-Directory/prompt-02.md` | Kerberos & delegation attack specialist |

### Command & Control
| Prompt | Description |
|--------|-------------|
| `C2/Command-and-Control/prompt-01.md` | Cobalt Strike operator |
| `C2/Command-and-Control/prompt-02.md` | Sliver / Mythic / Havoc operator |

### Cloud Security
| Prompt | Description |
|--------|-------------|
| `Cloud-Security/prompt-01.md` | AWS / Azure / GCP offensive testing |

### Reverse Engineering & Exploit Development
| Prompt | Description |
|--------|-------------|
| `Reverse-Engineer/binary-exploitation/prompt-01.md` | Binary exploitation |
| `Reverse-Engineer/Drivers-Exploitation/prompt-01.md` | Windows kernel driver analysis (IDA Pro MCP) |
| `Exploit-Development/prompt-01.md` | Exploit development specialist |
| `Malware-Analysis/prompt-01.md` | Malware analysis & reverse engineering |

### Post-Exploitation & Evasion
| Prompt | Description |
|--------|-------------|
| `Privilege-Escalation/prompt-01.md` | Linux & Windows privilege escalation |
| `Evasion/prompt-01.md` | AV/EDR evasion specialist |

### Recon & Specialized Domains
| Prompt | Description |
|--------|-------------|
| `OSINT/prompt-01.md` | OSINT & reconnaissance specialist |
| `Wireless/prompt-01.md` | Wi-Fi, Bluetooth, RFID, network attacks |
| `Mobile/prompt-01.md` | Android & iOS security testing |
| `Web3-Smart-Contracts/prompt-01.md` | Smart contract / DeFi auditor |
| `Containers-Kubernetes/prompt-01.md` | Container & Kubernetes security |
| `Social-Engineering/prompt-01.md` | Phishing & social engineering |

### Blue Team
| Prompt | Description |
|--------|-------------|
| `Blue Team/prompt-01.md` | SOC URL triage (threat hunter) |
| `Blue Team/prompt-02.md` | SOC IP triage |
| `Blue Team/prompt-03.md` | Domain threat hunting |
| `Blue Team/prompt-04.md` | Phishing investigation |
| `Blue Team/prompt-05.md` | C2 beacon hunting |

---

## Skills

Installable agent skills (each is a `skills/<name>/SKILL.md`). Installing them
lets your agent be invoked as a specialized operator with a single command.

| Skill | Domain |
|-------|--------|
| `active-directory-attacker` | AD / Windows enterprise offensive operations |
| `cobalt-strike-operator` | Cobalt Strike red team operations |
| `cloud-security-redteam` | AWS / Azure / GCP offensive testing |
| `web-application-pentest` | OWASP WSTG web app testing |
| `osint-recon` | OSINT & attack-surface reconnaissance |
| `evasion-engineer` | AV/EDR evasion |
| `reverse-engineering` | Binary/malware analysis |
| `privilege-escalation` | Linux & Windows PE |

To install them for your agent, run one of the installers (see below).

---

## MCP Integrations

Connect your AI agent directly to security tools using the Model Context
Protocol. Configurations are provided for **Claude Code** and **opencode**.

C2s, scanners, RE suites, and intel tools are covered:

- **C2:** Cobalt Strike, Sliver, Mythic, Havoc, Metasploit
- **Scanning:** Nuclei, Nmap, ffuf, sqlmap
- **Web/API:** Burp Suite, ZAP, Caido
- **Reverse Engineering:** IDA Pro, Ghidra, Binary Ninja, radare2
- **Intel/Recon:** Shodan, Censys, VirusTotal, SpiderFoot, theHarvester
- **AD:** BloodHound (Neo4j), NetExec, Impacket
- **Cloud:** AWS, Azure/Graph, GCP

See [`mcp/README.md`](mcp/README.md) for the full guide and setup instructions.

---

## Installation

### Option 1 — Install the skills

```bash
# Linux / macOS / WSL
./install.sh               # Claude Code
./install.sh --opencode    # opencode
./install.sh --all         # all supported agents
./install.sh --all --with-mcp   # skills + MCP configs

# Windows (cmd)
install.bat
install.bat --all --with-mcp

# Windows (PowerShell)
.\install.ps1 -All -WithMCP
```

### Option 2 — Manual

**Claude Code / Claude Desktop:** copy the `skills/*` folders into
`~/.claude/skills/` (Linux/macOS) or `%USERPROFILE%\.claude\skills\` (Windows).

**opencode:** copy the `skills/*` folders into `~/.config/opencode/skills/`.

**MCP:** merge the relevant server entries from `mcp/mcp-config.json` or
`mcp/opencode-mcp.json` into your client's config, then set the required
environment variables.

---

## Usage

1. **Pick a prompt** from the catalog matching your engagement.
2. **Paste it** into your AI agent, filling in the `<PLACEHOLDER>` values
   (target, scope, credentials, etc.).
3. **For repeatable workflows**, install the corresponding skill so you can
   invoke it on demand.
4. **For tool automation**, set up the matching MCP server so the agent can run
   real commands (e.g., `nmap`, `nuclei`, Cobalt Strike beacons) directly.

Example: a full active-directory engagement

```text
Use the "active-directory-attacker" skill. Enumerate domain CORP.LOCAL
(DC 10.0.0.10), collect BloodHound data, and identify the shortest path to
Domain Admins. Authorized scope: 10.0.0.0/24.
```

---

## Repository Structure

```
.
├── README.md
├── install.sh / install.bat / install.ps1   # installers
├── Active-Directory/
├── Blue Team/
├── Bug-Hunter/
├── C2/Command-and-Control/
├── Cloud-Security/
├── Containers-Kubernetes/
├── Evasion/
├── Exploit-Development/
├── Malware-Analysis/
├── Mobile/
├── OSINT/
├── PenTest/
├── Privilege-Escalation/
├── Reverse-Engineer/
├── Social-Engineering/
├── Web3-Smart-Contracts/
├── Wireless/
├── skills/                     # installable agent skills
│   ├── active-directory-attacker/SKILL.md
│   └── ...
└── mcp/                        # MCP server configs
    ├── README.md
    ├── mcp-config.json         # Claude Code
    └── opencode-mcp.json       # opencode
```

---

## Contributing

Contributions are welcome. Please:

1. Keep everything in **English**.
2. Follow the existing prompt structure (agent profile → methodology → commands
   → reporting → activation).
3. Add skills as `skills/<name>/SKILL.md` with valid frontmatter (`name`,
   `description`).
4. Ensure all content is scoped to **authorized** security testing.

---

## Disclaimer

This project is for educational and authorized security testing purposes only.
Use responsibly and always within legal boundaries and your rules of engagement.
