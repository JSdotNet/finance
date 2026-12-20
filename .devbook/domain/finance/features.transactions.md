# Transactions

```meta
type: features
```

## Transactions

```meta
type: feature
related: [.devbook/domain/finance/requirements.transactions.md#transactions, .devbook/domain/finance/domain.transaction.md#transaction, .devbook/domain/finance/domain.transaction-import.md#transaction-import, .devbook/domain/finance/domain.cost-category.md#cost-category, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/features.months.md#months]
demo: [.devbook/design/finance-app.demo.html#overview/import]
```

```mermaid
flowchart LR
    I[Import a bank CSV] --> R[Rules give a line its category]
    R --> P[Pick a category for the rest]
    P --> S[Save a pick as a rule]
    P --> M[Read the month's fixed costs per category]
```

The person brings the lines of their bank account into Finance from a CSV file the bank
exported. Finance records each line as a transaction, and files it under one of the
person's own cost categories by rules the person owns. A line no rule fits waits for the
person to pick its category.

A month's fixed costs per category follow from these transactions, together with the active
subscriptions and the running loans. Finance reads the file and moves no money.

### Bank import

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.transaction-import.md#transaction-import, .devbook/domain/finance/features.months.md#first-import]
demo: [.devbook/design/finance-app.demo.html#overview/import]
```

The person picks a CSV file their bank exported. Finance records each line as a transaction
with its account, booking date, amount, counterparty, description, and reference. A line
that is on record already is skipped, so files that overlap do no harm. The import says how
many lines it skipped.

### Categorisation rules

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

A rule ties a counterparty or a description to a cost category. The rules are the person's
own. An imported line that a rule fits gets the category of that rule at once.

### Manual pick

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#uncategorised]
```

A line no rule fits stays uncategorised until the person picks a cost category for it. The
person can save that pick as a rule, so Finance files the next line like it by itself.

### Cost categories

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.cost-category.md#cost-category]
```

The cost categories are the person's own list. It starts with the categories of the
Monthly.xlsx workbook. The person adds a category, renames one, or retires one. A retired
category stays on the months and transactions that hold it.

### Fixed costs per category

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.debts.md#debts]
```

A month's fixed cost in a category adds up the transactions of that month in that category.
The active subscriptions and the running loans feed the same figures. A payment that a
transaction already books counts once.
