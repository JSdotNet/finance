# Invariants

```meta
type: invariants
```

> What the Bank Account aggregate on [domain.bank-account.md](domain.bank-account.md)
> enforces. Each invariant is one claim and where it is enforced.

## Bank Account

```meta
type: invariants
related: [.devbook/domain/banking/domain.bank-account.md#bank-account]
```

> The invariants of the Bank Account aggregate.

### Invariant: A bank account belongs to one bank connection

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-connection.md#bank-connection]
```

A bank account names exactly one bank connection, the one that brings it.

Enforced at: constructor

### Invariant: A bank account is known by its account number

```meta
type: invariant
```

No two bank accounts hold the same account number.

Enforced at: constructor

### Invariant: The balance is the one the latest import reported

```meta
type: invariant
related: [.devbook/domain/banking/domain.transaction-import.md#transaction-import]
```

The balance of a bank account is the balance its bank reported with the latest import, and
the person types none.

Enforced at: RecordBalance()
