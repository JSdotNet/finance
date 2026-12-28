# Energy

```meta
type: features
```

## Energy

```meta
type: feature
aliases: [Energy & EV, Energy and EV, Energy & EV charging]
related: [.devbook/domain/finance/requirements.energy.md#energy, .devbook/domain/finance/domain.energy-usage.md#energy-usage, .devbook/domain/finance/domain.charging-profile.md#charging-profile, .devbook/domain/finance/domain.energy-summary.md#energy-summary, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/scenarios.md#decide-on-a-lease-ev]
demo: [.devbook/design/finance-app.demo.html#energy, .devbook/design/finance-app.demo.html#energy-1000, .devbook/design/finance-app.demo.html#energy-2000]
```

```mermaid
flowchart LR
    C[Read the contract and the payment] --> U[Read the usage per contract year]
    U --> I[Import meter readings]
    U --> W[Compare the ways to charge]
    W --> R[Set home charging against the reimbursement]
```

The person follows what energy costs at home: the state of the energy contract, the monthly
payment, and how much electricity and gas each contract year took. A home with solar panels
also returns electricity, and the page sets that against what was used.

For an electric vehicle (EV), the page compares what a distance costs per way of charging.
It also sets what charging a lease car at home adds to the bill against what the employer
pays back. The prices in the comparison are examples. The rules on returned electricity
belong to a year and are on [Tax Years](tax-years.md).

### Energy contract

```meta
type: sub-feature
related: [.devbook/domain/finance/features.subscriptions.md#contract-end-and-status]
demo: [.devbook/design/finance-app.demo.html#energy/contract]
```

The page shows the status of the energy contract and, once its term has ended, since when.
The contract itself is a subscription, and the person keeps it on Subscriptions.

### Monthly payment

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#year-view]
demo: [.devbook/design/finance-app.demo.html#energy, .devbook/design/finance-app.demo.html#energy/payment]
```

The page shows what the energy contract costs per month, set against the year in which it
cost the most. A chart shows per year what energy and water cost per month together.

### Usage per contract year

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#energy/usage]
```

For each contract year, the page shows the electricity used and the electricity the solar
panels returned. Key figures give the latest contract year: the gas used, and the
electricity used less the electricity returned.

### Meter reading import

```meta
type: sub-feature
related: [.devbook/architecture/05-building-block-view.md#integration-seam]
demo: [.devbook/design/finance-app.demo.html#energy/usage-empty]
```

Usage comes from meter readings, which the person imports as a file. Where contract years
have no readings yet, the page names the gap and offers the import.

### Charging comparison

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#energy/ev-compare, .devbook/design/finance-app.demo.html#energy-1000/ev-compare, .devbook/design/finance-app.demo.html#energy-2000/ev-compare]
```

The page compares what 100 km costs when charging at home, at home on the own solar power,
at a public charger, and at a fast charger. A comparable petrol car stands beside them.
The person picks a distance per month. The page names the consumption and the prices
behind the figures.

### Home charging and reimbursement

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/features.net-pay.md#lease-car-choice]
demo: [.devbook/design/finance-app.demo.html#energy/ev-compare, .devbook/design/finance-app.demo.html#walkthrough/decide-on-a-lease-ev]
```

For a lease car charged at home, the page shows four figures per month. They are the
electricity charged, what it adds to the energy bill, what the employer pays back, and the
net result. The amount paid back follows the person's own agreement with the employer,
because the tax rules name no standard rate.

### End of net metering

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.md#net-metering]
demo: [.devbook/design/finance-app.demo.html#energy/ev-compare]
```

Net metering sets returned electricity against used electricity, and the law ends it on a
fixed day. The page names that day, and says that charging on the own solar surplus is then
worth more than returning it. While the rules of that year are provisional, the page says so.
