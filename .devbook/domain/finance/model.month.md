# Month

```meta
type: model
```

> The structure of the [Month](domain.month.md#month) aggregate. The aggregates and services
> around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class Month {
        <<aggregate>>
        +YearMonth id
        +MonthState state
        +close()
        +reopen()
    }
    class MonthState {
        <<enumeration>>
        Open
        Closed
    }
    class YearMonth {
        <<value object>>
    }

    Month --> YearMonth : identified by
    Month --> MonthState
```

## Relationship notes

- A month is identified by its [Year Month](domain.md#year-month). Another aggregate that
  needs a month holds that value, and not the month itself.
- A month holds no figure, no transaction, and no budget line.
  [Month Figures](domain.month-figures.md#month-figures) works out its figures from
  Banking's transactions, the subscriptions, the loans, and the
  [Budget](../budgeting/model.budget.md) of its year, which is Budgeting's.
- A month has no forecast state. A [forecast month](domain.md#forecast-month) is drawn by a
  chart and is not stored.
