# Subscription

```meta
type: domain
```

## Subscription

```meta
type: aggregate
aliases: [Contract]
related: [.devbook/domain/finance/domain.subscription.invariants.md#subscription, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/banking/domain.payment-match.md#payment-match, .devbook/domain/finance/context.md#rise-threshold, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/tax-years.md]
```

```mermaid
stateDiagram-v2
    [*] --> Draft: add
    Draft --> Active
    Active --> Cancelled: stops
```

One contract that returns and costs the person an amount per month: an insurance, a utility,
a digital service, or a membership. It is a consistency boundary because its prices, its
contract term, and its state belong to this one contract and change together.

The state is persisted. A draft is a subscription the person is still adding.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. |
| [Subscription Type](#subscription-type) | Recorded. |
| [Contract Kind](#contract-kind) | Derived from the subscription type. |
| Paid from | Recorded: the id of an [Account](domain.account.md#account). |
| Counterparty | Recorded: who is paid, as the bank names it on a transaction. |
| Cost category | Recorded: the id of the [Cost Category](../banking/domain.cost-category.md#cost-category) of Banking the payment counts in. |
| Per-month amount | Recorded as [Dated Prices](#dated-price). The amount that holds today is the per-month amount. |
| [Yearly Price](#yearly-price) | Derived per year from the dated prices. |
| [Contract Term](#contract-term) | Recorded. |
| Provider link | Recorded: the web address of the provider's own site. |
| When it stopped | Recorded once the subscription is cancelled. |
| Change since the first year | Derived from the yearly prices. |
| Notice period | Derived: the one of the contract kind, or a shorter one the contract term holds. |
| [Subscription Status](#subscription-status) | Derived for a given day. |
| [Needs action](domain.md#needs-action) | Derived from the status. |

The per-month amount of an active subscription counts in the fixed cost of its cost
category, as [Month Figures](domain.month-figures.md#month-figures) works it out. A
transaction of the month to the counterparty, in that category, is its payment.

Other aggregates refer to a subscription by its id only. The rules are on
[the invariants page](domain.subscription.invariants.md#subscription).

### Subscription Type

```meta
type: enum
aliases: [SubscriptionType, Type]
```

The group the person files a subscription under. The list filters by it.

| Value | Meaning |
|---|---|
| Insurance | Insurance policies, health insurance included. |
| Utilities | Energy, internet, and phone. |
| Digital | Digital services, such as streaming and software. |
| Memberships | Memberships of a club or an association. |

### Contract Kind

```meta
type: enum
aliases: [ContractKind]
related: [.devbook/domain/finance/tax-years.md]
```

Which published rule on cancelling and renewing applies to the contract. It follows from
the [Subscription Type](#subscription-type), and the person sets none. The rules of the
year in which a day falls apply to that day.

| Value | Meaning | Published rule |
|---|---|---|
| Consumer subscription | A contract with a business for a service that returns. | [Consumer subscriptions 2026](tax-years.md#consumer-subscriptions-2026) |
| Energy contract | A contract with an energy supplier. | [Energy contracts 2026](tax-years.md#energy-contracts-2026) |
| Insurance | An insurance policy other than health insurance. | [Insurance 2026](tax-years.md#insurance-2026) |
| Health insurance | The basic health insurance, the Dutch zorgverzekering. | [Health insurance 2026](tax-years.md#health-insurance-2026) |
| Association membership | Membership of an association. | Outside the consumer rule, per [Consumer subscriptions 2026](tax-years.md#consumer-subscriptions-2026). |

### Contract Term

```meta
type: value-object
aliases: [ContractTerm, Contract end]
```

When the contract ends and how it goes on. It holds an end date, a [Renewal](#renewal),
both, or neither. It can also hold a notice period of the contract's own. Two are equal
when every part is equal.

An end date with a renewal is the day the contract renews. An end date without one is the
day a fixed term ends. The end date of a health insurance is not typed: it is the
cancelling deadline of its year.

### Renewal

```meta
type: enum
```

| Value | Meaning |
|---|---|
| Monthly | The contract runs on from month to month. |
| Yearly | The contract runs on for a year at a time. |

### Dated Price

```meta
type: value-object
aliases: [DatedPrice]
```

A new per-month amount of a subscription, with the day from which it holds. Two are equal
when day and amount are equal.

The dated prices are the price history of the contract. The latest one that has started
gives the per-month amount of today.

### Yearly Price

```meta
type: value-object
aliases: [YearlyPrice, Per month]
```

The per-month amount a subscription cost in one year. It holds a year and an amount, and two
are equal when both are equal. Finance derives it from the [dated prices](#dated-price).

The yearly prices let Finance compare a subscription with the first year on record and with
the year before.

### Subscription State

```meta
type: enum
aliases: [SubscriptionState]
```

| Value | Meaning |
|---|---|
| Draft | The person is still adding the subscription. |
| Active | The subscription runs and costs its per-month amount. |
| Cancelled | The subscription has stopped and costs nothing. |

### Subscription Status

```meta
type: enum
aliases: [SubscriptionStatus, Status]
```

What the status column says about an active subscription on a given day. For a draft or a
cancelled subscription the column shows the state instead.

| Value | Meaning |
|---|---|
| Active | The subscription runs, and nothing about it stands out. |
| In contract | A fixed term runs until an end date that lies ahead. |
| Renews yearly | The contract renews for a year on its end date. |
| Out of contract | An energy contract ran past its end date. |
| Monthly cancellable | A consumer subscription ran past its end date. The person can cancel it with a month's notice. |
| Switch window open | A health insurance can be cancelled now for the coming year. |
| Price jump | The per-month amount rose on the year before by more than the [rise threshold](context.md#rise-threshold). The list names that year. |
