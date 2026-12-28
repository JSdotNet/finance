# Bank Connection

```meta
type: domain
```

## Bank Connection

```meta
type: aggregate
aliases: [BankConnection, Connection]
related: [.devbook/domain/banking/domain.bank-connection.invariants.md#bank-connection, .devbook/domain/banking/features.transactions.md#bank-connections, .devbook/domain/banking/domain.bank-account.md#bank-account, .devbook/domain/banking/domain.transaction-import.md#transaction-import, .devbook/architecture/05-building-block-view.md#integration-seam]
```

One bank that the person lets Banking read. It is a consistency boundary because the bank
decides how its lines arrive, and every bank account and every import of that bank follows
from it.

| Fact | Recorded or derived |
|---|---|
| [Bank](#bank) | Recorded. |
| [Channel](#channel) | Derived from the bank. |

Banking records which bank it reads and how that bank's lines arrive. The technical side of
an API connection is designed in arc42, at the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam).

Other aggregates refer to a bank connection by its id only. The rules are on
[the invariants page](domain.bank-connection.invariants.md#bank-connection).

### Bank

```meta
type: enum
```

The banks Banking reads.

| Value | Channel |
|---|---|
| bunq | API |
| RegioBank | CSV file |

### Channel

```meta
type: enum
```

How the lines of a bank reach Banking.

| Value | Meaning |
|---|---|
| API | Banking fetches the lines from the bank. |
| CSV file | The person exports a file at the bank and picks it in Banking. |
