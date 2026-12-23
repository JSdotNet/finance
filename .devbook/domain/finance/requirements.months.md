# Months

```meta
type: requirements
```

## Months

```meta
type: requirements
related: [.devbook/domain/finance/features.months.md#months]
```

> What the [Months](features.months.md#months) feature promises. The figures are the terms of
> [domain.md](domain.md), and the sums behind them are invariants of
> [Month Figures](domain.month-figures.invariants.md#month-figures) and
> [Year Summary](domain.year-summary.invariants.md#year-summary). What a bank import records
> is promised by Banking, under
> [Transactions](../banking/requirements.transactions.md#transactions). What setting and
> adjusting the budget promises is Budgeting's, under
> [Budget](../budgeting/requirements.budget.md#budget).

### Requirement: A first run offers the import

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import, .devbook/design/interaction-guidelines.md#empty-states]
```

The system SHALL show an empty overview that offers the Monthly.xlsx import and the bank import while no month exists.

#### Scenario: Nothing is imported yet

Proved by: scenarios.md#the-overview-offers-the-first-import

### Requirement: The workbook is imported once

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import]
```

The system SHALL offer the Monthly.xlsx import only while no month exists.

#### Scenario: Months exist

- **Given** a month on record
- **When** I open the overview
- **Then** the overview offers the bank import and no Monthly.xlsx import

### Requirement: A first import fills the screens

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import]
```

The system SHALL show the months on record on the overview and in Income & expenses once a first import has finished.

#### Scenario: The first import finishes

- **Given** nothing is imported
- **When** I bring in the lines of my bank for the first time
- **Then** the overview shows the key figures in place of the empty state

### Requirement: The overview shows the year's key figures

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show on the overview the current year's net income per month, fixed costs per month, financial room per month, and room for the whole year.

#### Scenario: Months are on record

Proved by: scenarios.md#the-overview-shows-the-key-figures

### Requirement: Key figures are compared with the year before

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show beside the net income per month and the fixed costs per month their change on the year before.

#### Scenario: Two years on record

- **Given** months of this year and of the year before
- **When** I open the overview
- **Then** net income per month and fixed costs per month each show their change on the year before

### Requirement: The overview shows where the net income goes

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#month-figures]
```

The system SHALL show how the per-month net income divides over the cost categories, the living budget, the invest transfer, and the free room.

#### Scenario: Fixed costs in two categories

- **Given** months with fixed costs in two cost categories
- **When** I open the overview
- **Then** the split lists both categories, the living budget, the invest transfer and the free room

### Requirement: The month table lists the months on record of the year

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/domain.month.md#month]
```

The system SHALL list each month on record of the current year with net income, extra income, fixed costs, living budget, invest transfer, financial room, and state, and a year total per amount.

#### Scenario: A year with closed months and an open month

- **Given** a year with closed months and an open month
- **When** I open the months of the year in Income & expenses
- **Then** the table shows one row per month on record and one year row

#### Scenario: The months after the latest month on record

- **Given** a year whose latest month on record is not its last month
- **When** I open the months of the year in Income & expenses
- **Then** the table lists no month after that month

### Requirement: Transactions make up the fixed cost of their category

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-categorised-transaction-counts-in-the-fixed-cost-of-its-category]
```

The system SHALL count each categorised transaction of a month in that month's fixed cost of its cost category.

#### Scenario: Two transactions in one category

- **Given** an open month with two transactions in one cost category
- **When** I read the month's fixed costs
- **Then** the fixed cost of that category includes both amounts

#### Scenario: An uncategorised transaction

- **Given** an open month with an uncategorised transaction
- **When** I read the month's fixed costs
- **Then** no cost category includes its amount

### Requirement: Subscriptions and loans feed the category they name

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-an-active-subscription-feeds-the-fixed-costs-of-the-month, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-running-loan-feeds-the-fixed-costs-of-the-month, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-subscription-and-a-loan-each-feed-the-cost-category-they-name]
```

The system SHALL count the per-month amount of each active subscription and the monthly payment of each running loan in the month's fixed cost of the cost category it names.

#### Scenario: An active subscription

- **Given** an open month and an active subscription that no transaction of the month pays
- **When** I read the month's fixed costs
- **Then** the fixed cost of the category the subscription names includes its per-month amount

#### Scenario: A running loan

- **Given** an open month and a running loan that no transaction of the month pays
- **When** I read the month's fixed costs
- **Then** the fixed cost of the category the loan names includes its monthly payment

#### Scenario: A cancelled subscription

- **Given** an open month and a cancelled subscription
- **When** I read the month's fixed costs
- **Then** they include nothing for that subscription

### Requirement: A payment counts once

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#fixed-costs-per-category, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-payment-counts-once-in-a-month, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-payment-is-found-by-counterparty-and-cost-category-within-the-month]
```

The system SHALL count a subscription amount or a loan payment once in a month's fixed costs when a transaction of that month to its counterparty and in its cost category already pays it.

#### Scenario: A subscription the bank already booked

- **Given** an active subscription that names a counterparty and a cost category
- **And** a transaction of an open month to that counterparty in that category
- **When** I read the month's fixed costs
- **Then** they count that payment once

#### Scenario: A transaction to another counterparty

- **Given** an active subscription and a transaction of an open month in its category to another counterparty
- **When** I read the month's fixed costs
- **Then** they include both the transaction and the per-month amount of the subscription

### Requirement: A month is set against its budget

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#budget-against-actual, .devbook/domain/finance/domain.month-figures.md#budget-difference, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-a-budget-difference-sets-the-fixed-cost-against-the-budget-amount-of-the-month]
```

The system SHALL show for a month, per cost category, the budget amount, the fixed cost, and the difference between them.

#### Scenario: A month that spent more than planned

- **Given** a month whose fixed cost in one cost category lies above the budget amount
- **When** I read that month against its budget
- **Then** that category shows how far its fixed cost lies above its budget amount

### Requirement: Extra income counts in the month the bank booked it

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#extra-income, .devbook/domain/finance/domain.month-figures.md#extra-income]
```

The system SHALL count an extra income in the financial room of the month its transaction counts in and of no other month.

#### Scenario: Holiday pay in one month

Proved by: scenarios.md#the-month-table-shows-the-holiday-pay-as-extra-income

#### Scenario: A month without extra income

- **Given** a transaction with holiday pay that counts in one month of a year
- **When** I read another month of that year
- **Then** its financial room holds no part of the holiday pay

### Requirement: The room chart names each extra income

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#extra-income, .devbook/domain/finance/domain.month-figures.invariants.md#invariant-extra-income-takes-its-kind-from-its-cost-category]
```

The system SHALL name under the room chart each extra income of the year with its cost category and its month.

#### Scenario: Holiday pay stands out

Proved by: scenarios.md#the-room-chart-shows-the-month-standing-out

### Requirement: The room chart draws forecast months apart

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#forecast-months, .devbook/domain/finance/domain.md#forecast-month, .devbook/domain/finance/domain.year-summary.invariants.md#invariant-a-forecast-month-is-never-a-month-on-record]
```

The system SHALL draw each month after the latest month on record in the room chart as a forecast, lighter than an actual month.

#### Scenario: Forecast in the room chart

- **Given** a year whose latest month on record is not its last month
- **When** I open the overview
- **Then** the room chart draws every month after that month lighter than the months before it

### Requirement: Closing is offered in two places

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month]
```

The system SHALL offer closing an open month on the overview and on the Monthly page.

#### Scenario: Closing from the Monthly page

- **Given** an open month
- **When** I choose to close the month on the Monthly page
- **Then** the close confirmation for that month opens

### Requirement: Closing asks for confirmation

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month]
```

The system SHALL show the month's net income, fixed costs, living budget with invest transfer, and financial room before the person confirms closing it.

#### Scenario: The confirmation shows the figures

Proved by: scenarios.md#the-month-is-closed

### Requirement: Closing names the open steps

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL name in the close confirmation every checklist step that is still open.

#### Scenario: One step is still open

- **Given** an open month with one checklist step still to do
- **When** I choose to close the month
- **Then** the confirmation names that step

### Requirement: A confirmed close closes the month

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.month.md#month]
```

The system SHALL set an open month to Closed when the person confirms, whether or not checklist steps are still open.

#### Scenario: The person confirms

Proved by: scenarios.md#the-month-is-closed

#### Scenario: Closing with a step still open

- **Given** an open month with one checklist step still to do
- **When** I confirm closing the month
- **Then** the month table lists the month as Closed

### Requirement: Open steps stay listed after closing

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL keep a step that was open at closing on its list after the month is closed.

#### Scenario: A step outlives the close

- **Given** a month closed while one checklist step was still to do
- **When** I open the list that step belongs to
- **Then** the step is still listed as to do

### Requirement: Declining leaves the month open

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month]
```

The system SHALL leave the month open and its figures unchanged when the person answers the close confirmation with Not yet.

#### Scenario: The person answers Not yet

- **Given** the close confirmation for an open month
- **When** I choose Not yet
- **Then** the month table still lists the month as Open

### Requirement: A closed month keeps its figures

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.month.invariants.md#invariant-a-closed-month-keeps-the-figures-it-had-at-closing]
```

The system SHALL keep every figure of a closed month as it was at closing until the person reopens the month.

#### Scenario: A change after closing

- **Given** a closed month
- **When** something that feeds one of its figures changes
- **Then** the month table shows the figures the month had at closing

### Requirement: A closed month can be reopened

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.month.md#month]
```

The system SHALL let the person reopen a closed month from Income & expenses.

#### Scenario: The person reopens a month

- **Given** a closed month
- **When** I reopen it in Income & expenses
- **Then** the month table lists the month as Open

### Requirement: Closing a month shows the differences

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#adjust-on-closing, .devbook/domain/finance/domain.month-figures.md#budget-difference]
```

The system SHALL show, once the person has closed a month, the difference between that month's budget amount and its fixed cost per cost category.

#### Scenario: The month is closed

Proved by: scenarios.md#the-budget-is-adjusted-on-the-differences

### Requirement: Closing a month offers to update the budget

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#adjust-on-closing, .devbook/domain/budgeting/domain.budget.md#budget]
```

The system SHALL offer, once the person has closed a month, to update the monthly amount of each cost category whose fixed cost differs from its budget amount.

#### Scenario: The person takes the offer for one category

Proved by: scenarios.md#the-budget-is-adjusted-on-the-differences

#### Scenario: A category that met its budget

- **Given** a closed month whose fixed cost in one cost category equals the budget amount
- **When** I read the differences of that month
- **Then** no update is offered for that category

### Requirement: Declining leaves the budget as it was

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#adjust-on-closing, .devbook/domain/budgeting/domain.budget.md#budget]
```

The system SHALL leave every monthly amount of the budget unchanged when the person declines the update offered at closing.

#### Scenario: The person declines

- **Given** the differences of a month I just closed
- **When** I decline the update
- **Then** the budget holds the monthly amounts it had before

### Requirement: The checklist lists the money steps in order

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#monthly-checklist, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL list for an open month the steps salary received, fixed costs paid, living budget moved, and invest transfer made, in that order, each with its amount and its state.

#### Scenario: The steps of an open month

- **Given** an open month
- **When** I open the Monthly page
- **Then** the checklist lists the four money steps in that order

### Requirement: A money step is booked by its transaction

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#monthly-checklist, .devbook/domain/finance/domain.md#booked, .devbook/domain/finance/domain.monthly-checklist.invariants.md#invariant-a-money-step-is-booked-once-a-matching-transaction-is-imported]
```

The system SHALL show a money step of the checklist as booked once a matching transaction of the month is imported, and as to do until then.

#### Scenario: No transaction yet

- **Given** an open month with no transaction in the cost category with the role Invest transfer
- **When** I open the Monthly page
- **Then** the step invest transfer made is to do

#### Scenario: The transaction is imported

- **Given** an open month whose step invest transfer made is to do
- **When** a transaction of that month in the category with the role Invest transfer is imported
- **Then** the step invest transfer made is booked

### Requirement: A checklist step links to its screen

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#monthly-checklist]
```

The system SHALL link a checklist step to the screen that handles it, where such a screen exists.

#### Scenario: From a step to its screen

- **Given** the checklist of an open month
- **When** I follow the link of the step salary received
- **Then** Income & expenses opens

### Requirement: The years are compared per month

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show for every year on record the per-month net income, each cost category, fixed costs, living budget, invest transfer, and financial room, side by side.

#### Scenario: This year beside the years before

Proved by: scenarios.md#the-financial-room-is-compared-with-the-year-before

### Requirement: A per-month amount is the mean of the months on record

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/domain.year-summary.invariants.md#invariant-a-per-month-amount-is-the-mean-of-the-years-months]
```

The system SHALL show as a year's per-month amount the mean of that figure over the year's months on record.

#### Scenario: A year that is not over

- **Given** a year with three months on record
- **When** I open the year view
- **Then** each per-month amount of that year is the mean over those three months

### Requirement: The year view adds extra income to the room per year

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show for every year the extra income of each cost category and the room per year below the per-month financial room.

#### Scenario: A year with holiday pay

- **Given** a year with holiday pay booked in one month
- **When** I open the year view
- **Then** that year shows the holiday pay on its own row above the room per year

### Requirement: A sharp rise of a cost category is marked

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/context.md#rise-threshold]
```

The system SHALL mark a cost category in a year when its per-month amount rose by more than the person's rise threshold on the year before.

#### Scenario: A rise above the threshold

- **Given** a cost category whose per-month amount rose by more than the rise threshold on the year before
- **When** I open the year view
- **Then** that category carries a mark in that year

#### Scenario: A rise up to the threshold

- **Given** a cost category whose per-month amount rose by exactly the rise threshold on the year before
- **When** I open the year view
- **Then** that category carries no mark in that year

#### Scenario: The first year on record

- **Given** a cost category in the first year on record
- **When** I open the year view
- **Then** that category carries no mark in that year

### Requirement: The person sets the rise threshold

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/context.md#rise-threshold, .devbook/domain/finance/domain.year-summary.invariants.md#invariant-one-rise-threshold-applies-to-every-cost-category]
```

The system SHALL let the person set the rise threshold, and mark the cost categories by the value the person set.

#### Scenario: The person lowers the threshold

- **Given** a cost category whose rise on the year before lies below the rise threshold
- **When** I set the rise threshold below that rise
- **Then** the year view marks that category in that year

### Requirement: A default rise threshold holds until the person sets one

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/context.md#rise-threshold, .devbook/domain/finance/domain.year-summary.invariants.md#invariant-a-default-rise-threshold-holds-until-the-person-sets-one]
```

The system SHALL mark the cost categories by the default rise threshold while the person has set none.

#### Scenario: No threshold set

- **Given** I have set no rise threshold
- **When** I open the year view
- **Then** the cost categories are marked by the default rise threshold

### Requirement: Income is charted against outgoing per year

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view]
```

The system SHALL chart for every year the per-month net income against the per-month sum of fixed costs, living budget, and invest transfer.

#### Scenario: Several years on record

- **Given** months of three years
- **When** I open the year view
- **Then** the chart shows income against outgoing for each of the three years

### Requirement: The year view shows the change since the first year

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show the change in per-month net income and in per-month fixed costs since the first year on record.

#### Scenario: Change since the first year

- **Given** months of three years
- **When** I open the year view
- **Then** net income and fixed costs each show their change since the first of the three years
