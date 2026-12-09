# ConvexityOS / Vitna Homebrew Tap

Official Homebrew formulae for ConvexityOS and Vitna open-source CLI tools.

## Tap once

```bash
brew tap convexityos/tap
```

## Available Formulae

| Formula | Version | Description | Install |
|---|---:|---|---|
| [`vitna-local`](https://github.com/convexityos/vitna-local) | `0.3.0` | Single-binary Apache-2.0 Rust web reader, crawler, diff, extract, and offline stdio MCP server | `brew install convexityos/tap/vitna-local` |
| [`vitna-anchor`](https://github.com/convexityos/vitna-anchor) | `0.3.0` | Pure C + CUDA MoE inference engine serving OpenAI & Anthropic APIs locally | `brew install convexityos/tap/vitna-anchor` |
| [`vitna-code`](https://github.com/convexityos/vitna-code) | `0.1.0` | Local-first, tamper-evident Rust coding agent (`vitna`, `vitna-coded`, `vitna-tui`) | `brew install convexityos/tap/vitna-code` |

## Quick start

```bash
vitna-local --version
vitna-anchor --help
vitna --version
```
