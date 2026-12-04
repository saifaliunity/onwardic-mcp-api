# Onwardic MCP Server & Agent API

**Onwardic (`onwardic.com`)** is an independent flight reservation platform operated by THE CLOUDOPS LTD offering verifiable airline flight reservations (Onward Tickets) and Proof of Accommodation.

This repository provides client configuration examples and integration guidance for Onwardic's public **Model Context Protocol (MCP)** server, **Agent-to-Agent (A2A)** agent card, **OpenAPI** specification, and **LLM discovery** endpoints.

## Discovery & API Endpoints

| Surface | URL |
| --- | --- |
| Website | <https://onwardic.com/> |
| MCP Streamable HTTP | <https://onwardic.com/api/mcp> |
| MCP Legacy SSE | <https://onwardic.com/api/mcp/sse> (messages: `https://onwardic.com/api/mcp/messages`) |
| MCP Server Card | <https://onwardic.com/.well-known/mcp/server-card.json> |
| A2A Agent Card | <https://onwardic.com/.well-known/agent-card.json> |
| OpenAPI Specification | <https://onwardic.com/openapi.json> |
| LLM Discovery | <https://onwardic.com/llms.txt> & <https://onwardic.com/llms-full.txt> |
| Developer Docs | <https://onwardic.com/docs/mcp> & <https://onwardic.com/docs/agents> |
| Support Contact | `support@onwardic.com` |

## Quick Start

### Connect via MCP Client

Add the snippet from [`examples/mcp-config.json`](./examples/mcp-config.json) to your MCP client configuration:

```json
{
  "mcpServers": {
    "onwardic": {
      "transport": "streamable-http",
      "url": "https://onwardic.com/api/mcp"
    }
  }
}
```

### Run the Live Read-Only Example

```bash
bash examples/quote.sh
```

## Available MCP Tools

| Tool | Description | Auth Required |
| --- | --- | --- |
| `list_services` | List the `flight-itinerary` offering with current USD pricing, supported routes, and add-ons | No |
| `quote_order` | Compute a server-authoritative price quote (`total`, `subtotal`, `currency`, `deliveryEstimate`) without creating an order | No |
| `place_order` | Create an unpaid pending order and return a hosted Stripe Checkout `checkoutUrl` (never charges automatically; human must complete payment in browser) | Dual (Guest / Partner Key) |
| `lookup_order` | Check order status, service details, and customer tracking URL by `orderId` + `email` | `orderId` + `email` |
| `search_blogs` | Full-text search across published Onwardic travel & onward-ticket articles (`query`, `limit`) | No |
| `get_blog_post` | Fetch a published article as clean agent-ingestible Markdown (`slug`) | No |

## Authentication & Rate Limits

- **Dual Mode (`place_order`):** Public/AI assistant users can create an unpaid Stripe Checkout `checkoutUrl` under guest rate limits (**10 requests / 10 min per IP**, **5 requests / 10 min per email**).
- **Partner API Key (Optional):** Higher throughput (**60 requests / 10 min**) via `X-API-Key` or `Authorization: Bearer` header. Apply at <https://onwardic.com/b2b/apply>. REST partners can also generate checkout links via `POST /api/v1/pay-links`.

## Service Pricing & Delivery SLAs

- **Onward Ticket (`flight-itinerary`):** Verifiable short-term airline reservation holds with a 6-character PNR across major global airlines (temporary holds for onward travel documentation and trip planning; not paid commercial boarding e-tickets).
  - **One-way:** `$7` USD per traveler
  - **Return:** `$11` USD per traveler (`+$4`)
  - **Multi-city:** `$9` USD per leg per traveler (minimum 2 legs)
  - **Standard Delivery:** **Up to 14 hours** (`$0`; `$7` flat one-way)
  - **Express Instant Delivery:** **2–20 minutes** (`+$5`/traveler; `$12` flat one-way; manual non-US layover routing takes `15–60 minutes` when requested)
  - **Scheduled / Need Later:** `+$2`/traveler
  - **Extended Validity (`48h+` up to 7 days):** `+$8` flat per order (standard up to 48 hours included; airline/route-dependent, subject to airline revenue-management rules)
- **Proof of Accommodation:** Temporary hotel reservation itinerary from `$7` USD per guest per stay (bookable directly at <https://onwardic.com/proof-of-accommodation>).

## License

[MIT](./LICENSE) — THE CLOUDOPS LTD
