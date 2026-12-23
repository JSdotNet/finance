# Technology Graph

```meta
rating: candidate
index: root
```

This file is the map of everything this repository builds with, and the layer files hold one
chapter per technology. The stack is .NET 11 with Aspire 17 orchestration, per
[the runtime record](../arc42/adr/0008-runtime.md) and
[the orchestration record](../arc42/adr/0006-orchestration.md). The stack's chapters come from the
decision records, because no project exists yet. Once one does,
`.devbook/_tools/devbook-tech/dotnet-packages.mjs` reads the real packages and their versions.

## Layers

| File | Covers |
| --- | --- |
| `shared.md` | The runtime, the language, and the packages every module builds on |
| `desktop.md` | The Windows application, its packaging, and the outside services it calls |
| `testing.md` | The one C# test set |
| `tooling.md` | Development, AI, build, CI/CD, and governance tooling |

A layer file is created when it has a chapter to hold.

## Graph

An arrow points from a technology to the one it sits on. The graph is split by layer, and a
dashed box belongs to another layer.

**Shared**

```mermaid
graph LR
  csharp["C#"] --> net[".NET"]
  results["JSdotNet.Results"] --> csharp
  domain["JSdotNet.Domain"] --> results
  validation["JSdotNet.Validation"] --> results
  handlers["JSdotNet.Handlers"] --> results
  handlers --> validation
  otel["OpenTelemetry"] --> net
  json["JSON"]
```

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
  dpapi["Windows Data Protection API"] --> windows
  msix["MSIX"] --> windows
  mcp["Model Context Protocol C# SDK"] --> net
  http["Microsoft.Extensions.Http.Resilience"] --> net
  insights["Application Insights"] --> otel["OpenTelemetry"]
  style net stroke-dasharray: 4 4
  style otel stroke-dasharray: 4 4
```

bunq API and CBS Open Data stand alone.

**Testing**

```mermaid
graph LR
  xunit["xUnit v3"] --> net[".NET"]
  nsub["NSubstitute"] --> xunit
  bogus["Bogus"] --> xunit
  awesome["AwesomeAssertions"] --> xunit
  arch["NetArchTest"] --> xunit
  proofs["JSdotNet.Domain.Testing"] --> xunit
  proofs --> domain["JSdotNet.Domain"]
  bunit["bUnit"] --> xunit
  bunit --> blazor["Blazor Hybrid"]
  pwnet["Playwright for .NET"] --> xunit
  pwnet --> webview["WebView2"]
  pwnet --> aspire["Aspire"]
  style net stroke-dasharray: 4 4
  style domain stroke-dasharray: 4 4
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
  aspire["Aspire"] --> net[".NET"]
  aspiremaui["Aspire.Hosting.Maui"] --> aspire
  aspiremaui --> maui[".NET MAUI"]
  nuget["NuGet"] --> net
  c4["JSdotNet.Generators.C4"] --> net
  style net stroke-dasharray: 4 4
  style maui stroke-dasharray: 4 4
```

OpenSpec CLI and Playwright CLI stand alone.

## Open questions

- `.mcp.json` declares three MCP servers that no chapter registers: Microsoft Learn, the Aspire
  CLI, and Playwright MCP. Whether each is in use, and whether Playwright MCP replaces
  or sits beside Playwright CLI, is not yet recorded.
- The `JSdotNet.*` chapters carry no version. The first project pins them.

## Status ladder

`candidate` → `trial` → `adopted` → `hold` → `retired`, per `devbook-tech.md`. The
file-level rating above is the stack's own: nothing here is past `candidate` until a
chapter says so.
