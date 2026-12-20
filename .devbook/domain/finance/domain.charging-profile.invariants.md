# Invariants

```meta
type: invariants
```

> What the Charging Profile aggregate on
> [domain.charging-profile.md](domain.charging-profile.md) enforces. Each invariant is one
> claim and where it is enforced.

## Charging Profile

```meta
type: invariants
related: [.devbook/domain/finance/domain.charging-profile.md#charging-profile]
```

> The invariants of the Charging Profile aggregate and of the value objects it owns.

### Invariant: Finance holds one charging profile

```meta
type: invariant
```

There is one charging profile, and it stands for one car.

Enforced at: open

### Invariant: The person sets the figures of the charging profile

```meta
type: invariant
```

The consumption, the prices, the fuel comparison, and the reimbursement rate are the
person's own figures, and Finance fills in none of them from an outside source.

Enforced at: open

### Invariant: A figure of the charging profile is not below zero

```meta
type: invariant
```

The consumption, the distance per month, every price, and the reimbursement rate are each
zero or more.

Enforced at: open

### Invariant: The distance per month is one of the offered choices

```meta
type: invariant
```

The distance per month is one of a fixed list of distances the page offers.

Enforced at: open
