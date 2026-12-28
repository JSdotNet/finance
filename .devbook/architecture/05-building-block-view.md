# 05. Building Block View

```meta
related: [.devbook/architecture/04-solution-strategy.md, .devbook/architecture/adr/0004-solution-structure.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md]
```

Finance is one deployable application built as a modular monolith. No code exists yet, so this
view shows the planned parts. [Solution Structure](adr/0004-solution-structure.md) holds the
project layout and its reasons. What a module's model contains is the authority of its `context.md`.

## Level 1

```meta
related: [.devbook/architecture/03-context-and-scope.md#business-context, .devbook/architecture/adr/0010-frontend.md, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0004-solution-structure.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0016-setting-up-mcp.md]
c4: [finance.app]
```

![Building Blocks: Finance desktop application](c4:level-1)

| Block | Responsibility |
| --- | --- |
| `Finance.App.Maui` | The executable. It opens the window, hosts WebView2, and registers every module. |
| `Finance.App.Components` | A Razor class library with every page and component. It has no file access. |
| MCP server | Offers importing and budgeting to an agent on the same PC, per [its record](adr/0016-setting-up-mcp.md). |
| `Finance.Personal` | The module of the [`finance`](../domain/finance/context.md) context. |
| `Finance.Banking` | The module of the [`banking`](../domain/banking/context.md) context, with one adapter per bank. |
| `Finance.Budgeting` | The module of the [`budgeting`](../domain/budgeting/context.md) context. |
| `Finance.Core` | The file unit of work every module saves through, and the reference to the [handler pipeline](building-blocks/handler-pipeline.md). |
| `Finance.SharedKernel` | [Money](../domain/finance/domain.md#money), and nothing else. |

[`Finance.ServiceDefaults`](12-glossary.md#terms) is left out of the view. It ships inside the
application, and sends nothing off the PC unless the user
[switches that on](adr/0012-observability.md#how-to-apply).

Inside a module the model depends on nothing around it. Storage depends on the model, never the
reverse, so the file format can change without touching a rule.

## Building Blocks

```meta
related: [.devbook/architecture/building-blocks/README.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0006-domain-layer.md]
```

![Building blocks Finance takes whole](c4:building-blocks)

Finance takes these `JSdotNet.*` packages whole. The
[building block index](building-blocks/README.md) says what each one gives, and which two Finance
leaves out. Two more blocks run at development time:
[C4 Generator](building-blocks/c4-generator.md) and
[CI/CD Pipeline](building-blocks/ci-cd-pipeline.md).

## Parts Finance Writes

```meta
related: [.devbook/architecture/adr/README.md]
```

| Part | Responsibility | Decided in |
| --- | --- | --- |
| Module | One bounded context: its model, use cases, storage, and contract | [0004 Module](adr/0004-solution-structure.md#module) |
| Domain model | Aggregates, value objects, and domain services that hold the rules | [0006](adr/0006-domain-layer.md) |
| Storage | The JSON files of one module, and its repositories | [0005](adr/0005-persistence.md) |
| File unit of work | Saves every file a command changed as one | [0005 Saving Several Files as One](adr/0005-persistence.md#saving-several-files-as-one) |
| Change notices | Tell open screens what changed | [0008](adr/0008-messaging.md) |
| Tools for an agent | Importing and budgeting over MCP | [0016](adr/0016-setting-up-mcp.md) |
| AppHost | What a development run starts | [0003 AppHost](adr/0003-aspire-configuration-and-infrastructure.md#apphost) |
| ServiceDefaults | Telemetry and HTTP resilience | [0012 ServiceDefaults](adr/0012-observability.md#servicedefaults) |
| Test harness | Fake adapters and stand-ins for the online sources | [0014 Test Harness](adr/0014-testing.md#test-harness) |

Finance has no HTTP API, outbox, notifications to a person, or storage for uploaded files. No use case
needs one.

## Development Harness

```meta
related: [.devbook/architecture/07-deployment-view.md#development, .devbook/architecture/08-crosscutting-concepts.md#testability, .devbook/architecture/adr/0003-aspire-configuration-and-infrastructure.md, .devbook/architecture/adr/0014-testing.md]
c4: [harness]
```

![Development Harness](c4:development-harness)

These projects exist only for development and never ship to the user.

- `Finance.AppHost` is the Aspire entry point, per
  [its record](adr/0003-aspire-configuration-and-infrastructure.md#apphost).
- The source stand-ins answer from scripted cases: a success, a refusal, a timeout. A failure is
  then as easy to run as a success.
- `Finance.E2ETests` drives the real Windows application. A web host for tests,
  `Finance.App.Web`, is built only if [the spike](adr/0014-testing.md#end-to-end-spike) shows
  that this is unreliable.

## Integration Seam

```meta
related: [.devbook/architecture/08-crosscutting-concepts.md#external-integration, .devbook/architecture/adr/0020-bank-connections.md, .devbook/architecture/adr/0004-solution-structure.md, .devbook/domain/banking/context.md, .devbook/domain/finance/domain.price-refresh.md, .devbook/domain/finance/domain.price-index.md]
c4: [finance.app.bunqadapter, finance.app.csvadapter, finance.app.priceadapter, finance.app.indexadapter]
```

![Adapters for the outside sources](c4:adapters)

Every outside source reaches a model through an [adapter](12-glossary.md#terms). It acts as an
anti-corruption layer, so no external type reaches a model. It is a folder in the module
that needs the data, not a project.

- **bunq and RegioBank:** each adapter yields [bank lines](../domain/banking/domain.md#bank-line)
  to Banking, per [Bank Connections](adr/0020-bank-connections.md).
- **Crypto prices:** the adapter feeds
  [Price Refresh](../domain/finance/domain.price-refresh.md). Choosing the service
  is [out of scope](03-context-and-scope.md#out-of-scope) here.
- **Consumer price index:** the adapter reads CBS open data for
  [Price Index](../domain/finance/domain.price-index.md).

[Budgeting](../domain/budgeting/context.md) reaches no outside source.

## Generated Model

```meta
related: [.devbook/architecture/adr/0019-generated-c4-model.md, .devbook/architecture/building-blocks/c4-generator.md]
```

Until the first projects exist, the views in this chapter are drawn by hand. After that the code
writes them, as [Generated C4 Model](adr/0019-generated-c4-model.md) sets out.
