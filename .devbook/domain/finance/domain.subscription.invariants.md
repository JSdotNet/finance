# Invariants

```meta
type: invariants
```

> What the Subscription aggregate on [domain.subscription.md](domain.subscription.md)
> enforces. Each invariant is one claim and where it is enforced.

## Subscription

```meta
type: invariants
related: [.devbook/domain/finance/domain.subscription.md#subscription]
```

> The invariants of the Subscription aggregate and of the value objects it owns.

### Invariant: The change compares with the first year on record

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#first-year-on-record]
```

A subscription's change is its current per-month amount against its per-month amount in the
first year on record, as a percentage.

Enforced at: Change()

### Invariant: A subscription that started later has no change

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#first-year-on-record]
```

A subscription with no yearly price in the first year on record has no change, and is new
from the year of its first yearly price.

Enforced at: Change()

### Invariant: A cancelled subscription holds when it stopped

```meta
type: invariant
```

A subscription in the state Cancelled holds the day or the year it stopped
(`subscription-stop-missing`).

Enforced at: Cancel()

### Invariant: A subscription holds one dated price per day

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#dated-price]
```

A subscription holds at most one dated price for each day, so setting the price of a day
replaces the price that day had.

Enforced at: SetPrice()

### Invariant: A year has one yearly price

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#yearly-price]
```

The yearly price of a year is one per-month amount, also when the price changed during that
year.

Enforced at: open

### Invariant: The contract kind follows from the subscription type

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/domain.subscription.md#subscription-type]
```

The contract kind of a subscription is derived from its subscription type, and the person
sets none.

Enforced at: ContractKind()

### Invariant: A subscription type gives one contract kind

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#contract-kind, .devbook/domain/finance/domain.subscription.md#subscription-type]
```

Every subscription type leads to exactly one contract kind.

Enforced at: open

### Invariant: The notice period is the statutory one unless the contract gives a shorter one

```meta
type: invariant
related: [.devbook/domain/finance/domain.subscription.md#contract-term, .devbook/domain/finance/tax-years.md]
```

The notice period of a subscription is the one the published rule of its contract kind
gives, unless its contract term holds a shorter one.

Enforced at: NoticePeriod()

### Invariant: A draft becomes active once its main facts are filled

```meta
type: invariant
```

A draft subscription becomes active once it holds a name, a type, and a per-month amount.

Enforced at: open

### Invariant: A price jump is a rise above the rise threshold

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#price-jump, .devbook/domain/finance/context.md#rise-threshold]
```

A subscription's price jumped in a year when its yearly price rose on the year before by
more than the person's rise threshold, the same one the year view uses.

Enforced at: Status()

### Invariant: A health insurance ends on the cancelling deadline of its year

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The end date of a health insurance is derived: it is the last day for cancelling that the
[health insurance rules](tax-years.md#health-insurance-2026) of the year give.

Enforced at: EndDate()

### Invariant: The switch window opens when the next premium is due

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

A health insurance has the status Switch window open from the day the
[health insurance rules](tax-years.md#health-insurance-2026) of the year give for announcing
the next premium, until its end date.

Enforced at: Status()
