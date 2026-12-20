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
        +Money netIncome
        +Money livingBudget
        +Money investTransfer
        +MonthState state
        +fixedCosts() Money
        +financialRoom() Money
    }
    class ExtraIncome {
        <<value object>>
        +ExtraIncomeKind kind
        +Money amount
    }
    class FixedCost {
        <<value object>>
        +CostCategoryId category
        +Money amount
    }
    class MonthState {
        <<enumeration>>
        Open
        Closed
    }
    class ExtraIncomeKind {
        <<enumeration>>
        HolidayPay
        TaxRefund
    }
    class CostCategory {
        <<aggregate>>
    }
    class YearMonth {
        <<value object>>
    }

    Month "1" *-- "0..*" ExtraIncome : owns
    Month "1" *-- "0..*" FixedCost : owns
    Month --> YearMonth : identified by
    Month --> MonthState
    ExtraIncome --> ExtraIncomeKind
    FixedCost ..> CostCategory : by id
```

## Relationship notes

- A month owns its [Extra Incomes](domain.month.md#extra-income) and its
  [Fixed Costs](domain.month.md#fixed-cost). They have no identity of their own and do not
  outlive the month.
- A month holds at most one fixed cost per
  [Cost Category](domain.cost-category.md#cost-category), and any number of extra incomes.
  A fixed cost names its category by id.
- A month is identified by its [Year Month](domain.md#year-month). Another aggregate that
  needs a month holds that value, and not the month itself.
- Fixed costs and financial room are methods, because they are derived and not stored.
- A month holds no transaction. [Month Figures](domain.month-figures.md#month-figures) works
  out the fixed cost per category of the open month.
- A month has no forecast state. A [forecast month](domain.md#forecast-month) is drawn by a
  chart and is not stored.
