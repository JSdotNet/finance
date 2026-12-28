# Months

```meta
type: features
```

## Months

```meta
type: feature
related: [.devbook/domain/finance/requirements.months.md#months, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist, .devbook/domain/budgeting/features.budget.md#budget, .devbook/domain/banking/features.transactions.md#transactions, .devbook/domain/finance/scenarios.md#close-the-month, .devbook/domain/finance/scenarios.md#a-month-with-holiday-pay, .devbook/domain/finance/scenarios.md#nothing-imported-yet]
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#cashflow, .devbook/design/finance-app.demo.html#cashflow-months, .devbook/design/finance-app.demo.html#flow]
```

```mermaid
flowchart LR
    I[Bring in the bank lines] --> F[Read the month's figures]
    F --> S[Walk the month's steps]
    S --> C[Close the month]
    C --> B[Adjust the budget on the differences]
    C -->|reopen| F
    C --> Y[Compare the years]
```

The person follows their income and expenses month by month. A month shows the net income,
any extra income, the fixed costs per category, the living budget, and the invest transfer.
Finance works out the financial room from them, which is what the month leaves free.

The figures follow from the bank transactions that Banking brings in, so the person types
none. The person walks the steps of a month and closes it when it is done. The years then
stand side by side, so a cost that creeps up shows.

### First import

```meta
type: sub-feature
related: [.devbook/domain/banking/features.transactions.md#bank-import, .devbook/domain/banking/features.transactions.md#cost-categories]
demo: [.devbook/design/finance-app.demo.html#overview/empty?flags=first-run, .devbook/design/finance-app.demo.html#overview/import, .devbook/design/finance-app.demo.html#walkthrough/nothing-imported-yet]
```

Before anything is imported, the overview offers two ways in. The person imports their own
Monthly.xlsx workbook once, which brings what they kept before Finance. Or the person brings
in bank lines, which gives transactions. After that the overview keeps the
[bank import](../banking/features.transactions.md#bank-import).

### Month figures

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#month-figures, .devbook/domain/banking/domain.payment-match.md#payment-match]
demo: [.devbook/design/finance-app.demo.html#overview/kpis, .devbook/design/finance-app.demo.html#overview/split, .devbook/design/finance-app.demo.html#cashflow-months/months]
```

The overview shows the year's key figures per month. It also shows how the net income
divides over the cost categories, the living budget, the invest transfer, and the free
room. Income & expenses lists the months on record of the year with their figures and
their state.

### Fixed costs per category

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#fixed-cost, .devbook/domain/banking/domain.payment-match.md#payment-match]
```

The fixed cost of a category in a month is what the month's transactions spent in it. An
active subscription and a running loan add their amount to the category they name, until
the bank shows the payment. A payment the bank already booked counts once.

### Budget against actual

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#budget-difference, .devbook/domain/budgeting/features.budget.md#yearly-budget]
```

A month shows, per cost category, the budget amount beside what the month really spent, and
the difference between the two. The budget amount is what the
[budget](../budgeting/features.budget.md#budget) of Budgeting holds for that month. What the
month spent follows from its transactions, its subscriptions, and its loans.

### Extra income

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.month-figures.md#extra-income]
demo: [.devbook/design/finance-app.demo.html#overview/room-chart, .devbook/design/finance-app.demo.html#cashflow-months/may, .devbook/design/finance-app.demo.html#walkthrough/a-month-with-holiday-pay]
```

Income that does not come every month, such as holiday pay or a tax refund, counts as extra
income in the month the bank booked it. Its cost category says what it is. It raises that
month's financial room, so the month stands out in the room chart, and a note under the
chart says why.

### Forecast months

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#forecast-month, .devbook/domain/finance/domain.year-summary.md#year-summary]
demo: [.devbook/design/finance-app.demo.html#overview/room-chart]
```

The room chart also draws the months after the latest month on record, as a forecast. It
draws them lighter than the actual months, so a projection is not read as a fact. A forecast
month exists in the chart only: it is not on record, and the month table lists none.

### Close and reopen a month

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#adjust-on-closing]
demo: [.devbook/design/finance-app.demo.html#overview/close-month, .devbook/design/finance-app.demo.html#flow/close-month, .devbook/design/finance-app.demo.html#walkthrough/close-the-month]
```

The person closes an open month from the overview or the Monthly page. A confirmation shows
the month's figures and names the steps that are still open. Closing freezes the figures, so
later changes leave the month as it was. Closing is also the moment to
[adjust the budget](#adjust-on-closing). A closed month can be reopened
from Income & expenses.

### Adjust on closing

```meta
type: sub-feature
related: [.devbook/domain/finance/features.months.md#close-and-reopen-a-month, .devbook/domain/budgeting/features.budget.md#adjust-the-budget]
```

When the person closes a month, Finance shows per cost category how far the month lay from
its budget. It offers to update the monthly amounts on those differences. The person takes
the offer for the categories they choose, or leaves the budget as it is. Taking it
[adjusts the budget](../budgeting/features.budget.md#adjust-the-budget) in Budgeting.

### Monthly checklist

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#flow/checklist]
```

The Monthly page lists the steps of an open month in working order: salary received, fixed
costs paid, living budget moved, and invest transfer made. Each step shows its amount, its
state, and the screen that handles it. A step is booked once the bank shows its transaction.
Other subjects add their own steps.

### Year view

```meta
type: sub-feature
setting: [.devbook/domain/finance/context.md#rise-threshold]
demo: [.devbook/design/finance-app.demo.html#cashflow/in-vs-out, .devbook/design/finance-app.demo.html#cashflow/categories, .devbook/design/finance-app.demo.html#cashflow/room-row]
```

Income & expenses sets the years side by side: net income, each cost category, living
budget, invest transfer, and financial room per month. It also shows extra income and room
per year. A per-month amount is the mean of the months on record. A cost category that
rose on the year before by more than the rise threshold carries a mark.
