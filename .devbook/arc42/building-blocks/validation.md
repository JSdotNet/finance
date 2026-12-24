# Validation

```meta
c4: [finance.app.validation]
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/adr/0010-frontend.md, .devbook/tech/backend.md#jsdotnetvalidation]
```

`JSdotNet.Validation` puts a [domain rule](domain-rules.md) on a command or a form. The caller gets
the aggregate's own error before anything loads, without a second copy of the rule.
`JSdotNet.Validation.Blazor` shows that error on its field.

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/validation.md). The packages are used as written. One thing differs: Finance has no Save
button, so a form validates when an edit settles and not on submit.

## Interfaces

```meta
```

| Type | Does |
| --- | --- |
| `[Rule<TAdapter>]` | Checks a domain rule on a member of a command or form |
| `RuleAdapter<TModel, TValue>` | Maps the command or form onto the value the rule judges |
| `CommandValidator.ValidateAsync` | Validates a command and returns one error per refused member |
| `messages.Add(editContext, error)` | Puts an error the save returned on its field |

## Integration

```meta
```

- `Finance.Core` references `JSdotNet.Validation`, and `Finance.App.Components` references the Blazor
  package.
- The [handler pipeline](handler-pipeline.md) validates every command and query.
- Each project with a `[ValidatableType]` calls `AddValidation()` itself. A type without that call is
  skipped without a warning.
- The aggregate enforces its rule again, because a check on the command never replaces it.
- A command in `.Contracts` carries framework attributes only, because it cannot see the module's
  rules.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Commands and queries | `[Rule<T>]` |
| Uses it | Forms in `Finance.App.Components` | `[Rule<T>]` and the Blazor package |
| It needs | [Domain Rules](domain-rules.md) | The `Guard` it asks |
| It needs | `Microsoft.Extensions.Validation` | The validation run |
