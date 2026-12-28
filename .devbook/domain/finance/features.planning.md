# Planning

```meta
type: features
```

## Planning

```meta
type: feature
related: [.devbook/domain/finance/requirements.planning.md#planning, .devbook/domain/finance/domain.deadlines.md#deadlines, .devbook/domain/finance/features.overview.md#overview, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/features.inflation.md#inflation]
demo: [.devbook/design/finance-app.demo.html#plan]
```

```mermaid
flowchart LR
    D[Read the deadlines ahead] --> A[See the amount behind each one]
    A --> S[Go to the screen that handles it]
```

The person sees which dates lie ahead for the long term. Planning lists the deadlines of
the other subjects in one table: the last day for a pension deposit and the last day to
switch health insurance. It also lists the next salary review and the months in which
savings goals are reached.

Finance sets no deadline itself. Each date and amount comes from its own subject, and each
row opens the screen that handles it. The person decides what to do.

### Deadlines

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.deadlines.md#deadline, .devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/features.pension.md#deposit-deadline]
demo: [.devbook/design/finance-app.demo.html#plan/deadlines]
```

Each deadline shows when it falls, what it is, and an amount. The amount is what to
deposit, what a contract costs, what a raise comes to, or what a goal still needs.

### Salary review

```meta
type: sub-feature
related: [.devbook/domain/finance/features.inflation.md#keeping-pace]
demo: [.devbook/design/finance-app.demo.html#plan/deadlines]
```

For the next salary review, the list carries the raise that holds purchasing power, and what
that raise comes to per month.

### Goals reached

```meta
type: sub-feature
related: [.devbook/domain/finance/features.savings-goals.md#pace-of-a-goal]
demo: [.devbook/design/finance-app.demo.html#plan/deadlines]
```

A savings goal that is on its way shows the month it is reached, with the amount still to
go.
