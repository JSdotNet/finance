# Net pay

```meta
type: features
```

## Net pay

```meta
type: feature
aliases: [Bruto → netto, Net pay and lease car]
related: [.devbook/domain/finance/requirements.net-pay.md#net-pay, .devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/finance/domain.tax-year.md#tax-year, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/scenarios.md#decide-on-a-lease-ev]
demo: [.devbook/design/finance-app.demo.html#salary, .devbook/design/finance-app.demo.html#salary-none]
```

```mermaid
flowchart LR
    G[Give the gross salary] --> C[Pick a lease car or none]
    C --> N[Read the net pay with and without the car]
    N --> B[Read the breakdown and the year figures]
```

The person sees what a gross salary leaves net per month, and what a lease car changes
about it. A lease car adds bijtelling to the taxable wage. Bijtelling is the Dutch
addition for private use of a company car: a share of the car's catalogue value. The share
depends on the kind of car and on when it was first admitted.

Finance works the estimate out from the published rules of one tax year, and names that
year. The result is an estimate and not a payslip. The employer withholds the tax, and
Finance files nothing.

### Gross salary and payslip

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#net-income]
demo: [.devbook/design/finance-app.demo.html#salary/inputs]
```

The person gives a gross salary per month, and the estimate follows it. Beside it stand the
gross salary and the net income of the person's payslip today, so the estimate can be held
against a real payslip.

### Lease car choice

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#salary/car-choice, .devbook/design/finance-app.demo.html#salary/catalogue, .devbook/design/finance-app.demo.html#salary/first-admission, .devbook/design/finance-app.demo.html#salary-none/car-choice, .devbook/design/finance-app.demo.html#salary-ev-35k, .devbook/design/finance-app.demo.html#salary-fuel-35k, .devbook/design/finance-app.demo.html#walkthrough/decide-on-a-lease-ev]
```

The person picks no car, an electric car, or a fuel or hybrid car. For a car, the person
gives the catalogue value, the month of first admission, and an own contribution per month.
The own contribution lowers the bijtelling and comes out of the net pay.

### Net pay with and without the car

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#salary/net, .devbook/design/finance-app.demo.html#salary-fuel-45k/net, .devbook/design/finance-app.demo.html#salary-none/net]
```

The page shows the net pay per month without the car and with it, and what the car costs
net per month. With no car chosen, the two are the same.

### Breakdown per month

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#salary/breakdown, .devbook/design/finance-app.demo.html#salary-ev-60k/breakdown, .devbook/design/finance-app.demo.html#salary-fuel-60k/breakdown]
```

A breakdown shows how the estimate is built: the gross salary, the bijtelling with the
rates behind it, and the own contribution. The marginal rate, the extra tax from the
bijtelling, and the net cost of the car follow.

### Year figures and holiday pay

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#extra-income]
demo: [.devbook/design/finance-app.demo.html#salary/per-year]
```

The page shows the year as well. It gives the gross salary with holiday pay, the holiday
pay and the month it is paid, and the taxable wage with the bijtelling in it.

### Bijtelling rules of the tax year

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.tax-year.md#bijtelling-rule]
demo: [.devbook/design/finance-app.demo.html#salary/rules]
```

A table lists the bijtelling rules of the tax year with their percentages. An electric car
takes the reduced rate up to the cap. The general rate holds above the cap and for every
other car. The rate and the cap follow from the car's month of first admission and the tax
year.

### Estimate and its limits

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-estimate]
demo: [.devbook/design/finance-app.demo.html#salary/rules]
```

The page says that its figures are an estimate, and points the person to their payslip. The
estimate leaves out what depends on the employer or on the rest of the tax return. While the
rules of the tax year are provisional, the page says that too.
