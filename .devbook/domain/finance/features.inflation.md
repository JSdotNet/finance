# Inflation

```meta
type: features
```

## Inflation

```meta
type: feature
related: [.devbook/domain/finance/requirements.inflation.md#inflation, .devbook/domain/finance/domain.price-index.md#price-index, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/tax-years.md]
demo: [.devbook/design/finance-app.demo.html#inflation]
```

```mermaid
flowchart LR
    P[Price index from CBS] --> S[Read income against prices since the first year]
    S --> Y[Compare each year's raise with inflation]
    Y --> K[Read what keeps pace]
```

The person sees whether their income keeps up with prices. Finance sets the net income per
month against the consumer price index (CPI) of Statistics Netherlands (CBS), from the first
year on record until today. What the income gained on top of the price rise is the real
income gain.

The fixed costs stand beside it, so the person sees whether their own costs rose faster or
slower than prices in general. A year that CBS has not published yet counts with an
estimate, and the page marks it.

### Price index from CBS

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.price-index.md#price-index, .devbook/architecture/05-building-block-view.md#integration-seam]
demo: [.devbook/design/finance-app.demo.html#inflation]
```

Finance reads the official price change of each year from CBS, and names CBS as the source.
The figure of a running year comes after that year ends. Until then the page works with an
estimate and marks it.

### Purchasing power since the first year

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#first-year-on-record, .devbook/domain/finance/domain.md#real-income-gain]
demo: [.devbook/design/finance-app.demo.html#inflation]
```

Four key figures compare today with the first year on record. They are the change of the
net income, the change of prices, the real income gain, and the change of the fixed costs
against that of prices.

### Index chart

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#inflation/index-chart]
```

A chart draws net income, prices, and fixed costs per year as an index that is 100 in the
first year on record. Three different figures share one scale that way.

### Raise against inflation

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#net-raise]
demo: [.devbook/design/finance-app.demo.html#inflation/raises]
```

A table lists per year the net raise, the price change, and the real raise that is left. A
year in which prices rose faster than the income shows as a loss.

### Keeping pace

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#inflation/worth]
```

The page shows what the net income of the first year has to be today to buy the same, beside
what the person earns now. It also shows the raise that holds purchasing power, the average
real raise so far, and how the gross pay changed since the first year.

### Price change on the overview

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#month-figures]
demo: [.devbook/design/finance-app.demo.html#overview/kpis]
```

On the overview, the latest official price change of CBS stands beside the change of the
net income on the year before.
