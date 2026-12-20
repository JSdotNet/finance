# Invariants

```meta
type: invariants
```

> What the Cost Category aggregate on [domain.cost-category.md](domain.cost-category.md)
> enforces. Each invariant is one claim and where it is enforced.

## Cost Category

```meta
type: invariants
related: [.devbook/domain/banking/domain.cost-category.md#cost-category]
```

> The invariants of the Cost Category aggregate and of the value object it owns.

### Invariant: A renamed category keeps what names it

```meta
type: invariant
```

Renaming a cost category changes its name and nothing else, so every transaction and rule
that names the category stays with it.

Enforced at: Rename()

### Invariant: A retired category stays on history

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-state]
```

Retiring a cost category removes it from no transaction that holds it.

Enforced at: Retire()

### Invariant: Only a retired category is restored

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-state]
```

A cost category is restored only from the state Retired, and is active again with the rules
it had.

Enforced at: Restore()

### Invariant: A rule reads the counterparty or the description

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#match-field]
```

A categorisation rule reads the counterparty or the description of a transaction, and no
other fact of it.

Enforced at: constructor (Categorisation Rule)

### Invariant: A rule leads to one category

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

A categorisation rule belongs to exactly one cost category, and a transaction it matches
gets that category.

Enforced at: AddRule()

### Invariant: A rule matches the text it contains

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#categorisation-rule]
```

A categorisation rule matches a transaction when the field the rule reads contains the
rule's text, whatever the case of the letters.

Enforced at: Matches() (Categorisation Rule)

### Invariant: A category carries one role or none

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-role]
```

A cost category carries at most one category role, so giving it a role replaces the role it
had.

Enforced at: SetRole()

### Invariant: A role is carried by one category

```meta
type: invariant
related: [.devbook/domain/banking/domain.cost-category.md#category-role]
```

At most one cost category carries a given category role.

Enforced at: open
