# Solution Structure

```meta
date: 2026-12-24
related: [.devbook/arc42/05-building-block-view.md#level-1, .devbook/arc42/adr/0005-persistence.md, .devbook/arc42/adr/0007-application-layer.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.month-figures.md#month-figures]
c4: [finance.app.personal, finance.app.banking, finance.app.budgeting, finance.app.kernel, finance.app.core]
```

Finance is a modular monolith with one module per bounded context and feature slices inside each
module. A use case is one file, storage sits inside the module, and each module has one public
contract project.

## Compared with the Default

```meta
```

Adapted from the organization's [0004: Solution Structure](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md):

| Default | Finance |
| --- | --- |
| A `.Api` project per module | Left out: Finance has no HTTP API |
| `App.Web`, `MigrationRunner`, `IntegrationEvents` | Left out: no web host, database, or integration event |
| `MauiServiceDefaults` beside `ServiceDefaults` | One `Finance.ServiceDefaults`, with the MAUI content |
| `Contracts` references the framework only | It may also reference `Finance.SharedKernel`, for Money |
| No shared kernel | `Finance.SharedKernel` holds Money and nothing else |
| `{Company}.{Product}.{Module}` | `Finance.{Module}`; the `finance` context is `Finance.Personal` |
| An endpoint in the use case's file | No endpoint; an MCP tool where an agent uses the case |

## Why

```meta
```

- Code that changes together sits together. A change to a use case touches its one file, and at
  most its spec and its screen.
- Every application of the organization reads the same way, so code and people move between them.
- Module boundaries make the owner of data and contracts explicit.
- Finance reads Banking and Budgeting only through their `.Contracts`, and Budgeting reads Banking
  the same way. A change inside Banking therefore never reaches a Finance rule.
- [Banking](../../domain/banking/context.md) and [Budgeting](../../domain/budgeting/context.md)
  know nothing of Finance's model, so neither references `Finance.Personal.Contracts`.
- [Month Figures](../../domain/finance/domain.month-figures.md#month-figures) stays in Finance,
  because it compares the budget with transactions, subscriptions, and loans.
- [Money](../../domain/finance/domain.md#money) means the same in all three contexts, so nothing
  translates it.
- `Finance.Finance` would read badly, so that module is `Finance.Personal`. The context keeps its
  name.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A use case spread over domain, storage, and contract projects | One small change touches several projects. |
| All contexts in one project | Nothing would stop a Finance rule from reading a bank line. |
| Money copied into each context, or kept in Banking's contracts | Two definitions drift, or every amount depends on Banking. |
| Month Figures moved into Budgeting | Budgeting would then depend on most of Finance's model. |
| Test projects beside the module | Tests are then in two places. |

## Consequences

```meta
```

- The compiler no longer keeps files and HTTP out of `Domain/`. The architecture tests do, so they
  arrive with the first module.
- Two use cases that return the same fields each declare them.
- Every type in the shared kernel couples every context. It holds nothing else until all three
  agree.

## How to Apply

```meta
```

### Solution Layout

```text
src/
  App/        Finance.App.Components      Razor class library: every page and component
              Finance.App.Maui            the Windows application
  Aspire/     Finance.AppHost             development only
              Finance.ServiceDefaults     telemetry and HTTP resilience
  Core/       Finance.Core                references JSdotNet.Handlers; holds the file unit of work
              Finance.SharedKernel        Money, nothing else
  Harness/    Finance.Harness.Bunq, .CryptoPrices, .Cbs
  Finance/    Finance.Personal            the finance context
              Finance.Personal.Contracts
  Banking/    Finance.Banking             the banking context
              Finance.Banking.Contracts
  Budgeting/  Finance.Budgeting           the budgeting context
              Finance.Budgeting.Contracts
tests/        Finance.Personal.UnitTests, Finance.Banking.UnitTests, Finance.Budgeting.UnitTests,
              Finance.App.Components.UnitTests, Finance.IntegrationTests,
              Finance.ArchitectureTests, Finance.E2ETests
Directory.Build.props, Directory.Packages.props, global.json, nuget.config, Finance.slnx
```

### Dependency Rules

| Part | May reference |
| --- | --- |
| A module | Its own `Contracts`, another module's `Contracts`, `Finance.Core`, `Finance.SharedKernel` |
| A `Contracts` project | The framework and `Finance.SharedKernel` |
| `Finance.App.Components` | Every module, to call its handlers; never a file or HTTP API |
| `Finance.App.Maui` | Everything the application ships |

- Nothing under `Domain/` uses files, HTTP, MCP, `Storage/`, or a use case.
- Only `Storage/` reads and writes files.
- Only the bank, price, and price index adapters use HTTP.
- `Finance.ArchitectureTests` enforces every rule above by namespace.

### Module

An area is one aggregate with its use cases. A module with several areas gives each a folder:

```text
src/Finance/Finance.Personal/
  Months/
    Domain/                   aggregates, value objects, domain services, and their rules
    Storage/                  the JSON files of this area
    Commands/                 one file per use case that changes state
    Queries/                  one file per use case that only reads
    IMonthRepository.cs       port for commands, implemented in Storage/
  Loans/
  IPersonalUnitOfWork.cs      the save a command handler ends with
  PersonalModule.cs           AddPersonalModule()
```

`Finance.Budgeting` has one area of its own name, so it leaves the area folder out. An adapter for
an outside source is a folder of the module that needs it, such as `Bunq/` in `Finance.Banking`.

### A Use Case

A use case is one static class with its `Command` or `Query`, its `Response`, and its `Handler`. A
use case an agent calls holds a nested `Tool` class too.

```csharp
namespace Finance.Budgeting.Commands;

public static class AdjustBudget
{
    [ValidatableType]
    public sealed record Command(int Year, int FromMonth, Guid CostCategoryId, Money MonthlyAmount)
        : IAdjustBudgetSpec;

    public sealed record Response(int Year, Guid CostCategoryId, Money MonthlyAmount);

    internal sealed class Handler(IBudgetRepository budgets, IBudgetingUnitOfWork unitOfWork)
        : ICommandHandler<Command, Response>
    {
        private static readonly Error NotFound =
            Error.NotFound("budgeting.budget.not-found", "There is no budget for this year.");

        public async Task<Result<Response>> Handle(Command command, CancellationToken ct)
        {
            if (budgets.Find(command.Year) is not { } budget)
                return NotFound;

            return budget.Adjust(command) switch
            {
                Ok<Budget>(var next) => await SaveAsync(next, command, ct),
                Failure refused => refused,
            };
        }

        private async Task<Result<Response>> SaveAsync(Budget next, Command command, CancellationToken ct)
        {
            budgets.Replace(next);
            return await unitOfWork.SaveChangesAsync(ct) switch
            {
                Ok => new Response(command.Year, command.CostCategoryId, command.MonthlyAmount),
                Failure failed => failed,
            };
        }
    }
}
```

- A behaviour that takes more than one data input takes one `I…Spec` interface from `.Contracts`,
  named after the member: `Budget.Adjust` takes `IAdjustBudgetSpec`. The command implements it.
- A `Response` never carries a domain type of the module, and no use case returns another's.
- Every caller in the process injects the handler's interface. No service sits in front of it.
- A command another module or a screen outside the module sends moves to `.Contracts`, as
  `AdjustBudgetCommand`.

### Naming

| Artifact | Pattern | Example |
| --- | --- | --- |
| Project | `Finance.{Module}[.{Part}]` | `Finance.Banking.Contracts` |
| Area folder | The aggregate's plural | `Months/` |
| Use case | Verb first, in `Commands/` or `Queries/` | `AdjustBudget` |
| Spec | `I{Verb}{Aggregate}{Rest}Spec` | `IAdjustBudgetSpec` |
| Storage port | `I{Aggregate}Repository`, `I{Module}UnitOfWork` | `IBudgetRepository` |
| Registration | `Add{Module}Module` | `AddBudgetingModule` |

Names in code are English.

### Project Properties

A module's main project carries a one-line `<Description>` and its subdomain class in `<C4Tags>`:
`Core` for `Finance.Personal`, `Supporting` for the other two. Both feed the
[generated C4 model](0019-generated-c4-model.md). `Contracts` carries no description.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the name and structure of the organization's record 0004. Was Modularity. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: one project per module with feature folders, `Finance.Personal` for the `finance` context, and English names. | The organization's [ADR 0004](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0004-solution-structure.md); Finance has no code to move. |
| 2026-12-23 | Proposed: a third bounded context, `budgeting`, which Finance reads through its ACL. | The budget has its own lifecycle, apart from the months that compare against it. |
| 2026-10-08 | Proposed: one project per responsibility around the `finance` context, with the store port in `Finance.Domain` and no `.Abstractions` project until a second context exists. | Adopted from the organization's former ADR 0005 (modular monolith) and ADR 0014 (persistence boundaries), as Backlog applies them. |
