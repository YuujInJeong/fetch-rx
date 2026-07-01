#!/usr/bin/env bash
# fetch-rx: register the zero-auth picks with Claude Code.
# Firecrawl needs an API key, so this only prints the command for that one.
set -uo pipefail
have() { command -v "$1" >/dev/null 2>&1; }

have claude || { echo "Claude Code CLI ('claude') not found. Install it, then re-run."; exit 1; }

echo "▶ Fetch MCP (official, Anthropic) — zero config…"
if have uvx; then
  claude mcp add fetch -- uvx mcp-server-fetch || true
else
  echo "  uvx not found — install uv (https://docs.astral.sh/uv/) or:  pip install mcp-server-fetch"
fi

echo "▶ MarkItDown MCP (official, Microsoft) — zero config, needs pip install first…"
if have pip3; then
  pip3 install --quiet markitdown-mcp 2>/dev/null || echo "  pip install failed — run manually: pip install markitdown-mcp"
  claude mcp add markitdown -- markitdown-mcp || true
else
  echo "  pip3 not found — install Python 3, then: pip install markitdown-mcp"
fi

cat <<'EOF'

✓ Zero-auth picks registered (if the tools above succeeded). Verify with:
    claude mcp list

○ Firecrawl MCP needs your own API key — enable it when you want crawling:
    claude mcp add firecrawl -- npx -y firecrawl-mcp
  Set FIRECRAWL_API_KEY in your environment first (get one at firecrawl.dev,
  or self-host: https://github.com/mendableai/firecrawl).
EOF
