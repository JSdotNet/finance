# Goal Progress

```meta
type: domain
```

## Goal Progress

```meta
type: domain-service
aliases: [GoalProgress]
related: [.devbook/domain/finance/domain.goal-progress.invariants.md#goal-progress, .devbook/domain/finance/domain.savings-goal.md#savings-goal, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/features.savings-goals.md#savings-goals]
```

```mermaid
flowchart LR
    G[Savings goals] --> P[Saved, to go and status per goal]
    A[Linked accounts] --> P
    P --> M[Needed and suggested monthly amount]
    G --> T[Amount assigned to goals]
    R[Financial room] --> S[Share of the room]
    M --> S
```

Goal Progress derives where each [savings goal](domain.savings-goal.md#savings-goal) stands.
A goal's saved amount sits on an [account](domain.account.md#account), and its weight is
measured against the [financial room](domain.md#financial-room) of the months. A goal alone
knows neither, so the derivation does not belong on the aggregate.

It records nothing.

| It derives | From |
|---|---|
| [Saved amount](domain.md#saved-amount) | The balance of the goal's linked account. |
| Amount to go | The goal's target and its saved amount. |
| [Goal Status](domain.savings-goal.md#goal-status) | Whether the goal is linked, its saved amount, and its needed monthly amount against its monthly amount. |
| Needed monthly amount | The amount to go, spread over the months from next month to the target date. |
| Suggested monthly amount | The needed monthly amount of a goal that is behind. |
| Reach month | The amount to go and a monthly amount. |
| Share of the room | A monthly amount against the financial room. |
| [Assigned to goals](domain.md#assigned-to-goals) | The monthly amounts of the active goals. |
| On-track count | The goals on track, out of all active goals. |
| Total saved | The saved amounts of all active goals. |

Invocation semantics: query/composition-oriented. Savings goals asks it for every goal, and
[Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) asks it for the amount
assigned to goals.

Its rules are on [the invariants page](domain.goal-progress.invariants.md#goal-progress).
What the screens promise with these figures is in the
[requirements](requirements.savings-goals.md#savings-goals).
