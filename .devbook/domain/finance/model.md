# Model

```meta
type: model
```

> Structural view of the domain model for this bounded context: aggregates, entities, value
> objects, and their relationships. [domain.md](domain.md) and the pages it lists describe
> each of them in prose.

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
        +CostCategory category
        +Money amount
    }
    class MonthState {
        <<enumeration>>
        Forecast
        Open
        Closed
    }
    class ExtraIncomeKind {
        <<enumeration>>
        HolidayPay
        TaxRefund
    }
    class CostCategory {
        <<enumeration>>
    }
    class Money {
        <<value object>>
    }
    class YearMonth {
        <<value object>>
    }
    class YearSummary {
        <<domain service>>
    }
    class MonthlyChecklist {
        <<domain service>>
    }

    Month "1" *-- "0..*" ExtraIncome : owns
    Month "1" *-- "0..*" FixedCost : owns
    Month --> YearMonth : identified by
    Month --> MonthState
    ExtraIncome --> ExtraIncomeKind
    FixedCost --> CostCategory
    YearSummary ..> Month : reads the months of a year
    MonthlyChecklist ..> Month : reads the open month
```

## Relationship notes

- Every amount in the diagram is a [Money](domain.md#money). The diagram draws no line to it,
  because every class would have one.
- [Month](domain.month.md#month) owns its extra income and its fixed costs. They have no
  identity of their own and never outlive the month.
- A month holds at most one fixed cost per [Cost Category](domain.md#cost-category), and any
  number of extra incomes.
- Aggregates refer to each other by id only. Another aggregate that needs a month holds its
  [Year Month](domain.md#year-month), never the month itself.
- [Year Summary](domain.year-summary.md#year-summary) and
  [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) read months and record
  nothing, so the dependency runs one way.
- Fixed costs and financial room are methods in the diagram because they are derived, never
  stored.
