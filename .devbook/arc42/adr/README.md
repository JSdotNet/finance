# Architecture Decisions

```meta
index: root
related: [.devbook/arc42/09-architecture-decisions.md]
```

One record per concern. A new decision on a concern changes its record and adds a row to the
record's history.

| Concern | Standing choice | Status |
| --- | --- | --- |
| [Desktop stack](0001-desktop-stack.md) | One .NET MAUI Blazor Hybrid application on .NET 11, Windows only, started by Aspire in development. | proposed |
| [Storage](0002-storage.md) | JSON files in a folder under the user's OneDrive, for one PC, saved as one unit per command, with no database and no sync service. | proposed |
| [Runtime](0008-runtime.md) | .NET 11 and C# 15 in every project, SDK pinned in `global.json`, one build policy with every warning an error, in a `.slnx` solution. | proposed |
| [Package management](0007-package-management.md) | Central Package Management with transitive pinning, lock files, and a minimum publish age of 72 hours. | proposed |
| [Orchestration](0006-orchestration.md) | Aspire 17 in development only, which starts the MAUI application and scripted stand-ins for the online sources. | proposed |
| [Observability](0005-observability.md) | OpenTelemetry through `Finance.ServiceDefaults` with no financial data, a local log, and Application Insights as an opt-in. | proposed |
| [Modularity](0004-modularity.md) | A modular monolith: one project per bounded context with feature folders, a `.Contracts` project each, and a shared kernel for Money. | proposed |
| [Error handling](0003-error-handling.md) | Expected outcomes are the union `Result<T>` of `JSdotNet.Results`, and technical faults stay exceptions until the pipeline. | proposed |
| [Scripting](0009-scripting.md) | One file per task under `scripts/`: PowerShell 7 to run commands, a C# file-based app for logic. | proposed |
| [Styling](0010-styling.md) | Every colour, font, size, and spacing value is a CSS custom property declared once in the UI library, with values owned by `.devbook/design/`. | proposed |
| [Bank connections](0012-bank-connections.md) | bunq through its REST API with a personal API key, on the person's command, secrets per PC under DPAPI; RegioBank through a CSV file. | proposed |
| [Test stack](0011-test-stack.md) | One C# test set on xUnit v3, with bUnit, knockout tests, and Playwright driving the real Windows application under Aspire. | proposed |
| [Application layer](0013-application-layer.md) | One handler per use case in the `JSdotNet.Handlers` pipeline, called in process by screens and MCP tools. | proposed |
| [Domain layer](0014-domain-layer.md) | Immutable aggregates as a trial, with named rules only for invariants that refuse a change. | proposed |
| [MCP server](0015-mcp-server.md) | The running application serves four tools for importing and budgeting to an agent on the same PC, over local HTTP. | proposed |
| [Packaging and release](0016-packaging-and-release.md) | A signed MSIX from GitHub Releases, updated through App Installer. | proposed |
