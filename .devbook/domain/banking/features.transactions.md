# Transactions

```meta
type: features
```

## Transactions

```meta
type: feature
related: [.devbook/domain/banking/requirements.transactions.md#transactions, .devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/finance/features.months.md#months, .devbook/domain/budgeting/features.budget.md#budget]
demo: [.devbook/design/finance-app.demo.html#overview/import]
```

```mermaid
flowchart LR
    B[Connect a bank] --> I[Bring in the bank lines]
    I --> R[Rules give a line its category]
    R --> P[Pick a category for the rest]
    P --> S[Save a pick as a rule]
```

The person brings the lines of their bank accounts into Banking, from bunq through its API
and from RegioBank through a CSV file. Banking records each line as a transaction, and
files it under one of the person's own cost categories by rules the person owns. A line no
rule fits waits for the person to pick its category. The person types no transaction by hand.

With every transaction on record and filed, Finance sets what a month really spent against
the budget. Banking reads the bank and moves no money.

### Bank connections

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/domain/banking/domain.bank-account.md#bank-account]
```

The person connects the banks they use. Banking reads bunq through its API, and RegioBank
through a CSV file the person exports there. Each bank account an import brings is on record
from then on, with the balance the bank reports.

### Bank import

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/domain/finance/features.months.md#first-import]
demo: [.devbook/design/finance-app.demo.html#overview/import]
```

An import brings the lines of one bank connection. Banking records each line as a
transaction with its bank account, booking date, amount, counterparty, description, and
reference. A line that is on record already is skipped, so imports that overlap do no harm.
The import says how many lines it skipped.

### Categorisation rules

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

A rule ties a text in the counterparty or the description to a cost category. The rules are
the person's own. An imported line that a rule fits gets the category of that rule at once.
When several rules fit, the one with the longest text decides.

### Manual pick

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.md#uncategorised]
```

A line no rule fits stays uncategorised until the person picks a cost category for it. The
person can save that pick as a rule, which also files the other lines that wait and fit it.
The person can change the category of a line afterwards.

### Cost categories

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

The cost categories are the person's own list. It starts with the categories of the
Monthly.xlsx workbook, or empty without one. The person adds a category, renames one,
retires one, or restores a retired one. A retired category stays on the transactions that
hold it and takes no new ones.

### Category roles

```meta
type: sub-feature
related: [.devbook/domain/banking/domain.cost-category.md#category-role]
```

The person gives a category a role from a fixed list: energy and water, pension deposit, or
invest transfer. The role tells Finance what the category means, whatever the person names
it. Energy & EV, the annuity room, and the month's invest transfer read their figures from
the category with their role.
