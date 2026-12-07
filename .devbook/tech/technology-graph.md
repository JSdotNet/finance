# Technology Graph

```meta
rating: candidate
index: root
```

This file is the map of everything this repository builds with, and the layer files hold one
chapter per technology. The stack is .NET 11 with Aspire 17 orchestration, per
[the runtime record](../arc42/adr/0008-runtime.md) and [the orchestration record](../arc42/adr/0006-orchestration.md). Only the tooling is registered so
far. The stack's own technologies wait until the first project exists and
`.devbook/_tools/devbook-tech/dotnet-packages.mjs` has an inventory to read.

## Layers

| File | Covers |
| --- | --- |
| `shared.md` | Cross-layer formats, protocols, and contracts |
| `backend.md` | The .NET services and their packages |
| `tooling.md` | Development, AI, build, CI/CD, and governance tooling |

A layer file is created when it has a chapter to hold; only `tooling.md` exists yet.

## Graph

```mermaid
graph LR
  cc["Claude Code"]
  sched["Claude Desktop Scheduled Tasks"]
  devbook["Devbook Plugins"]
  btools["Backlog Tools Plugin"]
  backlog["Backlog App"]
  openspec["OpenSpec CLI"]
  pw["Playwright CLI"]
  gha["GitHub Actions"]
  dependabot["Dependabot"]
  sched --> cc
  devbook --> cc
  btools --> cc
  btools --> backlog
  dependabot --> gha
```

An arrow points from a technology to the one it sits on. OpenSpec CLI and Playwright CLI stand
alone.

## Open questions

- `.mcp.json` declares three MCP servers — Microsoft Learn, the Aspire CLI, and Playwright
  MCP — that no chapter registers. Whether each is in use, and whether Playwright MCP replaces
  or sits beside Playwright CLI, is not yet recorded.

## Status ladder

`candidate` → `trial` → `adopted` → `hold` → `retired`, per `devbook-tech.md`. The
file-level rating above is the stack's own: nothing here is past `candidate` until a
chapter says so.
