# Invariants

```meta
type: invariants
```

> What the Pension Entitlement aggregate on
> [domain.pension-entitlement.md](domain.pension-entitlement.md) enforces. Each invariant is
> one claim and where it is enforced.

## Pension Entitlement

```meta
type: invariants
related: [.devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement]
```

> The invariants of the Pension Entitlement aggregate.

### Invariant: A state pension holds no pot

```meta
type: invariant
related: [.devbook/domain/finance/domain.pension-entitlement.md#pension-kind]
```

An entitlement of the kind State pension holds no fund, no pot balance, and no transfer
value (`pension-pot-not-allowed`).

Enforced at: all mutations

### Invariant: The person has one state pension

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#state-pension]
```

At most one entitlement is of the kind State pension.

Enforced at: open

### Invariant: The gross per month is a twelfth of the gross per year

```meta
type: invariant
```

The gross per month of an entitlement equals its expected gross per year divided by twelve.

Enforced at: open

### Invariant: An import sets the figures of an entitlement together

```meta
type: invariant
```

An import of the pension overview sets the pot balance, the expected gross per year, and the
as-of day of an entitlement in one step, so no figure is left from an older statement.

Enforced at: open
