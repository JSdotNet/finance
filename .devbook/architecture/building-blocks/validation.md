# Validation

```meta
c4: [finance.app.validation]
related: [.devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0010-frontend.md, .devbook/tech/backend.md#jsdotnetvalidation]
```

`JSdotNet.Validation` puts a [domain rule](domain-rules.md) on a command or a form. The caller gets
the aggregate's own error before anything loads, without a second copy of the rule.
`JSdotNet.Validation.Blazor` shows that error on its field.

## Interfaces

```meta
```

| Type | Does |
| --- | --- |
| `[Rule<TAdapter>]` | Checks a domain rule on a member of a command or form |
| `RuleAdapter<TModel, TValue>` | Maps the command or form onto the value the rule judges |
| `CommandValidator.ValidateAsync` | Validates a command and returns one error per refused member |
| `messages.Add(editContext, error)` | Puts an error the save returned on its field |

### A Rule on a Form

A form uses the same attributes as a command, so it adds no validation library. The adapter maps the form
onto the `Guard` the aggregate enforces. The rule below is only an example, because the domain has no such
rule yet:

```csharp
[ValidatableType]
public sealed class AdjustBudgetForm
{
    [Required]
    [Rule<AmountIsNotNegativeOnForm>]
    public decimal? MonthlyAmount { get; set; }
}

public sealed class AmountIsNotNegativeOnForm : RuleAdapter<AdjustBudgetForm, decimal>
{
    protected override Guard<decimal> Guard => BudgetRules.AmountIsNotNegative;

    protected override bool TryMap(AdjustBudgetForm form, out decimal amount)
    {
        amount = form.MonthlyAmount.GetValueOrDefault();
        return form.MonthlyAmount is not null; // [Required] refuses an empty field
    }
}
```

A refused rule shows as a message on its field. An error that the save returns goes to the field whose
`[Rule<T>]` carries its code, with `messages.Add(editContext, failure.Error)` on the form's
`ValidationMessageStore`.

## Integration

```meta
```

- `Finance.Core` references `JSdotNet.Validation`, and `Finance.App.Components` references the Blazor
  package.
- The [handler pipeline](handler-pipeline.md) validates every command and query.
- Each project with a `[ValidatableType]` calls `AddValidation()` itself. A type without that call is
  skipped without a warning.
- An adapter only maps. One that judges the value itself holds a second copy of the rule.
- Each adapter has a [proof](domain-rules.md#a-proof) that names it as `Adapter`.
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

## Where Finance Differs

```meta
```

One part of the pattern changes:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| A form validates on submit | It validates when an edit settles | Finance has no Save button. |
