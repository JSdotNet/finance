# 04. Solution Strategy

```meta
related: [.devbook/architecture/09-architecture-decisions.md, .devbook/architecture/01-introduction-and-goals.md#quality-goals, .devbook/architecture/02-constraints.md]
```

Eight moves turn the goals and constraints into an architecture. Each one names the quality
goal it serves and links the record that carries its reasons.

| Move | Serves | Record |
| --- | --- | --- |
| One local-first desktop application | Availability, privacy, low cost | [Frontend](adr/0010-frontend.md) |
| JSON files in a OneDrive folder, which OneDrive backs up | Ownership, durability, low cost | [Persistence](adr/0005-persistence.md) |
| One module per bounded context, with a UI-free model | Testability, durability | [Solution Structure](adr/0004-solution-structure.md) |
| One handler per use case, for screens and agents alike | Testability, durability | [Application Layer](adr/0007-application-layer.md) |
| Immutable aggregates, as a trial | Durability, testability | [Domain Layer](adr/0006-domain-layer.md) |
| Building blocks taken whole | Testability, low cost | [Building blocks](building-blocks/README.md) |
| Signed packages from GitHub Releases | Low cost | [Packaging and Release](adr/0021-packaging-and-release.md) |
| Aspire and Playwright for development | Testability | [Aspire](adr/0003-aspire-configuration-and-infrastructure.md), [Testing](adr/0014-testing.md) |

## Local-first Desktop Application

```meta
related: [.devbook/architecture/adr/0010-frontend.md]
```

Finance is one .NET MAUI Blazor Hybrid application on Windows. MAUI supplies the native
window and full file-system access, and Blazor renders the UI as Razor components inside
[WebView2](12-glossary.md#terms). It has no web API, and its MCP server answers this PC only. The
application needs a network only to fetch from an online source, and an outage there leaves every
record as it was.

## Files as the Store

```meta
related: [.devbook/architecture/adr/0005-persistence.md, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

The records live as JSON files in the data folder, under the user's OneDrive. Finance saves
every file a change touches as one unit. One PC uses the folder, with one running copy of
Finance, so Finance handles no conflict between PCs. OneDrive keeps the backup and version
history.

## Model and Store Independent of the UI

```meta
related: [.devbook/architecture/05-building-block-view.md#level-1, .devbook/architecture/adr/0004-solution-structure.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/domain/finance/context.md]
```

Each module is a plain .NET library with no UI dependency, and the desktop shell composes them.
That keeps the rules testable in memory. It also lets an agent's tool call the use case a screen
calls, so both obey the same rules. An adapter translates each outside source before it reaches a
model.

## Development Orchestration

```meta
related: [.devbook/architecture/07-deployment-view.md#development, .devbook/architecture/08-crosscutting-concepts.md#testability, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/architecture/adr/0014-testing.md]
```

An Aspire AppHost starts the desktop application with a stand-in for each online source, and
shows its logs and traces in the Aspire dashboard. Playwright drives the UI by attaching to
WebView2's debugging port, which [a spike](adr/0014-testing.md#end-to-end-spike) proves first.
Neither Aspire nor Playwright ships to the user.
