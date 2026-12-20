# Bank Account

```meta
type: domain
```

## Bank Account

```meta
type: aggregate
aliases: [BankAccount]
related: [.devbook/domain/banking/domain.bank-account.invariants.md#bank-account, .devbook/domain/banking/domain.bank-connection.md#bank-connection, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.account.md#account]
```

One account of the person at a bank, as a
[bank connection](domain.bank-connection.md#bank-connection) brings it. It has an identity
of its own, because a transaction names the account it was booked on, and a
[duplicate](domain.md#duplicate) is told by it.

| Fact | Recorded or derived |
|---|---|
| Bank connection | Recorded: the id of the bank connection that brings the account. |
| Account number | Recorded: the number the bank gives the account. |
| Balance | Recorded as [Money](../finance/domain.md#money): the balance the latest import reported. |

A bank account comes to exist when an import first brings it. Finance keeps an
[Account](../finance/domain.account.md#account) for it, with what Finance adds to it.

Other aggregates refer to a bank account by its id only. The rules are on
[the invariants page](domain.bank-account.invariants.md#bank-account).
