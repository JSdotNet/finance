# Results

```meta
c4: [finance.app.results]
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/tech/backend.md#jsdotnetresults]
```

`JSdotNet.Results` is the outcome of an operation that can fail, as a C# 15 union. Handlers, domain
behaviour, screens, and MCP tools all speak it.

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/results.md). The package is used as written. The mapping from an `ErrorType` to an HTTP
status is left out, because Finance has no HTTP answers. A screen or a tool maps it instead.

## Interfaces

```meta
```

```csharp
public union Result(Ok, Failure);
public union Result<TValue>(Ok<TValue>, Failure);
```

| Type | Holds |
| --- | --- |
| `Ok`, `Ok<TValue>` | Success; the second carries the `Value` |
| `Failure` | One `Error` or more, in the order they were found |
| `Error` | A `Code`, a `Message` safe to show, and an `ErrorType` |

The package carries two analyzers, both errors:

| Id | Reports |
| --- | --- |
| `JSRES001` | A cast of a result's `Value` to one of its cases |
| `JSRES002` | A `switch` statement over a result, where only a `switch` expression is checked |

## Integration

```meta
```

- A result is read with an exhaustive `switch` expression that has no `_` arm. A missing case then
  fails the build.
- A code is `<context>.<aggregate>.<rule>` in kebab case, such as `finance.month.only-open-closes`. A
  domain rule's id is the code of its error.
- Domain behaviour stops at the first rule that refuses. Validation of a command returns every error.

| `ErrorType` | On a screen | From an MCP tool |
| --- | --- | --- |
| `Validation` | The message at the field | An error with the code and the message |
| `NotFound`, `Conflict` | A message on the screen | The same |
| `Unexpected`, `Failure` | A general message; the details go to the log | A general error |

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | [Domain Rules](domain-rules.md) | The `Result` a rule returns |
| Uses it | Every handler, per [Application Layer](../adr/0007-application-layer.md) | `Result<T>` |
| It needs | Nothing but the base library | |
