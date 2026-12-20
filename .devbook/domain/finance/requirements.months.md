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
> [Month](domain.month.invariants.md#month) and
> [Year Summary](domain.year-summary.invariants.md#year-summary). What a bank import records,
> and how the fixed costs follow from it, is promised under
> [Transactions](requirements.transactions.md#transactions).

### Requirement: A first run offers the import

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import, .devbook/design/interaction-guidelines.md#empty-states]
```

The system SHALL show an empty overview that offers the Monthly.xlsx import and the bank CSV import while no month exists.

#### Scenario: Nothing is imported yet

Proved by: scenarios.md#the-overview-offers-the-first-import

### Requirement: The workbook is imported once

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import]
```

The system SHALL offer the Monthly.xlsx import only while no month exists.

#### Scenario: Months exist

- **Given** months have been imported
- **When** I open the overview
- **Then** the overview offers the bank CSV import and no Monthly.xlsx import

### Requirement: A first import fills the screens

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#first-import]
```

The system SHALL show the imported months on the overview and in Income & expenses once a first import has finished.

#### Scenario: The first import finishes

- **Given** nothing is imported
- **When** I import my Monthly.xlsx workbook
- **Then** the overview shows the key figures in place of the empty state

### Requirement: The overview shows the year's key figures

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#month-figures, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show on the overview the current year's net income per month, fixed costs per month, financial room per month, and room for the whole year.

#### Scenario: Months are imported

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

#### Scenario: The months after the open month

- **Given** a year whose open month is not its last month
- **When** I open the months of the year in Income & expenses
- **Then** the table lists no month after the open month

### Requirement: Extra income counts in the month the person sets

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#extra-income, .devbook/domain/finance/domain.month.md#extra-income]
```

The system SHALL count an extra income in the financial room of the month the person set for it and of no other month.

#### Scenario: Holiday pay in one month

Proved by: scenarios.md#the-month-table-shows-the-holiday-pay-as-extra-income

#### Scenario: A month without extra income

- **Given** holiday pay recorded in one month of a year
- **When** I read another month of that year
- **Then** its financial room holds no part of the holiday pay

### Requirement: The room chart names each extra income

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#extra-income]
```

The system SHALL name under the room chart each extra income of the year with its kind and its month.

#### Scenario: Holiday pay stands out

Proved by: scenarios.md#the-room-chart-shows-the-month-standing-out

### Requirement: The room chart draws forecast months apart

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#forecast-months, .devbook/domain/finance/domain.md#forecast-month, .devbook/domain/finance/domain.year-summary.invariants.md#invariant-a-forecast-month-is-never-a-month-on-record]
```

The system SHALL draw each month after the open month in the room chart as a forecast, lighter than an actual month.

#### Scenario: Forecast in the room chart

- **Given** a year whose open month is not its last month
- **When** I open the overview
- **Then** the room chart draws every month after the open month lighter than the months before it

### Requirement: Closing is offered in two places

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month]
```

The system SHALL offer closing the open month on the overview and on the Monthly page.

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

The system SHALL set the open month to Closed when the person confirms, whether or not checklist steps are still open.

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

- **Given** the close confirmation for the open month
- **When** I choose Not yet
- **Then** the month table still lists the month as Open

### Requirement: A closed month keeps its figures

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/finance/domain.month.invariants.md#invariant-a-closed-month-does-not-change]
```

The system SHALL keep every figure of a closed month as it was at closing until the person reopens the month.

#### Scenario: A change reaches a closed month

- **Given** a closed month
- **When** a change to one of its figures is attempted
- **Then** Finance refuses the change with the reason that the month is closed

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

### Requirement: The checklist lists the money steps in order

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#monthly-checklist, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL list for the open month the steps salary received, fixed costs paid, living budget moved, and invest transfer made, in that order, each with its amount and its state.

#### Scenario: The steps of the open month

- **Given** an open month
- **When** I open the Monthly page
- **Then** the checklist lists the four money steps in that order

### Requirement: A checklist step links to its screen

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#monthly-checklist]
```

The system SHALL link a checklist step to the screen that handles it, where such a screen exists.

#### Scenario: From a step to its screen

- **Given** the checklist of the open month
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

### Requirement: The year view adds extra income to the room per year

```meta
type: requirement
related: [.devbook/domain/finance/features.months.md#year-view, .devbook/domain/finance/domain.year-summary.md#year-summary]
```

The system SHALL show for every year the extra income of each kind and the room per year below the per-month financial room.

#### Scenario: A year with holiday pay

- **Given** a year with holiday pay recorded in one month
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
