# Invariants

```meta
type: invariants
```

> What the Account aggregate on [domain.account.md](domain.account.md) enforces. Each
> invariant is one claim and where it is enforced.

## Account

```meta
type: invariants
related: [.devbook/domain/finance/domain.account.md#account]
```

> The invariants of the Account aggregate.

### Invariant: Cashback is a share of what a card pays

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#cashback]
```

The cashback on a subscription equals its per-month amount times the cashback percentage of
the account it is paid from.

Enforced at: open
