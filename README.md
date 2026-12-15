# 340B Register Watch by Ghost Reports

Every 340B covered entity, child site and contract pharmacy arrangement from HRSA's 340B OPAIS daily export, with registration terminations and pharmacy arrangements added or ended. Hosted JSON API and remote MCP server.

- Website: https://340b.ghostreports.com
- API docs: https://340b.ghostreports.com/api
- Remote MCP server (Streamable HTTP, stateless): `https://340b.ghostreports.com/mcp`
- **Free tier:** every entity, pharmacy and chain page and the Atom feed are free; 5 API or MCP calls a day per network address, no key or sign-up.

## What the data covers

- **Covered entities and child sites:** 340B ID, type, participation start or termination, address, CMS certification number, grant number, NPIs.
- **Contract pharmacies:** pharmacy locations, chains, and every covered entity arrangement, active and ended.
- **Recent changes:** registrations started and terminated, and contract pharmacy arrangements added or ended, also as an Atom feed.
- **Covered Entity Lookup:** look up a covered entity by organization NPI or EIN at https://340b-lookup.ghostreports.com .
- **Privacy:** organization level only; contact names are dropped.

Source: HRSA 340B OPAIS Covered Entity Daily Export (public U.S. government record). The register is self-reported by covered entities and can lag real changes. Not affiliated with HRSA. Not legal, compliance or audit advice.

## REST API

| Endpoint | Returns |
| --- | --- |
| `GET /api/v1/search?q=` | Search covered entities and pharmacies |
| `GET /api/v1/entity/{id340b}` | One covered entity or child site by 340B ID |
| `GET /api/v1/pharmacy/{pharmacyId}` | One contract pharmacy location by HRSA pharmacy ID |
| `GET /api/v1/recent` | Recent register changes |
| `GET /api/v1/sources` | Source file, date, hash and terms |

```bash
curl -s "https://340b.ghostreports.com/api/v1/search?q=walgreens"
```

Paid plans are listed at https://340b.ghostreports.com/pricing.

Free sample CSV:
- https://340b.ghostreports.com/sample.csv

## MCP server

Endpoint: `https://340b.ghostreports.com/mcp` (Streamable HTTP, stateless). Same free allowance and keys as the REST API.

| Tool | What it does |
| --- | --- |
| `search_340b` | Find 340B covered entities and contract pharmacies by name, 340B ID, city or HRSA pharmacy ID |
| `get_covered_entity` | One covered entity or child site by 340B ID: type, participation, address, identifiers, child sites and contract pharmacies |
| `get_contract_pharmacy` | One contract pharmacy location by HRSA pharmacy ID, with every covered entity arrangement (active and ended) |
| `recent_340b_changes` | Registrations started and terminated, and contract pharmacy arrangements added or ended, in the last N days (1-90) |

### Cursor

Add to `~/.cursor/mcp.json` or `.cursor/mcp.json`. See [`mcp-config/cursor.mcp.json`](mcp-config/cursor.mcp.json).

```json
{
  "mcpServers": {
    "340b-register-watch": {
      "url": "https://340b.ghostreports.com/mcp"
    }
  }
}
```

### Claude

In Claude, add a custom connector under **Customize > Connectors** with the URL `https://340b.ghostreports.com/mcp`.

### Gemini CLI

This repository is a Gemini CLI extension: [`gemini-extension.json`](gemini-extension.json) points Gemini CLI at the remote MCP server.

```bash
gemini extensions install https://github.com/ghostreports/340b-register-watch
```

### curl

```bash
curl -sS https://340b.ghostreports.com/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc": "2.0", "id": 1, "method": "tools/call", "params": {"name": "search_340b", "arguments": {"query": "walgreens"}}}'
```

## Examples

- [`examples/quickstart.sh`](examples/quickstart.sh): free REST calls with curl
- [`examples/mcp-tools.sh`](examples/mcp-tools.sh): MCP initialize, tools/list and a tool call with curl

## Links

- Home: https://340b.ghostreports.com/?utm_source=gh-repos-1215
- API docs: https://340b.ghostreports.com/api
- Recent changes: https://340b.ghostreports.com/recent
- States: https://340b.ghostreports.com/states
- Entity types: https://340b.ghostreports.com/types
- Contract pharmacies: https://340b.ghostreports.com/pharmacies
- 340B Covered Entity Lookup: https://340b-lookup.ghostreports.com/
- Methodology: https://340b.ghostreports.com/methodology
- Sources: https://340b.ghostreports.com/sources
- Pricing: https://340b.ghostreports.com/pricing
- OpenAPI: https://340b.ghostreports.com/openapi.json
- llms.txt: https://340b.ghostreports.com/llms.txt
- Terms: https://340b.ghostreports.com/terms
- Privacy: https://340b.ghostreports.com/privacy
- Contact: hello@ghostreports.com
- Sister products: [Ghost Reports](https://github.com/ghostreports/ghost-reports), [Drug Patent Expiration Tracker](https://github.com/ghostreports/drug-patent-cliffs), [free sample datasets](https://github.com/ghostreports/ghost-reports-datasets)

## License

The examples and config files in this repository are MIT licensed; see [LICENSE](LICENSE). This repository does not contain the service source code or the datasets. Use of the service and data is governed by the [Terms](https://340b.ghostreports.com/terms).
