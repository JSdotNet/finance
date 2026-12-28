# Price Index

```meta
type: domain
```

## Price Index

```meta
type: aggregate
aliases: [PriceIndex, CPI, Consumer price index]
related: [.devbook/domain/finance/domain.price-index.invariants.md#price-index, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power, .devbook/domain/finance/features.inflation.md#inflation, .devbook/domain/finance/tax-years.md, .devbook/architecture/05-building-block-view.md#integration-seam, .devbook/architecture/08-crosscutting-concepts.md#external-integration]
```

The consumer price index (CPI) of Statistics Netherlands (CBS) as Finance holds it: the
official price change of each year. Finance reads the rates, and the person changes none of
them.

- **Why an aggregate:** the yearly rates make one series. A price change over several years
  runs through every year between, so the series has to be whole.
- **Why not part of a tax year:** CBS publishes the index on its own calendar, and no tax
  rule sets it.

| Fact | Recorded or derived |
|---|---|
| [Yearly Rates](#yearly-rate) | Recorded: one per year, from CBS. |
| [Price change](domain.md#price-change) over several years | Derived from the yearly rates. |

Which CBS table holds the official rate, how CBS changes its base year, and when a yearly
figure comes out are in
[Consumer price index 2026](tax-years.md#consumer-price-index-2026). The rates themselves
are data, and no chapter lists them.

CBS is an outside source. Its answer reaches the model through the adapter of the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam), under the rules
of [External Integration](../../architecture/08-crosscutting-concepts.md#external-integration).

The rules are on [the invariants page](domain.price-index.invariants.md#price-index).

### Yearly Rate

```meta
type: value-object
aliases: [YearlyRate, CPI change, Yearly inflation]
```

The price change of one year on the year before, as a percentage. It holds the year, the
rate, and a [Rate Status](#rate-status). Two are equal when all three are equal.

### Rate Status

```meta
type: enum
aliases: [RateStatus]
```

| Value | Meaning |
|---|---|
| Official | CBS published the yearly rate of the year. |
| Estimated | CBS has not published the yearly rate yet. The screens mark the rate with est. |
