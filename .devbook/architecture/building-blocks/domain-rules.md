# Domain Rules

```meta
c4: [finance.app.rules]
related: [.devbook/architecture/adr/0006-domain-layer.md, .devbook/architecture/adr/0014-testing.md, .devbook/tech/backend.md#jsdotnetdomain, .devbook/tech/testing.md#jsdotnetdomaintesting]
```

`JSdotNet.Domain` holds the base types a domain model derives from, and named rules that refuse a
change as a `Result`. `JSdotNet.Domain.Testing` proves that each rule does its work.

## Interfaces

```meta
```

### Base Types

A reader and the [generated C4 model](c4-generator.md) see a type's role in what it derives from.

| Role | Written as |
| --- | --- |
| Aggregate root | A `sealed record` on `ImmutableAggregateRoot<TSelf, TId>`; its `Raise` returns the next version |
| Child entity | `Entity<TId>`: equal by type and id |
| Value object | A plain `record`, with no base and no marker |
| Domain event | A `record` that implements `IDomainEvent`, once the domain models one |

### Named Rules

A rule is declared once, as a `static readonly` field. Its id is `<context>.<aggregate>.<rule>` in kebab
case. The rule, its error, and its proof all carry that id.

- **`Guard<T>`** refuses a change. `Enforce` returns a `Result` whose error code is the rule id. `Check`
  answers the same question for a caller that only reads.
- **`Effect`** makes a change happen, such as stamping a time.

```csharp
namespace Finance.Personal.Months.Domain;

public static class MonthRules
{
    public static readonly Guard<MonthState> OnlyOpenCloses = Rule.Guard<MonthState>(
        "finance.month.only-open-closes", state => state == MonthState.Open, "Only an open month can be closed.");

    public static readonly Guard<MonthState> OnlyClosedReopens = Rule.Guard<MonthState>(
        "finance.month.only-closed-reopens", state => state == MonthState.Closed, "Only a closed month can be reopened.");
}
```

### A Proof

A `[ProofFact]` test runs twice in the ordinary test run: as written, and with its rule switched off. It
passes only when the test fails without the rule. That shows the rule does its work.

```csharp
[ProofFact("finance.month.only-open-closes")]
public void Should_RefuseTheClose_When_TheMonthIsClosed()
{
    // Arrange
    var month = Months.Closed();

    // Act
    var result = month.Close();

    // Assert
    (result is Failure { Error.Code: "finance.month.only-open-closes" }).Should().BeTrue();
}

// Fails while a rule in the assembly has no proof here.
public sealed class PersonalRulesAreProved() : RuleCoverageGate(typeof(Month).Assembly);
```

| With the rule | Without it | Verdict |
| --- | --- | --- |
| Passes | Fails on an assertion | PROVEN, the only one that passes |
| Passes | Passes | VACUOUS: the test does not need the rule |
| Fails | Not run | BROKEN |
| Passes | Fails, and the rule was never asked | MISWIRED |
| Passes | Fails on an unexpected exception | INCONCLUSIVE |

### Quality Checks

| Check | Holds the code to |
| --- | --- |
| `JSDOM001` | A well-formed rule id, used once |
| `JSDOM002`, `JSDOM003` | A refused change is a `Result`, never `void` or a `throw` |
| `JSDOM004` to `JSDOM008` | The shape of an immutable aggregate |
| `JSDOM009` | No persistence attribute on an aggregate; its mapping is in `Storage/` |
| `[ProofFact("<rule-id>")]` | The test fails when its rule is switched off |
| `RuleCoverageGate` | Every rule in a domain assembly has such a proof |

## Integration

```meta
```

- `JSdotNet.Domain` brings [`JSdotNet.Results`](results.md) and the analyzers along.
- `Finance.Core` references `JSdotNet.Domain`, so every module gets it. A `Contracts` project never
  does.
- Each module's unit test project references `JSdotNet.Domain.Testing`, and no
  project in `src/` does. Its `xunit.v3` stays on the version the package was built against.
- The rules of an aggregate sit together in its `Domain/` folder, as fields of `<Aggregate>Rules`.
- A rule id matches the invariant's chapter in `domain/`. The short codes there now, such as
  `month-not-open`, give way to the rule id when the rule is built.
- Each proof run writes its verdicts to `TestResults/rule-proofs.json`. The `proof` recipe turns them into
  evidence, once it is the one the package ships.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every module's `Domain/` folder | Base types and rules |
| Uses it | [Validation](validation.md) | A command or form asks the same `Guard` |
| It needs | [Results](results.md) | The `Result` a rule returns |
| It needs | xUnit v3, for the testing package | Extra test cases per proof |

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Every invariant is a named rule | Only one that refuses a change | A calculation refuses nothing, so a table test proves it. |
| An aggregate changes in place, on `AggregateRoot<TId>` | It returns its next state, [on trial](../adr/0006-domain-layer.md#proposed) | Undo and rollback need the state before a change. |
| `Version` guards against a stale save | The package keeps it, and nothing checks it | One PC writes at a time. |
