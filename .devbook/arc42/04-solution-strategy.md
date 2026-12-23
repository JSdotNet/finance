# 04. Solution Strategy

```meta
related: [.devbook/arc42/09-architecture-decisions.md, .devbook/arc42/01-introduction-and-goals.md#quality-goals]
```

Seven moves turn the goals and constraints into an architecture. Each one names the quality
goal it serves and links the record that carries its reasons.

| Move | Serves | Record or chapter |
| --- | --- | --- |
| One local-first desktop application | Availability, privacy, low cost | [Desktop stack](adr/0001-desktop-stack.md) |
| JSON files in a OneDrive folder, which OneDrive backs up | Ownership, durability, low cost | [Storage](adr/0002-storage.md) |
| One module per bounded context, with a UI-free model | Testability, durability | [Modularity](adr/0004-modularity.md) |
| One handler per use case, for screens and agents alike | Testability, durability | [Application layer](adr/0013-application-layer.md) |
| Immutable aggregates, as a trial | Durability, testability | [Domain layer](adr/0014-domain-layer.md) |
| Signed packages from GitHub Releases | Low cost | [Packaging and release](adr/0016-packaging-and-release.md) |
| Aspire and Playwright for development | Testability | [07. Deployment View](07-deployment-view.md#development) |

## Local-first Desktop Application

```meta
related: [.devbook/arc42/adr/0001-desktop-stack.md]
```

Finance is one .NET MAUI Blazor Hybrid application on Windows. MAUI supplies the native
window and full file-system access, and Blazor renders the UI as Razor components inside
WebView2, Microsoft's embedded Chromium browser control. The application needs a network only to
fetch from an online source, and an outage there leaves every record as it was.

## Files as the Store

```meta
related: [.devbook/arc42/adr/0002-storage.md, .devbook/arc42/08-crosscutting-concepts.md#persistence]
```

The records live as JSON files in the data folder, under the user's OneDrive. Finance saves
every file a change touches as one unit. One PC uses the folder, and OneDrive keeps its backup
and version history.

## Model and Store Independent of the UI

```meta
related: [.devbook/arc42/05-building-block-view.md#level-1, .devbook/domain/finance/context.md]
```

Each module is a plain .NET library with no UI dependency, and the desktop shell composes them.
That keeps the rules testable in memory. It also lets an agent's tool call the use case a screen
calls, so both obey the same rules. An adapter translates each outside source before it reaches a
model.

## Development Orchestration

```meta
related: [.devbook/arc42/07-deployment-view.md#development, .devbook/arc42/08-crosscutting-concepts.md#testability]
```

An Aspire AppHost starts the desktop application with a stand-in for each online source, and
shows its logs and traces in the Aspire dashboard. Playwright drives the UI by attaching to
WebView2's debugging port, which [a spike](adr/0011-test-stack.md#end-to-end-spike) proves first.
Neither Aspire nor Playwright ships to the user.
