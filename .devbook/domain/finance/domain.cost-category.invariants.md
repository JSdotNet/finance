# Invariants

```meta
type: invariants
```

> What the Cost Category aggregate on [domain.cost-category.md](domain.cost-category.md)
> enforces. Each invariant is one claim and where it is enforced.

## Cost Category

```meta
type: invariants
related: [.devbook/domain/finance/domain.cost-category.md#cost-category]
```

> The invariants of the Cost Category aggregate and of the value object it owns.

### Invariant: A renamed category keeps what names it

```meta
type: invariant
```

Renaming a cost category changes its name and nothing else, so every month, transaction, and
rule that names the category stays with it.

Enforced at: Rename()

### Invariant: A retired category stays on history

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#category-state]
```

Retiring a cost category removes it from no month and from no transaction that holds it.

Enforced at: Retire()

### Invariant: A rule reads the counterparty or the description

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#match-field]
```

A categorisation rule reads the counterparty or the description of a transaction, and no
other fact of it.

Enforced at: constructor (Categorisation Rule)

### Invariant: A rule leads to one category

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#categorisation-rule]
```

A categorisation rule belongs to exactly one cost category, and a transaction it matches
gets that category.

Enforced at: AddRule()

### Invariant: The list starts from the categories of the workbook

```meta
type: invariant
related: [.devbook/domain/finance/features.months.md#first-import]
```

The cost categories Finance starts with are those of the Monthly.xlsx workbook the first
import reads.

Enforced at: open

### Invariant: A retired category takes no new cost

```meta
type: invariant
related: [.devbook/domain/finance/domain.cost-category.md#category-state]
```

No transaction, rule, subscription, or loan is newly filed under a retired cost category.

Enforced at: open
