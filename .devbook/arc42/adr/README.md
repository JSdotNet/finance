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
| [Storage](0002-storage.md) | JSON files in a folder under the user's OneDrive, replicated by the OneDrive client, with no database and no sync service. | proposed |
| [Runtime](0008-runtime.md) | .NET 11 and C# 15 in every project, SDK pinned in `global.json`, set once in `Directory.Build.props`, in a `.slnx` solution. | proposed |
| [Package management](0007-package-management.md) | Central Package Management, with every version in `Directory.Packages.props`, transitive pinning on, and lock files. | proposed |
| [Orchestration](0006-orchestration.md) | Aspire 17 in development only, through a `Microsoft.NET.Sdk` `Finance.AppHost` that adds projects with `AddDotnetProject`, and `Finance.ServiceDefaults`; nothing from Aspire ships to the user. | proposed |
| [Observability](0005-observability.md) | OpenTelemetry through `Finance.ServiceDefaults`, exported only under the AppHost, with no financial values in telemetry. | proposed |
| [Modularity](0004-modularity.md) | One project per responsibility around the `finance` context, with the store port in `Finance.Domain`, checked by architecture tests. | proposed |
| [Error handling](0003-error-handling.md) | Expected outcomes cross the application boundary as `Result` or `Result<T>`, and technical faults stay exceptions. | proposed |
| [Scripting](0009-scripting.md) | Repository automation as .NET 11 file-based apps under `scripts/`, run with `dotnet run`. | proposed |
| [Styling](0010-styling.md) | Every colour, font, size, and spacing value is a CSS custom property declared once in `Finance.UI`, with values owned by `.devbook/design/`. | proposed |
| [Bank connections](0012-bank-connections.md) | bunq through its REST API with a personal API key, on the person's command, secrets per PC under DPAPI; RegioBank through a CSV file. | proposed |
| [Test stack](0011-test-stack.md) | xUnit v3 on Microsoft Testing Platform, NSubstitute, Bogus, AwesomeAssertions, NetArchTest, and `@playwright/test` under Aspire. | proposed |
