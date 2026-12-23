# Budget

```meta
type: model
```

> The structure of the [Budget](domain.budget.md#budget) aggregate, the one aggregate of
> Budgeting.

## Model diagram

```mermaid
classDiagram
    class Budget {
        <<aggregate>>
        +Year id
        +adjust(category, amount)
        +amountFor(category, month) Money
    }
    class BudgetLine {
        <<value object>>
        +CostCategoryId category
        +Money monthlyAmount
    }
    class CostCategory {
        <<aggregate, Banking>>
    }

    Budget "1" *-- "0..*" BudgetLine : owns
    BudgetLine ..> CostCategory : by id
```

## Relationship notes

- A budget owns its [Budget Lines](domain.budget.md#budget-line). A line has no identity of
  its own and does not outlive the budget.
- A budget line names a
  [Cost Category](../banking/domain.cost-category.md#cost-category) of Banking by id.
  Budgeting reads the category through its anti-corruption layer and holds no copy of it.
- A budget is identified by its year. A budget and a [Month](../finance/model.month.md) of
  Finance know nothing of each other. Finance's
  [Month Figures](../finance/domain.month-figures.md#month-figures) reads both.
- The amount for a month is a method, because which months an adjustment holds for is a rule
  of the budget.
