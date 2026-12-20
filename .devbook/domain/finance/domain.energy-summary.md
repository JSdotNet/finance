# Energy Summary

```meta
type: domain
```

## Energy Summary

```meta
type: domain-service
aliases: [EnergySummary]
related: [.devbook/domain/finance/domain.energy-summary.invariants.md#energy-summary, .devbook/domain/finance/domain.energy-usage.md#energy-usage, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist, .devbook/domain/finance/features.energy.md#energy]
```

```mermaid
flowchart LR
    S[Energy contract] --> C[Contract status and end day]
    S --> P[Monthly payment against its peak]
    U[Energy usage per contract year] --> L[Gas use and net electricity of the latest year]
    U --> G[Gap in the readings]
    Y[Year summary] --> W[Energy and water per year]
```

Energy Summary derives the figures of Energy & EV that span more than one aggregate. The
energy contract is a [subscription](domain.subscription.md#subscription), the usage sits on
the [energy usage](domain.energy-usage.md#energy-usage) of each contract year, and the
payment per year on the months. No one of them holds all three, so the derivation is a
service.

It records nothing.

| It derives | From |
|---|---|
| Contract status | The [Subscription Status](domain.subscription.md#subscription-status) and the end date of the subscription with the contract kind Energy contract. |
| Monthly payment | That subscription's per-month amount. |
| Peak | The year in which that subscription's yearly price was highest, and the change against it. |
| Usage per contract year | Every energy usage, in time order. |
| [Net electricity](domain.md#net-electricity) and gas use | The latest energy usage on record. |
| Gas change | The gas used in the latest energy usage against an earlier one. |
| Reading gap | The month the latest energy usage ended, while that month lies in the past. |
| Energy and water per year | The per-month amount of the cost category with the role [Energy & water](../banking/domain.cost-category.md#category-role), from [Year Summary](domain.year-summary.md#year-summary). |

The Energy & EV page calls a contract that is out of contract expired. The rules on ending
and renewing an energy contract are in
[Energy contracts 2026](tax-years.md#energy-contracts-2026).

Invocation semantics: query/composition-oriented. Energy & EV asks it for every figure, and
[Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) asks it for the contract
status.

Its rules are on [the invariants page](domain.energy-summary.invariants.md#energy-summary).
What the screens promise with these figures is in the
[requirements](requirements.energy.md#energy).
