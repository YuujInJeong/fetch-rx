<h1 align="center">fetch-rx</h1>

<p align="center">
  <b>Not a tool. A cheat sheet + one-command setup.</b><br>
  Three MCP servers that already convert web pages / files to clean Markdown well
  — picked, compared, and wired up so I stop re-deciding this every project.
</p>

> **This repo contains no original extraction logic.** Everything here was found
> by actually searching before building (`gh search repos`, see
> [nih-cure](https://github.com/YuujInJeong/nih-cure) for the method) — the three
> tools below are already mature and well-maintained, so there was nothing to
> invent. This is a personal reference and setup script, not a library. All
> credit belongs to the projects linked below; go star/use them directly.

---

## The picks

| Tool | Stars | Best for | Install |
|------|------:|----------|---------|
| [**Fetch MCP**](https://github.com/modelcontextprotocol/servers/tree/main/src/fetch) (official, Anthropic) | 87.9k¹ | Quick single-page fetch → Markdown, chunked reading via `start_index`. Zero config. | `uvx mcp-server-fetch` |
| [**Firecrawl MCP**](https://github.com/mendableai/firecrawl-mcp-server) | 6.8k | Crawling multiple pages, JS-heavy sites, search-then-scrape. Needs an API key (hosted or self-run). | `npx -y firecrawl-mcp` |
| [**MarkItDown MCP**](https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp) (official, Microsoft) | 162k¹ | Converting local/remote **files** — PDF, Office docs, images, audio — not just live web pages. | `pip install markitdown-mcp` |

¹ stars on the parent monorepo (`modelcontextprotocol/servers`, `microsoft/markitdown`), not the sub-package alone.

## Which one, when

```
Just need "give me this URL as Markdown"?          → Fetch MCP
Need to crawl a whole site / JS-rendered pages?     → Firecrawl MCP
Converting PDFs, docx, pptx, images, not web pages? → MarkItDown MCP
```

They're not mutually exclusive — register all three and let Claude pick per-task.

---

## Setup

```bash
git clone https://github.com/YuujInJeong/fetch-rx ~/fetch-rx
bash ~/fetch-rx/setup.sh
```

`setup.sh` registers Fetch MCP and MarkItDown MCP directly (both are zero-auth).
Firecrawl needs an API key, so it prints the exact command instead of running it —
see [firecrawl.dev](https://www.firecrawl.dev) for a key, or self-host.

Verify:
```bash
claude mcp list
```

---

## Why this repo exists

Before building a web-fetch/HTML-extraction tool from scratch, I searched for
prior art (see the [nih-cure](https://github.com/YuujInJeong/nih-cure) `prior-art`
skill) and found this space is already dominated by mature, actively-maintained
projects — including two *official* reference servers from Anthropic and
Microsoft. Building a fourth one would have been exactly the NIH mistake
`prior-art` exists to prevent. This repo is the honest alternative: point at the
right existing tool, save the one-time setup friction, move on.

## License

MIT for `setup.sh` and this README only — see [LICENSE](LICENSE). The three
referenced projects carry their own licenses; check each repo before using it.
