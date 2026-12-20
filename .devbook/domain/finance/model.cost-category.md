# Cost Category

```meta
type: model
```

> The structure of the [Cost Category](domain.cost-category.md#cost-category) aggregate. The
> aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class CostCategory {
        <<aggregate>>
        +CostCategoryId id
        +String name
        +CategoryState state
        +rename(name)
        +retire()
        +addRule(rule)
    }
    class CategorisationRule {
        <<value object>>
        +MatchField field
        +String text
    }
    class MatchField {
        <<enumeration>>
        Counterparty
        Description
    }
    class CategoryState {
        <<enumeration>>
        Active
        Retired
    }

    CostCategory "1" *-- "0..*" CategorisationRule : owns
    CostCategory --> CategoryState
    CategorisationRule --> MatchField
```

## Relationship notes

- A cost category owns its
  [Categorisation Rules](domain.cost-category.md#categorisation-rule). A rule has no
  identity of its own and does not outlive its category.
- A [Month](model.month.md) names a cost category by id in each of its fixed costs, and a
  [Transaction](model.transaction.md) names the one it is filed under. A cost category knows
  nothing of either.
- A name is a fact and not the identity, so renaming a category changes no reference to it.
