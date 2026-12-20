# Budget

```meta
type: requirements
```

## Budget

```meta
type: requirements
related: [.devbook/domain/finance/features.budget.md#budget]
```

> What the [Budget](features.budget.md#budget) feature promises. The rules of a budget are
> invariants of [Budget](domain.budget.invariants.md#budget), and the sums that set a month
> against it are invariants of
> [Month Figures](domain.month-figures.invariants.md#month-figures).

### Requirement: The person plans a monthly amount per cost category

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#yearly-budget, .devbook/domain/finance/domain.budget.md#budget-line, .devbook/domain/finance/domain.budget.invariants.md#invariant-a-budget-holds-one-line-per-cost-category]
```

The system SHALL let the person set, in the budget of a year, one monthly amount for each cost category.

#### Scenario: A category gets its first amount

- **Given** the budget of a year without an amount for a cost category
- **When** I set a monthly amount for that category
- **Then** the budget of that year holds that monthly amount for the category

### Requirement: The person adjusts a monthly amount

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#adjust-the-budget, .devbook/domain/finance/domain.budget.invariants.md#invariant-adjusting-changes-one-monthly-amount]
```

The system SHALL let the person update the monthly amount of a cost category in the budget of a year, and leave the other categories as they were.

#### Scenario: One category is adjusted

- **Given** a budget with monthly amounts for two cost categories
- **When** I update the monthly amount of one of them
- **Then** the budget holds the new amount for that category
- **And** the other category keeps its amount

### Requirement: A month is set against its budget

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#budget-against-actual, .devbook/domain/finance/domain.month-figures.md#budget-difference, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-budget-difference-sets-the-fixed-cost-against-the-budget-amount-of-the-month]
```

The system SHALL show for a month, per cost category, the budget amount, the fixed cost, and the difference between them.

#### Scenario: A month that spent more than planned

- **Given** a month whose fixed cost in one cost category lies above the budget amount
- **When** I read that month against its budget
- **Then** that category shows how far its fixed cost lies above its budget amount

### Requirement: Closing a month shows the differences

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#adjust-on-closing, .devbook/domain/finance/domain.month-figures.md#budget-difference]
```

The system SHALL show, once the person has closed a month, the difference between that month's budget amount and its fixed cost per cost category.

#### Scenario: The month is closed

Proved by: scenarios.md#the-budget-is-adjusted-on-the-differences

### Requirement: Closing a month offers to update the budget

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#adjust-on-closing, .devbook/domain/finance/domain.budget.md#budget]
```

The system SHALL offer, once the person has closed a month, to update the monthly amount of each cost category whose fixed cost differs from its budget amount.

#### Scenario: The person takes the offer for one category

Proved by: scenarios.md#the-budget-is-adjusted-on-the-differences

#### Scenario: A category that met its budget

- **Given** a closed month whose fixed cost in one cost category equals the budget amount
- **When** I read the differences of that month
- **Then** no update is offered for that category

### Requirement: Declining leaves the budget as it was

```meta
type: requirement
related: [.devbook/domain/finance/features.budget.md#adjust-on-closing, .devbook/domain/finance/domain.budget.md#budget]
```

The system SHALL leave every monthly amount of the budget unchanged when the person declines the update offered at closing.

#### Scenario: The person declines

- **Given** the differences of a month I just closed
- **When** I decline the update
- **Then** the budget holds the monthly amounts it had before
