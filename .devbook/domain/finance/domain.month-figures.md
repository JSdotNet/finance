# Month Figures

```meta
type: domain
```

## Month Figures

```meta
type: domain-service
aliases: [MonthFigures]
related: [.devbook/domain/finance/domain.month-figures.invariants.md#month-figures, .devbook/domain/finance/domain.month.md#month, .devbook/domain/budgeting/domain.budget.md#budget, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/banking/domain.payment-match.md#payment-match, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.loan.md#loan, .devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/features.months.md#budget-against-actual]
```

```mermaid
flowchart LR
    T[Categorised transactions of the month] --> F[Fixed cost per cost category]
    S[Active subscriptions not yet paid] --> F
    L[Running loans not yet paid] --> F
    F --> D[Budget difference per cost category]
    B[Budget of the year] --> D
    T --> O[Income, living budget, invest transfer]
    F --> R[Financial room]
    O --> R
```

Month Figures works out the figures of a [month](domain.month.md#month). The amounts sit on
the [transactions](../banking/domain.transaction.md#transaction) of Banking, the
[subscriptions](domain.subscription.md#subscription), the [loans](domain.loan.md#loan), and
the [budget](../budgeting/domain.budget.md#budget) of Budgeting. A month holds none of them,
so the sums are a service.

The [fixed cost](#fixed-cost) of a cost category in a month adds up three things:

- the categorised transactions of the month in that category;
- the per-month amount of each active subscription that names the category;
- the monthly payment of each running loan that names the category.

A subscription and a loan each name the counterparty that is paid and the cost category the
payment counts in. Banking's [Payment Match](../banking/domain.payment-match.md#payment-match)
tells which transactions of the month pay it. A payment the bank already booked counts once.

The service then sets each fixed cost against the budget amount of the month, which gives
the [budget difference](#budget-difference). The invest transfer is what the month booked in
the category with the role
[Invest transfer](../banking/domain.cost-category.md#category-role).

It reads Banking and Budgeting through Finance's anti-corruption layer and records nothing.

Invocation semantics: query/composition-oriented. Every screen that shows a month asks it
for that month's figures.

Its rules are on
[the invariants page](domain.month-figures.invariants.md#month-figures). What the screens
promise with these figures is in the requirements of
[Months](requirements.months.md#months).

### Fixed Cost

```meta
type: value-object
aliases: [FixedCost, Fixed costs, Actual]
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

What a month really spends in one
[Cost Category](../banking/domain.cost-category.md#cost-category), as one amount. It names
the category by id. Two are equal when category and amount are equal.

A month's fixed costs are the sum of its fixed cost amounts.

### Extra Income

```meta
type: value-object
aliases: [ExtraIncome, Extra]
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

Income that does not come every month, such as holiday pay or a tax refund. It is money a
transaction of the month brought in. It holds the cost category of that transaction, which
says what kind of income it is, and the amount. Two are equal when category and amount are
equal.

### Budget Difference

```meta
type: value-object
aliases: [BudgetDifference, Difference]
related: [.devbook/domain/budgeting/domain.budget.md#budget-line]
```

How far the [fixed cost](#fixed-cost) of a cost category in a month lies above or below the
monthly amount the budget holds for that category in that month. It holds the category, the
budget amount, the fixed cost, and the amount between them.
