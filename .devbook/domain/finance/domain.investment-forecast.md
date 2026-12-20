# Investment Forecast

```meta
type: domain
```

## Investment Forecast

```meta
type: domain-service
aliases: [InvestmentForecast, Growth forecast]
related: [.devbook/domain/finance/domain.investment-forecast.invariants.md#investment-forecast, .devbook/domain/finance/domain.invest-plan.md#invest-plan, .devbook/domain/finance/domain.investment-account.md#investment-account, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/features.investments.md#investments]
```

```mermaid
flowchart LR
    P[Invest plan] --> F[Value per year under each return]
    P --> D[Paid in]
    A[Investment accounts] --> V[Value now]
    D --> G[Gain]
    V --> G
    M[Months] --> S[Share of the net income]
    P --> S
```

Investment Forecast derives what the person's investing has come to and where the
[invest plan](domain.invest-plan.md#invest-plan) leads. The value sits on the
[investment accounts](domain.investment-account.md#investment-account) and the net income on
the [months](domain.month.md#month). The plan alone knows neither, so the derivation does not
belong on the aggregate.

It records nothing. Its forecast is an estimate from the person's own return scenarios.

| It derives | From |
|---|---|
| [Paid in](domain.md#paid-in) | The deposits made since the plan's start month. |
| Value | The imported values of the investment accounts, or an estimate while none is imported. |
| Gain | The value and the paid-in amount. |
| Share of the net income | The plan's monthly deposit against the net income per month. |
| Growth scenarios | The paid-in amount and the value per year, under each of the plan's [Return Scenarios](domain.invest-plan.md#return-scenarios). |
| End value and range | The value in the last month of the forecast under the expected return, and under the low and the high return. |

Invocation semantics: query/composition-oriented. Investments asks it for every figure, and
asks again on each change of the plan.

Its rules are on
[the invariants page](domain.investment-forecast.invariants.md#investment-forecast). What the
screens promise with these figures is in the
[requirements](requirements.investments.md#investments).
