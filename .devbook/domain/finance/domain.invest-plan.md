# Invest Plan

```meta
type: domain
```

## Invest Plan

```meta
type: aggregate
aliases: [InvestPlan, Monthly plan, Plan]
related: [.devbook/domain/finance/domain.invest-plan.invariants.md#invest-plan, .devbook/domain/finance/features.investments.md#investments, .devbook/domain/finance/domain.investment-forecast.md#investment-forecast, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#year-month, .devbook/domain/finance/domain.md#invest-transfer]
```

What the person intends to invest: a deposit each month, how that deposit grows, and the
returns they reckon with. It is a consistency boundary because its figures make one forecast
together and change together.

| Fact | Recorded or derived |
|---|---|
| Start month | Recorded: the month the person started investing. |
| Monthly deposit | Recorded. |
| Yearly increase | Recorded: the percentage by which the monthly deposit rises each year. |
| Extra lump sum | Recorded: one amount on top of the monthly deposits. |
| [Return Scenarios](#return-scenarios) | Recorded. |
| Share of the net income, [paid in](domain.md#paid-in), and the forecast | Derived by [Investment Forecast](domain.investment-forecast.md#investment-forecast). |

The plan says what the person intends. What a month really moved to the investments is that
month's [invest transfer](domain.md#invest-transfer). The rules are on
[the invariants page](domain.invest-plan.invariants.md#invest-plan).

### Return Scenarios

```meta
type: value-object
aliases: [ReturnScenarios, Growth scenarios]
```

Three yearly returns the person reckons with: low, expected, and high, each a percentage per
year. Two are equal when all three percentages are equal.

They are the person's own assumptions. Finance predicts no return.
