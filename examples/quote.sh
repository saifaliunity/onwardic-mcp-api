#!/usr/bin/env bash
set -euo pipefail

# Read-only live service catalog, quote, & MCP discovery checks against Onwardic (onwardic.com)
echo "=== Live GET /api/services ==="
curl -sSL https://onwardic.com/api/services | python3 -m json.tool

echo "=== Live POST /api/pricing/quote (one-way + instant, 1 traveler) ==="
curl -sSL -X POST https://onwardic.com/api/pricing/quote \
  -H "Content-Type: application/json" \
  -d '{"serviceKey":"flight-itinerary","flightRoute":"oneway","travelers":1,"urgency":"instant"}' | python3 -m json.tool

echo "=== Live /.well-known/mcp/server-card.json (serverInfo) ==="
curl -sSL https://onwardic.com/.well-known/mcp/server-card.json | python3 -c "import json,sys; d=json.load(sys.stdin); print(json.dumps(d['serverInfo'], indent=2))"
