# Loan

```meta
type: domain
```

## Loan

```meta
type: aggregate
aliases: [Debt]
related: [.devbook/domain/finance/domain.loan.invariants.md#loan, .devbook/domain/finance/features.debts.md#debts, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/banking/domain.cost-category.md#cost-category, .devbook/domain/banking/domain.payment-match.md#payment-match, .devbook/domain/finance/domain.md#money, .devbook/domain/finance/domain.md#year-month]
```

```mermaid
stateDiagram-v2
    state "Paid off" as PaidOff
    [*] --> Running
    Running --> PaidOff: balance reaches zero
```

One debt of the person at one lender, such as a part of a mortgage or a personal loan. It is
a consistency boundary because its balance, its rate, and its payment describe this one
contract and change together.

| Fact | Recorded or derived |
|---|---|
| Name | Recorded. |
| Lender | Recorded: the lender's name. |
| Counterparty | Recorded: who is paid, as the bank names it on a transaction. |
| Cost category | Recorded: the id of the [Cost Category](../banking/domain.cost-category.md#cost-category) of Banking the payment counts in. |
| [Interest Rate](#interest-rate) | Recorded. |
| Monthly payment | Recorded: one amount for interest and repayment together. |
| End date | Derived: the month the loan ends on its own schedule. |
| [Loan Balance](#loan-balance) | Recorded per month. The latest is the outstanding balance. |
| [Loan State](#loan-state) | Derived from the outstanding balance. |
| Months left | Derived from the end date. |
| Interest left, and the month the snowball pays the loan off | Derived by [Repayment Plan](domain.repayment-plan.md#repayment-plan). |

The monthly payment of a running loan counts in the fixed cost of its cost category, as
[Month Figures](domain.month-figures.md#month-figures) works it out. A transaction of the
month to the counterparty, in that category, is its payment.

Other aggregates refer to a loan by its id only. The rules are on
[the invariants page](domain.loan.invariants.md#loan).

### Interest Rate

```meta
type: value-object
aliases: [InterestRate, Rate]
```

The interest a loan costs, as a percentage per year. Two are equal when the percentage is
equal.

### Loan Balance

```meta
type: value-object
aliases: [LoanBalance, Balance]
```

What the person still owes on a loan at the end of one month. It holds a
[Year Month](domain.md#year-month) and an amount, and two are equal when both are equal.

The balances of earlier months show how the debt fell so far.

### Loan State

```meta
type: enum
aliases: [LoanState]
```

| Value | Meaning |
|---|---|
| Running | The person still owes money on the loan and pays for it each month. |
| Paid off | Nothing is owed any more. The loan stays on record with the date it ended. |
