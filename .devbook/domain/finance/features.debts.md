# Debts

```meta
type: features
```

## Debts

```meta
type: feature
aliases: [Debts & loans]
related: [.devbook/domain/finance/requirements.debts.md#debts, .devbook/domain/finance/domain.loan.md#loan, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
demo: [.devbook/design/finance-app.demo.html#debts, .devbook/design/finance-app.demo.html#debts-regular]
```

```mermaid
flowchart LR
    L[Read the loans] --> D[See the debt and what it costs]
    D --> S[Pick a repayment strategy]
    S --> F[Read the forecast to debt-free]
```

The person sees every loan with what is still owed, what it costs each month, and when it
ends. Finance forecasts how the debt falls to zero and how much interest that takes.

The person compares two ways of repaying. On the regular schedule each loan runs to its own
end date. With the snowball, the payment of a paid-off loan goes to the next loan, so the
debt ends sooner. Finance only forecasts: the person makes every payment at the lender.

The monthly payment of a running loan also counts in the fixed costs of the month, as
[Months](features.months.md#fixed-costs-per-category) describes.

### Loans table

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#debts/loans, .devbook/design/finance-app.demo.html#debts-regular/loans]
```

The table lists each loan with its lender, balance, interest rate, monthly payment, months
left, end date, and the interest still to come. A total row adds the running loans up. A
loan that is paid off stays in the table.

### Debt figures

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#debts, .devbook/design/finance-app.demo.html#debts/debt-free, .devbook/design/finance-app.demo.html#overview/kpis]
```

Above the table, Finance shows the outstanding debt and how it changed since the start of
the year. It also shows the amount paid each month with the interest in it, the interest
left, and the year the person is debt-free. The overview shows the outstanding debt as
well.

### Repayment strategy

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#debts/repay, .devbook/design/finance-app.demo.html#debts-regular/repay, .devbook/design/finance-app.demo.html#debts-regular/snowball]
```

The person picks the regular schedule or the snowball, and Finance keeps that choice. The
interest left, the debt-free year, and the forecast follow the strategy picked, and the
debt-free year of the other strategy stays beside it for comparison.

### Repayment forecast

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#debts/forecast, .devbook/design/finance-app.demo.html#debts-regular/forecast]
```

A chart draws the outstanding debt per year, from the first year on record to the year it
reaches zero. It sets the actual balances beside the regular schedule, and beside the
snowball when that is picked.

### Snowball

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#snowball]
demo: [.devbook/design/finance-app.demo.html#debts/snowball, .devbook/design/finance-app.demo.html#debts/loans]
```

With the snowball, the loan with the smallest balance is paid off first. Its payment then
rolls into the next loan, with any extra the person set. Finance lists these stages in time
order, ending with the debt-free year and the years won. The loans table adds the year the
snowball pays each loan off.
