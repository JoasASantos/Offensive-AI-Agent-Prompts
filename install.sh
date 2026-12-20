#!/usr/bin/env bash
# =============================================================================
# Offensive-AI-Agent-Prompts — Installer (Linux / macOS / WSL)
#
# Installs the offensive skills into your AI agent's skill directory and
# optionally wires up the MCP server configurations.
#
# Usage:
#   ./install.sh                # install skills for Claude Code
#   ./install.sh --opencode     # install skills for opencode
#   ./install.sh --all          # install for all supported agents
#   ./install.sh --with-mcp     # also install the MCP config files
#   ./install.sh --help
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
MCP_SRC="$SCRIPT_DIR/mcp"

# --- target detection --------------------------------------------------------
CLAUDE_SKILLS="${CLAUDE_SKILLS:-$HOME/.claude/skills}"
OPENCODE_SKILLS="${OPENCODE_SKILLS:-$HOME/.config/opencode/skills}"

INSTALL_CLAUDE=0
INSTALL_OPENCODE=0
WITH_MCP=0

# --- argument parsing --------------------------------------------------------
if [[ $# -eq 0 ]]; then
  INSTALL_CLAUDE=1
fi

for arg in "$@"; do
  case "$arg" in
    --opencode) INSTALL_OPENCODE=1 ;;
    --all)      INSTALL_CLAUDE=1; INSTALL_OPENCODE=1 ;;
    --with-mcp) WITH_MCP=1 ;;
    -h|--help)
      sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

# --- helpers -----------------------------------------------------------------
info()  { printf '\033[1;32m[+]\033[0m %s\n' "$1"; }
warn()  { printf '\033[1;33m[!]\033[0m %s\n' "$1"; }

install_skills_to() {
  local target="$1"
  if [[ ! -d "$SKILLS_SRC" ]]; then
    warn "No skills/ directory found at $SKILLS_SRC"
    return 1
  fi
  mkdir -p "$target"
  for skill_dir in "$SKILLS_SRC"/*/; do
    [[ -d "$skill_dir" ]] || continue
    local name; name="$(basename "$skill_dir")"
    rm -rf "$target/$name"
    cp -R "$skill_dir" "$target/$name"
    info "Installed skill: $name -> $target/$name"
  done
}

# --- main --------------------------------------------------------------------
if [[ "$INSTALL_CLAUDE" -eq 1 ]]; then
  info "Installing skills for Claude Code ($CLAUDE_SKILLS)..."
  install_skills_to "$CLAUDE_SKILLS"
fi

if [[ "$INSTALL_OPENCODE" -eq 1 ]]; then
  info "Installing skills for opencode ($OPENCODE_SKILLS)..."
  install_skills_to "$OPENCODE_SKILLS"
fi

if [[ "$WITH_MCP" -eq 1 ]]; then
  info "Copying MCP configs to $HOME/.offensive-mcp/"
  mkdir -p "$HOME/.offensive-mcp"
  cp -R "$MCP_SRC/." "$HOME/.offensive-mcp/"
  info "Review and merge: $HOME/.offensive-mcp/mcp-config.json (Claude) or"
  info "                   $HOME/.offensive-mcp/opencode-mcp.json (opencode)"
fi

info "Done. Authorized use only — stay within your scope and rules of engagement."
