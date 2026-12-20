# Investments

```meta
type: features
```

## Investments

```meta
type: feature
related: [.devbook/domain/finance/requirements.investments.md#investments, .devbook/domain/finance/domain.invest-plan.md#invest-plan, .devbook/domain/finance/domain.investment-account.md#investment-account, .devbook/domain/finance/domain.investment-forecast.md#investment-forecast]
demo: [.devbook/design/finance-app.demo.html#investments]
```

```mermaid
flowchart LR
    P[Set the invest plan] --> F[Read the growth scenarios]
    I[Import a platform's CSV] --> V[See the value per platform]
    V --> F
```

The person invests an amount each month at one or more platforms. Finance shows what was
paid in, what it is worth, and what the plan can grow to under three yearly returns the
person sets.

The value per platform comes from a CSV file the person exports there. Finance records and
forecasts. It places no order and moves no money, and its forecast is an estimate from the
person's own assumptions.

### Paid in and value

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#investments]
```

The page opens with the amount paid in so far and the value of the investments, with the
gain between the two. While no platform value is imported, the value is an estimate at the
expected return, and the page says so.

### Invest plan

```meta
type: sub-feature
related: [.devbook/design/interaction-guidelines.md#auto-save]
demo: [.devbook/design/finance-app.demo.html#investments/plan, .devbook/design/finance-app.demo.html#investments/plan?flags=save-failed]
```

The person sets the monthly deposit, a yearly increase of it, an extra lump sum, and three
yearly returns: low, expected, and high. The forecast redraws while the person types, and
each edit saves by itself. The page shows the monthly deposit as a share of the net income.

### Growth scenarios

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#investments/growth]
```

A chart draws the paid-in amount and the value under each of the three returns, year by
year. The page names the value at the end of the forecast under the expected return, with
the range between the low and the high return.

### Platforms

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#investments/platforms]
```

A table lists each product at each platform with its deposit per month, its value, and the
day of its last import. The person imports a platform's CSV export from the product's row.
A product that was not imported yet says so, and so does a product whose import is older
than the staleness period.

### Pension annuity among the platforms

```meta
type: sub-feature
related: [.devbook/domain/finance/features.pension.md#own-pension-savings]
demo: [.devbook/design/finance-app.demo.html#investments/platforms]
```

A pension annuity the person holds at a platform is listed with its deposits. Its row
points to Pension, where its value and its forecast are shown.
