# Invariants

```meta
type: invariants
```

> What the Pension Forecast service on [domain.pension-forecast.md](domain.pension-forecast.md)
> enforces. Each invariant is one claim and where it is enforced.

## Pension Forecast

```meta
type: invariants
related: [.devbook/domain/finance/domain.pension-forecast.md#pension-forecast]
```

> The invariants of the Pension Forecast domain service.

### Invariant: The expected gross is the sum of the entitlements

```meta
type: invariant
```

The expected gross per year equals the sum of the expected gross per year of all pension
entitlements, the state pension included.

Enforced at: Forecast()

### Invariant: The pension pots are the sum of the pot balances

```meta
type: invariant
```

The pension pots equal the sum of the pot balances of the workplace pensions.

Enforced at: Forecast()

### Invariant: The pension gap is the target less the expected net

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#pension-gap, .devbook/domain/finance/domain.md#pension-target]
```

The pension gap equals the pension target less the expected net per month, before any own
pension savings.

Enforced at: Forecast()

### Invariant: The pension target is a share of the net income of today

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#pension-target, .devbook/domain/finance/domain.md#net-income]
```

The pension target equals the target share the person sets times the net income per month of
today.

Enforced at: open

### Invariant: The expected net comes from the pension overview

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The expected net per month is the net amount the person's pension overview gives for the
expected gross, and Finance does not work it out from the gross amount.

Enforced at: Forecast()

### Invariant: The pension date follows the state pension age

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The pension date of the forecast is the day the person reaches the state pension age
published for that day, and is an assumption where no age is published yet.

Enforced at: open

### Invariant: The own pension savings grow with deposits, refunds, and a return

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#pension-annuity, .devbook/domain/finance/domain.annuity-room.md#annuity-room]
```

The forecast of the own pension savings adds the monthly deposits, the planned yearly
deposit, and each reinvested refund up to the pension date, each grown at the return of the
scenario.

Enforced at: open
