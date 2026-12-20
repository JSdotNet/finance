# Invest Plan

```meta
type: model
```

> The structure of the [Invest Plan](domain.invest-plan.md#invest-plan) aggregate. The
> aggregates around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class InvestPlan {
        <<aggregate>>
        +YearMonth startMonth
        +Money monthlyDeposit
        +Percentage yearlyIncrease
        +Money extraLumpSum
        +ReturnScenarios returns
    }
    class ReturnScenarios {
        <<value object>>
        +Percentage low
        +Percentage expected
        +Percentage high
    }

    InvestPlan "1" *-- "1" ReturnScenarios : owns
```

## Relationship notes

- The plan owns its [Return Scenarios](domain.invest-plan.md#return-scenarios). They have no
  identity of their own.
- The plan holds no value and no paid-in amount.
  [Investment Forecast](domain.investment-forecast.md#investment-forecast) derives both.
- The plan names no [Investment Account](domain.investment-account.md#investment-account).
  How the monthly deposit divides over the accounts is each account's own deposit per month.
