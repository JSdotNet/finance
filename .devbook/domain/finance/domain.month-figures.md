# Month Figures

```meta
type: domain
```

## Month Figures

```meta
type: domain-service
aliases: [MonthFigures]
related: [.devbook/domain/finance/domain.month-figures.invariants.md#month-figures, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.transaction.md#transaction, .devbook/domain/finance/domain.cost-category.md#cost-category, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.loan.md#loan, .devbook/domain/finance/features.transactions.md#fixed-costs-per-category, .devbook/domain/finance/features.months.md#month-figures]
```

```mermaid
flowchart LR
    T[Transactions of the month] --> F[Fixed cost per cost category]
    S[Active subscriptions] --> F
    L[Running loans] --> F
    F --> M[Open month]
```

Month Figures works out what a [month](domain.month.md#month) spends in each
[cost category](domain.cost-category.md#cost-category). The amounts sit on the
[transactions](domain.transaction.md#transaction), the
[subscriptions](domain.subscription.md#subscription), and the
[loans](domain.loan.md#loan). A month holds none of them, so the sum is a service.

The fixed cost of a cost category in a month adds up three things:

- the categorised transactions of the month in that category;
- the per-month amount of each active subscription;
- the monthly payment of each running loan.

A subscription amount or a loan payment that a transaction already books counts once.

It records nothing of its own. The month holds the amounts it gives, and closing the month
keeps them. The first import brings the fixed costs of the months the person kept in the
workbook.

Invocation semantics: query/composition-oriented. The screens that show an open month ask
it for that month's fixed costs.

Its rules are on
[the invariants page](domain.month-figures.invariants.md#month-figures). What the screens
promise with these figures is in the
[requirements](requirements.transactions.md#transactions).
