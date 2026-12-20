# Repayment Plan

```meta
type: domain
```

## Repayment Plan

```meta
type: domain-service
aliases: [RepaymentPlan, Repayment forecast]
related: [.devbook/domain/finance/domain.repayment-plan.invariants.md#repayment-plan, .devbook/domain/finance/domain.loan.md#loan, .devbook/domain/finance/features.debts.md#debts, .devbook/domain/finance/context.md#picked-repayment-strategy, .devbook/domain/finance/context.md#snowball-extra, .devbook/domain/finance/tax-years.md]
```

```mermaid
flowchart LR
    L[Running loans] --> N[Outstanding debt and monthly payment]
    L --> R[Regular schedule]
    L --> S[Snowball]
    R --> F[Debt per year, interest left, debt-free]
    S --> F
```

Repayment Plan derives how the person's [loans](domain.loan.md#loan) are repaid, from their
balances, rates, and monthly payments. The snowball moves money from one loan to the next,
so the derivation does not belong on a single loan.

It records nothing. Its forecast is an estimate from the figures of today.

| It derives | From |
|---|---|
| [Outstanding debt](domain.md#outstanding-debt) | The outstanding balances of the running loans. |
| Change in debt | The outstanding debt against the loan balances on 1 January of this year. |
| Paid each month | The monthly payments of the running loans, and the part of them that is interest. |
| Forecast | The outstanding debt per year under a [Repayment Strategy](#repayment-strategy), until it is zero. |
| [Interest left](domain.md#interest-left) | The interest of every month still to come, per loan and in total. |
| Payoff month | The month each loan is paid off under a strategy. |
| [Debt-free](domain.md#debt-free) | The month the last loan is paid off under a strategy. |
| Snowball stages | The periods between two payoffs, each with the loan that receives the extra payment. |

The law gives a borrower the right to repay early, and limits what a lender charges for it.
Those limits are in [Loans 2026](tax-years.md#loans-2026).

The person picks one strategy, and Finance keeps that choice as the
[picked repayment strategy](context.md#picked-repayment-strategy). The snowball adds the
[snowball extra](context.md#snowball-extra) the person set, when there is one.

Invocation semantics: query/composition-oriented. Debts & loans asks it for both strategies.
Other screens ask it for the outstanding debt, and for the payoff and debt-free month under
the picked strategy.

Its rules are on [the invariants page](domain.repayment-plan.invariants.md#repayment-plan).
What the screens promise with these figures is in the
[requirements](requirements.debts.md#debts).

### Repayment Strategy

```meta
type: enum
aliases: [RepaymentStrategy]
```

| Value | Meaning |
|---|---|
| Regular schedule | Each loan keeps its own monthly payment and runs to its own end date. |
| Snowball | The payment of a paid-off loan goes to the running loan with the smallest balance, with any extra the person set, so that loan ends sooner. |
