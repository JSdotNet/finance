# Subscriptions

```meta
type: features
```

## Subscriptions

```meta
type: feature
related: [.devbook/domain/finance/requirements.subscriptions.md#subscriptions, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/scenarios.md#close-the-month]
demo: [.devbook/design/finance-app.demo.html#subscriptions, .devbook/design/finance-app.demo.html#subscriptions-new]
```

```mermaid
flowchart LR
    A[Add a subscription] --> L[Read the list]
    L --> F[Filter by type]
    L --> N[Find what needs action]
    N --> P[Go to the provider]
```

The person keeps every contract that returns in one list: insurance, utilities, digital
services, and memberships. Each subscription shows what it costs per month, which account
pays it, and when its contract ends.

Finance adds up the active subscriptions and points out the ones that need action, because a
contract ran out or a price jumped. The person then goes to the provider and acts there.
Finance itself cancels and renews nothing.

What an active subscription costs per month also counts in the fixed cost of the cost
category it names, as [Months](features.months.md#fixed-costs-per-category) describes. A
bank transaction to its counterparty is its payment.

### Subscription list

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#subscriptions/list]
```

The list shows each subscription with its type, the account it is paid from, and its
per-month amount. Beside the amount stands how it changed since the first year on record.
It also shows the contract end, the status, and a link to the provider's own site, where
the person manages the contract.

### Filter by type

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#subscriptions-insurance/list, .devbook/design/finance-app.demo.html#subscriptions-utilities/list, .devbook/design/finance-app.demo.html#subscriptions-digital/list, .devbook/design/finance-app.demo.html#subscriptions-memberships/list, .devbook/design/finance-app.demo.html#subscriptions-cancelled/list]
```

The person narrows the list to one type: insurance, utilities, digital, or memberships. A
separate filter shows the subscriptions that were cancelled, so what stopped stays on
record.

### Subscription totals

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#subscriptions]
```

Above the list, Finance shows how many subscriptions are active and how many were cancelled.
It adds the active ones up to one amount per month and one per year.

### Needs action

```meta
type: sub-feature
setting: [.devbook/domain/finance/context.md#rise-threshold]
demo: [.devbook/design/finance-app.demo.html#subscriptions/needs-action, .devbook/design/finance-app.demo.html#flow/checklist, .devbook/design/finance-app.demo.html#walkthrough/close-the-month]
```

Finance counts the subscriptions that need action: those that are out of contract and those
whose price jumped. A price jumped when it rose by more than the person's rise threshold.
The Monthly checklist carries the count as a step of an open month, so the person meets it
before closing the month.

### Contract end and status

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md]
demo: [.devbook/design/finance-app.demo.html#subscriptions/timeline, .devbook/design/finance-app.demo.html#subscriptions/list]
```

A timeline sets the end dates of the subscriptions against today. The status of each
subscription says where its contract stands: in contract, renewing, past its end date, or
open for switching. What a contract past its end date allows follows the published rule for
its [contract kind](domain.subscription.md#contract-kind).

### Cashback

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#subscriptions]
```

Some subscriptions are paid with a card that pays money back. Finance shows that cashback per
month, and the number of subscriptions that earn it.

### Add a subscription

```meta
type: sub-feature
related: [.devbook/design/interaction-guidelines.md#auto-save]
demo: [.devbook/design/finance-app.demo.html#subscriptions/add, .devbook/design/finance-app.demo.html#subscriptions-new/new-row, .devbook/design/finance-app.demo.html#subscriptions-new/new-row?flags=save-failed]
```

The person adds a subscription in a new row at the top of the list. There they fill in its
name, type, paid-from account, per-month amount, and contract end. The row is a draft
while the person works on it. Each edit saves by itself.
