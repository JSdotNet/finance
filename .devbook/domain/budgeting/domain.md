# Domain

```meta
type: domain
```

> Budgeting has one aggregate, on its own page with its rules on the invariants page beside
> it. It has no value object of its own that more than one aggregate uses: an amount is the
> [Money](../finance/domain.md#money) it shares with Finance and Banking. A cost category is
> on the pages of [Banking](../banking/domain.md).

| Page | Kind | Holds |
|---|---|---|
| [Budget](domain.budget.md#budget) | Aggregate | What the person plans for one year, as a monthly amount per cost category. |
