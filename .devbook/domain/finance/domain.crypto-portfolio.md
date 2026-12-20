# Crypto Portfolio

```meta
type: domain
```

## Crypto Portfolio

```meta
type: domain-service
aliases: [CryptoPortfolio, Portfolio]
related: [.devbook/domain/finance/domain.crypto-portfolio.invariants.md#crypto-portfolio, .devbook/domain/finance/domain.crypto-holding.md#crypto-holding, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/features.crypto.md#crypto]
```

```mermaid
flowchart LR
    H[Crypto holdings] --> V[Portfolio value]
    H --> P[Value and share per platform]
    H --> Y[Value per year]
    H --> T[Value at target and multiple]
    H --> I[Interest per year]
    A[Payment card] --> C[Card cashback per year]
```

Crypto Portfolio derives the figures over all
[crypto holdings](domain.crypto-holding.md#crypto-holding) together. A total, a share, and a
comparison of years each span every holding, so they do not belong on one holding.

It records nothing.

| It derives | From |
|---|---|
| Portfolio value | The values of all holdings. |
| Change on the year before | The portfolio value against that of the year before. |
| Value and share per platform | The holdings of one platform against the portfolio value. |
| Value per year | The valuations of each year on record. |
| [Value at target](domain.md#value-at-target) | A holding's amount and its target price, per holding and in total. |
| [Multiple](domain.md#multiple) | The value at target against the value, per holding and in total. |
| Interest per year | The holdings that earn interest, and their interest rate. |
| Card cashback per year | The [cashback](domain.md#cashback) of a platform's payment card. |
| Last entry | The latest day on which the person entered a value. |

Invocation semantics: query/composition-oriented. Crypto asks it for every figure.

Its rules are on
[the invariants page](domain.crypto-portfolio.invariants.md#crypto-portfolio). What the
screens promise with these figures is in the [requirements](requirements.crypto.md#crypto).
