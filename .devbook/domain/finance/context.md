# Finance

```meta
index: root
type: context
c4: [finance.app]
related: [.devbook/domain/finance/domain.md, .devbook/arc42/05-building-block-view.md]
demo: [.devbook/design/finance-app.demo.html]
```

Finance keeps the record of one person's own money. That person follows it month by month and
plans ahead with it. Finance shows figures, estimates, and deadlines. It never pays, files, or
advises.

Inside the boundary are eleven subjects. Each has its own feature and requirement files, and the
model they share is on [domain.md](domain.md).

| Subject | What Finance holds |
|---|---|
| [Months](features.months.md#months) | Income, fixed costs, and financial room per month, closing a month, and the year view. |
| [Transactions](features.transactions.md#transactions) | The lines of the bank account, the cost categories, and the rules that file a line under one. |
| [Subscriptions](features.subscriptions.md#subscriptions) | The contracts that return, what each costs, when it ends, and which need action. |
| [Debts](features.debts.md#debts) | Loans, their balance, and how they are repaid. |
| [Savings goals](features.savings-goals.md#savings-goals) | Goals, the accounts linked to them, and account buffers. |
| [Investments](features.investments.md#investments) and [crypto](features.crypto.md#crypto) | The invest plan, platform values, and holdings with the person's own target prices. |
| [Net pay and lease car](features.net-pay.md#net-pay) | An estimate of net pay from a gross salary, with or without a lease car. |
| [Pension and jaarruimte](features.pension.md#pension) | Expected pension income, and the room for tax-deductible pension deposits. |
| [Energy and EV](features.energy.md#energy) | The energy contract, usage, and the cost of charging an electric vehicle (EV). |
| [Inflation](features.inflation.md#inflation) | Income set against the consumer price index. |
| [Overview](features.overview.md#overview), [Wealth](features.wealth.md#wealth) and [Planning](features.planning.md#planning) | Net worth without the house, and the deadlines of the other subjects. |

Outside it: several things are deliberately left out, and no other context answers them.

- Finance serves one person, so it knows nothing of a second user or a shared household.
- Finance does not synchronise data. The files sit in the person's OneDrive folder, and
  OneDrive itself moves them between machines.
- Finance is not bookkeeping for a business. It keeps no ledger for a company.
- Finance does not move money. It records what happened and never pays, transfers, or
  trades on the person's behalf.
- Finance files nothing. It produces no tax return and no statutory report. A figure about
  tax, pension, or a contract is an estimate from the published rules of one year. Those
  rules are on [Tax Years](tax-years.md), each with its official source.
- Finance gives no advice. It shows the figures and the deadlines, and the person decides.

**Domain Model**

`Finance.Domain` implements the one bounded context, `finance`. Its aggregates, rules, and
ubiquitous language are the authority of
[`.devbook/domain/finance/domain.md`](domain.md) and the pages it lists. Code, UI text, and
these chapters use that language and do not define terms of their own.

**Published languages**

None. Finance has no other context to publish to, and nothing outside the app consumes its
data.

**Strategic rules**

- Finance stays one bounded context until a part of the domain needs its own language and
  its own rules. Splitting it is a decision worth an `arc42/adr/` record.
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

## User

```meta
type: user
related: [.devbook/domain/finance/features.months.md#months, .devbook/domain/finance/features.transactions.md#transactions, .devbook/domain/finance/features.subscriptions.md#subscriptions, .devbook/domain/finance/features.debts.md#debts, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/features.investments.md#investments, .devbook/domain/finance/features.crypto.md#crypto, .devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/features.energy.md#energy, .devbook/domain/finance/features.inflation.md#inflation, .devbook/domain/finance/features.overview.md#overview, .devbook/domain/finance/features.wealth.md#wealth, .devbook/domain/finance/features.planning.md#planning]
```

The one person whose finances the app records. That person installs the desktop app, owns
the files in their own OneDrive folder, and is the only one who reads or changes them.

The person brings their months in through the first import, follows each month, and closes
it, as [Months](features.months.md#months) describes. The person imports the lines of their
bank account and files them under their own cost categories, as
[Transactions](features.transactions.md#transactions) describes. The person keeps the list of their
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
| Monthly.xlsx, the person's own workbook | The first import brings the months kept before Finance. | A file the person picks, once. |
| Bank CSV export | Brings the lines of the person's bank account, as transactions. | A file the person picks. Which bank formats is open. |
| Investment platform CSV exports | Bring the value held at each platform. | A file the person picks, per platform. |
| mijnpensioenoverzicht.nl export | Brings the pension funds, the expected amounts, and the inputs of the annuity room. | A file the person picks. Which download format is open. |
| Meter readings | Bring energy usage per contract year. | A file the person picks. |
| Crypto price service | Gives current prices for the person's holdings. | An online call. Which service is open. |
| CBS consumer price index (CPI) | Gives the price index that income is set against. | An online call to CBS open data, which needs no key. |

CSV is a text file of comma-separated values. CBS is Statistics Netherlands.

Each source reaches the model through the adapter that the
[Integration Seam](../../arc42/05-building-block-view.md#integration-seam) reserves. The two
online calls follow
[External Integration](../../arc42/08-crosscutting-concepts.md#external-integration), so an
outage leaves local work untouched. Which online source comes first is question O4 of the
[Open Questions](../../arc42/11-risks-and-technical-debt.md#open-questions).

### Inbound dependents (known)

None. Nothing outside the app reads Finance's data.
