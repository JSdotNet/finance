# Handler Pipeline

```meta
c4: [finance.app.pipeline]
related: [.devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0005-persistence.md, .devbook/architecture/adr/0012-observability.md, .devbook/tech/backend.md#jsdotnethandlers]
```

`JSdotNet.Handlers` wraps every command and query handler in the same steps: tracing, validation, and
errors. A screen and an MCP tool therefore meet the same checks.

```mermaid
flowchart LR
    call["Screen or MCP tool"] --> tracing["Tracing"] --> validation["Validation"] --> errors["Errors"] --> handler["Handler"]
    handler -->|command| save["Unit of work"]
    handler -->|query| reads["IReadOnly&lt;T&gt;"]
```

## Interfaces

```meta
```

```csharp
public interface IHandler<in TRequest, TResult>
{
    Task<Result<TResult>> Handle(TRequest request, CancellationToken ct);
}

public interface ICommandHandler<in TCommand, TResult> : IHandler<TCommand, TResult>;
public interface IQueryHandler<in TQuery, TResult> : IHandler<TQuery, TResult>;
```

`IHandler` exists so that one step serves both kinds. A caller injects `ICommandHandler` or
`IQueryHandler`, never `IHandler`.

| Step, outer to inner | Does | Returns a `Failure` |
| --- | --- | --- |
| Tracing | Opens a span and a log scope named after the use case | Never its own; it records error codes |
| Validation | Checks the attributes on the command or query | One error per refused member |
| Errors | Catches and logs an unexpected exception | `Error.Unexpected`, without details |

Commands and queries each have a list of steps, so a step can join one kind only. Both hold these three
today. The pipeline holds no save: a command handler ends with its own.

### Tracing

- The span is named after the use case, on the source `JSdotNet.Handlers`. Its tag `app.module` holds the
  request's namespace, and the log scope holds `Module` and `UseCase`.
- A `Failure` adds the tag `app.error.ids` and one log line with the error codes.
- A refusal is an expected outcome. Only an `Unexpected` or `Failure` error marks the span as an error.
- The messages and the command itself are never recorded, because they can hold an amount.

### Validation

The step calls `CommandValidator.ValidateAsync` and returns its `Failure` before the handler runs. A
[domain rule](domain-rules.md#named-rules) reaches a command through `[Rule<TAdapter>]`, per
[Validation](validation.md).

| The rule needs | Where it sits | Example |
| --- | --- | --- |
| Only the command | On the command as an attribute; the aggregate enforces it again | An amount that is not negative |
| The current state | In the aggregate alone, because nothing can judge it before the load | `OnlyOpenCloses` |

- Every command and query is a `[ValidatableType]`, with or without rules on its members.
- A type without that attribute is skipped without a warning. So is one in an assembly that never calls
  `AddValidation()`.
- When a rule and another attribute refuse the same member, the caller gets the rule's error.

### Errors

- The step catches every exception except a cancellation the caller asked for, and logs it.
- The caller gets `Error.Unexpected("app.unexpected", "Something went wrong. Try again later.")`.
- The save runs inside this step, so a file that OneDrive has locked also comes back as a `Failure`.
- Validation runs outside it. An exception there is a wiring fault, and it reaches the host.

## Integration

```meta
```

### Registration

`Finance.Core` references the package, and each module registers its handlers inside `AddHandlers`:

```csharp
public static IServiceCollection AddBudgetingModule(this IServiceCollection services) => services
    .AddValidation() // generated per assembly, so every module makes its own call
    .AddScoped<IBudgetRepository, BudgetRepository>()
    .AddScoped<IReadOnly<Budget>, BudgetRecords>() // the records in memory, for queries
    .AddScoped<IBudgetingUnitOfWork, BudgetingUnitOfWork>()
    .AddHandlers(handlers => handlers
        .AddScoped<ICommandHandler<AdjustBudget.Command, AdjustBudget.Response>, AdjustBudget.Handler>()
        .AddScoped<IQueryHandler<GetBudget.Query, GetBudget.Response>, GetBudget.Handler>());
```

- Each module declares its own `I{Module}UnitOfWork`, because one save changes one module.
- Nothing registers a handler outside `AddHandlers`.
- The container does not dispose a wrapped handler, so a handler never implements `IDisposable`.

### Callers

| Caller | Does |
| --- | --- |
| Screen | Opens one dependency injection scope per call, because the window's scope lives as long as the application |
| MCP tool | Maps its arguments to the command and returns the result, per [Setting Up MCP](../adr/0016-setting-up-mcp.md) |
| Another module | Sends the command from [`.Contracts`](../adr/0004-solution-structure.md#sending-a-command-from-other-code), outside a command of its own |

### Rules

- A command handler loads through a repository, changes one aggregate through its behaviour, and saves
  once at its end. A repository never saves.
- A command handler calls no online source while it saves, and writes files only through the
  [unit of work](../adr/0005-persistence.md#unit-of-work).
- A query handler takes `IReadOnly<T>`, changes nothing, and maps straight to its `Response`. An
  architecture test holds that.
- A handler calls no other handler of its own module. A query may call one from another module's
  `.Contracts`. Shared steps move to the domain or a plain class. The
  [shared save](../adr/0005-persistence.md#proposed) that is still a proposal would add one exception.
- A handler has no `try`/`catch` for unexpected faults and opens no span for the use case as a whole.
- A concern that only some handlers have is not a step of the pipeline.

### Tests

- One test per module resolves every handler from `Add{Module}Module()` and checks the steps around it.
  The container finds a missing dependency only then.
- A handler test calls the handler itself and skips the pipeline. An
  [integration test](../adr/0014-testing.md#integration-tests) goes through it.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every module | `AddHandlers` |
| Uses it | `Finance.App.Components` and the MCP server | The handler interfaces |
| It needs | [Validation](validation.md) | `CommandValidator` |
| It needs | [Results](results.md) | `Result<T>` |

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Endpoints and background jobs call it too | Screens and MCP tools only | Finance has neither. |
| A handler saves through `JSdotNet.UnitOfWork` | Through the file unit of work in `Finance.Core` | That package builds on EF Core. |
| Event handlers run in the save or after it | [Change notices](../adr/0008-messaging.md#change-notices) after it | The domain models no event yet. |
| A query projects in the database | Over the records in memory | Files are the only store. |
| Commands may run side by side | `Finance.Core` runs them one at a time | Two quick edits then never conflict. |
