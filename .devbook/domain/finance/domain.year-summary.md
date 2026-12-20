# Year Summary

```meta
type: domain
```

## Year Summary

```meta
type: domain-service
aliases: [YearSummary, Year view]
related: [.devbook/domain/finance/domain.year-summary.invariants.md#year-summary, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/features.months.md#forecast-months, .devbook/domain/finance/context.md#rise-threshold]
```

```mermaid
flowchart LR
    M[Months of one year] --> P[Per-month amounts]
    M --> E[Extra income per category]
    M --> T[Year totals]
    P --> C[Change on the year before]
    C --> R[Rise mark per cost category]
    M --> F[Forecast months for a chart]
```

Year Summary derives the figures of one year from that year's
[months](domain.month.md#month) on record, and sets them beside the other years. No single month can
answer a question about a year, so the derivation does not belong on the aggregate.

It records nothing. Every figure it gives is worked out again from the months. That holds
for a [forecast month](domain.md#forecast-month) too: it is a projection for a chart, and
never a month on record.

| It derives | From |
|---|---|
| Per-month amount | The mean over the year's months on record of net income, each cost category, fixed costs, living budget, invest transfer, and financial room. |
| Extra income per category | The [extra income](domain.month-figures.md#extra-income) of the year's months, per cost category. |
| Year total | The sum of a figure over the year's months. |
| Change | A per-month amount against the year before, or against the first year on record. |
| Rise mark | A cost category whose change on the year before is above the person's [rise threshold](context.md#rise-threshold). |
| Forecast month | The months of the year after the latest month on record, projected from the months on record. |

Invocation semantics: query/composition-oriented. The overview and Income & expenses ask it
whenever they show a year.

Its rules are on [the invariants page](domain.year-summary.invariants.md#year-summary). What
the screens promise with these figures is in the
[requirements](requirements.months.md#months).
