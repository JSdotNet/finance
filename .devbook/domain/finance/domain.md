# Domain

```meta
type: domain
```

> What more than one part of the model shares: value objects, and the terms that have no
> chapter of their own. Each aggregate and domain service has its own page, with its rules
> on the invariants page beside it. Transactions, cost categories, and bank accounts are on
> the pages of [Banking](../banking/domain.md), and the budget is on those of
> [Budgeting](../budgeting/domain.md).

| Page | Kind | Holds |
|---|---|---|
| [Month](domain.month.md#month) | Aggregate | One calendar month of income and expenses, and its state. |
| [Month Figures](domain.month-figures.md#month-figures) | Domain service | A month's figures from Banking's transactions, the subscriptions, and the loans, set against Budgeting's budget. |
| [Year Summary](domain.year-summary.md#year-summary) | Domain service | The figures of a year, derived from its months. |
| [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) | Domain service | The steps of an open month, in order. |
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
| [Tax Year](domain.tax-year.md#tax-year) | Aggregate | The published rules of one year for tax, pay, pension, and home energy. |
| [Pay Estimate](domain.pay-estimate.md#pay-estimate) | Domain service | What a gross salary leaves net, with and without a lease car. |
| [Pension Entitlement](domain.pension-entitlement.md#pension-entitlement) | Aggregate | One workplace pension at one fund, or the state pension. |
| [Pension Forecast](domain.pension-forecast.md#pension-forecast) | Domain service | The expected pension, the target, the gap, and the own pension savings. |
| [Annuity Room](domain.annuity-room.md#annuity-room) | Aggregate | The jaarruimte of one deduction year, with its inputs and deposits. |
| [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) | Domain service | The reserve room, the refund of a deposit, and the deposit deadline. |
| [Energy Usage](domain.energy-usage.md#energy-usage) | Aggregate | The electricity and gas of one contract year. |
| [Energy Summary](domain.energy-summary.md#energy-summary) | Domain service | The contract status, the monthly payment, and the usage figures of Energy & EV. |
| [Charging Profile](domain.charging-profile.md#charging-profile) | Aggregate | What the comparison of charging ways reckons with. |
| [Charging Comparison](domain.charging-comparison.md#charging-comparison) | Domain service | The cost per way of charging, and home charging against the reimbursement. |
| [Price Index](domain.price-index.md#price-index) | Aggregate | The official price change of each year, from CBS. |
| [Purchasing Power](domain.purchasing-power.md#purchasing-power) | Domain service | Income and fixed costs set against prices. |
| [Net Worth](domain.net-worth.md#net-worth) | Domain service | Assets, debts, and the net worth without the house. |
| [Deadlines](domain.deadlines.md#deadlines) | Domain service | What comes up in the other subjects, as one list. |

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

Every aggregate that holds an amount uses Money. Banking shares it, for the amount of a
transaction and the balance of a bank account. Budgeting shares it, for the monthly amount
of a budget line. How a person types an amount and how it is shown is
[Entering Amounts](../../design/interaction-guidelines.md#entering-amounts).

### Year Month

```meta
type: value-object
aliases: [YearMonth]
```

One calendar month of one year. Two are equal when their year and their month are equal, and
they sort by time.

A [Month](domain.month.md#month) is identified by its Year Month. Other aggregates use it to
say in which month something falls.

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

The pay the person receives in a month, after tax and deductions. A month shows it as one
amount, which follows from the transactions of the month.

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
related: [.devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.invest-plan.md#invest-plan, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-the-invest-transfer-is-what-the-month-booked-in-its-category]
```

The amount the person moves to their investments in a month. It is what the month booked in
the cost category with the role Invest transfer. The amount the person intends
to move each month is the monthly deposit of the [Invest Plan](domain.invest-plan.md#invest-plan).

### Financial Room

```meta
type: term
aliases: [Room, Free room]
related: [.devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-financial-room-follows-from-the-months-figures]
```

What a month's income leaves after its fixed costs, living budget, and invest transfer.
Finance derives it and never records it. The exact sum is the invariant
[Financial room follows from the month's figures](domain.month-figures.invariants.md#invariant-financial-room-follows-from-the-months-figures).

### Forecast Month

```meta
type: term
aliases: [Forecast, Projected month]
related: [.devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/features.months.md#forecast-months]
```

A month after the latest month on record, as a chart draws it. It is a projection from the
months on record. Finance stores, opens, and closes none.

### Booked

```meta
type: term
related: [.devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

Said of a checklist step whose money movement the bank shows: a matching transaction of the
month is on record. A step that is not booked is to do.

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
related: [.devbook/domain/finance/domain.subscription.md#subscription, .devbook/domain/finance/domain.subscription.invariants.md#invariant-a-price-jump-is-a-rise-above-the-rise-threshold, .devbook/domain/finance/context.md#rise-threshold]
```

A rise of a subscription's per-month amount on the year before by more than the
[rise threshold](context.md#rise-threshold).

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
related: [.devbook/domain/finance/domain.pay-estimate.md#lease-car, .devbook/domain/finance/domain.pay-estimate.invariants.md#invariant-the-rate-of-first-admission-holds-for-a-fixed-term]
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

### State Pension

```meta
type: term
aliases: [AOW]
related: [.devbook/domain/finance/domain.pension-entitlement.md#pension-kind, .devbook/domain/finance/domain.tax-year.md#state-pension-figures, .devbook/domain/finance/tax-years.md]
```

The pension the Dutch state pays from the state pension age, the AOW. Its amount and its
starting age are published per year.

### Transfer Value

```meta
type: term
related: [.devbook/domain/finance/domain.pension-entitlement.md#pension-entitlement]
```

The amount a pension fund states for moving a pension to another fund.

### Pension Target

```meta
type: term
aliases: [Target pension]
related: [.devbook/domain/finance/domain.pension-forecast.md#pension-forecast, .devbook/domain/finance/domain.pension-forecast.invariants.md#invariant-the-pension-target-is-a-share-of-the-net-income-of-today]
```

The net pension per month the person wants, as a share of their net income of today. The
share is the person's own choice.

### Pension Gap

```meta
type: term
aliases: [Gap]
related: [.devbook/domain/finance/domain.pension-forecast.md#pension-forecast, .devbook/domain/finance/domain.pension-forecast.invariants.md#invariant-the-pension-gap-is-the-target-less-the-expected-net]
```

What the expected net pension per month falls short of the pension target, before the
person's own pension savings.

### Pension Annuity

```meta
type: term
aliases: [Lijfrente, Pension savings]
related: [.devbook/domain/finance/domain.investment-account.md#investment-kind, .devbook/domain/finance/domain.annuity-room.md#annuity-room]
```

Savings for a pension that the person builds up themselves at a platform. A deposit into it
is tax-deductible up to the annuity room, and the pay-out is taxed later.

### Deduction Year

```meta
type: term
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/tax-years.md]
```

The calendar year in whose tax return a deposit into a pension annuity is deducted. It is
the year the deposit is paid in.

### Premium Base

```meta
type: term
aliases: [Premiegrondslag]
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/domain.annuity-room.invariants.md#invariant-the-premium-base-is-the-capped-income-less-the-franchise]
```

The part of the income of the year before that the annuity room is a share of.

### Factor A

```meta
type: term
aliases: [Pension accrual]
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/tax-years.md]
```

The pension a person built up in one year, as the pension fund reports it on the pension
statement.

### Pension Statement

```meta
type: term
aliases: [UPO]
related: [.devbook/domain/finance/domain.annuity-room.md#annuity-room, .devbook/domain/finance/tax-years.md]
```

The statement a pension fund sends each year, the Dutch UPO. It states factor A, and for
some schemes the jaarruimte itself.

### Reserve Room

```meta
type: term
aliases: [Reserveringsruimte]
related: [.devbook/domain/finance/domain.annuity-deduction.md#annuity-deduction, .devbook/domain/finance/domain.annuity-deduction.invariants.md#invariant-the-reserve-room-is-the-unused-room-of-the-years-the-tax-year-names]
```

The annuity room of earlier years that the person did not use, and can still use for a
number of years.

### Net Metering

```meta
type: term
aliases: [Salderen]
related: [.devbook/domain/finance/domain.tax-year.md#energy-rule, .devbook/domain/finance/domain.energy-usage.md#energy-usage, .devbook/domain/finance/tax-years.md]
```

The Dutch scheme, salderen, under which a supplier sets the electricity a home returns
against the electricity it takes. The law ends it on a fixed day, in
[Net metering 2027](tax-years.md#net-metering-2027).

### Returned Electricity

```meta
type: term
aliases: [Returned, Teruglevering]
related: [.devbook/domain/finance/domain.energy-usage.md#energy-usage]
```

Electricity that the home's solar panels feed back to the grid.

### Net Electricity

```meta
type: term
related: [.devbook/domain/finance/domain.energy-usage.md#energy-usage, .devbook/domain/finance/domain.energy-usage.invariants.md#invariant-net-electricity-is-used-less-returned]
```

The electricity a home used in a contract year less the electricity it returned.

### Return Compensation

```meta
type: term
aliases: [Return tariff, Terugleververgoeding]
related: [.devbook/domain/finance/domain.charging-profile.md#charging-prices, .devbook/domain/finance/tax-years.md]
```

What a supplier pays for a kilowatt-hour of returned electricity.

### Charging Reimbursement

```meta
type: term
aliases: [Employer reimbursement]
related: [.devbook/domain/finance/domain.charging-profile.md#charging-profile, .devbook/domain/finance/domain.charging-comparison.md#charging-comparison, .devbook/domain/finance/tax-years.md]
```

What an employer pays back for charging a lease car at home. Its rate is agreed between the
person and the employer.

### Price Change

```meta
type: term
aliases: [Prices, Inflation over a period]
related: [.devbook/domain/finance/domain.price-index.md#price-index, .devbook/domain/finance/domain.price-index.invariants.md#invariant-a-price-change-over-several-years-chains-the-yearly-rates]
```

How much prices rose between two years, as the price index measures it. Over one year it is
that year's [yearly rate](domain.price-index.md#yearly-rate).

### Net Raise

```meta
type: term
related: [.devbook/domain/finance/domain.purchasing-power.md#purchasing-power, .devbook/domain/finance/domain.md#net-income]
```

The change of the net income per month of a year on the year before, as a percentage.

### Real Income Gain

```meta
type: term
aliases: [Real, Real raise, Real income change]
related: [.devbook/domain/finance/domain.purchasing-power.md#purchasing-power, .devbook/domain/finance/domain.purchasing-power.invariants.md#invariant-a-real-change-divides-the-income-change-by-the-price-change]
```

What an income rose on top of the price change of the same period. Over one year it is the
real raise, and below zero it is a loss of purchasing power.

### Assets

```meta
type: term
related: [.devbook/domain/finance/domain.net-worth.md#net-worth, .devbook/domain/finance/domain.net-worth.invariants.md#invariant-the-assets-are-the-four-asset-groups-together]
```

What the person owns, as Finance counts it: the investments, the crypto holdings, the
savings, and the pension pots. The house is not among them.

### Balance Sheet

```meta
type: term
related: [.devbook/domain/finance/domain.net-worth.md#net-worth, .devbook/domain/finance/features.wealth.md#balance-sheet]
```

The list of the groups of assets and the running loans, each with its value, that ends with
the net worth.

### First Run

```meta
type: term
related: [.devbook/domain/finance/features.months.md#first-import]
```

The state of Finance before anything is imported. No month exists yet.


### Staleness Period

```meta
type: term
related: [.devbook/domain/finance/domain.investment-account.md#investment-account, .devbook/domain/finance/domain.net-worth.md#net-worth]
```

How long an imported figure counts as up to date, counted from the day of its import.

### Not Updated

```meta
type: term
aliases: [Stale]
related: [.devbook/domain/finance/domain.investment-account.invariants.md#invariant-an-account-is-not-updated-once-its-import-is-older-than-the-staleness-period]
```

Said of an imported figure whose last import is older than the
[staleness period](#staleness-period). The figure still shows, with this mark beside it.

### Gross Pay

```meta
type: term
aliases: [Gross salary]
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-scenario, .devbook/domain/finance/domain.purchasing-power.md#purchasing-power]
```

The pay of a month before tax and deductions, as the payslip states it. The person gives it
on Net pay, and Finance keeps it. Inflation sets it against the first year on record.
