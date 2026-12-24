# Handler Pipeline

```meta
c4: [finance.app.pipeline]
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/adr/0005-persistence.md, .devbook/arc42/adr/0012-observability.md, .devbook/tech/backend.md#jsdotnethandlers]
```

`JSdotNet.Handlers` wraps every command and query handler in the same steps: tracing, validation, and
errors. A screen and an MCP tool therefore meet the same checks.

```mermaid
flowchart LR
    call["A call"] --> tracing["Tracing"] --> validation["Validation"] --> errors["Errors"] --> handler["Handler"]
```

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/handler-pipeline.md):

| Default | Finance |
| --- | --- |
| Endpoints and background jobs call it too | Screens and MCP tools only |
| A handler saves through `JSdotNet.UnitOfWork` | Through the file unit of work in `Finance.Core` |
| A query projects in the database | It projects over the records in memory |
| A handler writes no file | Storage writes files, but only through the unit of work |
| Commands may run side by side | `Finance.Core` runs commands one at a time |

## Interfaces

```meta
```

```csharp
public interface ICommandHandler<in TCommand, TResult> : IHandler<TCommand, TResult>;
public interface IQueryHandler<in TQuery, TResult> : IHandler<TQuery, TResult>;
```

| Step, outer to inner | Does | Returns a `Failure` |
| --- | --- | --- |
| Tracing | Opens a span and a log scope named after the use case | Never its own; it records error codes |
| Validation | Checks the attributes on the command or query | One error per refused member |
| Errors | Catches and logs an unexpected exception | `Error.Unexpected`, without details |

The messages and the command itself are never recorded, because they can hold an amount.

## Integration

```meta
```

- `Finance.Core` references the package, and each module registers its handlers inside `AddHandlers`:

```csharp
public static IServiceCollection AddBudgetingModule(this IServiceCollection services) => services
    .AddValidation()
    .AddScoped<IBudgetRepository, BudgetRepository>()
    .AddScoped<IBudgetingUnitOfWork, BudgetingUnitOfWork>()
    .AddHandlers(handlers => handlers
        .AddScoped<ICommandHandler<AdjustBudget.Command, AdjustBudget.Response>, AdjustBudget.Handler>()
        .AddScoped<IQueryHandler<GetBudget.Query, GetBudget.Response>, GetBudget.Handler>());
```

- A caller opens one dependency injection scope per call, because the window's scope lives as long as
  the application.
- A command handler loads through a repository, changes one aggregate through its behaviour, and saves
  once at its end.
- A query handler takes `IReadOnly<T>` and changes nothing. An architecture test holds that.
- A handler calls no other handler. The [proposed 0005a](../adr/0005-persistence.md#proposed) adds
  one exception.
- One test per module resolves every handler and checks the steps around it.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every module | `AddHandlers` |
| Uses it | `Finance.App.Components` and the MCP server | The handler interfaces |
| It needs | [Validation](validation.md) | `CommandValidator` |
| It needs | [Results](results.md) | `Result<T>` |
