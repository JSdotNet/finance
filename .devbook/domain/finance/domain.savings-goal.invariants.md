# Invariants

```meta
type: invariants
```

> What the Savings Goal aggregate on [domain.savings-goal.md](domain.savings-goal.md)
> enforces. Each invariant is one claim and where it is enforced.

## Savings Goal

```meta
type: invariants
related: [.devbook/domain/finance/domain.savings-goal.md#savings-goal]
```

> The invariants of the Savings Goal aggregate and of the value objects it owns.

### Invariant: An ongoing goal holds no target

```meta
type: invariant
```

A goal of the kind Ongoing holds no goal target and no target date
(`goal-target-not-allowed`).

Enforced at: all mutations

### Invariant: A monthly pot aims for its monthly amount

```meta
type: invariant
```

The goal target of a monthly pot equals its monthly amount.

Enforced at: open

### Invariant: An account is linked to one goal at most

```meta
type: invariant
related: [.devbook/domain/finance/domain.account.md#account]
```

No two goals are linked to the same account.

Enforced at: open
