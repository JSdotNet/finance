# Domain Layer

```meta
date: 2026-12-24
related: [.devbook/architecture/adr/0007-application-layer.md, .devbook/architecture/adr/0014-testing.md, .devbook/architecture/building-blocks/domain-rules.md, .devbook/design/interaction-guidelines.md#undo-and-history, .devbook/domain/finance/domain.md]
```

The domain model holds the business rules: rich aggregates on the base types of `JSdotNet.Domain`.
A behaviour that can be refused checks a named rule and returns a `Result`. A rule that calculates is
a plain function.

## Why

```meta
```

- Business logic spread over screens and handlers lets an invalid state be saved.
- A named rule has one id in the chapter that states it, the code that enforces it, and the test
  that proves it.
- The model takes no file, HTTP, or clock, so it is tested without doubles.
- Most of Finance's rules calculate. On 2026-12-23 its chapters held 255 invariants, of which 159
  sat on domain services. A knockout test says nothing about a figure.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| An anemic model with the rules in services | Any caller can set a property and skip the rule. |
| A value object for every primitive | The code drowns in wrappers that guard nothing. |
| Rules as unnamed `if` statements or exceptions | Nothing links the rule to its chapter or its test. |
| An id and a knockout test for every invariant | It proves nothing about the outcome of a calculation. |
| An F# project for the domain | It splits the language and tooling of a C# application. |
| Event sourcing | The files would hold events, so a person could not read their balance. |

## Consequences

```meta
```

- The aggregates depend on `JSdotNet.Domain`, so a breaking change in that package reaches Finance.
- Every rule that refuses needs an id and a declaration, also a simple one.
- The invariants in `domain/` carry no rule ids yet. A refusing one gets its id when it is built.
- An aggregate that changes in place has no state from before the change, and threads cannot share it.
  The [proposal](#proposed) is the way out of that.

## Where Finance Differs

```meta
```

Parts of the pattern that Finance changes or leaves out:

| Part of the pattern | In Finance | Why |
| --- | --- | --- |
| Every invariant is a named rule with a knockout test | Only one that refuses a change; a calculation gets a table test | A knockout test says nothing about a figure. |
| Reactions to domain events commit with the command | No domain event is modelled yet | The domain names no event. |
| A workflow across modules runs through integration events | None | [Messaging](0008-messaging.md) leaves them out. |
| A version guards an aggregate against a stale write | Not checked | One PC writes, per [Persistence](0005-persistence.md). |
| An aggregate changes in place | [On trial](#proposed): it returns its next state | The first module tries the immutable shape. |
| An immutable aggregate maps to a table row and checks the version it was loaded with | It maps to JSON and checks none | Finance has no EF Core and one writer. |
| A module may keep its events as its state, through a decider | None | The files hold records a person can read. |

## How to Apply

```meta
```

| Kind of invariant | In code | Proof |
| --- | --- | --- |
| Refuses a change, such as closing a month that is not open | A `Guard` with an id, in the aggregate's rules class | A knockout test |
| Calculates a figure, such as net pay or a forecast | A function on a domain service or aggregate | A table of known inputs and outputs |

- **Official examples.** Tests for tax and pension use published examples.
- **The model is the source of truth.** Every change goes through a method on an aggregate root that checks
  the rule and returns a `Result`. Nothing sets a property from outside.
- **Handlers orchestrate.** A handler loads, calls one behaviour, saves, and builds its response.
  Tracing, validation, and unexpected errors belong to the [pipeline](../building-blocks/handler-pipeline.md).
- **Two validation layers.** The pipeline checks what the command alone can tell: required fields,
  ranges, and the domain rules put on it with `[Rule<T>]`. A rule that needs the current state lives in
  the aggregate.
- **Queries load no aggregate**, per [Persistence](0005-persistence.md#read-side). They do call the domain
  functions that calculate a figure.
- **Consistency stops at the module.** One command is one save in one module.

The base types, named rules, and analyzers come from the building block
[Domain Rules](../building-blocks/domain-rules.md).

### Where the Model Stops

Domain-driven design is applied where it protects correctness and left out where it only adds ceremony.
With too little of it, logic scatters into handlers and an invalid state can be saved. With too much,
every primitive becomes a value object. Finance sits between the two, with rich aggregates and few value
objects.

### Aggregate Rules

- Outside code references only the aggregate root. A child entity is created through the root's methods
  and has an `internal` or `private` constructor.
- Every change is a method named for what the person intends. It enforces its rules and returns a
  `Result`.
- A `Create` factory builds the root when construction needs a rule.
- An aggregate refers to another aggregate by id, as a budget line names its cost category.
- An aggregate never calls a repository, a clock, or a file. The handler passes in what it needs.
- A behaviour with more than one data input takes one
  [spec](0004-solution-structure.md#spec-interfaces).
- Every domain type is named in the `aliases` of a chapter in `domain/`, so the
  [generated C4 model](0019-generated-c4-model.md) finds it.

### Value Objects

A value object is a `record` with a factory that validates.

| Concept | Value object? | Why |
| --- | --- | --- |
| [Money](../../domain/finance/domain.md#money), [Year Month](../../domain/finance/domain.md#year-month), Budget Line | Yes | Several fields belong together, or a rule spans them. |
| An account number | When it has format rules | The rule is then in one place. |
| An id, a name, a count | No | It is one primitive, and the aggregate's rule checks it. |

### Rules Shared by Several Places

- A **specification** is a named class in `Domain/`. It is used only for a rule with several conditions,
  a rule two aggregates share, or a rule combined from others. A simple refusal is a `Guard`.
- An `I…Spec` interface is something else: the input of a behaviour.

### What to Avoid

| Avoid | Instead |
| --- | --- |
| An entity with public setters and its rules in a service | A method on the entity that checks and changes |
| A handler that sets a property | One call to a behaviour, and its `Result` passed on |
| A repository for a child entity | Load the root and go through it |
| A storage attribute on the model | The mapping in `Storage/` |
| A rule as an unnamed `if`, or a `throw` | A named rule, refused as a `Result` |

### Code Style in the Domain

- A method has one level of indentation and no `else`. It returns early instead.
- A class stays small: about ten methods and fifty lines.
- A chain that walks across objects has one dot per line.

### Further Reading

- [Always-valid domain model](https://enterprisecraftsmanship.com/posts/always-valid-domain-model/),
  Vladimir Khorikov

## Proposed

```meta
```

**Immutable Domain Layer.** The standing choice changes an aggregate in place. The proposal lets a
behaviour return a new aggregate and leave the old one as it was. Finance opts in to the trial, so its
first module is written this way.

**For it**

- [Undo and History](../../design/interaction-guidelines.md#undo-and-history) asks for undo and
  redo, and an edit shows before it is saved. Both need the state before the change.
- A failed save keeps the old state in memory, so rolling back is dropping the new one.
- An aggregate that changes in place grows many methods, and each can leave it half-changed.
- Everything around the domain is already immutable: commands, queries, responses, and value objects are
  records.
- Adding immutability to a grown model costs a rewrite. Starting with it costs little.
- The usual main cost is working around EF Core's change tracking, which Finance does not have.

**Rejected**

| Alternative | Why it lost |
| --- | --- |
| Immutable commands and responses only | The core problems stay in the domain. |
| A decider with event sourcing | The files would hold events, so a person could not read their balance. |

**What it brings**

- A state can be read by a query while a command works on the next one, without a lock.
- The states before and after are both at hand, so undo and "what changed" come free.
- A test puts values in and reads a state out. It arranges nothing else.
- A rule that refuses returns before anything new exists, so no change is half applied.
- Time, ids, and randomness are arguments, so a behaviour gives the same outcome every time.
- Events travel with each new state, so a module can move to a decider without changing its handlers'
  shape.

**Risks**

- A caller that discards a behaviour's result loses the change without a sign.
  [A Discarded Result](#a-discarded-result) is part of the trial.
- An aggregate with many behaviours becomes wordy. Splitting the aggregate is often the real answer.
- `with` skips the factory, so a behaviour that forgets a check can build an invalid state. The compiler
  holds only half of that rule: `private init` stops code outside the type, not a behaviour inside it.
- Saving and rebuilding an aggregate need a mapping of their own.
- Every behaviour allocates a new state. That is negligible in business code and visible in a hot loop.
- The pattern is still a proposal. If the trial fails, Finance keeps the pattern alone or
  rewrites its aggregates.

**Decided when** the first journey, "Close the month", works end to end. When accepted, it replaces the
aggregate that changes in place, with its `private set` properties and the lists it changes.

### Rules

1. **No setters.** An aggregate is a `sealed record` on `ImmutableAggregateRoot<TSelf, TId>`. Its
   properties are get-only or `private init`, and every field is `readonly`.
2. **A behaviour returns the next state.** It returns `Result<TSelf>` and never `void`, and the receiver
   stays unchanged. A behaviour that adds a child returns the root too, because the child alone loses
   the new root.
3. **Every path to an instance validates.** A factory returns a `Result` for input that can be wrong. A
   behaviour checks its rules before it copies. `Restore` uses the same private constructor as the
   factory. That constructor throws on a state that breaks a rule across fields, so a damaged file is
   refused at load.
4. **`with` stays inside the type.** It copies an object without running a constructor or factory. A
   behaviour that could break a rule across fields checks that rule on what it is about to copy. The same
   holds for a value object with a `Create` factory.
5. **Collections are immutable:** `ImmutableArray<T>` for a short list that is mostly read,
   `ImmutableList<T>` for one that is often added to. A record compares a collection by reference, so a
   value object that holds one compares its elements itself.
6. **Equality is by id.** Two states of one month are the same month.
7. **No hidden input.** The clock, new ids, and randomness are arguments. Domain code never reads
   `DateTime.UtcNow`, `Guid.NewGuid()`, or `Random.Shared`.
8. **An event travels with the new state.** Once the domain models one, a behaviour adds it with `Raise`
   to the instance it returns.
9. **Only the handler swaps the state.** It loads, calls one behaviour, and replaces the old state with
   the new one. It never goes on from a result it did not check. Nothing below it holds "the current month".

### Example

```csharp
namespace Finance.Personal.Months.Domain;

public sealed record Month : ImmutableAggregateRoot<Month, YearMonth>
{
    private Month(YearMonth id, MonthState state) => (Id, State) = (id, state);

    public override YearMonth Id { get; }
    public MonthState State { get; private init; }

    public static Month Open(YearMonth id) => new(id, MonthState.Open);

    // Storage rebuilds a saved month through this method.
    public static Month Restore(YearMonth id, MonthState state) => new(id, state);

    public Result<Month> Close()
    {
        if (MonthRules.OnlyOpenCloses.Enforce(State) is Failure refused)
            return refused;

        return this with { State = MonthState.Closed };
    }

    public Result<Month> Reopen()
    {
        if (MonthRules.OnlyClosedReopens.Enforce(State) is Failure refused)
            return refused;

        return this with { State = MonthState.Open };
    }

    // Identity, not value: every state of this month is the same month.
    public bool Equals(Month? other) => base.Equals(other);
    public override int GetHashCode() => base.GetHashCode();
}
```

A behaviour that takes a [spec](0004-solution-structure.md#spec-interfaces) and could break a rule across
fields checks the copy, because `with` skipped the constructor. In `Budget` that looks like this:

```csharp
public Result<Budget> Adjust(IAdjustBudgetSpec spec) =>
    Checked(this with { Lines = WithAmountFrom(spec.FromMonth, spec.CostCategoryId, spec.MonthlyAmount) });

// `with` skipped the constructor; run its checks on the copy.
private static Budget Checked(Budget copy)
{
    copy.EnsureInvariants(); // the private constructor calls it too
    return copy;
}
```

The handler swaps the state through the repository, which stages the next state and saves nothing:

```csharp
public interface IBudgetRepository
{
    Budget? Find(int year);
    void Add(Budget budget);
    void Replace(Budget next); // stages next in place of the loaded state
}
```

[Domain Rules](../building-blocks/domain-rules.md#named-rules) shows `MonthRules`, and
[A Use Case](0004-solution-structure.md#a-use-case) shows a handler that swaps the state.

### Fit with the Layers

| Layer | Holds | Differs from a mutable aggregate |
| --- | --- | --- |
| `Domain/` | Aggregates, entities, and value objects as records | No setters, immutable collections, no clock |
| The handler | Load, one behaviour, replace, save | It holds both states and passes in the time and new ids |
| `Storage/` | The mapping to JSON and the unit of work | It replaces an instance instead of saving a changed one |
| Screens and tools | Commands, queries, and responses | Nothing |

### Storing an Immutable Aggregate

- `Storage/` rebuilds an aggregate from JSON through its `Restore` method. The aggregate knows nothing of
  the file.
- The repository's `Replace` stages the new state. The state in memory changes only when the save
  succeeds.
- No expected version is passed on a save, because Finance has one writer.
- An aggregate is replaced once per save. A second `Replace` in one command throws, because it would drop
  the first change.
- A new aggregate goes through `Add`.

### A Discarded Result

`month.Close();` compiles and changes nothing. The exhaustive `switch` catches an outcome nobody handled,
but not a result nobody read. Two checks cover it:

- Inside an aggregate, `JSDOM002` reports a new state that is thrown away. Finance raises it to an error.
  `JSDOM004` to `JSDOM008` hold the shape of the aggregate, and `JSDOM009` keeps storage attributes off it.
- In a handler, `CA1806` is an error. The behaviours are listed in
  `dotnet_code_quality.CA1806.additional_use_results_methods`.

`[MustUseReturnValue]` of JetBrains adds a hint in the editor.

### Tests of an Immutable Aggregate

A test calls the behaviour and asserts on the state it returns, with its pending events once there are any.
It also asserts that the original is unchanged. It needs no double and no fake clock, because the time is an
argument.

### Further Reading

- [Records](https://learn.microsoft.com/dotnet/csharp/language-reference/builtin-types/record) and the
  [`with` expression](https://learn.microsoft.com/dotnet/csharp/language-reference/operators/with-expression)
- [System.Collections.Immutable](https://learn.microsoft.com/dotnet/api/system.collections.immutable)
- [CA1806: Do not ignore method results](https://learn.microsoft.com/dotnet/fundamentals/code-analysis/quality-rules/ca1806)
- [Functional Event Sourcing Decider](https://thinkbeforecoding.com/post/2021/12/17/functional-event-sourcing-decider),
  Jérémie Chassaing
- [Domain Modeling Made Functional](https://pragprog.com/titles/swdddf/domain-modeling-made-functional/),
  Scott Wlaschin
- [TimeProvider](https://learn.microsoft.com/dotnet/standard/datetime/timeprovider-overview)
