# Savings goals

```meta
type: features
```

## Savings goals

```meta
type: feature
related: [.devbook/domain/finance/requirements.savings-goals.md#savings-goals, .devbook/domain/finance/domain.savings-goal.md#savings-goal, .devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/scenarios.md#close-the-month]
demo: [.devbook/design/finance-app.demo.html#savings, .devbook/design/finance-app.demo.html#savings-new]
```

```mermaid
flowchart LR
    N[Add a goal] --> L[Link a sub-account]
    L --> P[Follow each goal]
    P --> A[Set the assigned amount against the room]
    P --> B[Check the account buffers]
```

The person sets money aside for goals. A goal aims for a target, runs on without one, or is
a pot for one month. Once a sub-account is linked to a goal, Finance shows how much is saved
and how far the goal still has to go.

Finance sets the amount assigned to goals beside the financial room, so the person sees what
the room can carry. It also shows whether each account holds the buffer the person wants on
it. Finance moves no money: the person makes every transfer at the bank.

### Goals

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#savings/goals]
```

Each goal shows its name, its status, the saved amount against the target, and the monthly
amount set aside for it. An ongoing goal shows what is saved, with no target. A monthly pot
shows the budget of the month. The status says whether a goal is behind, on track, funded,
or not linked.

### Linked sub-account

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#savings/goals]
```

A goal's money sits on a sub-account at the person's bank. The person links that sub-account
to the goal, and the saved amount then follows its balance. A goal without one is shown as
not linked, with the offer to link a sub-account.

### Pace of a goal

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#savings/goals]
```

For a goal with a target, Finance shows the amount still to go and the month the target is
reached at the goal's monthly amount. A goal is behind when it needs more per month than its
monthly amount. Finance then suggests the needed amount and shows the month it reaches the
target.

### Target in months of fixed costs

```meta
type: sub-feature
related: [.devbook/domain/finance/tax-years.md]
demo: [.devbook/design/finance-app.demo.html#savings/goals]
```

A target can be a number of months of fixed costs, as for an emergency fund. The target then
moves with the fixed costs. The person picks the number of months.

### Room and assigned amount

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#savings, .devbook/design/finance-app.demo.html#flow/checklist, .devbook/design/finance-app.demo.html#walkthrough/close-the-month]
```

The page opens with the financial room per month and the amount assigned to goals. The
Monthly checklist carries both as a step of an open month, so the person looks at the goals
before closing the month.

### New goal

```meta
type: sub-feature
related: [.devbook/design/interaction-guidelines.md#auto-save]
demo: [.devbook/design/finance-app.demo.html#savings/new-goal-btn, .devbook/design/finance-app.demo.html#savings-new/new-goal, .devbook/design/finance-app.demo.html#savings-new/new-goal?flags=save-failed]
```

The person adds a goal with a name, a target amount, a target date, and the account to save
from. While the form is filled in, Finance shows the monthly amount the goal needs and which
share of the financial room that is. Each edit saves by itself. The person finishes the goal
or discards it.

### Account buffers

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#savings/buffers]
```

A table lists the accounts the person wants a buffer on. Each row shows the balance, the
buffer, and how far the buffer is filled.
