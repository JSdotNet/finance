# Application Layer

```meta
date: 2026-12-23
related: [.devbook/arc42/06-runtime-view.md#save-a-change, .devbook/arc42/adr/0002-storage.md, .devbook/arc42/adr/0003-error-handling.md, .devbook/arc42/adr/0004-modularity.md, .devbook/arc42/adr/0015-mcp-server.md, .devbook/design/interaction-guidelines.md#auto-save]
c4: [finance.app.core]
```

Each use case is one hand-written command or query handler that returns a
[`Result<T>`](0003-error-handling.md) and runs in the handler pipeline of `JSdotNet.Handlers`.
Screens and MCP tools call the same handler, in the same process. A command handler saves once,
at its end, through [the file unit of work](0002-storage.md#saving-several-files-as-one).

```mermaid
flowchart LR
    screen["Screen"] --> tracing
    tool["MCP tool"] --> tracing
    tracing["Tracing"] --> validation["Validation"]
    validation --> errors["Errors"]
    errors --> handler["Handler"]
    handler --> domain["Aggregate or domain service"]
    handler --> save["File unit of work"]
```

## Why

```meta
```

- Tracing, validation, and error handling are written once and hold for every caller. An MCP
  tool therefore obeys exactly the rules the screen obeys.
- The handler knows when a change is complete, so the handler saves, and a repository never does.
- A handler with its storage faked is a fast place to prove a requirement, well below the UI.
- Finance has no HTTP API. The components and the handlers share one process, so a component
  injects the handler's interface and calls it.
- Every interactive edit saves itself, so a command is one settled edit and not a form.
  [Auto-Save](../../design/interaction-guidelines.md#auto-save) sets when an edit settles.
- The Blazor Hybrid window has one service scope that lives as long as the application. A scope
  per call keeps the state of one command out of the next.

## How a Call Runs

```meta
related: [.devbook/design/interaction-guidelines.md#auto-save, .devbook/arc42/adr/0014-domain-layer.md]
```

- The component holds the edit until it settles, then sends one command.
- Commands run one at a time, so two quick edits never conflict. Queries may run beside them.
- Each call opens its own dependency injection scope.
- Edits that have not been sent go out when a field loses focus, on navigation, and when the
  window closes.
- The command's result drives the save indicator.
- After a save, an in-process notice tells open screens which records changed.
- A command is a `[ValidatableType]`, so its attributes are checked in the pipeline. The form
  shows the same rules through `JSdotNet.Validation.Blazor`.
- Code that needs the time takes a `TimeProvider`.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| A UI service per feature between component and handler | It would only pass calls on, and an MCP tool would need the same logic again. |
| MediatR or another mediator | A dependency and an indirection for what is a method call. |
| A mediator-style unit of work around the handler | The pipeline cannot see where a handler's work ends. |
| An outbox and integration events between modules, as the organization's [ADR 0008](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0008-messaging.md) has | The domain models no event that another module acts on, and all modules share one process and one save. |
| An HTTP API inside the application, per [ADR 0009](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0009-http-api.md) | The only client runs in the same process. |

## Consequences

```meta
```

- A handler registered outside the pipeline still compiles, so a test checks every registration.
- A command that forgets to save changes nothing on disk. Its integration test finds that.
- Undo sends a command too, so it passes the same rules and the same save.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: one handler per use case in the `JSdotNet.Handlers` pipeline, called in process by screens and MCP tools. | The organization's [ADR 0007](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0007-application-layer.md), without its HTTP edge. |
