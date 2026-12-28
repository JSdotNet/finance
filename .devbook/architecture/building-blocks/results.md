# Results

```meta
c4: [finance.app.results]
related: [.devbook/architecture/adr/0007-application-layer.md, .devbook/tech/backend.md#jsdotnetresults]
```

`JSdotNet.Results` is the outcome of an operation that can fail, as a C# 15 union. Handlers, domain
behaviour, screens, and MCP tools all speak it.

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

### Making a Result

A method returns the value, the error, or several errors. Each converts to its case:

```csharp
return new Response(budget.Year);                                                            // Ok<Response>
return Error.NotFound("budgeting.budget.not-found", "There is no budget for this year.");    // Failure
return errors.ToImmutable();                                                                 // Failure, several errors
```

The [handler pipeline](handler-pipeline.md) adds a `Failure` in two places. A caller reads it like any
other:

| Step | The `Failure` it returns |
| --- | --- |
| Validation | One error per refused member: the rule's own, or `Error.Validation` with the member as its code |
| Errors | One `Error.Unexpected`; the exception itself is only logged |

### Reading a Result

A result is read with an exhaustive `switch` expression that has no `_` arm. CS8509 is an error, so a
missing case does not compile, and a `_` arm would hide it.

```csharp
return result switch
{
    Ok<Response> ok => Show(ok.Value),
    Failure failure => Show(failure.Error),
};
```

A pattern passes a failure on: `if (month.Close() is Failure refused) return refused;`.

The package carries two analyzers, both errors:

| Id | Reports | Why |
| --- | --- | --- |
| `JSRES001` | A cast of a result's `Value` to one of its cases | It throws when the result holds another case |
| `JSRES002` | A `switch` statement over a result | The compiler checks only the `switch` expression |

## Integration

```meta
```

- An expected outcome is a result. An unexpected fault stays an exception until the pipeline turns it into
  `Error.Unexpected`, and a handler never does that itself.
- A code is stable. It is `<context>.<aggregate>.<rule>` in kebab case, such as
  `finance.month.only-open-closes`. A domain rule's id is the code of its error.
- Domain behaviour stops at the first rule that refuses. Validation of a command returns every error.

### From ErrorType to an Answer

The `ErrorType` of the first error decides how a caller answers. The components share one mapping and the
MCP server has one, so no screen or tool writes its own:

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

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| An error becomes a Problem Details answer with an HTTP status | A message on a screen or a tool's error | Finance has no HTTP API. |
| A typed client reads an answer back into a `Result` | None | Every caller runs in the same process. |
| `Forbidden` | Not used | There is one user and there are no permissions. |
