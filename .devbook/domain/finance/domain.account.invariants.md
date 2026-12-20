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

> The invariants of the Account aggregate and of the value object it owns.

### Invariant: An account exists once an import names it

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/finance/features.months.md#first-import]
```

An account comes to exist when Banking brings its bank account or when the Monthly.xlsx
workbook names it.

Enforced at: Register()

### Invariant: The balance of an account comes from the import

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-account.invariants.md#invariant-the-balance-is-the-one-the-latest-import-reported]
```

The balance of an account is the balance the latest import reported for it, and the person
types none.

Enforced at: Balance()

### Invariant: Filled is the balance against the buffer

```meta
type: invariant
```

The filled share of an account equals its balance divided by its buffer.

Enforced at: Filled()

### Invariant: A buffer is set by the person and stays from month to month

```meta
type: invariant
```

An account's buffer is the amount the person set for it, and it stays the same from month to
month until the person changes it.

Enforced at: open

### Invariant: Cashback is a share of what a card pays

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#cashback]
```

The cashback on a subscription equals its per-month amount times the cashback percentage of
the account it is paid from.

Enforced at: open
