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
related: [.devbook/architecture/adr/0007-application-layer.md]
```

An import whose file cannot be read as the platform's export leaves the imported value as it
was (`investment-import-unreadable`).

Enforced at: open

### Invariant: An account is not updated once its import is older than the staleness period

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#not-updated, .devbook/domain/finance/domain.md#staleness-period]
```

An investment account is not updated when the day of its last import lies further back than
the staleness period.

Enforced at: NotUpdated()

### Invariant: One staleness period holds for every import

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#staleness-period]
```

The staleness period is one length of time, the same for every imported figure.

Enforced at: open
