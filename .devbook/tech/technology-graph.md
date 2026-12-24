# Technology Graph

```meta
rating: candidate
index: root
```

This file is the map of everything this repository builds with, and the layer files hold one
chapter per technology. The stack is .NET 11 with Aspire 17 orchestration, per
[the platform and build record](../arc42/adr/0001-platform-and-build.md) and
[the Aspire record](../arc42/adr/0003-aspire-configuration-and-infrastructure.md). The stack's chapters come from the
decision records, because no project exists yet. Once one does,
`.devbook/_tools/devbook-tech/dotnet-packages.mjs` reads the real packages and their versions.

## Layers

| File | Covers |
| --- | --- |
| `shared.md` | The runtime, the language, and the formats every layer uses |
| `backend.md` | The model, the handlers, and the adapters with the outside services they call |
| `desktop.md` | The window, the screens, and the installation package |
| `testing.md` | The one C# test set |
| `tooling.md` | Development, AI, build, CI/CD, and governance tooling |

A layer file is created when it has a chapter to hold.

## Compared with the Defaults

The layers and versions follow the organization's
[default technology graph](https://github.com/JSdotNet/app-defaults/blob/main/defaults/tech/technology-graph.md),
read on 2026-12-24.

| Difference | What | Why |
| --- | --- | --- |
| Rating | `candidate`, where the defaults say `adopted` | No code here has used any of it yet |
| Left out | Entity Framework Core, `JSdotNet.UnitOfWork`, Testcontainers | Files replace the database, per [Persistence](../arc42/adr/0005-persistence.md) |
| Left out | Minimal APIs, Scalar, Kiota, OpenAPI, SignalR | Finance has no HTTP API |
| Left out | OpenID Connect, the JWT handlers | Finance has no sign-in, per [Security](../arc42/adr/0011-security.md) |
| Left out | Container Apps, Blob Storage, Azure.Identity, service discovery | Finance deploys no service |
| Left out | The AI agent packages | Finance runs no agent of its own |
| Left out | The entries on `hold` | Finance never used them |
| Changed | Azure Monitor becomes Application Insights only | It is an opt-in, with no alert rules |
| Added | JSON, Windows Data Protection API, bunq API, CBS Open Data | Storage and sources of its own |
| Added | WebView2, QuickGrid, Apache ECharts, MSIX | The Windows application and its package |
| Added | AwesomeAssertions | The defaults name no assertion library |
| Added | NuGet, and the AI tooling | Already recorded here |

Blazor and MAUI share one layer file, `desktop.md`, because Finance has no web host.

## Graph

An arrow points from a technology to the one it sits on. The graph is split by layer, and a
dashed box belongs to another layer.

**Shared**

```mermaid
graph LR
  csharp["C#"] --> net[".NET"]
  otel["OpenTelemetry"] --> net
  json["JSON"]
  structurizr["Structurizr DSL"]
```

**Backend**

```mermaid
graph LR
  handlers["JSdotNet.Handlers"] --> validation["JSdotNet.Validation"]
  handlers --> results["JSdotNet.Results"]
  validation --> domain["JSdotNet.Domain"]
  validation --> mev["Microsoft.Extensions.Validation"]
  domain --> results
  results --> csharp["C#"]
  mev --> net[".NET"]
  http["Microsoft.Extensions.Http.Resilience"] --> net
  mcp["Model Context Protocol C# SDK"] --> net
  dpapi["Windows Data Protection API"] --> windows["Windows"]
  style csharp stroke-dasharray: 4 4
  style net stroke-dasharray: 4 4
  style windows stroke-dasharray: 4 4
```

bunq API and CBS Open Data stand alone.

**Desktop**

```mermaid
graph LR
  blazor["Blazor Hybrid"] --> maui[".NET MAUI"]
  blazor --> webview["WebView2"]
  grid["QuickGrid"] --> blazor
  echarts["Apache ECharts"] --> webview
  maui --> windows["Windows"]
  maui --> net[".NET"]
  webview --> windows
  msix["MSIX"] --> windows
  style net stroke-dasharray: 4 4
```

**Testing**

```mermaid
graph LR
  nsa["NSubstitute.Analyzers.CSharp"] --> nsub["NSubstitute"]
  nsub --> xunit["xUnit v3"]
  bogus["Bogus"] --> xunit
  awesome["AwesomeAssertions"] --> xunit
  arch["NetArchTest"] --> xunit
  cov["Microsoft.Testing.Extensions.CodeCoverage"] --> xunit
  proofs["JSdotNet.Domain.Testing"] --> xunit
  proofs --> domain["JSdotNet.Domain"]
  xunit --> net[".NET"]
  faketime["FakeTimeProvider"] --> net
  style net stroke-dasharray: 4 4
  style domain stroke-dasharray: 4 4
```

```mermaid
graph LR
  bunit["bUnit"] --> xunit["xUnit v3"]
  bunit --> blazor["Blazor Hybrid"]
  pwnet["Playwright for .NET"] --> xunit
  pwnet --> webview["WebView2"]
  pwnet --> aspiretest["Aspire Testing"]
  aspiretest --> aspire["Aspire"]
  aspiretest --> xunit
  style blazor stroke-dasharray: 4 4
  style webview stroke-dasharray: 4 4
  style aspire stroke-dasharray: 4 4
```

**Tooling**

```mermaid
graph LR
  sched["Claude Desktop Scheduled Tasks"] --> cc["Claude Code"]
  devbook["Devbook Plugins"] --> cc
  btools["Backlog Tools Plugin"] --> cc
  btools --> backlog["Backlog App"]
  dependabot["Dependabot"] --> gha["GitHub Actions"]
  codeql["CodeQL"] --> gha
```

```mermaid
graph LR
  aspire["Aspire"] --> net[".NET"]
  aspiremaui["Aspire.Hosting.Maui"] --> aspire
  aspiremaui --> maui[".NET MAUI"]
  nuget["NuGet"] --> net
  c4["JSdotNet.Generators.C4"] --> aspire
  c4 --> structurizr["Structurizr DSL"]
  insights["Application Insights"] --> otel["OpenTelemetry"]
  style net stroke-dasharray: 4 4
  style maui stroke-dasharray: 4 4
  style structurizr stroke-dasharray: 4 4
  style otel stroke-dasharray: 4 4
```

OpenSpec CLI, Playwright CLI, and PowerShell stand alone.

## Open questions

- `.mcp.json` declares three MCP servers that no chapter registers: Microsoft Learn, the Aspire
  CLI, and Playwright MCP. Whether each is in use, and whether Playwright MCP replaces
  or sits beside Playwright CLI, is not yet recorded.
- The versions come from the defaults. The first project pins the real ones.

## Status ladder

`candidate` → `trial` → `adopted` → `hold` → `retired`, per `devbook-tech.md`. The
file-level rating above is the stack's own: nothing here is past `candidate` until a
chapter says so.
