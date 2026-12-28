# Inflation

```meta
type: requirements
```

## Inflation

```meta
type: requirements
related: [.devbook/domain/finance/features.inflation.md#inflation]
```

> What the [Inflation](features.inflation.md#inflation) feature promises. The sums behind
> the figures are invariants of [Price Index](domain.price-index.invariants.md#price-index)
> and [Purchasing Power](domain.purchasing-power.invariants.md#purchasing-power). Which CBS
> table holds the official rate, and how CBS publishes it, is in
> [Consumer price index 2026](tax-years.md#consumer-price-index-2026).

### Requirement: A year's price change is the official CBS rate

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#price-index-from-cbs, .devbook/domain/finance/domain.price-index.md#yearly-rate, .devbook/domain/finance/tax-years.md, .devbook/architecture/05-building-block-view.md#integration-seam]
```

The system SHALL use as a year's price change the official yearly rate of the consumer price index that CBS publishes, and not a rate worked out from a rebased index.

#### Scenario: A year with an official rate

- **Given** an official yearly rate for last year
- **When** I open Inflation
- **Then** the raise table shows that rate for last year

#### Scenario: A rebased index that gives another rate

- **Given** an official yearly rate for a year
- **And** an index series on a newer base year that gives another rate for that year
- **When** I open Inflation
- **Then** the raise table shows the official rate for that year

### Requirement: The page names CBS as the source

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#price-index-from-cbs, .devbook/domain/finance/tax-years.md]
```

The system SHALL name CBS on Inflation as the source of the price index.

#### Scenario: Reading the page

- **Given** yearly rates on record
- **When** I open Inflation
- **Then** the page names CBS as the source of the price index

### Requirement: An estimated year is marked

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#price-index-from-cbs, .devbook/domain/finance/domain.price-index.md#rate-status]
```

The system SHALL mark as estimated each yearly rate that CBS has not published yet, and say with the price change since the first year which years are estimated.

#### Scenario: The running year

- **Given** a running year whose yearly rate CBS has not published
- **When** I open Inflation
- **Then** the raise table marks that year's rate as estimated
- **And** the price change since the first year names that year as estimated

### Requirement: The page shows the net income change since the first year

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#purchasing-power-since-the-first-year, .devbook/domain/finance/domain.md#first-year-on-record, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show on Inflation the change of the net income per month since the first year on record, with the amount of that year and the amount of this year.

#### Scenario: Several years on record

- **Given** months of this year and of an earlier first year on record
- **When** I open Inflation
- **Then** the page shows the net income change since the first year
- **And** it shows the net income per month of both years

### Requirement: The page shows the price change since the first year

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#purchasing-power-since-the-first-year, .devbook/domain/finance/domain.md#price-change, .devbook/domain/finance/domain.price-index.md#price-index]
```

The system SHALL show on Inflation the price change from the first year on record until this year.

#### Scenario: Yearly rates since the first year

- **Given** a yearly rate for every year after the first year on record
- **When** I open Inflation
- **Then** the page shows the price change since the first year

### Requirement: The page shows the real income gain

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#purchasing-power-since-the-first-year, .devbook/domain/finance/domain.md#real-income-gain]
```

The system SHALL show the real income gain since the first year on record, as a percentage and as an amount per month in the euros of this year.

#### Scenario: Income that rose faster than prices

- **Given** a net income change above the price change since the first year
- **When** I open Inflation
- **Then** the page shows a real income gain above zero
- **And** it shows that gain per month in the euros of this year

### Requirement: Fixed costs are set against the price change

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#purchasing-power-since-the-first-year, .devbook/domain/finance/domain.purchasing-power.invariants.md#invariant-fixed-costs-are-compared-with-prices-in-points]
```

The system SHALL show the change of the fixed costs per month since the first year on record, and by how many points it lies below or above the price change.

#### Scenario: Fixed costs that rose less than prices

- **Given** a fixed costs change below the price change since the first year
- **When** I open Inflation
- **Then** the page shows the fixed costs change
- **And** it says by how many points that lies below the price change

#### Scenario: Fixed costs that rose more than prices

- **Given** a fixed costs change above the price change since the first year
- **When** I open Inflation
- **Then** the page says by how many points the fixed costs change lies above the price change

### Requirement: Income, prices and fixed costs are charted as indices

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#index-chart, .devbook/domain/finance/domain.purchasing-power.invariants.md#invariant-an-index-is-100-in-the-first-year-on-record]
```

The system SHALL chart per year the net income, the prices, and the fixed costs, each as an index that is 100 in the first year on record.

#### Scenario: Three indices on one scale

- **Given** months and yearly rates for several years
- **When** I open Inflation
- **Then** the chart draws three lines that each start at 100 in the first year on record

### Requirement: Each year's raise is set against inflation

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#raise-against-inflation, .devbook/domain/finance/domain.md#net-raise, .devbook/domain/finance/domain.price-index.md#yearly-rate]
```

The system SHALL list for each year after the first year on record the net raise, the yearly rate, and the real raise.

#### Scenario: A raise above inflation

- **Given** a year with a net raise above its yearly rate
- **When** I open Inflation
- **Then** that year's row shows the net raise, the yearly rate and a real raise above zero

#### Scenario: A raise below inflation

- **Given** a year with a net raise below its yearly rate
- **When** I open Inflation
- **Then** that year's row shows a real raise below zero
- **And** the row calls it a loss

### Requirement: The page shows what keeps pace

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#keeping-pace, .devbook/domain/finance/domain.purchasing-power.invariants.md#invariant-keeping-pace-grows-the-first-income-with-the-price-change]
```

The system SHALL show what the net income per month of the first year on record needs to be today to keep pace with prices, beside the net income per month of today.

#### Scenario: Income above what keeps pace

- **Given** a net income of today above the first year's net income grown with prices
- **When** I open Inflation
- **Then** the page shows the amount needed to keep pace
- **And** it shows the net income of today beside it

### Requirement: The page shows the raise that holds purchasing power

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#keeping-pace, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power]
```

The system SHALL show on Inflation the raise that holds purchasing power, beside the average real raise since the first year on record.

#### Scenario: Reading the raise that holds purchasing power

- **Given** yearly rates and net raises for several years
- **When** I open Inflation
- **Then** the page shows the raise that holds purchasing power
- **And** it shows the average real raise beside it

### Requirement: The overview sets the net income change beside the price change

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#price-change-on-the-overview, .devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/domain.price-index.md#yearly-rate]
```

The system SHALL show on the overview, beside the change of the net income per month on the year before, the latest official yearly rate of CBS.

#### Scenario: An official rate for last year only

- **Given** an official yearly rate for last year and an estimated one for this year
- **When** I open the overview
- **Then** the official rate of last year stands beside the change of the net income per month

### Requirement: The page shows the change of the gross pay

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#keeping-pace, .devbook/domain/finance/domain.md#gross-pay, .devbook/domain/finance/features.net-pay.md#net-pay]
```

The system SHALL show on Inflation the change of the gross pay since the first year on record, from the gross salary the person gave on Net pay.

#### Scenario: Gross pay in two years

- **Given** a gross pay for the first year on record and for this year
- **When** I open Inflation
- **Then** the page shows the change of the gross pay since the first year

### Requirement: A CBS outage blocks nothing

```meta
type: requirement
related: [.devbook/domain/finance/features.inflation.md#price-index-from-cbs, .devbook/architecture/08-crosscutting-concepts.md#external-integration]
```

The system SHALL keep Inflation and every other page usable while CBS does not answer.

#### Scenario: CBS does not answer

- **Given** yearly rates on record
- **And** CBS does not answer
- **When** I open Inflation
- **Then** the page shows its figures from the yearly rates on record
