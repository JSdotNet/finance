# Pension Forecast

```meta
type: domain
```

## Pension Forecast

```meta
type: domain-service
aliases: [PensionForecast]
related: [.devbook/domain/finance/domain.pension-forecast.invariants.md#pension-forecast, .devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement, .devbook/domain/finance/domain.investment-account.md#investment-account, .devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/tax-years.md]
```

```mermaid
flowchart LR
    E[Pension entitlements] --> G[Expected gross per year]
    G --> N[Expected net per month]
    M[Net income of today] --> T[Pension target]
    N --> P[Pension gap]
    T --> P
    E --> O[Pension pots]
    A[Pension annuity and planned deposits] --> S[Own pension savings at the pension date]
```

Pension Forecast derives what the person can expect at their pension date. The expected
amounts sit on the [pension entitlements](domain.pension-entitlement.md#pension-entitlement),
the net income on the [months](domain.month.md#month), and the own savings on a pension
annuity. No single aggregate holds all three, so the derivation is a service.

It records nothing. Its figures are a forecast from the latest statements, not a promise of
a fund.

| It derives | From |
|---|---|
| Expected gross per year | The expected gross per year of every entitlement, in total and per source. |
| Expected net per month | The expected gross per year, as the pension overview turns it into a net amount. |
| [Pension target](domain.md#pension-target) | A share of the net income of today. |
| [Pension gap](domain.md#pension-gap) | The pension target and the expected net per month. |
| Pension pots | The pot balances of the workplace pensions, their number, and the latest as-of day. |
| Own pension savings | The deposits into the person's [pension annuity](domain.md#pension-annuity), the planned yearly deposit of the [Annuity Room](domain.annuity-room.md#annuity-room), and a return. |

The state pension age and the state pension amounts are published per year, in
[State pension 2027](tax-years.md#state-pension-2027).

Invocation semantics: query/composition-oriented. Pension asks it for every figure, and other
screens ask it for the expected net and the pension pots.

Its rules are on [the invariants page](domain.pension-forecast.invariants.md#pension-forecast).
What the screens promise with these figures is in the
[requirements](requirements.pension.md#pension).
