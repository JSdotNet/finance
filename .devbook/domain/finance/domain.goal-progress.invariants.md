# Invariants

```meta
type: invariants
```

> What the Goal Progress service on [domain.goal-progress.md](domain.goal-progress.md)
> enforces. Each invariant is one claim and where it is enforced.

## Goal Progress

```meta
type: invariants
related: [.devbook/domain/finance/domain.goal-progress.md#goal-progress]
```

> The invariants of the Goal Progress domain service.

### Invariant: The saved amount is the balance of the linked account

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#saved-amount, .devbook/domain/finance/domain.account.md#account]
```

The saved amount of a linked goal equals the balance of its linked account.

Enforced at: Progress()

### Invariant: A goal without an account is not linked

```meta
type: invariant
```

A goal with no linked account has the status Not linked and no saved amount.

Enforced at: Progress()

### Invariant: A goal is funded once the target is saved

```meta
type: invariant
```

A linked goal with a target has the status Funded when its saved amount is at least its
target.

Enforced at: Progress()

### Invariant: The amount to go is the target less the saved amount

```meta
type: invariant
```

The amount to go of a linked goal with a target equals its target less its saved amount, and
is zero once the goal is funded.

Enforced at: Progress()

### Invariant: A target in months follows the fixed costs per month

```meta
type: invariant
related: [.devbook/domain/finance/domain.savings-goal.md#goal-target, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

A goal target of a number of months of fixed costs equals that number times the per-month
fixed costs of the current year.

Enforced at: open

### Invariant: The needed monthly amount spreads the amount to go

```meta
type: invariant
```

The needed monthly amount of a goal equals its amount to go divided by the number of months
from next month up to and including the month of its target date.

Enforced at: Progress()

### Invariant: The reach month follows from the monthly amount

```meta
type: invariant
```

The reach month of a goal is the first month in which its saved amount, plus its monthly
amount for every month from next month on, is at least its target.

Enforced at: Progress()

### Invariant: A goal is behind when it needs more than its monthly amount

```meta
type: invariant
related: [.devbook/domain/finance/domain.savings-goal.md#goal-status]
```

A linked goal below its target is behind when its needed monthly amount is above its
monthly amount, and on track otherwise.

Enforced at: Progress()

### Invariant: The suggested monthly amount is the needed monthly amount

```meta
type: invariant
```

The monthly amount Finance suggests for a goal that is behind equals its needed monthly
amount.

Enforced at: Progress()

### Invariant: The share of the room uses the per-month financial room

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#financial-room]
```

The share of the room equals a monthly amount divided by the per-month financial room of the
current year.

Enforced at: open

### Invariant: Assigned to goals is the sum of the monthly amounts

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#assigned-to-goals]
```

The amount assigned to goals equals the sum of the monthly amounts of the active goals.

Enforced at: open
