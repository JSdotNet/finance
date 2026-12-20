# Payment Match

```meta
type: domain
```

## Payment Match

```meta
type: domain-service
aliases: [PaymentMatch]
related: [.devbook/domain/banking/domain.payment-match.invariants.md#payment-match, .devbook/domain/banking/domain.transaction.md#transaction, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/banking/domain.md#counterparty, .devbook/domain/finance/domain.month-figures.md#month-figures]
```

```mermaid
flowchart LR
    Q[Counterparty, cost category and month] --> T{Transactions of the month}
    T -->|to that counterparty, in that category| P[Payments]
    T -->|none| N[No payment yet]
```

Payment Match tells which [transactions](domain.transaction.md#transaction) of a month pay
one cost that returns. Whoever asks names the [counterparty](domain.md#counterparty), the
[cost category](domain.cost-category.md#cost-category), and the month. Banking knows no
subscription and no loan, so the question comes in these three facts.

The answer needs every transaction of a month, which no single transaction holds, so it is
a service. It records nothing.

Invocation semantics: query/composition-oriented. Finance asks it for each subscription and
each loan of a month, as
[Month Figures](../finance/domain.month-figures.md#month-figures) describes.

Its rules are on
[the invariants page](domain.payment-match.invariants.md#payment-match).
