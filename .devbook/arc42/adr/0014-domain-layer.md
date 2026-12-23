# Domain Layer

```meta
date: 2026-12-23
related: [.devbook/arc42/adr/0003-error-handling.md, .devbook/arc42/adr/0011-test-stack.md, .devbook/arc42/adr/0013-application-layer.md, .devbook/design/interaction-guidelines.md#undo-and-history, .devbook/domain/finance/domain.md]
```

Aggregates are immutable, as a trial: a behaviour returns a new aggregate and leaves the old one
as it was. Finance opts in to the organization's proposed
[ADR 0006a](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006a-immutable-domain-layer.md)
through `ImmutableAggregateRoot` of `JSdotNet.Domain`. A rule that refuses a change is a named
rule with an id. A rule that calculates is a plain function.

| Kind of invariant | In code | Proof |
| --- | --- | --- |
| Refuses a change, such as closing a month that is not open | A named rule with an id, checked by a `Guard` | A knockout test, which must fail with the rule switched off |
| Calculates a figure, such as net pay or a forecast | A function on a domain service or aggregate | A table of known inputs and outputs, with official examples for tax and pension |

## Why

```meta
```

- [Undo and History](../../design/interaction-guidelines.md#undo-and-history) asks for undo and
  redo, and an edit shows before it is saved. Both need the state before the change, which a
  mutable aggregate does not keep.
- A failed save keeps the old state in memory, so rolling back is dropping the new one.
- The main cost ADR 0006a names is working around EF Core's change tracking, and Finance has
  none.
- Finance has no code yet. Starting immutable costs little, and changing later rewrites the
  domain model.
- Most of Finance's rules calculate. On 2026-12-23 its chapters held 255 invariants, of which
  159 sat on domain services. A knockout test shows that a refusal works, but says nothing about
  a figure.

## Rejected

```meta
```

| Alternative | Why it lost |
| --- | --- |
| Mutable aggregates, the standing [ADR 0006](https://github.com/JSdotNet/app-defaults/blob/main/defaults/arc42/adr/0006-domain-layer.md) | Undo, optimistic saving, and rollback would each need a copy of the earlier state. |
| Event sourcing | It gives undo as well, but the files would hold events. A person could no longer read their balance in them. |
| An id and a knockout test for every invariant, as ADR 0006 asks | It adds a declaration to every calculation and proves nothing about its outcome. |

## Consequences

```meta
```

- ADR 0006a is still a proposal. If the organization drops it, Finance carries the pattern alone
  or rewrites its aggregates.
- A caller that discards a behaviour's result loses the change without a sign. The analyzers of
  `JSdotNet.Domain` are part of adopting this record.
- The invariants in `domain/` carry no rule ids yet. A refusing one gets its id when it is built.
- The trial is judged after the first journey, "Close the month", works end to end.

## History

```meta
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-23 | Proposed: immutable aggregates as a trial, and named rules only for invariants that refuse a change. | The owner chose the trial. Undo and rollback need the state before a change. |
