# Application Layer

```meta
date: 2026-12-24
related: [.devbook/arc42/06-runtime-view.md#save-a-change, .devbook/arc42/adr/0005-persistence.md, .devbook/arc42/adr/0006-domain-layer.md, .devbook/arc42/building-blocks/handler-pipeline.md, .devbook/arc42/building-blocks/results.md, .devbook/design/interaction-guidelines.md#auto-save]
c4: [finance.app.core]
```

Each use case is one hand-written command or query handler. It returns a `Result<T>` and runs in its
kind's pipeline of tracing, validation, and errors. A command handler saves its own unit of work.

## Compared with the Default

```meta
```

Adapted from the organization's [0007: Application Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md):

| Default | Finance |
| --- | --- |
| Endpoints, screens, tools, and jobs call the handler | Screens and MCP tools only, in the same process |
| A failure becomes an HTTP status | A screen message or a tool answer |
| `SaveChangesAsync` writes one database transaction | It writes one [file save](0005-persistence.md#saving-several-files-as-one) |
| Nothing about ordering | Commands run one at a time, to fit auto-save |

The handler pipeline, the `Result<T>` union, the validation, and `TimeProvider` are as written.

## Why

```meta
```

- Tracing, validation, and error handling are written once and hold for every caller. An MCP tool
  therefore obeys exactly the rules a screen obeys.
- The handler knows when a change is complete, so the handler saves.
- The compiler proves that every outcome is handled, because `Result<T>` is a union.
- A refused rule is a normal outcome and not a fault, so it belongs in the method's signature.
- A handler with its storage faked is a fast place to prove a requirement.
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
| Exceptions for expected outcomes | The signature does not show them, and the compiler checks nothing. |

## Consequences

```meta
```

- A handler registered outside the pipeline still compiles, so a test checks every registration.
- A command without `[ValidatableType]` is skipped without a word.
- A command handler that forgets to save changes nothing on disk. Its integration test finds that.
- Undo sends a command too, so it passes the same rules and the same save.

## How to Apply

```meta
```

- **Handlers.** A handler is registered under `ICommandHandler` or `IQueryHandler`, and every caller
  injects that interface. The rest is in [Handler Pipeline](../building-blocks/handler-pipeline.md).
- **Validation.** A command or query is a `[ValidatableType]`. A domain rule that needs only the
  command sits on it as `[Rule<T>]`, per [Validation](../building-blocks/validation.md).
- **Expected outcomes.** `Result<T>` is matched with an exhaustive `switch`, per
  [Results](../building-blocks/results.md).
- **Technical faults.** A read or write that fails, or a file OneDrive has locked, stays an exception
  inside the handler. The pipeline turns it into a `Failure`.
- **Time.** Code that needs the current time takes a `TimeProvider`.

### How a Call Runs

- The component holds the edit until it settles, as
  [Auto-Save](../../design/interaction-guidelines.md#auto-save) sets out, then sends one command.
- Commands run one at a time, so two quick edits never conflict. Queries may run beside them.
- Each call opens its own dependency injection scope, because the window's scope lives as long as
  the application.
- Edits that have not been sent go out when a field loses focus, on navigation, and when the window
  closes.
- The command's result drives the save indicator.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0007. Joins the former 0013, Application Layer, and 0003, Error Handling. | The owner wants Finance's records in line with the app defaults, which decide both together. |
| 2026-12-23 | Proposed: one handler per use case in the `JSdotNet.Handlers` pipeline, called in process by screens and MCP tools. | The organization's [ADR 0007](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md), without its HTTP edge. |
| 2026-12-23 | Proposed: the union `Result<T>` of `JSdotNet.Results` instead of Finance's own record with a success flag. | The organization's [ADR 0007](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md) lets the compiler check that every outcome is handled. |
| 2026-10-08 | Proposed: `Result` and `Result<T>` for expected outcomes, exceptions for technical faults, and the UI mapping a failed `Result` to a message. | Adopted from the organization's former ADR 0004 (result objects for expected failures). |
