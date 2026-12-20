# Invariants

```meta
type: invariants
```

> What the Investment Forecast service on
> [domain.investment-forecast.md](domain.investment-forecast.md) enforces. Each invariant is
> one claim and where it is enforced.

## Investment Forecast

```meta
type: invariants
related: [.devbook/domain/finance/domain.investment-forecast.md#investment-forecast]
```

> The invariants of the Investment Forecast domain service.

### Invariant: The gain is the value less the paid-in amount

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#paid-in]
```

The gain equals the value of the investments less the paid-in amount, and is below zero when
the value is the lower of the two.

Enforced at: Summarise()

### Invariant: Paid in is the sum of the deposits since the start month

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#paid-in, .devbook/domain/finance/domain.md#invest-transfer]
```

The paid-in amount equals the sum of the monthly deposits and the lump sums made since the
plan's start month.

Enforced at: open

### Invariant: The value is the sum of the imported values

```meta
type: invariant
related: [.devbook/domain/finance/domain.investment-account.md#investment-kind]
```

The value of the investments equals the sum of the imported values of the investment
accounts of the kind Investing.

Enforced at: open

### Invariant: An estimated value grows the paid-in amount at the expected return

```meta
type: invariant
```

While no investment account holds an imported value, the value of the investments is the
paid-in amount grown at the plan's expected return.

Enforced at: open

### Invariant: The share of the net income uses the net income per month

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#net-income]
```

The share of the net income equals the plan's monthly deposit divided by the per-month net
income of the current year.

Enforced at: open

### Invariant: A scenario grows each deposit at its own return

```meta
type: invariant
related: [.devbook/domain/finance/domain.invest-plan.md#return-scenarios]
```

The value under a return scenario in a year equals the deposits made up to that year, each
grown at that scenario's yearly return from the month it was made.

Enforced at: open

### Invariant: The yearly increase raises the monthly deposit once a year

```meta
type: invariant
```

The forecast raises the monthly deposit by the plan's yearly increase once every twelve
months, counted from the plan's start month.

Enforced at: open

### Invariant: Every scenario ends in the same month

```meta
type: invariant
```

The forecast runs from the plan's start month to one end month, which is the same for the
paid-in amount and for every return scenario.

Enforced at: open

### Invariant: The range runs from the low to the high return

```meta
type: invariant
```

The range of the end value runs from the end value under the low return to the end value
under the high return.

Enforced at: Forecast()
