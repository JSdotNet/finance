# Invariants

```meta
type: invariants
```

> What the Bank Connection aggregate on
> [domain.bank-connection.md](domain.bank-connection.md) enforces. Each invariant is one
> claim and where it is enforced.

## Bank Connection

```meta
type: invariants
related: [.devbook/domain/banking/domain.bank-connection.md#bank-connection]
```

> The invariants of the Bank Connection aggregate.

### Invariant: A connection reads a supported bank

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-connection.md#bank]
```

A bank connection names one of the banks Banking reads, and no other bank.

Enforced at: constructor

### Invariant: The bank fixes the channel

```meta
type: invariant
related: [.devbook/domain/banking/domain.bank-connection.md#channel]
```

The channel of a bank connection is the one its bank has, so the person picks none.

Enforced at: constructor
