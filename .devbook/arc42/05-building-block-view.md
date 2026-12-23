# 05. Building Block View

```meta
related: [.devbook/arc42/04-solution-strategy.md, .devbook/arc42/adr/0004-modularity.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md]
```

Finance is one deployable application built as a modular monolith. No code exists yet, so this
view shows the planned parts. [Modularity](adr/0004-modularity.md) holds the project layout and
its reasons. What a module's model contains is the authority of its `context.md`.

## Level 1

```meta
related: [.devbook/arc42/03-context-and-scope.md#business-context, .devbook/arc42/adr/0001-desktop-stack.md, .devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0004-modularity.md, .devbook/arc42/adr/0013-application-layer.md, .devbook/arc42/adr/0015-mcp-server.md]
c4: [finance.app]
```

![Building Blocks: Finance desktop application](c4:level-1)

| Block | Responsibility |
| --- | --- |
| `Finance.App.Maui` | The executable. It opens the window, hosts WebView2, and registers every module. |
| `Finance.App.Components` | A Razor class library with every page and component. It has no file access. |
| MCP server | Offers importing and budgeting to an agent on the same PC, per [its record](adr/0015-mcp-server.md). |
| `Finance.Personal` | The module of the [`finance`](../domain/finance/context.md) context. |
| `Finance.Banking` | The module of the [`banking`](../domain/banking/context.md) context, with one adapter per bank. |
| `Finance.Budgeting` | The module of the [`budgeting`](../domain/budgeting/context.md) context. |
| `Finance.Core` | The handler pipeline, and the file unit of work that every module saves through. |
| `Finance.SharedKernel` | [Money](../domain/finance/domain.md#money), and nothing else. |

`Finance.ServiceDefaults` is left out of the view. It adds telemetry and HTTP resilience to the
application, as [Observability](adr/0005-observability.md) describes.

Inside a module the model depends on nothing around it. Storage depends on the model, never the
reverse, so the file format can change without touching a rule.

## Development Harness

```meta
related: [.devbook/arc42/07-deployment-view.md#development, .devbook/arc42/08-crosscutting-concepts.md#testability, .devbook/arc42/adr/0006-orchestration.md, .devbook/arc42/adr/0011-test-stack.md]
c4: [harness]
```

![Development Harness](c4:development-harness)

These projects exist only for development and never ship to the user.

- `Finance.AppHost` is the Aspire entry point, per [Orchestration](adr/0006-orchestration.md).
- The source stand-ins answer from scripted cases: a success, a refusal, a timeout. A failure is
  then as easy to run as a success.
- `Finance.E2ETests` drives the real Windows application. A web host for tests,
  `Finance.App.Web`, is built only if [the spike](adr/0011-test-stack.md#end-to-end-spike) shows
  that this is unreliable.

## Integration Seam

```meta
related: [.devbook/arc42/08-crosscutting-concepts.md#external-integration, .devbook/arc42/adr/0012-bank-connections.md, .devbook/arc42/adr/0004-modularity.md, .devbook/domain/banking/context.md, .devbook/domain/finance/domain.price-refresh.md, .devbook/domain/finance/domain.price-index.md]
c4: [finance.app.bunqadapter, finance.app.csvadapter, finance.app.priceadapter, finance.app.indexadapter]
```

![Adapters for the outside sources](c4:adapters)

Every outside source reaches a model through an adapter that translates its data into that
model's own terms. The adapter acts as an anti-corruption layer, so no external type reaches a
model. It is a folder in the module that needs the data, not a project.

- **bunq and RegioBank:** each adapter yields [bank lines](../domain/banking/domain.md#bank-line)
  to Banking, per [Bank Connections](adr/0012-bank-connections.md).
- **Crypto prices:** the adapter feeds
  [Price Refresh](../domain/finance/domain.price-refresh.md). Choosing the service
  is [out of scope](03-context-and-scope.md#out-of-scope) here.
- **Consumer price index:** the adapter reads CBS open data for
  [Price Index](../domain/finance/domain.price-index.md).

[Budgeting](../domain/budgeting/context.md) reaches no outside source.

## Generated Model

```meta
related: [.devbook/arc42/09-architecture-decisions.md#organization-decisions, .devbook/arc42/07-deployment-view.md#build-and-release]
```

The C4 views below the system context come from the code as soon as there is code, per the
organization's
[ADR 0019](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0019-generated-c4-model.md).

| Level | Written by | From |
| --- | --- | --- |
| System context | A person | `workspace.dsl` |
| Containers | `c4-containers` | The AppHost's resources |
| Components | `c4-components` | The project references, and each context's `context.md` |
| Code | `c4-code` | The types of each domain model |

The three procedures are set up with the repository's agent tooling, before the first project.
Until the first projects exist, the views in this chapter are drawn by hand. The pull request
that adds those projects generates the levels for the first time. From then on CI fails when the
component or code level is out of date.
