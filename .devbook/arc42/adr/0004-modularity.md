# Modularity

```meta
date: 2026-12-23
related: [.devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/08-crosscutting-concepts.md#persistence, .devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0012-bank-connections.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.month-figures.md#month-figures]
c4: [finance.app.personal, finance.app.banking, finance.app.budgeting, finance.app.kernel, finance.app.core]
```

Finance is a modular monolith with one module per bounded context. A module is one project with
a folder per feature, plus a `.Contracts` project with what other modules may read. Modules meet
only through those contracts and a shared kernel that holds Money, and architecture tests check
every boundary.

```text
src/
  App/        Finance.App.Components     every page and component
              Finance.App.Maui           the Windows application
  Aspire/     Finance.AppHost            development only
              Finance.ServiceDefaults    telemetry and HTTP resilience
  Core/       Finance.Core               handler pipeline, file unit of work
              Finance.SharedKernel       Money, nothing else
  Finance/    Finance.Personal           the finance context
              Finance.Personal.Contracts
  Banking/    Finance.Banking            the banking context
              Finance.Banking.Contracts
  Budgeting/  Finance.Budgeting          the budgeting context
              Finance.Budgeting.Contracts
  Harness/    Finance.Harness.Bunq, .CryptoPrices, .Cbs   scripted stand-ins
tests/        one unit test project per module, Finance.App.Components.UnitTests,
              Finance.IntegrationTests, Finance.ArchitectureTests, Finance.E2ETests
```

| Folder in a module's feature | Holds | Must not use |
| --- | --- | --- |
| `Domain/` | Aggregates, value objects, domain services | Files, HTTP, UI, `Storage/`, a use case |
| `Storage/` | Reading and writing that feature's JSON files | UI |
| `Commands/`, `Queries/` | One file per use case, per [the application layer record](0013-application-layer.md) | Another module's internals |

## Why

```meta
related: [.devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/budgeting/domain.budget.md#budget]
```

- Code that changes together sits together. A change to a use case touches one file and at most
  its screen.
- The shape is the organization's
  [ADR 0004](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md),
  so code and people move between applications. Finance has no HTTP API and no database, so it
  has no Api project and no migration project.
- Eight projects hold the models, storage, and contracts. One project per responsibility and
  context needed nine, plus one per bank adapter.
- Finance reads Banking and Budgeting only through their `.Contracts`. Finance's anti-corruption
  layer translates what it reads, so a change inside Banking does not reach a Finance rule.
- [Banking](../../domain/banking/context.md) and [Budgeting](../../domain/budgeting/context.md)
  know nothing of Finance's model, so neither module references `Finance.Personal.Contracts`.
  Budgeting reads Banking's cost categories through `Finance.Banking.Contracts`.
- Budgeting is a module of its own because the
  [budget](../../domain/budgeting/domain.budget.md#budget) has its own lifecycle.
  [Month Figures](../../domain/finance/domain.month-figures.md#month-figures) stays in Finance,
  because it compares the budget with transactions, subscriptions, and loans.
- [Money](../../domain/finance/domain.md#money) means the same in all three contexts, so nothing
  translates it. A `.Contracts` project may therefore reference `Finance.SharedKernel`, which the
  organization's default does not allow. Every type in the kernel couples every context, so it
  holds nothing else until all three agree.
- Names in code are English and start with `Finance`. The module of the `finance` context is
  `Finance.Personal`, because `Finance.Finance` would read badly. The context keeps its name.
- Each module writes only its own files, so the data folder has one writer per file.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| One project per responsibility and context: `.Domain`, `.Storage`, `.Contracts` | One small change touches three projects. Architecture tests guard a folder as well as a project reference does. |
| All contexts in one project | Nothing would stop a Finance rule from reading a bank line, or a month rule from changing the budget. |
| Month Figures moved into Budgeting | Budgeting would then depend on most of Finance's model. |
| Money copied into each context | Two definitions of an amount drift, and Finance would translate an amount it already understands. |
| Money in `Finance.Banking.Contracts` | Every amount in Finance and Budgeting would then depend on Banking. |
| Boundaries checked by review only | Review misses a stray reference. A test fails the build instead. |

## Consequences

```meta
```

- The compiler no longer keeps files and HTTP out of `Domain/`. The architecture tests do, by
  namespace, so they arrive with the first module.
- One architecture test allows HTTP only in the bank, price, and price index adapters.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: one project per module with feature folders, `Finance.Personal` for the `finance` context, and English names. | The organization's [ADR 0004](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md); Finance has no code to move. |
| 2026-12-23 | Proposed: a third bounded context, `budgeting`, which Finance reads through its ACL. | The budget has its own lifecycle, apart from the months that compare against it. |
| 2026-10-08 | Proposed: one project per responsibility around the `finance` context, with the store port in `Finance.Domain` and no `.Abstractions` project until a second context exists. | Adopted from the organization's former ADR 0005 (modular monolith) and ADR 0014 (persistence boundaries), as Backlog applies them. |
