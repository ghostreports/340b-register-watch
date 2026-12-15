#!/usr/bin/env bash
# Call the 340B Register Watch by Ghost Reports remote MCP server (Streamable HTTP, stateless) with curl.
set -euo pipefail
MCP="${MCP_URL:-https://340b.ghostreports.com/mcp}"
H=(-H "Content-Type: application/json" -H "Accept: application/json, text/event-stream")

echo "== initialize"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl","version":"1"}}}'

echo "== tools/list"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'

echo "== search_340b"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "search_340b", "arguments": {"query": "walgreens"}}}'
