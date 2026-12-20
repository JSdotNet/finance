# Budget

```meta
type: model
```

> The structure of the [Budget](domain.budget.md#budget) aggregate. The aggregates and
> services around it are on [model.md](model.md).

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
  [Cost Category](../banking/domain.cost-category.md#cost-category) of Banking by id. Finance
  reads the category through its anti-corruption layer and holds no copy of it.
- A budget is identified by its year. A [Month](model.month.md) and a budget know nothing of
  each other. [Month Figures](domain.month-figures.md#month-figures) reads both.
- The amount for a month is a method, because which months an adjustment holds for is a rule
  of the budget.
