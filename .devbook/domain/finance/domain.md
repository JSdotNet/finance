# Domain

```meta
type: domain
```

> What more than one part of the model shares: value objects, enums, and the terms that have
> no chapter of their own. Each aggregate and domain service has its own page, with its rules
> on the invariants page beside it.

| Page | Kind | Holds |
|---|---|---|
| [Month](domain.month.md#month) | Aggregate | One calendar month of income and expenses, and its state. |
| [Year Summary](domain.year-summary.md#year-summary) | Domain service | The figures of a year, derived from its months. |
| [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) | Domain service | The steps of the open month, in order. |
| [Account](domain.account.md#account) | Aggregate | A bank account, sub-account, or payment card of the person, with its balance and buffer. |
| [Subscription](domain.subscription.md#subscription) | Aggregate | One contract that returns, with its prices, term, and state. |
| [Subscription Summary](domain.subscription-summary.md#subscription-summary) | Domain service | The counts and totals over every subscription. |
| [Loan](domain.loan.md#loan) | Aggregate | One debt at one lender, with its balance, rate, and payment. |
| [Repayment Plan](domain.repayment-plan.md#repayment-plan) | Domain service | How the loans are repaid, on the regular schedule or with the snowball. |
| [Savings Goal](domain.savings-goal.md#savings-goal) | Aggregate | Something the person saves for, with its kind, target, and monthly amount. |
| [Goal Progress](domain.goal-progress.md#goal-progress) | Domain service | Where each goal stands, and what the goals take of the financial room. |
| [Invest Plan](domain.invest-plan.md#invest-plan) | Aggregate | What the person intends to invest each month, and the returns they reckon with. |
| [Investment Account](domain.investment-account.md#investment-account) | Aggregate | One product at one investment platform, with its imported value. |
| [Investment Forecast](domain.investment-forecast.md#investment-forecast) | Domain service | What was paid in, what it is worth, and where the invest plan leads. |
| [Crypto Holding](domain.crypto-holding.md#crypto-holding) | Aggregate | One crypto asset at one platform, with its valuations and target price. |
| [Crypto Portfolio](domain.crypto-portfolio.md#crypto-portfolio) | Domain service | The totals over every crypto holding, per platform, per year, and at target. |
| [Price Refresh](domain.price-refresh.md#price-refresh) | Domain service | Revalues the crypto holdings from current prices. |
| [Tax Year](domain.tax-year.md#tax-year) | Aggregate | The published rules of one year for tax, pay, and pension. |
| [Pay Estimate](domain.pay-estimate.md#pay-estimate) | Domain service | What a gross salary leaves net, with and without a lease car. |

## Shared Value Objects

```meta
type: shared-value-objects
related: [.devbook/domain/finance/domain.invariants.md#shared-value-objects]
```

> Value objects used by more than one aggregate in this bounded context.

### Money

```meta
type: value-object
aliases: [Amount]
related: [.devbook/design/interaction-guidelines.md#entering-amounts]
```

An amount in euros, exact to the cent. Two amounts are equal when they hold the same number
of cents. Finance keeps one currency, so Money carries none.

An amount can be below zero, because a derived figure such as a
[financial room](#financial-room) can be. A recorded amount takes its direction from what it
is: an income comes in and a cost goes out.

Every aggregate that holds an amount uses Money. How a person types an amount and how it is
shown is [Entering Amounts](../../design/interaction-guidelines.md#entering-amounts).

### Year Month

```meta
type: value-object
aliases: [YearMonth]
```

One calendar month of one year. Two are equal when their year and their month are equal, and
they sort by time.

A [Month](domain.month.md#month) is identified by its Year Month. Other aggregates use it to
say in which month something falls.

## Shared Enums

```meta
type: shared-enums
related: [.devbook/domain/finance/domain.invariants.md#shared-enums]
```

> Enums used by more than one aggregate in this bounded context.

### Cost Category

```meta
type: enum
aliases: [CostCategory, Category]
```

The group a [fixed cost](domain.month.md#fixed-cost) belongs to. The year view lists the categories in
this order.

| Value | Meaning |
|---|---|
| Mortgage | The monthly payment on the home loan. |
| Insurance | Insurance premiums. |
| Energy and water | The energy and water bills. |
| Local taxes | Taxes charged by local government. |
| Subscriptions, loans and other | Subscriptions, other loan payments, and every fixed cost no other category holds. |

## Ubiquitous Language

```meta
type: ubiquitous-language
```

> The terms this context owns that are not chapters of their own. A term that is a chapter
> carries its aliases on that chapter instead.

### Net Income

```meta
type: term
related: [.devbook/domain/finance/domain.month.md#month]
```

The pay the person receives in a month, after tax and deductions. A month records it as one
amount.

### Living Budget

```meta
type: term
aliases: [Living]
related: [.devbook/domain/finance/domain.month.md#month]
```

The amount the person sets aside each month for daily spending.

### Invest Transfer

```meta
type: term
aliases: [Invest]
related: [.devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.invest-plan.md#invest-plan]
```

The amount the person moves to their investments in a month. The amount the person intends
to move each month is the monthly deposit of the [Invest Plan](domain.invest-plan.md#invest-plan).

### Financial Room

```meta
type: term
aliases: [Room, Free room]
related: [.devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.month.invariants.md#invariant-financial-room-follows-from-the-months-figures]
```

What a month's income leaves after its fixed costs, living budget, and invest transfer.
Finance derives it and never records it. The exact sum is the invariant
[Financial room follows from the month's figures](domain.month.invariants.md#invariant-financial-room-follows-from-the-months-figures).

### Rise Threshold

```meta
type: term
related: [.devbook/domain/finance/domain.year-summary.md#year-summary]
```

The percentage a cost category's per-month amount has to rise on the year before, for the
year view to mark it.

### Booked

```meta
type: term
related: [.devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

Said of a checklist step whose money movement has taken place this month. A step that is not
booked is to do.

### First Year on Record

```meta
type: term
related: [.devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.subscription.md#subscription]
```

The earliest year Finance holds figures for. A change "since the first year" compares with
that year.

### Needs Action

```meta
type: term
related: [.devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary]
```

Said of an active subscription the person has to look at, because it is out of contract or
its price jumped.

### Price Jump

```meta
type: term
related: [.devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-price-jump-is-a-rise-above-a-threshold]
```

A rise of a subscription's per-month amount on the year before that is large enough to need
the person's attention.

### Cashback

```meta
type: term
related: [.devbook/domain/finance/domain.account.md#account, .devbook/domain/finance/domain.subscription-summary.md#subscription-summary, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio]
```

Money a payment card pays back on what the person pays with it. Subscriptions shows it per
month, and Crypto shows it per year.

### Outstanding Debt

```meta
type: term
aliases: [Total debt, Outstanding]
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-plan, .devbook/domain/finance/domain.repayment-plan.invariants.md#invariant-outstanding-debt-is-the-sum-of-the-running-loans]
```

What the person still owes on all running loans together.

### Interest Left

```meta
type: term
aliases: [Interest still to pay]
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The interest a loan, or all loans together, will still cost until paid off. It depends on the
repayment strategy.

### Debt-free

```meta
type: term
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-plan]
```

The moment the last loan is paid off. Finance forecasts it per repayment strategy.

### Snowball

```meta
type: term
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-strategy]
```

A way of repaying in which the payment of a paid-off loan goes to the loan with the smallest
balance. Each payoff makes the next payment larger, as a rolling snowball grows.

### Saved Amount

```meta
type: term
aliases: [Saved]
related: [.devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-the-saved-amount-is-the-balance-of-the-linked-account]
```

What a savings goal holds so far. Finance reads it from the goal's linked account.

### Assigned to Goals

```meta
type: term
aliases: [Assigned]
related: [.devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.savings-goal.md#savings-goal]
```

The amount per month the person sets aside for all savings goals together. Finance shows it
beside the [financial room](#financial-room).

### Paid In

```meta
type: term
aliases: [Paid in]
related: [.devbook/domain/finance/domain.investment-forecast.md#investment-forecast, .devbook/domain/finance/domain.investment-forecast.invariants.md#invariant-paid-in-is-the-sum-of-the-deposits-since-the-start-month]
```

What the person has put into their investments so far, in monthly deposits and lump sums. A
gain or a loss is the value set against it.

### Value at Target

```meta
type: term
aliases: [At target, If targets are hit]
related: [.devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio, .devbook/domain/finance/domain.crypto-holding.md#target-price]
```

What a crypto holding, or all holdings together, is worth once each asset reaches the
person's target price.

### Multiple

```meta
type: term
related: [.devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio, .devbook/domain/finance/domain.crypto-portfolio.invariants.md#invariant-the-multiple-is-the-value-at-target-against-the-value]
```

How many times its present value a crypto holding is worth at target. The screens write it
with a times sign.

### Box 1

```meta
type: term
related: [.devbook/domain/finance/domain.tax-year.md#box-1-bracket, .devbook/domain/finance/tax-years.md]
```

The part of Dutch income tax that covers income from work and from the own home. Its rates
rise in brackets.

### Bijtelling

```meta
type: term
aliases: [Addition for private use, Private-use value]
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/finance/domain.tax-year.md#bijtelling-rule, .devbook/domain/finance/tax-years.md]
```

The amount added to the taxable wage because the person also drives a company car privately.
It is a share of the car's catalogue value per year. It is taxed, and it is not paid out.

### Catalogue Value

```meta
type: term
aliases: [List value, Catalogue price]
related: [.devbook/domain/finance/domain.pay-estimate.md#lease-car, .devbook/domain/finance/tax-years.md]
```

The Dutch list price of a car when it was first admitted. Bijtelling is a share of it.

### First Admission

```meta
type: term
aliases: [Date of first admission]
related: [.devbook/domain/finance/domain.pay-estimate.md#lease-car, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-rate-of-first-admission-holds-for-sixty-months]
```

The day a car was first allowed on the road. Its year decides which bijtelling rate an
electric car takes, and for how long.

### Own Contribution

```meta
type: term
aliases: [Eigen bijdrage]
related: [.devbook/domain/finance/domain.pay-estimate.md#lease-car, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-own-contribution-lowers-the-bijtelling-and-not-the-tax]
```

What the person pays their employer for driving a lease car privately. It lowers the
bijtelling, and it comes out of the net pay.

### Taxable Wage

```meta
type: term
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-taxable-wage-follows-the-order-of-the-payslip]
```

The wage that tax is worked out over. It differs from the gross wage by the bijtelling and
the pension contribution.

### Marginal Rate

```meta
type: term
aliases: [Marginal tax rate]
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-estimate, .devbook/domain/finance/domain.tax-year.md#box-1-bracket]
```

The box 1 rate on the last euro of a taxable wage. An estimate shows it, and works the tax
out through every bracket.

### First Run

```meta
type: term
related: [.devbook/domain/finance/features.months.md#first-import]
```

The state of Finance before anything is imported. No month exists yet.
