# Savings Goal

```meta
type: domain
```

## Savings Goal

```meta
type: aggregate
aliases: [SavingsGoal, Goal]
related: [.devbook/domain/finance/domain.savings-goal.invariants.md#savings-goal, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#year-month]
```

```mermaid
stateDiagram-v2
    [*] --> Draft: new goal
    Draft --> Active: done
    Draft --> [*]: discard
```

Something the person sets money aside for. It is a consistency boundary because its kind,
its target, and its monthly amount describe one intention and change together.

The state is persisted. A draft is a goal the person is still filling in.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. |
| [Goal Kind](#goal-kind) | Recorded. |
| [Goal Target](#goal-target) | Recorded, for a goal that has one. |
| Target date | Recorded: the month the person wants to reach the target, when set. |
| Monthly amount | Recorded: what the person sets aside for the goal each month, when set. |
| Linked account | Recorded: the id of the [Account](domain.account.md#account) that holds the goal's money, when linked. |
| [Saved amount](domain.md#saved-amount), amount to go, and [Goal Status](#goal-status) | Derived by [Goal Progress](domain.goal-progress.md#goal-progress). |
| Needed and suggested monthly amount, and the month the target is reached | Derived by Goal Progress. |

A goal does not hold its own money. The linked account does, so the saved amount is read
from that account. The rules are on
[the invariants page](domain.savings-goal.invariants.md#savings-goal).

### Goal Kind

```meta
type: enum
aliases: [GoalKind]
```

| Value | Meaning |
|---|---|
| Target | The person saves up to a target, with or without a target date. |
| Ongoing | The person keeps saving and sets no end target. |
| Monthly pot | A budget for one month, which starts again each month. |

### Goal Target

```meta
type: value-object
aliases: [GoalTarget, Target]
related: [.devbook/domain/finance/tax-years.md]
```

What a goal aims for. It is either an amount, or a number of months of fixed costs. Two are
equal when they have the same shape and the same value.

A target in months of fixed costs moves with the fixed costs. The number of months is the
person's own choice, not a published rule. What the guidance does give is in
[Savings buffer 2026](tax-years.md#savings-buffer-2026).

### Goal State

```meta
type: enum
aliases: [GoalState]
```

| Value | Meaning |
|---|---|
| Draft | The person is still filling in the goal, and can discard it. |
| Active | The goal stands among the goals. |

### Goal Status

```meta
type: enum
aliases: [GoalStatus]
```

Where an active goal stands on a given day. Goal Progress derives it.

| Value | Meaning |
|---|---|
| Not linked | No account is linked, so Finance knows no saved amount. |
| Funded | The saved amount has reached the target. |
| On track | The goal is linked, and its monthly amount covers its needed monthly amount. |
| Behind | The goal is linked, and its needed monthly amount is above its monthly amount. |
