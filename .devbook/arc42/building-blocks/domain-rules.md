# Domain Rules

```meta
c4: [finance.app.rules]
related: [.devbook/arc42/adr/0006-domain-layer.md, .devbook/arc42/adr/0014-testing.md, .devbook/tech/backend.md#jsdotnetdomain, .devbook/tech/testing.md#jsdotnetdomaintesting]
```

`JSdotNet.Domain` holds the base types a domain model derives from, and named rules that refuse a
change as a `Result`. `JSdotNet.Domain.Testing` proves that each rule does its work.

## Compared with the Default

```meta
```

Adapted from the organization's [building block](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/building-blocks/domain-rules.md):

| Default | Finance |
| --- | --- |
| Every invariant is a named rule | Only one that refuses a change |
| `RuleCoverageGate` covers every rule | The same; a calculation is no rule, so the gate skips it |
| `AggregateRoot<TId>` is the base | `ImmutableAggregateRoot<TSelf, TId>`, [on trial](../adr/0006-domain-layer.md#proposed) |
| `Version` guards against a stale write | Kept by the package and not checked, because one PC writes |

## Interfaces

```meta
```

| Role | Written as |
| --- | --- |
| Aggregate root | A `sealed record` on `ImmutableAggregateRoot<TSelf, TId>` |
| Child entity | `Entity<TId>` |
| Value object | A plain `record`, with no base |
| Rule that refuses | `Guard<T>`: `Enforce` returns a `Result`, `Check` only answers |
| Rule that makes a change happen | `Effect` |

| Check | Holds the code to |
| --- | --- |
| `JSDOM001` | A well-formed rule id, used once |
| `JSDOM002`, `JSDOM003` | A refused change is a `Result`, never `void` or a `throw` |
| `JSDOM004` to `JSDOM008` | The shape of an immutable aggregate |
| `JSDOM009` | No persistence attribute on an aggregate |
| `[ProofFact("<rule-id>")]` | The test fails when its rule is switched off |

## Integration

```meta
```

- `Finance.Core` references `JSdotNet.Domain`, so every module gets it. A `Contracts` project never
  does.
- Each module's unit test project references `JSdotNet.Domain.Testing`.
- The rules of an aggregate sit together in its `Domain/` folder, as fields of `<Aggregate>Rules`.
- A rule id matches the invariant's chapter in `domain/`.

## Dependencies

```meta
```

| Direction | What | Through |
| --- | --- | --- |
| Uses it | Every module's `Domain/` folder | Base types and rules |
| Uses it | [Validation](validation.md) | A command or form asks the same `Guard` |
| It needs | [Results](results.md) | The `Result` a rule returns |
| It needs | xUnit v3, for the testing package | Extra test cases per proof |
