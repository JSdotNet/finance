# Budgeting

```meta
index: root
type: context
c4: [finance.app.budgeting]
related: [.devbook/domain/budgeting/domain.md, .devbook/domain/finance/context.md, .devbook/domain/banking/context.md, .devbook/architecture/05-building-block-view.md, .devbook/architecture/adr/0004-solution-structure.md]
```

Budgeting keeps what the person plans to spend in a year. That plan is the budget: a monthly
amount per cost category, which the person adjusts as the year goes. Budgeting holds the
plan and records no spending.

**Owns**

- The [budget](domain.budget.md#budget) of each year, with one
  [budget line](domain.budget.md#budget-line) per cost category.
- Adjusting a budget, and the month from which a new monthly amount holds.

**Outside the boundary**

| Concern | Owner |
|---|---|
| The cost categories, and the transactions filed under them | [Banking](../banking/context.md) |
| The months, and what a month really spent | [Finance](../finance/context.md) |
| The difference between a month and its budget | Finance, in [Month Figures](../finance/domain.month-figures.md#month-figures) |
| The offer to update the budget when a month closes | Finance, under [Months](../finance/features.months.md#adjust-on-closing) |
| Where the code of a bounded context lives | arc42, in [Solution Structure](../../architecture/adr/0004-solution-structure.md) |

**Published language**

Budgeting publishes the budget of a year: the monthly amount of each cost category, for each
month of that year. Finance reads it through its anti-corruption layer (ACL) and changes
none of it.

**Strategic rules**

- Budgeting knows nothing of Finance's model. It holds no month on record, fixed cost,
  subscription, or loan. A month here is a calendar month of the budget's year.
- Only the person changes a budget, and only through Budgeting. Finance offers an update
  when a month closes, and the person's answer is an adjustment here.
- The cost categories are Banking's. Budgeting reads them through its own ACL, names one by
  id in a budget line, and changes none.
- Budgeting shares one value object, [Money](../finance/domain.md#money), with Finance and
  Banking as a shared kernel. An amount means the same in all three, so nothing translates it.

## User

```meta
type: user
related: [.devbook/domain/budgeting/features.budget.md#budget]
```

The one person whose plan Budgeting keeps. It is the same person as the
[user of Finance](../finance/context.md#user) and the
[user of Banking](../banking/context.md#user).

The person sets a monthly amount per cost category for a year and adjusts it, as
[Budget](features.budget.md#budget) describes.

Because there is only ever one user, the model does not record who made a change.

## Dependencies

### Outbound dependencies

No contract is designed yet.

| Depends on | DDD pattern | Why | Mechanism |
|---|---|---|---|
| [Banking](../banking/context.md) | ACL, on Budgeting's side | Gives the cost categories, which a budget line names by id. | In the app, through Banking's published language. |
| [Finance](../finance/context.md) and Banking | Shared Kernel | [Money](../finance/domain.md#money), which all three contexts use for an amount. | In the app, as one shared type. |

Budgeting reaches no source outside the app. Which project holds each side is in
[Solution Structure](../../architecture/adr/0004-solution-structure.md).

### Inbound dependents (known)

| Consumer | DDD pattern | What it relies on | Mechanism and contract |
|---|---|---|---|
| [Finance](../finance/context.md) | ACL, on Finance's side | The budget of a year, which [Month Figures](../finance/domain.month-figures.md#month-figures) sets each month against. | In the app, through Budgeting's published language. No contract is designed yet. |
