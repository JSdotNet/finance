# Monthly Checklist

```meta
type: domain
```

## Monthly Checklist

```meta
type: domain-service
aliases: [MonthlyChecklist, Checklist]
related: [.devbook/domain/finance/domain.monthly-checklist.invariants.md#monthly-checklist, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/features.months.md#monthly-checklist, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary, .devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.energy-summary.md#energy-summary]
```

```mermaid
flowchart LR
    S[Salary received] --> F[Fixed costs paid]
    F --> L[Living budget moved]
    L --> I[Invest transfer made]
    I --> O[Steps of the other subjects]
    O --> C[Close the month]
```

Monthly Checklist derives the steps of an open [month](domain.month.md#month), in the order
the person works through them. A step can draw on more than one aggregate, so the list does
not belong on the month.

The first four steps are the month's money movements. Each shows the month's amount for it,
and is [booked](domain.md#booked) or to do. A step is booked once the bank shows its money
movement, so the person ticks nothing by hand. A subject that has work to do in a month
adds its own step after them, and describes that step with its own features.

It records nothing.

Invocation semantics: query/composition-oriented. The Monthly page and the close
confirmation ask it for the steps of an open month.

Its rule is on
[the invariants page](domain.monthly-checklist.invariants.md#monthly-checklist). What the
screens promise with the steps is in the [requirements](requirements.months.md#months).
