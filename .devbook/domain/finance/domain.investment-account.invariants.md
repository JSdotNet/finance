# Invariants

```meta
type: invariants
```

> What the Investment Account aggregate on
> [domain.investment-account.md](domain.investment-account.md) enforces. Each invariant is one
> claim and where it is enforced.

## Investment Account

```meta
type: invariants
related: [.devbook/domain/finance/domain.investment-account.md#investment-account]
```

> The invariants of the Investment Account aggregate and of the value object it owns.

### Invariant: An investment account holds the value of its latest import

```meta
type: invariant
related: [.devbook/domain/finance/domain.investment-account.md#imported-value]
```

An investment account holds at most one imported value, so an import replaces the value and
the day it had.

Enforced at: Import()

### Invariant: A file that cannot be read changes nothing

```meta
type: invariant
related: [.devbook/arc42/adr/0003-error-handling.md]
```

An import whose file cannot be read as the platform's export leaves the imported value as it
was (`investment-import-unreadable`).

Enforced at: open
