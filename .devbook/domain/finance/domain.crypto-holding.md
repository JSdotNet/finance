# Crypto Holding

```meta
type: domain
```

## Crypto Holding

```meta
type: aggregate
aliases: [CryptoHolding, Holding, Asset]
related: [.devbook/domain/finance/domain.crypto-holding.invariants.md#crypto-holding, .devbook/domain/finance/features.crypto.md#crypto, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio, .devbook/domain/finance/domain.price-refresh.md#price-refresh, .devbook/domain/finance/domain.md#money]
```

One asset the person holds at one platform: a coin, a token, cash on an exchange, or another
digital asset. It has an identity of its own. It is a consistency boundary because its
amount, its valuations, and its target describe this one holding and change together.

| Fact | Recorded or derived |
|---|---|
| Platform | Recorded: the name of the exchange, wallet, or game that holds the asset. |
| Asset | Recorded: the name of the asset. |
| Amount | Recorded: how many units the person holds, for an asset that is counted in units. |
| [Holding Valuation](#holding-valuation) | Recorded: one each time the person enters a value or a price refresh sets one. |
| [Target Price](#target-price) | Recorded, when the person set one. |
| Interest rate | Recorded: a percentage per year, for a holding that earns interest at its platform. |
| Value | Derived: the latest valuation. |
| [Value at target](domain.md#value-at-target) and [multiple](domain.md#multiple) | Derived by [Crypto Portfolio](domain.crypto-portfolio.md#crypto-portfolio). |

An amount is a number of units and not a [Money](domain.md#money): it can have many
decimals. The rules are on
[the invariants page](domain.crypto-holding.invariants.md#crypto-holding).

### Holding Valuation

```meta
type: value-object
aliases: [HoldingValuation, Last entry]
```

What a holding was worth on one day, in euros, with its [Valuation Source](#valuation-source).
Two are equal when the day, the amount, and the source are equal.

A holding keeps its valuations, so the value of an earlier year stays known.

### Valuation Source

```meta
type: enum
aliases: [ValuationSource]
```

| Value | Meaning |
|---|---|
| Entered | The person typed the value. |
| Refreshed | A [price refresh](domain.price-refresh.md#price-refresh) worked the value out from a price. |

### Target Price

```meta
type: value-object
aliases: [TargetPrice]
```

The price per unit the person expects an asset to reach. It holds a number and the currency
the price is quoted in, and two are equal when both are equal. The screens show target
prices in US dollars.

A target price is the person's own estimate. It is not a [Money](domain.md#money), because
Money is euros only.
