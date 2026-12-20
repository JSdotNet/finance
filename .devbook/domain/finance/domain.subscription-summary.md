# Subscription Summary

```meta
type: domain
```

## Subscription Summary

```meta
type: domain-service
aliases: [SubscriptionSummary]
related: [.devbook/domain/finance/domain.subscription-summary.invariants.md#subscription-summary, .devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/features.subscriptions.md#subscriptions]
```

```mermaid
flowchart LR
    S[Subscriptions] --> C[Active and cancelled counts]
    S --> T[Per-month and per-year totals]
    S --> N[Needs-action count]
    S --> E[End dates in time order]
    S --> B[Cashback per month]
```

Subscription Summary derives the figures that span every
[subscription](domain.subscription.md#subscription). No single subscription can answer how
many there are or what they cost together, so the derivation does not belong on the
aggregate.

It records nothing. Every figure it gives is worked out again from the subscriptions.

| It derives | From |
|---|---|
| Active count | The subscriptions in the state Active. |
| Cancelled count | The subscriptions in the state Cancelled. |
| Per-month total | The per-month amounts of the active subscriptions. |
| Per-year total | The per-month total, over a year. |
| Needs-action count | The active subscriptions that [need action](domain.md#needs-action). |
| End dates | The end date of each active subscription that has one, in time order. |
| Cashback | The [cashback](domain.md#cashback) per month, and the number of subscriptions that earn it. |

Invocation semantics: query/composition-oriented. The Subscriptions page asks it for the
figures, and [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) asks it for
the needs-action count.

Its rules are on
[the invariants page](domain.subscription-summary.invariants.md#subscription-summary). What
the screens promise with these figures is in the
[requirements](requirements.subscriptions.md#subscriptions).
