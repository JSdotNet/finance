# Modularity

```meta
date: 2026-12-23
related: [.devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/08-crosscutting-concepts.md#persistence, .devbook/arc42/adr/0002-storage.md, .devbook/domain/finance/context.md, .devbook/domain/budgeting/context.md]
```

Finance has one project per responsibility around the single `finance` bounded context.
`Finance.Domain` owns the model and the store interface it needs, `Finance.Storage` implements
that interface, and architecture tests check the boundaries.

## Why

```meta
```

- `Finance.Domain` references no UI, file, or network library. The rules can then be tested in
  memory, and the file format can change without touching a rule.
- The store interface sits next to the code that uses it, in `Finance.Domain`. It is a
  persistence port inside the context, not a contract published to anyone else.
- `Finance.Storage` is the only project that touches the data folder. Persistence-only mapping
  types stay inside it and never reach the model.
- Finance has one bounded context, so there is no module that would consume an
  `.Abstractions` project or need a folder under `src/Modules/`. Both arrive when a second
  bounded context exists.
- Architecture tests check the project references, so a boundary holds even when a change is
  reviewed in a hurry.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A modular monolith with module folders under `src/Modules/` now | It adds a folder level and a registration pattern for modules that do not exist. One context needs neither. |
| A `Finance.Domain.Abstractions` project | Nothing outside the context consumes a contract, so a published surface would have no reader. |
| The store interface in `Finance.Storage` | The model would then depend on the storage project, and the file format would leak into the rules. |
| One project for model, storage, and UI | It leaves the boundaries to review alone, and the model could reach the file system without anyone noticing. |
| Boundaries checked by review only | Review misses a stray project reference. A test fails the build instead. |

## Proposed

```meta
related: [.devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md, .devbook/domain/budgeting/domain.budget.md#budget, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/domain.md#money, .devbook/arc42/adr/0012-bank-connections.md]
c4: [finance.app.banking, finance.app.budgeting, finance.app.kernel]
c4-touches: [finance.app.domain]
```

Finance gets two more bounded contexts, [`banking`](../../domain/banking/context.md) and
[`budgeting`](../../domain/budgeting/context.md), and the standing choice becomes: one project
per responsibility around **each** bounded context, the contexts meeting only through published
contracts and a shared kernel, all checked by architecture tests.

| Project | Holds | References |
| --- | --- | --- |
| `Finance.SharedKernel` | [Money](../../domain/finance/domain.md#money), and nothing else until every context agrees to add a type. | Nothing in Finance. |
| `Finance.Domain` | The `finance` model and its store port, as now. | `Finance.SharedKernel`, `Finance.Banking.Contracts`, `Finance.Budgeting.Contracts` |
| `Finance.Storage` | The `finance` store, as now. | `Finance.Domain` |
| `Finance.Banking.Domain` | The `banking` model, its store port, and the port that yields bank lines. | `Finance.SharedKernel` |
| `Finance.Banking.Storage` | The `banking` store, in its own files in the same data folder. | `Finance.Banking.Domain` |
| `Finance.Banking.Contracts` | Banking's published language: cost categories with their roles, bank accounts with their balance, categorised transactions, and Payment Match answers, as read-only records. | `Finance.SharedKernel` |
| Bank adapters | One per bank, per [Bank Connections](0012-bank-connections.md). | `Finance.Banking.Domain` |
| `Finance.Budgeting.Domain` | The `budgeting` model, which holds the [budget](../../domain/budgeting/domain.budget.md#budget), and its store port. | `Finance.SharedKernel`, `Finance.Banking.Contracts` |
| `Finance.Budgeting.Storage` | The `budgeting` store, in its own files in the same data folder. | `Finance.Budgeting.Domain` |
| `Finance.Budgeting.Contracts` | Budgeting's published language: the budget of a year, as a monthly amount per cost category, in read-only records. | `Finance.SharedKernel` |

- Finance reads Banking only through `Finance.Banking.Contracts`. The translation into
  Finance's own terms is Finance's anti-corruption layer, in `Finance.Domain`, so a change
  inside Banking does not reach a Finance rule.
- `Finance.Banking.Domain` references nothing of Finance but the shared kernel, because
  [Banking](../../domain/banking/context.md) knows nothing of Finance's model.
- Budgeting is a context of its own because the budget has its own lifecycle. The person sets
  it for a year and adjusts it apart from any month.
- [Month Figures](../../domain/finance/domain.month-figures.md#month-figures) stays in Finance,
  because it compares the budget with transactions, subscriptions, and loans. Finance reads the
  budget of a year only through `Finance.Budgeting.Contracts`, translated by its ACL in
  `Finance.Domain`.
- `Finance.Budgeting.Domain` depends on Banking alone, for cost categories by id, read through
  `Finance.Banking.Contracts` by Budgeting's own ACL. It references nothing of Finance's model,
  because [Budgeting](../../domain/budgeting/context.md) knows nothing of it.
- Money moves to `Finance.SharedKernel` because all three models hold amounts and a copy per
  context would drift. Its definition stays on
  [Finance's domain page](../../domain/finance/domain.md#money), which Banking already
  points at. The kernel stays this small on purpose: every type in it couples every context.
- Each context writes only its own files, so the one-writer rule of
  [the storage record](0002-storage.md) holds per context.
- The architecture tests add a rule per row above, and one that no project but a bank
  adapter references an HTTP or CSV library.

Rejected for this proposal:

| Alternative | Why it lost |
| --- | --- |
| Banking as folders inside `Finance.Domain` | Nothing would stop a Finance rule from reading a bank line, which the strategic rules of both contexts forbid. |
| The budget as folders inside `Finance.Domain` | Nothing would stop a month rule from changing the budget, which the person alone adjusts, in Budgeting. |
| Month Figures moved into Budgeting | Budgeting would then read transactions, subscriptions, and loans, and depend on most of Finance's model. |
| Money copied into each context | Two definitions of an amount drift, and Finance would translate an amount it already understands. |
| Money in `Finance.Banking.Contracts` | Banking's model would then depend on its own published language, and Finance's model on Banking for every amount. |
| Re-laying out now to the organization's module shape ([ADR 0003](https://github.com/JSdotNet/Project-Guidelines-MCP/blob/main/arc42/adr/0003-solution-structure.md): `src/<Module>/`, one project per module with `Domain/` and `Storage/` folders, a `.Contracts` project) | It also renames the `finance` context's planned projects, which open question O6 leaves to the first implementation. This proposal keeps the record's own pattern and adds what each further context needs. |

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: a third bounded context, `budgeting`, in `Finance.Budgeting.Domain`, `.Storage`, and `.Contracts`, which Finance reads through its ACL. | The budget has its own lifecycle, apart from the months that compare against it. |
| 2026-10-08 | Proposed: one project per responsibility around the `finance` context, with the store port in `Finance.Domain` and no `.Abstractions` project until a second context exists. | Adopted from the organization's [ADR 0005](https://github.com/JSdotNet/Project-Guidelines-MCP/blob/main/guide/adrs/0005-modular-monolith-structure.md) and [ADR 0014](https://github.com/JSdotNet/Project-Guidelines-MCP/blob/main/guide/adrs/0014-persistence-strategy-and-repository-boundaries.md), as Backlog applies them. |
