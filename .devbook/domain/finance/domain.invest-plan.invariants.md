# Invariants

```meta
type: invariants
```

> What the Invest Plan aggregate on [domain.invest-plan.md](domain.invest-plan.md) enforces.
> Each invariant is one claim and where it is enforced.

## Invest Plan

```meta
type: invariants
related: [.devbook/domain/finance/domain.invest-plan.md#invest-plan]
```

> The invariants of the Invest Plan aggregate and of the value object it owns.

### Invariant: Finance holds one invest plan

```meta
type: invariant
```

There is one invest plan, and it covers every investment account of the kind Investing.

Enforced at: open

### Invariant: The three returns are in order

```meta
type: invariant
related: [.devbook/domain/finance/domain.invest-plan.md#return-scenarios]
```

The low return is not above the expected return, and the expected return is not above the
high return.

Enforced at: open

### Invariant: A planned amount is not below zero

```meta
type: invariant
```

The monthly deposit, the yearly increase, and the extra lump sum of the plan are each zero
or more.

Enforced at: open
