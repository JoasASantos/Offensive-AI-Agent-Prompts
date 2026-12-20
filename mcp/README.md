# MCP Integrations for Red Team & Pentest Tools

Model Context Protocol (MCP) servers let your AI agent (Claude Code, Claude
Desktop, opencode, Cursor, etc.) directly operate security tools — send commands,
read results, and automate workflows — instead of just copy-pasting prompts.

This folder contains ready-to-use MCP configurations for C2 frameworks, scanners,
reverse engineering tools, and more.

## Quick Start

1. Install the MCP server (npm/uvx/pip or clone the repo) for the tool you want.
2. Copy its config block into your client's MCP config file:
   - **Claude Code / Claude Desktop:** `claude mcp add` or edit `.mcp.json` / `claude_desktop_config.json`
   - **opencode:** edit `opencode.json` → `mcp` key (see `opencode-mcp.json`)
3. Set the required environment variables (API keys, tokens, URLs).
4. Restart your client and confirm the tools appear.

---

## Supported Tools

### Command & Control (C2)

| Tool | Transport | Notes |
|------|-----------|-------|
| **Cobalt Strike** | HTTP (SSE) | Bridge to the Aggressor Script / teamserver API |
| **Sliver** | HTTP (SSE) | Via the Sliver gRPC bridge (community projects) |
| **Mythic** | HTTP (SSE) | Via Mythic's GraphQL/API bridge |
| **Havoc** | HTTP (SSE) | Via Havoc's API bridge |
| **Metasploit** | HTTP (SSE) | Via msgrpc (start `msfrpcd`) |

Community MCP bridges: search GitHub for `<tool>-mcp` or `mcp-<tool>` (e.g.
`cobaltstrike-mcp-server`, `sliver-mcp`, `mythic-mcp`, `metasploit-mcp`). Most
expose the tool's API over SSE/HTTP and require the tool's host, port, and
credentials.

### Scanning & Exploitation

| Tool | Transport | Install |
|------|-----------|---------|
| **Nuclei** | stdio | `npx mcp-nuclei` (or `mcp-server-nuclei`) |
| **Nmap** | stdio | `npx mcp-server-nmap` (requires local `nmap`) |
| **ffuf** | stdio | community `ffuf-mcp` |
| **sqlmap** | stdio | community `sqlmap-mcp` |

### Web / API Testing

| Tool | Transport | Install |
|------|-----------|---------|
| **Burp Suite** | HTTP (SSE) | Official: [PortSwigger/mcp-server](https://github.com/PortSwigger/mcp-server) |
| **ZAP** | HTTP (SSE) | `zap-mcp` (requires ZAP daemon on 8080) |
| **Caido** | HTTP (SSE) | Official Caido MCP server |

### Reverse Engineering

| Tool | Transport | Install |
|------|-----------|---------|
| **IDA Pro** | HTTP (SSE) | [mrexodia/ida-pro-mcp](https://github.com/mrexodia/ida-pro-mcp) |
| **Ghidra** | HTTP (SSE) | [LaurieWired/GhidraMCP](https://github.com/LaurieWired/GhidraMCP) |
| **Binary Ninja** | HTTP (SSE) | [Vector35/binaryninja-mcp](https://github.com/Vector35/binaryninja-mcp) |
| **radare2 / r2** | stdio | `r2-mcp` |

### Recon & Intel

| Tool | Transport | Install |
|------|-----------|---------|
| **Shodan** | stdio | `shodan-mcp` (requires `SHODAN_API_KEY`) |
| **Censys** | stdio | `censys-mcp` (requires API ID/secret) |
| **VirusTotal** | stdio | `virustotal-mcp` (requires API key) |
| **SpiderFoot** | HTTP (SSE) | `spiderfoot-mcp` (requires local SpiderFoot) |
| **theHarvester** | stdio | community `harvester-mcp` |

### Active Directory / Enterprise

| Tool | Transport | Install |
|------|-----------|---------|
| **BloodHound / Neo4j** | HTTP (SSE) | `bloodhound-mcp` (talks to Neo4j bolt/http) |
| **NetExec / CrackMapExec** | stdio | community `netexec-mcp` |
| **Impacket** | stdio | community `impacket-mcp` |

### Cloud

| Tool | Transport | Install |
|------|-----------|---------|
| **AWS** | stdio | `aws-mcp` (uses your AWS CLI creds) |
| **Azure / Graph** | stdio | `azure-mcp` / `msgraph-mcp` |
| **GCP** | stdio | `gcp-mcp` (uses gcloud creds) |

> **Note:** Several of these are community projects. Exact package names, repo
> URLs, and transports can vary. Search GitHub for the tool name + "mcp" to find
> an active implementation, and always review the code before adding credentials.

---

## Environment Variables

Common secrets to configure before use:

```bash
# C2 / frameworks
export CS_HOST="127.0.0.1" CS_PORT="50050" CS_PASSWORD="..."
export SLIVER_HOST="127.0.0.1" SLIVER_PORT="31337"
export MSF_RPC_HOST="127.0.0.1" MSF_RPC_PORT="55553" MSF_RPC_PASSWORD="..."

# Intel / recon
export SHODAN_API_KEY="..."
export CENSYS_API_ID="..." CENSYS_API_SECRET="..."
export VIRUSTOTAL_API_KEY="..."

# Cloud
export AWS_PROFILE="pentest"
```

---

## Example: Adding a server with the CLI

```bash
# Claude Code
claude mcp add shodan --env SHODAN_API_KEY=xxx -- npx -y shodan-mcp

# Or via SSE / HTTP (C2 bridges)
claude mcp add cobaltstrike --transport http http://127.0.0.1:50050/mcp
```

See `mcp-config.json` for a Claude Code aggregate config and `opencode-mcp.json`
for an opencode `opencode.json` config.

> **Security:** Only expose MCP servers on localhost or a locked-down network.
> Never expose a C2 or scanner MCP endpoint to the public internet.
