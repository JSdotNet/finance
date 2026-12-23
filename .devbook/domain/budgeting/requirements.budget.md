# Budget

```meta
type: requirements
```

## Budget

```meta
type: requirements
related: [.devbook/domain/budgeting/features.budget.md#budget]
```

> What the [Budget](features.budget.md#budget) feature promises. The rules of a budget are
> invariants of [Budget](domain.budget.invariants.md#budget). How a month is set against the
> budget, and what closing a month offers, is promised by Finance under
> [Months](../finance/requirements.months.md#months).

### Requirement: The person plans a monthly amount per cost category

```meta
type: requirement
related: [.devbook/domain/budgeting/features.budget.md#yearly-budget, .devbook/domain/budgeting/domain.budget.md#budget-line, .devbook/domain/budgeting/domain.budget.invariants.md#invariant-a-budget-holds-one-line-per-cost-category]
```

The system SHALL let the person set, in the budget of a year, one monthly amount for each cost category.

#### Scenario: A category gets its first amount

- **Given** the budget of a year without an amount for a cost category
- **When** I set a monthly amount for that category
- **Then** the budget of that year holds that monthly amount for the category

### Requirement: The person adjusts a monthly amount

```meta
type: requirement
related: [.devbook/domain/budgeting/features.budget.md#adjust-the-budget, .devbook/domain/budgeting/domain.budget.invariants.md#invariant-adjusting-changes-one-monthly-amount]
```

The system SHALL let the person update the monthly amount of a cost category in the budget of a year, and leave the other categories as they were.

#### Scenario: One category is adjusted

- **Given** a budget with monthly amounts for two cost categories
- **When** I update the monthly amount of one of them
- **Then** the budget holds the new amount for that category
- **And** the other category keeps its amount
