# Purchasing Power

```meta
type: domain
```

## Purchasing Power

```meta
type: domain-service
aliases: [PurchasingPower]
related: [.devbook/domain/finance/domain.purchasing-power.invariants.md#purchasing-power, .devbook/domain/finance/domain.price-index.md#price-index, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/features.inflation.md#inflation, .devbook/domain/finance/domain.md#first-year-on-record]
```

```mermaid
flowchart LR
    Y[Year summary] --> I[Net income change]
    Y --> F[Fixed costs change]
    P[Price index] --> C[Price change]
    I --> R[Real income gain]
    C --> R
    F --> D[Fixed costs against prices]
    C --> D
    C --> K[Amount that keeps pace]
```

Purchasing Power sets the person's income and fixed costs against prices. The income and the
costs sit on the months, through [Year Summary](domain.year-summary.md#year-summary), and
the prices on the [Price Index](domain.price-index.md#price-index). The comparison spans
both, so it is a service.

It records nothing. A figure that rests on an estimated yearly rate is itself an estimate.

| It derives | From |
|---|---|
| Net income change | The net income per month of this year against the [first year on record](domain.md#first-year-on-record). |
| [Price change](domain.md#price-change) | The yearly rates since the first year on record. |
| [Real income gain](domain.md#real-income-gain) | The net income change against the price change, as a percentage and per month. |
| Fixed costs change | The fixed costs per month of this year against the first year on record. |
| Fixed costs against prices | The fixed costs change and the price change, in points. |
| Indices | Net income, prices, and fixed costs per year, each against the first year on record. |
| [Net raise](domain.md#net-raise) and real raise per year | The net income per month of a year against the year before, and that year's yearly rate. |
| Amount that keeps pace | The net income per month of the first year on record and the price change. |
| Raise that holds purchasing power | The latest yearly rate. |
| Gross pay change | The [gross pay](domain.md#gross-pay) of this year against the first year on record. |
| Average real raise | The real raises of every year after the first year on record. |

Invocation semantics: query/composition-oriented. Inflation asks it for every figure, and
other screens ask it for the real income gain and the raise that holds purchasing power.

Its rules are on
[the invariants page](domain.purchasing-power.invariants.md#purchasing-power). What the
screens promise with these figures is in the
[requirements](requirements.inflation.md#inflation).
