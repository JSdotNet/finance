# Application Layer

```meta
date: 2026-12-24
related: [.devbook/arc42/06-runtime-view.md#save-a-change, .devbook/arc42/adr/0005-persistence.md, .devbook/arc42/adr/0006-domain-layer.md, .devbook/arc42/building-blocks/handler-pipeline.md, .devbook/arc42/building-blocks/results.md, .devbook/design/interaction-guidelines.md#auto-save]
c4: [finance.app.core]
```

Each use case is one hand-written command or query handler. It returns a `Result<T>` and runs in its
kind's pipeline of tracing, validation, and errors. A command handler saves its own unit of work.

## Why

```meta
```

- Tracing, validation, and error handling are written once and hold for every caller. An MCP tool
  therefore obeys exactly the rules a screen obeys.
- The handler knows when a change is complete, so the handler saves.
- The compiler proves that every outcome is handled, because `Result<T>` is a union.
- A refused rule is a normal outcome and not a fault, so it belongs in the method's signature.
- A handler with its storage faked is a fast place to prove a requirement.
- A screen that mixes display, orchestration, and rules is hard to test and reuse.
- Code that reads the clock directly cannot be tested reliably.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| MediatR or another mediator | A dependency and an indirection for what is a method call. |
| A UI service per feature in front of the handlers | It only passes calls on, and a tool would need the same again. |
| FluentValidation | `Microsoft.Extensions.Validation` does it without a package. |
| A pipeline step that opens and saves the unit of work | It cannot see where a handler's work ends. |
| A `Result` with a success flag, or another library's | A caller can read the value without checking for failure. |
| Validation in the screen or the tool | The other caller would then run without it. |
| `DateTime.Now` and `DateTime.UtcNow` | A test cannot set the time. |
| Exceptions for expected outcomes | The signature does not show them, and the compiler checks nothing. |

## Consequences

```meta
```

- A handler registered outside the pipeline still compiles, so a test checks every registration.
- A command without `[ValidatableType]` is skipped without a word.
- A command handler that forgets to save changes nothing on disk. Its integration test finds that.
- The pipeline is a package Finance pins. A change to it arrives through a version bump, not an edit here.
- Each handler needs a line of registration.
- A new `ErrorType` in the package lands in the `_` arm over that enum without a warning. The two
  mappings, for screens and for tools, have to learn it.
- Undo sends a command too, so it passes the same rules and the same save.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Endpoints and background jobs call a handler too | Screens and MCP tools only | Finance has no HTTP API and no background job. |
| A failure becomes an HTTP status | It becomes a screen message or a tool answer, per [Results](../building-blocks/results.md#from-errortype-to-an-answer) | The same reason. |
| A save is one database transaction | It is one [file save](0005-persistence.md#saving-several-files-as-one) | Finance stores files. |
| Several commands of a module can share one transaction | Only as a [proposal](0005-persistence.md#proposed) | No use case needs it before the workbook import. |
| Commands may run side by side | They run one at a time | Two quick edits under auto-save then never conflict. |

## How to Apply

```meta
```

### Handlers

- A use case is a command or query record with a hand-written handler, in
  [one file](0004-solution-structure.md#a-use-case) with its response.
- A handler is registered under `ICommandHandler` or `IQueryHandler`, and every caller injects that
  interface.
- A handler only orchestrates. The rules are in the [domain layer](0006-domain-layer.md).
- It carries no type of a screen or of MCP, and it returns its own `Response`, never a domain entity.

### The Pipeline

Every handler is wrapped when its module registers it. Commands and queries each have a list of steps.
Today both hold the same three, from outer to inner:

1. **Tracing** opens a span and a log scope per call and records the rule id of a failure.
2. **Validation** checks the attributes on the command or query.
3. **Errors** turns an unexpected exception into a `Failure`.

[Handler Pipeline](../building-blocks/handler-pipeline.md) describes each step.

### The Save

A command handler owns its save. It changes its aggregate and ends with
`unitOfWork.SaveChangesAsync(ct)` on its module's [unit of work](0005-persistence.md#unit-of-work). A
query handler saves nothing.

### Validation

A command or query is a `[ValidatableType]`, checked by .NET's own `Microsoft.Extensions.Validation`
inside the pipeline. A domain rule that needs only the command sits on it as `[Rule<T>]`, per
[Validation](../building-blocks/validation.md). It then fails with the aggregate's own error and rule id
before anything loads. The aggregate enforces that rule again.

### Outcomes

An expected outcome is a [`Result<T>`](../building-blocks/results.md), matched with an exhaustive
`switch`. CS8509 is an error, so an outcome nobody handles does not compile:

```csharp
return await handler.Handle(command, ct) switch
{
    Ok<AdjustBudgetResponse> => ShowSaved(),
    Failure failure => Show(failure.Error), // the shared mapping from ErrorType to an answer
};
```

A read or write that fails, or a file OneDrive has locked, stays an exception inside the handler. The
pipeline turns it into a `Failure`.

### Time

- Code that needs the current time takes a `TimeProvider`. Tests use `FakeTimeProvider`.
- A moment is stored and compared as a `DateTimeOffset` in UTC and turned into local time only on the
  screen. A booking date is a date without a time.
- A delay or timer takes the `TimeProvider` too, so a test can drive it.

### How a Call Runs

- The component holds the edit until it settles, as
  [Auto-Save](../../design/interaction-guidelines.md#auto-save) sets out, then sends one command.
- Commands run one at a time, so two quick edits never conflict. Queries may run beside them.
- Each call opens its own dependency injection scope, because the window's scope lives as long as
  the application.
- Edits that have not been sent go out when a field loses focus, on navigation, and when the window
  closes.
- The command's result drives the save indicator.

### Further Reading

- [C# unions](https://learn.microsoft.com/dotnet/csharp/language-reference/builtin-types/union)
- [TimeProvider](https://learn.microsoft.com/dotnet/standard/datetime/timeprovider-overview)

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | The full text of the decision moves into this record. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Takes the number and structure of the organization's record 0007. Joins the former 0013, Application Layer, and 0003, Error Handling. | The owner wants Finance's records in line with the app defaults, which decide both together. |
| 2026-12-23 | Proposed: one handler per use case in the `JSdotNet.Handlers` pipeline, called in process by screens and MCP tools. | Tracing, validation, and error handling are then written once and hold for every caller. |
| 2026-12-23 | Proposed: the union `Result<T>` of `JSdotNet.Results` instead of Finance's own record with a success flag. | The compiler can then check that every outcome is handled. |
| 2026-10-08 | Proposed: `Result` and `Result<T>` for expected outcomes, exceptions for technical faults, and the UI mapping a failed `Result` to a message. | Adopted from the organization's former ADR 0004 (result objects for expected failures). |
