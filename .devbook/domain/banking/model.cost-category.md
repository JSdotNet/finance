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
        +CategoryRole role
        +rename(name)
        +retire()
        +restore()
        +addRule(rule)
        +setRole(role)
    }
    class CategorisationRule {
        <<value object>>
        +MatchField field
        +String text
        +matches(transaction) Boolean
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
    class CategoryRole {
        <<enumeration>>
        EnergyAndWater
        PensionDeposit
        InvestTransfer
    }

    CostCategory "1" *-- "0..*" CategorisationRule : owns
    CostCategory --> CategoryState
    CostCategory --> "0..1" CategoryRole
    CategorisationRule --> MatchField
```

## Relationship notes

- A cost category owns its
  [Categorisation Rules](domain.cost-category.md#categorisation-rule). A rule has no
  identity of its own and does not outlive its category.
- A [Transaction](model.transaction.md) names the cost category it is filed under by id. A
  cost category knows nothing of it.
- A name is a fact and not the identity, so renaming a category changes no reference to it.
- The [Category Role](domain.cost-category.md#category-role) is optional. Finance finds a
  category by its role, and not by its name.
