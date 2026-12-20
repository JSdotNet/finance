# Wealth

```meta
type: features
```

## Wealth

```meta
type: feature
related: [.devbook/domain/finance/requirements.wealth.md#wealth, .devbook/domain/finance/domain.net-worth.md#net-worth, .devbook/domain/finance/features.debts.md#debts, .devbook/domain/finance/features.investments.md#investments, .devbook/domain/finance/features.crypto.md#crypto, .devbook/domain/finance/features.savings-goals.md#savings-goals, .devbook/domain/finance/features.pension.md#pension, .devbook/domain/finance/features.overview.md#overview]
demo: [.devbook/design/finance-app.demo.html#wealth]
```

```mermaid
flowchart LR
    A[Add up the assets] --> N[Read the net worth without the house]
    D[Add up the debts] --> N
    N --> B[Read the balance sheet line by line]
    B --> S[Open the screen behind a line]
```

The person sees what they own and what they owe for the long term. Finance adds up the
assets: the investments, the crypto holdings, the savings, and the pension pots. It sets
them against the outstanding debt, and shows the difference as net worth.

The house is left out, because Finance holds no value for it. The mortgage does count among
the debts, so the net worth can be below zero.

### Net worth without the house

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#assets, .devbook/domain/finance/domain.md#outstanding-debt]
demo: [.devbook/design/finance-app.demo.html#wealth/net-worth, .devbook/design/finance-app.demo.html#wealth]
```

Key figures show the assets, the debts with their change, and the net worth. The page says
that the house is not counted.

### Balance sheet

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#balance-sheet]
demo: [.devbook/design/finance-app.demo.html#wealth/balance]
```

A table lists each group of assets and each running loan with its value, and ends with the
net worth. Each line carries a note on its latest change, and opens the screen that holds it.

### Debt-free year

```meta
type: sub-feature
related: [.devbook/domain/finance/features.debts.md#repayment-strategy, .devbook/domain/finance/domain.md#debt-free]
demo: [.devbook/design/finance-app.demo.html#wealth]
```

The page shows the year in which the last loan is paid off under the repayment strategy the
person picked, and names that strategy.
