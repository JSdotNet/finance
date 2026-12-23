# 05. Building Block View

```meta
related: [.devbook/arc42/04-solution-strategy.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md]
```

Finance is one deployable application built from a few .NET projects. The project names
below are the planned ones; no code exists yet, and the first implementation may rename them.
What the `finance` model contains is the authority of
[`.devbook/domain/finance/`](../domain/finance/context.md), so this view names the model
project without restating its contents.

## Level 1

```meta
related: [.devbook/arc42/03-context-and-scope.md#business-context, .devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0004-modularity.md#proposed]
```

![Building Blocks: Finance desktop application](c4:level-1)

| Block | Responsibility |
| --- | --- |
| `Finance.Desktop` | The .NET MAUI Blazor Hybrid executable. It opens the window, hosts WebView2, and wires the other projects together. |
| `Finance.UI` | A Razor class library with every page and component. With no file access, another host can render it. |
| `Finance.Domain` | The `finance` model and the store interface it needs. It references no UI, file, or network library. |
| `Finance.Storage` | Implements the store interface against JSON files in the data folder, per [the storage record](adr/0002-storage.md). |
| Integration adapter | Not built. See [Integration Seam](#integration-seam). |
| Banking and the bank adapters | Proposed. See [Integration Seam](#integration-seam). |
| Budgeting | Proposed: the yearly budget per cost category. See [Modularity](adr/0004-modularity.md#proposed). |

The model sits at the centre and depends on nothing else in Finance. Storage depends on the
model, never the reverse, so the file format can change without touching a rule.

## Development Harness

```meta
related: [.devbook/arc42/07-deployment-view.md#development, .devbook/arc42/08-crosscutting-concepts.md#testability]
```

![Development Harness](c4:development-harness)

These projects exist only for development and never ship to the user.

- `Finance.AppHost` is the Aspire 17 entry point that starts the application and its dashboard. It is a `Microsoft.NET.Sdk` project that adds the others by path with `AddDotnetProject`, per [orchestration](adr/0006-orchestration.md). It also starts `Finance.Web` when that is built.
- `Finance.ServiceDefaults` adds OpenTelemetry and health checks to every project that references it: `Finance.Desktop`, and `Finance.Web` when that is built.
- `Finance.Web` is optional. It hosts `Finance.UI` in an ordinary browser over a throwaway data folder, so Playwright can run without the MAUI shell. It is a test harness, not a second channel. [11. Risks and Technical Debt](11-risks-and-technical-debt.md#open-questions) keeps open whether to build it.

## Integration Seam

```meta
related: [.devbook/arc42/11-risks-and-technical-debt.md#open-questions, .devbook/arc42/08-crosscutting-concepts.md#external-integration, .devbook/arc42/adr/0012-bank-connections.md, .devbook/arc42/adr/0004-modularity.md#proposed, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md]
c4: [finance.app.bunqadapter, finance.app.csvadapter, finance.app.banking, finance.app.budgeting, finance.app.kernel]
```

![Banking, Budgeting, and the bank adapters](c4:banking)

Every outside source reaches a model through an adapter project that translates its data into
that model's own terms. The adapter acts as an anti-corruption layer, so no external type
reaches `Finance.Domain` or Banking's model.

- **bunq and RegioBank:** one adapter per bank yields [bank lines](../domain/banking/domain.md#bank-line)
  to Banking, per [Bank Connections](adr/0012-bank-connections.md). Finance reads Banking's
  published language, per the proposal in [Modularity](adr/0004-modularity.md#proposed).
- **Other online sources:** a crypto price service and CBS open data still wait for a
  concrete design, in the reserved Integration adapter.

[Budgeting](../domain/budgeting/context.md) reaches no outside source. It reads Banking's cost
categories through its own ACL, and Finance reads Budgeting's budget of a year through
Finance's ACL, per [Modularity](adr/0004-modularity.md#proposed).
