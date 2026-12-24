# Domain Layer

```meta
date: 2026-12-24
related: [.devbook/arc42/adr/0007-application-layer.md, .devbook/arc42/adr/0014-testing.md, .devbook/arc42/building-blocks/domain-rules.md, .devbook/design/interaction-guidelines.md#undo-and-history, .devbook/domain/finance/domain.md]
```

The domain model holds the business rules: rich aggregates on the base types of `JSdotNet.Domain`.
A behaviour that can be refused checks a named rule and returns a `Result`. A rule that calculates is
a plain function.

## Compared with the Default

```meta
```

Adapted from the organization's [0006: Domain Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006-domain-layer.md):

| Default | Finance |
| --- | --- |
| Every invariant is a named rule with a knockout test | Only one that refuses a change; a calculation gets a table test |
| Reactions to domain events commit with the command | No domain event is modelled yet |
| A workflow across modules runs through integration events | Left out, per [Messaging](0008-messaging.md) |
| [0006a](#proposed), immutable aggregates, proposed | Proposed too, and on trial from the first module |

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
| An id and a knockout test for every invariant, the default | It proves nothing about the outcome of a calculation. |
| Event sourcing | The files would hold events, so a person could not read their balance. |

## Consequences

```meta
```

- The aggregates depend on `JSdotNet.Domain`, so a breaking change in that package reaches Finance.
- The invariants in `domain/` carry no rule ids yet. A refusing one gets its id when it is built.

## How to Apply

```meta
```

| Kind of invariant | In code | Proof |
| --- | --- | --- |
| Refuses a change, such as closing a month that is not open | A `Guard` with an id, in the aggregate's rules class | A knockout test |
| Calculates a figure, such as net pay or a forecast | A function on a domain service or aggregate | A table of known inputs and outputs |

- **Official examples.** Tests for tax and pension use published examples.
- **The model is the source of truth.** Every change goes through a method on an aggregate root.
- **Handlers orchestrate.** A handler loads, calls one behaviour, saves, and builds its response.
- **Two validation layers.** The pipeline checks what the command alone can tell. A rule that needs
  the current state lives in the aggregate.
- **Value objects only when they earn it:** several fields that belong together, or a rule that
  spans them.
- **Queries skip the model**, per [Persistence](0005-persistence.md#read-side).

The base types, named rules, and analyzers come from the building block
[Domain Rules](../building-blocks/domain-rules.md).

## Proposed

```meta
```

**0006a: Immutable Domain Layer.** Adapted from the organization's proposed [0006a: Immutable Domain Layer](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006a-immutable-domain-layer.md). The standing
choice changes an aggregate in place. The proposal lets a behaviour return a new aggregate and leave
the old one as it was. Finance opts in to the trial, so its first module is written this way.

**For it**

- [Undo and History](../../design/interaction-guidelines.md#undo-and-history) asks for undo and
  redo, and an edit shows before it is saved. Both need the state before the change.
- A failed save keeps the old state in memory, so rolling back is dropping the new one.
- The default's main cost is working around EF Core's change tracking, which Finance does not have.

**Rules**

- An aggregate is a `sealed record` on `ImmutableAggregateRoot<TSelf, TId>`. Its properties are
  get-only or `private init`.
- A behaviour returns `Result<TSelf>` and never `void`. It checks its rules before it copies.
- `with` is used only inside the type, because it skips the constructor's checks.
- Collections are immutable. Equality is by id.
- The clock, new ids, and randomness are arguments.
- Only the handler swaps the old state for the new one.

**Changed from the default**

- No expected version is passed on a save, because Finance has one writer.
- `Storage/` rebuilds an aggregate from JSON through a `Restore` method, with no EF Core mapping.

**Risks**

- A caller that discards a behaviour's result loses the change without a sign. The analyzers of
  `JSdotNet.Domain` are part of the trial.
- If the organization drops the proposal, Finance carries the pattern alone or rewrites its
  aggregates.

**Decided when** the first journey, "Close the month", works end to end.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Takes the number and structure of the organization's record 0006. Was 0014. Immutable aggregates stay a proposal, 0006a. | The owner wants Finance's records in line with the app defaults. |
| 2026-12-23 | Proposed: immutable aggregates as a trial, and named rules only for invariants that refuse a change. | The owner chose the trial. Undo and rollback need the state before a change. |
