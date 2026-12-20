# Months

```meta
type: features
```

## Months

```meta
type: feature
related: [.devbook/domain/finance/requirements.months.md#months, .devbook/domain/finance/domain.month.md#month, .devbook/domain/finance/domain.year-summary.md#year-summary, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist, .devbook/domain/finance/features.transactions.md#transactions, .devbook/domain/finance/scenarios.md#close-the-month, .devbook/domain/finance/scenarios.md#a-month-with-holiday-pay, .devbook/domain/finance/scenarios.md#nothing-imported-yet]
demo: [.devbook/design/finance-app.demo.html#overview, .devbook/design/finance-app.demo.html#cashflow, .devbook/design/finance-app.demo.html#cashflow-months, .devbook/design/finance-app.demo.html#flow]
```

```mermaid
flowchart LR
    I[First import] --> F[Read the month's figures]
    F --> S[Walk the month's steps]
    S --> C[Close the month]
    C -->|reopen| F
    C --> Y[Compare the years]
```

The person follows their income and expenses month by month. A month holds the net income,
any extra income, the fixed costs per category, the living budget, and the invest transfer.
Finance works out the financial room from them, which is what the month leaves free.

The person brings their months in once, walks the steps of the open month, and closes it when
it is done. The years then stand side by side, so a cost that creeps up shows.

### First import

```meta
type: sub-feature
related: [.devbook/domain/finance/features.transactions.md#bank-import]
demo: [.devbook/design/finance-app.demo.html#overview/empty?flags=first-run, .devbook/design/finance-app.demo.html#overview/import, .devbook/design/finance-app.demo.html#walkthrough/nothing-imported-yet]
```

Before anything is imported, the overview offers two ways in. The person imports their own
Monthly.xlsx workbook once, which brings the months kept so far. Or the person imports a CSV
file their bank exported, which brings transactions. After that the overview keeps the
[bank import](features.transactions.md#bank-import).

### Month figures

```meta
type: sub-feature
related: [.devbook/domain/finance/features.transactions.md#fixed-costs-per-category]
demo: [.devbook/design/finance-app.demo.html#overview/kpis, .devbook/design/finance-app.demo.html#overview/split, .devbook/design/finance-app.demo.html#cashflow-months/months]
```

The overview shows the year's key figures per month, and how the net income divides over the
cost categories, the living budget, the invest transfer, and the free room. Income & expenses
lists the months on record of the year with their figures and their state. The fixed costs
per category follow from the month's transactions, subscriptions, and loans.

### Extra income

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#overview/room-chart, .devbook/design/finance-app.demo.html#cashflow-months/may, .devbook/design/finance-app.demo.html#walkthrough/a-month-with-holiday-pay]
```

Income that does not come every month, such as holiday pay or a tax refund, counts as extra
income in the month the person sets. It raises that month's financial room, so the month
stands out in the room chart, and a note under the chart says why.

### Forecast months

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#forecast-month, .devbook/domain/finance/domain.year-summary.md#year-summary]
demo: [.devbook/design/finance-app.demo.html#overview/room-chart]
```

The room chart also draws the months after the open month, as a forecast. It draws them
lighter than the actual months, so a projection is not read as a fact. A forecast month
exists in the chart only: it is not on record, and the month table lists none.

### Close and reopen a month

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#overview/close-month, .devbook/design/finance-app.demo.html#walkthrough/close-the-month]
```

The person closes the open month from the overview or the Monthly page. A confirmation shows
the month's figures and names the steps that are still open. Closing freezes the figures, so
later changes leave the month as it was. A closed month can be reopened from Income &
expenses.

### Monthly checklist

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#flow/checklist]
```

The Monthly page lists the steps of the open month in the order the person works through
them: salary received, fixed costs paid, living budget moved, and invest transfer made. Each
step shows its amount, its state, and the screen that handles it. Other subjects add their
own steps to the list.

### Year view

```meta
type: sub-feature
setting: [.devbook/domain/finance/context.md#rise-threshold]
demo: [.devbook/design/finance-app.demo.html#cashflow/in-vs-out, .devbook/design/finance-app.demo.html#cashflow/categories, .devbook/design/finance-app.demo.html#cashflow/room-row]
```

Income & expenses sets the years side by side: net income, each cost category, living budget,
invest transfer, and financial room per month, with the extra income and the room per year
below. A cost category that rose on the year before by more than the person's rise threshold
carries a mark.
