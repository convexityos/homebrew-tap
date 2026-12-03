# Convexity / Vitna Homebrew Tap

Install [Vitna Local](https://github.com/convexityos/vitna-local) (Apache-2.0 single-binary Rust web reader, concurrent crawler, structural diff, local API server, and native stdio MCP server):

```bash
brew install convexityos/tap/vitna-local
```

Quick start:

```bash
vitna-local --version
vitna-local bench --pages 100 --concurrency 8
vitna-local init --dry-run
vitna-local serve
```