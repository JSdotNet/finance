# Solution Structure

```meta
date: 2026-12-24
related: [.devbook/architecture/05-building-block-view.md#level-1, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0007-application-layer.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.month-figures.md#month-figures]
c4: [finance.app.personal, finance.app.banking, finance.app.budgeting, finance.app.kernel, finance.app.core]
```

Finance is a modular monolith with one module per bounded context and feature slices inside each
module. A use case is one file, storage sits inside the module, and each module has one public
contract project.

## Why

```meta
```

- Code that changes together sits together. A change to a use case touches its one file, and at
  most its spec and its screen.
- A response changes for one caller at a time, because no other use case shares it.
- A module can grow, or be extracted, without a new layout.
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
| A use case spread over domain, storage, and contract projects | One small change touches several projects, and every use case shares one wide record. |
| All contexts in one project | Nothing would stop a Finance rule from reading a bank line. |
| Money copied into each context, or kept in Banking's contracts | Two definitions drift, or every amount depends on Banking. |
| Month Figures moved into Budgeting | Budgeting would then depend on most of Finance's model. |
| A project per module only for its data | It pays off when two hosts store in different ways, and Finance has one host. |
| A simpler shape for a small module, such as Budgeting | Two shapes to know, and a new layout when it grows. |
| Test projects beside the module | Tests are then in two places. |

## Consequences

```meta
```

- The compiler no longer keeps files and HTTP out of `Domain/`. The architecture tests do, so they
  arrive with the first module.
- A small module such as Budgeting carries some structure it does not need yet.
- Boundaries between modules need review as well. A test sees a reference, but not a rule that sits in
  the wrong module.
- Two use cases that return the same fields each declare them.
- Every type in the shared kernel couples every context. It holds nothing else until all three
  agree.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| An `.Api` project per module, and an endpoint in the use case's file | None; an [MCP tool](0016-setting-up-mcp.md) where an agent uses the case | Finance has no HTTP API. |
| A web host, a migration runner, and a project for integration events | None | Finance has no website, database, or integration event. |
| A data project per storage technology | None | One host stores in one way, so `Storage/` stays inside the module. |
| A separate `MauiServiceDefaults` | One `Finance.ServiceDefaults` | The MAUI application is the only one that ships. |
| `Contracts` references the framework only | It may also reference `Finance.SharedKernel` | A budget line carries Money. |
| No shared kernel | `Finance.SharedKernel` holds Money and nothing else | Money means the same in all three contexts. |
| Screens call a module through a typed HTTP client | They inject its handlers | Everything runs in one process. |
| `{Company}.{Product}.{Module}` | `Finance.{Module}` | The product is the owner's own. `Finance.Personal` is the exception [below](#naming). |
| A version on each command | None | One PC writes, per [Persistence](0005-persistence.md). |
| A diagram of the project references | The [table of rules](#dependency-rules) | The [component view](../05-building-block-view.md#level-1) draws the references. |
| Route constants for the typed client, a `Map{UseCase}` per endpoint, and a module's reference to ServiceDefaults for `ToProblem()` | None | They belong to the HTTP API. |
| A record shared in `Contracts` because its data leaves the process, such as a sync payload | None | No data leaves the process in an agreed shape. |
| Modules in different hosts talk through integration events or a typed client | None | Every module is registered in the one application. |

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

- The solution folders of `Finance.slnx` mirror `src/` and `tests/`.
- No test project sits inside `src/`. A module has one unit test project of its own.
- A small module has the same shape as a large one.
- `Core/` holds `Finance.Core`, which passes the [handler pipeline](../building-blocks/handler-pipeline.md)
  and the [domain rules](../building-blocks/domain-rules.md) on to every module.

### Dependency Rules

| Part | May reference |
| --- | --- |
| A module | Its own `Contracts`, another module's `Contracts`, `Finance.Core`, `Finance.SharedKernel` |
| A `Contracts` project | The framework and `Finance.SharedKernel` |
| `Finance.App.Components` | Every module, to call its handlers; never a file or HTTP API |
| `Finance.App.Maui` | Everything the application ships |

- Nothing under `Domain/` uses files, HTTP, MCP, `Storage/`, or a use case.
- Only `Storage/` reads and writes files, with one exception. An import adapter may read the file the user
  picked, such as a [RegioBank CSV file](0020-bank-connections.md). It never writes one.
- Only the bank, price, and price index adapters use HTTP.
- `Contracts` references nothing of its own module. It holds the commands and queries other code sends,
  their responses, and the `I…Spec` interfaces.
- `Finance.ArchitectureTests` enforces every rule above by namespace, which follows the folder. Each
  production project carries an `AssemblyReference` marker type for it.

### Module

A module owns one business capability: its model, its use cases, its files, and its contract. A new
module is created for a capability with its own data and rules, never for a technical layer.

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
  IPersonalUnitOfWork.cs      the save a command handler ends with, implemented in Storage/
  PersonalTelemetry.cs        the ActivitySource of the module
  PersonalModule.cs           AddPersonalModule()
src/Finance/Finance.Personal.Contracts/
  the specs, and what other modules send
```

`Commands/` and `Queries/` put the kind of a use case in its namespace. The architecture tests can then
check the rules for a query by folder.

The module emits its own traces and metrics through one `ActivitySource` and `Meter` named after it, per
[Observability](0012-observability.md).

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

- `Command`, `Query`, and `Response` are `sealed record` types. A command or query is a
  `[ValidatableType]` and carries the validation attributes.
- A use-case class holds one handler, and its `Tool` calls that handler and no other. There is no mediator.
- The handler builds its `Response` inline. There is no `DataTransferObjects/` folder and no mapper per
  aggregate.
- A `Response` never carries a domain type of the module, and no use case returns another's.
- A command handler loads and adds through a repository. A query handler takes `IReadOnly<T>`, per
  [Read Side](0005-persistence.md#read-side), and nothing under `Queries/` takes a repository or a unit
  of work.

### Spec Interfaces

A behaviour or factory that takes more than one data input takes one `I…Spec` interface from
`.Contracts`. The command implements it, so the handler passes the command on and unpacks nothing:

```csharp
// Finance.Budgeting.Contracts
public interface IAdjustBudgetSpec
{
    int FromMonth { get; }
    Guid CostCategoryId { get; }
    Money MonthlyAmount { get; }
}
```

- The spec is named after the member that takes it: the member's verb, the aggregate, then the rest of
  the member's name. A factory's verb is `Create`. Renaming the member renames its spec. The two
  `Loan` members only show the pattern.

  | Member | Spec |
  | --- | --- |
  | `Budget.Adjust` | `IAdjustBudgetSpec` |
  | `Loan.Create` | `ICreateLoanSpec` |
  | `Loan.ChangeInterestRate` | `IChangeLoanInterestRateSpec` |

- Two members never share a spec.
- A command implements the spec of the one member its handler calls.
- The clock, a new id, and a service stay separate parameters and do not count as data. Once there is a
  spec, an id that belongs to its data, such as `CostCategoryId`, travels in it.
- A spec is input only. A behaviour returns a `Result`, never a spec.
- A spec holds framework types, Money, or an enum declared beside it, because `.Contracts` cannot see
  the module.
- Any other value object counts as one input. The handler creates it through its factory and passes it
  beside the spec.

A command can carry two kinds of attribute. The rule in this example is made up:

```csharp
[ValidatableType]
public sealed record Command(
    int Year, [Range(1, 12)] int FromMonth, Guid CostCategoryId, [Rule<AmountIsNotNegative>] Money MonthlyAmount)
    : IAdjustBudgetSpec;
```

- `[Range]` is a limit against absurd input.
- `[Rule<T>]` asks the domain's own guard before the budget loads, per
  [Validation](../building-blocks/validation.md).

### Sending a Command from Other Code

Every caller in the process injects `ICommandHandler<TCommand, TResult>` or
`IQueryHandler<TQuery, TResult>` and calls it: a screen, an MCP tool, or another module. No service sits
in front of a handler, and no caller validates the command first, because the
[pipeline](../building-blocks/handler-pipeline.md) does.

`Command` and `Response` stay nested until another module, or a screen outside the module, sends them. They
then move to `.Contracts` as `AdjustBudgetCommand` and `AdjustBudgetResponse`, and `AdjustBudget` keeps
its handler. A command there stays a `[ValidatableType]`, with two differences:

- `.Contracts` has an `Add{Module}Contracts()` that calls `AddValidation()`, and `Add{Module}Module`
  calls it. Without it the command is never validated, and nothing reports that.
- It carries framework attributes only. `[Rule<T>]` needs the module's rules, which `.Contracts` cannot
  see, so the aggregate alone enforces those.

### Registration

One `Add{Module}Module` registers every handler under its interface inside `AddHandlers`, with the
repositories, the unit of work, and an `IReadOnly<T>` per record type of the module:

```csharp
namespace Finance.Budgeting;

public static class BudgetingModule
{
    public static IServiceCollection AddBudgetingModule(this IServiceCollection services) => services
        .AddValidation() // generated per assembly, so the module that holds the commands calls it
        .AddScoped<IBudgetRepository, BudgetRepository>()
        .AddScoped<IReadOnly<Budget>, BudgetRecords>() // the records in memory, for queries
        .AddScoped<IBudgetingUnitOfWork, BudgetingUnitOfWork>()
        .AddHandlers(handlers => handlers
            .AddScoped<ICommandHandler<AdjustBudget.Command, AdjustBudget.Response>, AdjustBudget.Handler>()
            .AddScoped<IQueryHandler<GetBudget.Query, GetBudget.Response>, GetBudget.Handler>());
}
```

`AddHandlers` wraps every handler in the
[pipeline](../building-blocks/handler-pipeline.md#registration).

### Naming

| Artifact | Pattern | Example |
| --- | --- | --- |
| Project | `Finance.{Module}[.{Part}]` | `Finance.Banking.Contracts` |
| Module folder | The module name alone, or the context's for `Finance.Personal` | `Banking/`, `Finance/` |
| Area folder | The aggregate's plural | `Months/` |
| Use case | A static class and its file, verb first, in `Commands/` or `Queries/` | `AdjustBudget` |
| Inside a use case | `Command` or `Query`, `Response`, `Handler`, `Tool` | `AdjustBudget.Command` |
| Command sent from outside the module | `{UseCase}Command` and `{UseCase}Response`, in `Contracts` | `AdjustBudgetCommand` |
| Spec | `I{Verb}{Aggregate}{Rest}Spec` | `IAdjustBudgetSpec` |
| Storage port | `I{Aggregate}Repository`, `I{Module}UnitOfWork` | `IBudgetRepository` |
| Registration | `Add{Module}Module` | `AddBudgetingModule` |
| Test project | `{Project}.UnitTests` | `Finance.Banking.UnitTests` |

Names in code are English.

### Project Properties

A module's main project carries a one-line `<Description>` and its subdomain class in `<C4Tags>`:
`Core` for `Finance.Personal`, `Supporting` for the other two. Both feed the
[generated C4 model](0019-generated-c4-model.md).

```xml
<PropertyGroup>
  <Description>Plans a monthly amount per cost category for each year.</Description>
  <C4Tags>Supporting</C4Tags>
</PropertyGroup>

<ItemGroup>
  <InternalsVisibleTo Include="Finance.Budgeting.UnitTests" /> <!-- handlers are internal -->
</ItemGroup>
```

- Every production project has a `<Description>`, except a `Contracts` project. The generator describes a
  component from the first of its projects by path. A description on `Contracts` could take that place.
- The `context.md` of each context names its component in `c4` and its two folders in `code`.

### What to Avoid

- A test project inside `src/`, or a second, simpler layout for one module.
- A file that two modules write, or a module that reads another module's files.
- A service interface, a storage type, or logic in `Contracts`, apart from its `AddValidation()` call.
- One `Contracts` project for the whole solution.
- A business rule in a handler, a repository, a screen, or a tool.
- A query handler that loads an aggregate, or a repository that saves by itself.
- A `DataTransferObjects/` folder, a mapper per aggregate, or a façade in front of a handler.
- An outbox in a module that has no reaction to store for later.
- A handler registered outside the pipeline, or a caller that validates a command itself.

### Further Reading

- [`dotnet sln` and the `.slnx` format](https://learn.microsoft.com/dotnet/core/tools/dotnet-sln)
