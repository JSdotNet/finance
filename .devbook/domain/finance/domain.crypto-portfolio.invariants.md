# Invariants

```meta
type: invariants
```

> What the Crypto Portfolio service on
> [domain.crypto-portfolio.md](domain.crypto-portfolio.md) enforces. Each invariant is one
> claim and where it is enforced.

## Crypto Portfolio

```meta
type: invariants
related: [.devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio]
```

> The invariants of the Crypto Portfolio domain service.

### Invariant: The portfolio value is the sum of the holdings

```meta
type: invariant
```

The portfolio value equals the sum of the values of all holdings.

Enforced at: Summarise()

### Invariant: A platform's share is its value against the portfolio

```meta
type: invariant
```

The share of a platform equals the sum of the values of its holdings divided by the
portfolio value.

Enforced at: Summarise()

### Invariant: The multiple is the value at target against the value

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#multiple, .devbook/domain/finance/domain.md#value-at-target]
```

The multiple of a holding, and of the portfolio, equals its value at target divided by its
value.

Enforced at: Summarise()

### Invariant: The value at target is the amount at the target price

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#value-at-target, .devbook/domain/finance/domain.crypto-holding.md#target-price]
```

The value at target of a holding equals its amount times its target price, converted to
euros.

Enforced at: open

### Invariant: A holding without a target price counts at its value

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#value-at-target]
```

A holding with no target price counts in the total at target with its present value.

Enforced at: open

### Invariant: The value of a year is the last valuation of that year

```meta
type: invariant
related: [.devbook/domain/finance/domain.crypto-holding.md#holding-valuation]
```

The portfolio value of a year equals the sum, over all holdings, of each holding's last
valuation in that year.

Enforced at: open

### Invariant: The interest per year is the rate over the balance

```meta
type: invariant
```

The interest per year of a platform equals the interest rate times the value of its holdings
that earn interest.

Enforced at: open

### Invariant: The card cashback per year follows the card's cashback percentage

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#cashback, .devbook/domain/finance/domain.account.md#account]
```

The card cashback per year of a platform equals the cashback percentage of its payment card
times what the person pays with that card in a year.

Enforced at: open
