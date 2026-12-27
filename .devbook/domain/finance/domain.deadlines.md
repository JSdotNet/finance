# Deadlines

```meta
type: domain
```

## Deadlines

```meta
type: domain-service
aliases: [Coming up, DeadlineList]
related: [.devbook/domain/finance/domain.deadlines.invariants.md#deadlines, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary, .devbook/domain/finance/domain.energy-summary.md#energy-summary, .devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan, .devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power, .devbook/domain/finance/features.overview.md#coming-up, .devbook/domain/finance/features.planning.md#deadlines, .devbook/domain/finance/tax-years.md]
```

```mermaid
flowchart LR
    S[Subscription end dates and statuses] --> D[Deadlines]
    E[Energy contract status] --> D
    A[Annuity deposit deadline] --> D
    L[Loan payoff months] --> D
    G[Goal reach months] --> D
    P[Raise that holds purchasing power] --> D
    D --> O[Coming up on the overview]
    D --> Q[Deadlines on Planning]
```

Deadlines gathers what comes up in the other subjects into one list. Each date already
belongs to an aggregate or a service of its own subject. A list across all of them belongs
to none, so it is a service.

It records nothing, and it sets no date itself.

| Deadline | When | Amount | From |
|---|---|---|---|
| Energy contract out of contract | Now | Its per-month amount | [Energy Summary](domain.energy-summary.md#energy-summary) |
| Subscription that is monthly cancellable | Monthly | Its per-month amount | [Subscription Status](domain.subscription.md#subscription-status) |
| Contract end ahead | The end date | Its per-month amount | [Subscription Summary](domain.subscription-summary.md#subscription-summary) |
| Last day to switch health insurance | The end date of the health insurance | Its per-month amount | [Subscription](domain.subscription.md#subscription) |
| Pension deposit | The deposit deadline of the deduction year | The planned deposit | [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) |
| Loan payoff | The payoff month | The balance left | [Repayment Plan](domain.repayment-plan.md#repayment-plan) |
| Goal reached | The reach month | The amount to go | [Goal Progress](domain.goal-progress.md#goal-progress) |
| Salary review | The next review | The raise that holds purchasing power, per month | [Purchasing Power](domain.purchasing-power.md#purchasing-power) |

The dates the law sets belong to a year and are on [Tax Years](tax-years.md). Examples are
the deposit deadline and the last day for cancelling a health insurance.

Invocation semantics: query/composition-oriented. The overview asks it for Coming up, and
Planning asks it for its deadlines.

Its rules are on [the invariants page](domain.deadlines.invariants.md#deadlines). What the
screens promise with the list is in the requirements of
[Overview](requirements.overview.md#overview) and
[Planning](requirements.planning.md#planning).

### Deadline

```meta
type: value-object
aliases: [Coming-up entry]
```

One thing that comes up. It holds when it is due, what it is, its [Area](#area), and an
amount. Two are equal when all four are equal.

When a deadline is due takes one of five forms: now, a day, a month, every month, or the
next salary review.

### Area

```meta
type: enum
aliases: [Deadline area]
```

The subject a deadline belongs to. It also says which screen handles the deadline.

| Value | Screen |
|---|---|
| Energy | Energy & EV |
| Subscription | Subscriptions |
| Pension | Pension |
| Debt | Debts & loans |
| Savings goals | Savings goals |
| Inflation | Inflation |
