# Finance

```meta
index: root
type: context
c4: [finance.app]
related: [.devbook/domain/finance/domain.md, .devbook/domain/banking/context.md, .devbook/domain/budgeting/context.md, .devbook/architecture/05-building-block-view.md]
demo: [.devbook/design/finance-app.demo.html]
```

Finance keeps the record of one person's own money. That person follows it month by month,
sets each month against the budget of its year, and plans ahead with it. Finance shows
figures, estimates, and deadlines. It never pays, files, or advises.

Inside the boundary are ten subjects. Each has its own feature and requirement files, and the
model they share is on [domain.md](domain.md).

| Subject | What Finance holds |
|---|---|
| [Months](features.months.md#months) | Income, fixed costs, and financial room per month, each month set against the budget, closing a month, and the year view. |
| [Subscriptions](features.subscriptions.md#subscriptions) | The contracts that return, what each costs, when it ends, and which need action. |
| [Debts](features.debts.md#debts) | Loans, their balance, and how they are repaid. |
| [Savings goals](features.savings-goals.md#savings-goals) | Goals, the accounts linked to them, and account buffers. |
| [Investments](features.investments.md#investments) and [crypto](features.crypto.md#crypto) | The invest plan, platform values, and holdings with the person's own target prices. |
| [Net pay and lease car](features.net-pay.md#net-pay) | An estimate of net pay from a gross salary, with or without a lease car. |
| [Pension and jaarruimte](features.pension.md#pension) | Expected pension income, and the room for tax-deductible pension deposits. |
| [Energy and EV](features.energy.md#energy) | The energy contract, usage, and the cost of charging an electric vehicle (EV). |
| [Inflation](features.inflation.md#inflation) | Income set against the consumer price index. |
| [Overview](features.overview.md#overview), [Wealth](features.wealth.md#wealth) and [Planning](features.planning.md#planning) | Net worth without the house, and the deadlines of the other subjects. |

Outside it: two things belong to other contexts, and several are deliberately left out.

- Finance reads no bank. [Banking](../banking/context.md) brings the bank lines in, keeps
  the cost categories, and files each line under one. Finance reads the result.
- Finance plans no budget. [Budgeting](../budgeting/context.md) keeps the monthly amount per
  cost category for a year. Finance reads it and sets each month against it.
- Finance serves one person, so it knows nothing of a second user or a shared household.
- Finance does not synchronise data. The files sit in the person's OneDrive folder on one PC,
  and OneDrive itself backs them up.
- Finance is not bookkeeping for a business. It keeps no ledger for a company.
- Finance does not move money. It records what happened and never pays, transfers, or
  trades on the person's behalf.
- Finance files nothing. It produces no tax return and no statutory report. A figure about
  tax, pension, or a contract is an estimate from the published rules of one year. Those
  rules are on [Tax Years](tax-years.md), each with its official source.
- Finance gives no advice. It shows the figures and the deadlines, and the person decides.

**Domain Model**

`Finance.Personal` implements the bounded context `finance`. Its aggregates, rules, and
ubiquitous language are the authority of
[`.devbook/domain/finance/domain.md`](domain.md) and the pages it lists. Code, UI text, and
these chapters use that language and do not define terms of their own.

**Published languages**

None. Banking and Budgeting read nothing of Finance, and nothing outside the app consumes
its data.

**Strategic rules**

- Bank lines, cost categories, and the rules that file a line are Banking's. Finance reads
  them through an ACL, names a cost category and a bank account by id, and changes none.
- The budget is Budgeting's. Finance reads the budget of a year through an ACL and changes
  none. An update the person takes when a month closes is an adjustment in Budgeting.
- Finance, Banking, and Budgeting share one value object, [Money](domain.md#money), as a
  shared kernel.
- A further split of Finance is a decision worth an `architecture/adr/` record.
- Every outside source enters Finance through an anti-corruption layer (ACL). The ACL
  translates the source's terms into Finance's own terms, so a change of source does not
  change the model.

## Rise Threshold

```meta
type: setting
key: rise-threshold
scope: user
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/features.subscriptions.md#needs-action]
```

The percentage a per-month amount has to rise on the year before for Finance to point it
out. The person sets it, and one value serves both uses:

- The year view marks a cost category that rose by more than the threshold.
- A subscription whose per-month amount rose by more than the threshold shows a
  [price jump](domain.md#price-jump).

Finance ships a default, which holds until the person sets their own value.

## Picked Repayment Strategy

```meta
type: setting
key: repayment-strategy
scope: user
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-strategy, .devbook/domain/finance/features.debts.md#repayment-strategy]
```

The [repayment strategy](domain.repayment-plan.md#repayment-strategy) the person picked on
Debts & loans: the regular schedule or the snowball. Finance keeps the choice. Three
figures outside Debts & loans follow it:

- the debt-free year on Wealth;
- the next loan payoff under Coming up;
- the interest left and the forecast on Debts & loans itself.

## Snowball Extra

```meta
type: setting
key: snowball-extra
scope: user
related: [.devbook/domain/finance/domain.repayment-plan.md#repayment-plan, .devbook/domain/finance/features.debts.md#snowball]
```

An amount per month the person adds to the snowball, on top of the payments that paid-off
loans free. The person sets it. Without one, the snowball rolls the freed payments only.

## User

```meta
type: user
related: [.devbook/domain/finance/features.months.md#months, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.debts.md#debts, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/features.investments.md#investments, .devbook/domain/finance/features.crypto.md#crypto, .devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/features.energy.md#energy, .devbook/domain/finance/features.inflation.md#inflation, .devbook/domain/finance/features.overview.md#overview, .devbook/domain/finance/features.wealth.md#wealth, .devbook/domain/finance/features.planning.md#planning]
```

The one person whose finances the app records. That person installs the desktop app, owns
the files in their own OneDrive folder, and is the only one who reads or changes them.

Finance opens without a password, and its files are not encrypted. Whoever can use the
person's Windows or OneDrive account can read them.
[Security](../../architecture/adr/0011-security.md) holds the reasons.

The person follows each month and closes it, as [Months](features.months.md#months)
describes. The same person plans a year as a budget, as the
[user of Budgeting](../budgeting/context.md#user), and brings their bank lines in as the
[user of Banking](../banking/context.md#user). The person keeps the list of their
contracts, as [Subscriptions](features.subscriptions.md#subscriptions) describes, and follows
their loans, as [Debts](features.debts.md#debts) describes. The person saves for goals, as
[Savings goals](features.savings-goals.md#savings-goals) describes.

The person sets an invest plan and imports what each platform holds, as
[Investments](features.investments.md#investments) describes. The person keeps their crypto
holdings and refreshes the prices, as [Crypto](features.crypto.md#crypto) describes.

The person estimates what a gross salary leaves net, and what a lease car costs, as
[Net pay](features.net-pay.md#net-pay) describes. The person imports their pension
overview and plans deposits into a pension annuity, as
[Pension](features.pension.md#pension) describes.

The person follows their energy contract and usage, and compares the ways to charge an
electric vehicle, as [Energy](features.energy.md#energy) describes. The person checks whether
their income keeps up with prices, as [Inflation](features.inflation.md#inflation) describes.

The person starts on the [Overview](features.overview.md#overview), reads their net worth on
[Wealth](features.wealth.md#wealth), and reads the deadlines ahead on
[Planning](features.planning.md#planning).

Because there is only ever one user, the model does not record who made a change.

## Dependencies

### Outbound dependencies

Every row is an ACL, so the table leaves the pattern out. No contract is designed yet.

| Depends on | Why | Mechanism |
|---|---|---|
| [Banking](../banking/context.md) | Gives the cost categories with their roles, the bank accounts, the categorised transactions, and Payment Match. | In the app, through the adapter. |
| [Budgeting](../budgeting/context.md) | Gives the budget of a year, which each month is set against. | In the app, through the adapter. |
| Monthly.xlsx, the person's own workbook | The first import brings what the person kept before Finance. | A file the person picks, once. |
| Investment platform CSV exports | Bring the value held at each platform. | A file the person picks, per platform. |
| mijnpensioenoverzicht.nl export | Brings the pension funds, the expected amounts, and the inputs of the annuity room. | A file the person picks. Which download format is open. |
| Meter readings | Bring energy usage per contract year. | A file the person picks. |
| Crypto price service | Gives current prices for the person's holdings. | An online call. Which service is open. |
| CBS consumer price index (CPI) | Gives the price index that income is set against. | An online call to CBS open data, which needs no key. |

CSV is a text file of comma-separated values. CBS is Statistics Netherlands.

Each source reaches the model through the adapter that the
[Integration Seam](../../architecture/05-building-block-view.md#integration-seam) reserves. The two
online calls follow
[External Integration](../../architecture/08-crosscutting-concepts.md#external-integration), so an
outage leaves local work untouched.

### Inbound dependents (known)

| Consumer | DDD pattern | What it relies on | Mechanism and contract |
|---|---|---|---|
| [Banking](../banking/context.md) and [Budgeting](../budgeting/context.md) | Shared Kernel | [Money](domain.md#money), which all three contexts use for an amount. | No contract is designed yet. |

Nothing outside the app reads Finance's data.
