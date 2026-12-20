# Invariants

```meta
type: invariants
```

> What the Deadlines service on [domain.deadlines.md](domain.deadlines.md) enforces. Each
> invariant is one claim and where it is enforced.

## Deadlines

```meta
type: invariants
related: [.devbook/domain/finance/domain.deadlines.md#deadlines]
```

> The invariants of the Deadlines domain service.

### Invariant: A deadline takes its date and amount from its own subject

```meta
type: invariant
```

Every deadline holds the moment and the amount that the aggregate or service of its subject
gives, and Deadlines works out neither itself.

Enforced at: List()

### Invariant: A deadline belongs to one area

```meta
type: invariant
related: [.devbook/domain/finance/domain.deadlines.md#area]
```

Every deadline has exactly one area, and that area names the screen that handles it.

Enforced at: List()

### Invariant: Each page lists the deadlines of its own areas

```meta
type: invariant
related: [.devbook/domain/finance/domain.deadlines.md#area]
```

Coming up lists the deadlines of the areas Energy, Subscription, Pension, and Debt. Planning
lists those of Pension, Savings goals, and Inflation, and the last day to switch health
insurance.

Enforced at: open

### Invariant: What is due now comes first

```meta
type: invariant
```

A list puts a deadline that is due now first, and the other deadlines after it in the order
of their dates.

Enforced at: open

### Invariant: The pension deposit is listed while room is left

```meta
type: invariant
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room]
```

The pension deposit is a deadline while the annuity room of the deduction year has room
left, and until its deposit deadline has passed.

Enforced at: open

### Invariant: A contract end is listed within a horizon

```meta
type: invariant
```

A contract end ahead is a deadline once its end date lies within a fixed number of months
from today.

Enforced at: open

### Invariant: The loan payoff is the next one under the strategy the person picked

```meta
type: invariant
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-strategy, .devbook/domain/finance/context.md#picked-repayment-strategy]
```

The loan payoff that is listed is the first payoff month still ahead under the
[picked repayment strategy](context.md#picked-repayment-strategy).

Enforced at: List()

### Invariant: The review amount is the raise over the net income

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-income]
```

The amount of the salary review equals the raise that holds purchasing power times the net
income per month of today.

Enforced at: open
