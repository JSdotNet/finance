# Investment Account

```meta
type: domain
```

## Investment Account

```meta
type: aggregate
aliases: [InvestmentAccount, Platform, Product]
related: [.devbook/domain/finance/domain.investment-account.invariants.md#investment-account, .devbook/domain/finance/features.investments.md#investments, .devbook/domain/finance/domain.md#money, .devbook/architecture/05-building-block-view.md#integration-seam]
```

One product the person holds at one investment platform, such as an invest account or a set
of index funds. It has an identity of its own. It is a consistency boundary because its
value and the import that set that value belong together.

| Fact | Recorded or derived |
|---|---|
| Platform | Recorded: the name of the platform. |
| Product | Recorded: the name of the product there. |
| [Investment Kind](#investment-kind) | Recorded. |
| Deposit per month | Recorded: what the person pays into this product each month. |
| [Imported Value](#imported-value) | Recorded by a CSV import. An account has none until its first import. |
| [Not updated](domain.md#not-updated) | Derived: whether the last import is older than the [staleness period](domain.md#staleness-period). |

The value reaches Finance from the CSV export of the platform, through the adapter of the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam). Finance does not
sign in at a platform.

An investment account is not an [Account](domain.account.md#account). An account holds a
balance at a bank, and an investment account holds a value that moves with the market. The
rules are on [the invariants page](domain.investment-account.invariants.md#investment-account).

### Investment Kind

```meta
type: enum
aliases: [InvestmentKind]
```

| Value | Meaning |
|---|---|
| Investing | Money the person invests freely. It counts in the value of the investments. |
| Pension annuity | A [pension annuity](domain.md#pension-annuity) at a platform. Pension shows its value and its forecast. |

### Imported Value

```meta
type: value-object
aliases: [ImportedValue, Last import]
```

What a product was worth in the CSV export the person imported, with the day of that import.
Two are equal when the amount and the day are equal.
