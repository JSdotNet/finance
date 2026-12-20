# Invariants

```meta
type: invariants
```

> What the Annuity Room aggregate on [domain.annuity-room.md](domain.annuity-room.md)
> enforces. Each invariant is one claim and where it is enforced. Every share, multiplier,
> ceiling, and maximum comes from the tax year of the deduction year, and its value and
> source are on [Tax Years](tax-years.md#annuity-deduction-2026).

## Annuity Room

```meta
type: invariants
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room]
```

> The invariants of the Annuity Room aggregate.

### Invariant: The room is worked out from the year before

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#deduction-year, .devbook/domain/finance/tax-years.md]
```

The income, factor A, and pension premiums in an annuity room are those of the calendar year
before its deduction year.

Enforced at: all mutations

### Invariant: The premium base is the capped income less the franchise

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#premium-base, .devbook/domain/finance/tax-years.md]
```

The premium base equals the income of the year before, up to the income ceiling of the tax
year, less the franchise of the tax year.

Enforced at: Room()

### Invariant: Under the old pension rules the room takes off factor A

```meta
type: invariant
related: [.devbook/domain/finance/domain.annuity-room.md#scheme-kind, .devbook/domain/finance/domain.md#factor-a, .devbook/domain/finance/tax-years.md]
```

The room of a scheme under the old pension rules equals the room share of the tax year times
the premium base, less the factor A multiplier of the tax year times factor A.

Enforced at: Room()

### Invariant: Under the new pension law the room takes off the premiums paid

```meta
type: invariant
related: [.devbook/domain/finance/domain.annuity-room.md#scheme-kind, .devbook/domain/finance/tax-years.md]
```

The room of a scheme under the new pension law equals the room share of the tax year times
the premium base, less the premiums paid in for old-age and partner pension.

Enforced at: Room()

### Invariant: A premium rising with age takes the room of the pension statement

```meta
type: invariant
related: [.devbook/domain/finance/domain.annuity-room.md#scheme-kind, .devbook/domain/finance/domain.md#pension-statement, .devbook/domain/finance/tax-years.md]
```

The room of a scheme whose premium rises with age equals the amount its pension statement
gives as jaarruimte.

Enforced at: Room()

### Invariant: The room stays within the maximum of the tax year

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The room is at most the highest jaarruimte of the tax year.

Enforced at: Room()

### Invariant: The room is not below zero

```meta
type: invariant
```

A room that the formula puts below zero is zero.

Enforced at: open

### Invariant: A deposit counts in the year it is paid

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

A deposit counts toward the annuity room of the calendar year in which it is paid, and
toward no earlier year.

Enforced at: Deposit()

### Invariant: The room left is the room less the deposits of the year

```meta
type: invariant
```

The room left equals the room less the amount deposited in the deduction year, and is not
below zero.

Enforced at: Left()

### Invariant: The deposits of a year are those paid into the pension annuities

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#pension-annuity, .devbook/domain/finance/domain.investment-account.md#investment-kind]
```

The amount deposited in a deduction year equals the sum of what the person paid into their
investment accounts of the kind Pension annuity in that year.

Enforced at: open
