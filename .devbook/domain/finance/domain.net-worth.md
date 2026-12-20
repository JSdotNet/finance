# Net Worth

```meta
type: domain
```

## Net Worth

```meta
type: domain-service
aliases: [NetWorth, Net worth excl. house, Net worth without the house]
related: [.devbook/domain/finance/domain.net-worth.invariants.md#net-worth, .devbook/domain/finance/domain.investment-forecast.md#investment-forecast, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio, .devbook/domain/finance/domain.goal-progress.md#goal-progress, .devbook/domain/finance/domain.pension-forecast.md#pension-forecast, .devbook/domain/finance/domain.repayment-plan.md#repayment-plan, .devbook/domain/finance/features.wealth.md#wealth, .devbook/domain/finance/domain.md#assets, .devbook/domain/finance/domain.md#balance-sheet]
```

```mermaid
flowchart LR
    I[Value of the investments] --> A[Assets]
    C[Value of the crypto portfolio] --> A
    S[Balances of the accounts] --> A
    P[Pension pots] --> A
    A --> N[Net worth without the house]
    L[Outstanding debt] --> N
    A --> B[Balance sheet]
    L --> B
```

Net Worth sets what the person owns against what they owe. Each part already has a service
that derives it, in its own subject. The total spans all of them, so it is a service of its
own.

It records nothing, and it works out no part itself.

| It derives | From |
|---|---|
| [Assets](domain.md#assets) | The value from [Investment Forecast](domain.investment-forecast.md#investment-forecast), the portfolio value from [Crypto Portfolio](domain.crypto-portfolio.md#crypto-portfolio), the balances of the [accounts](domain.account.md#account), and the pension pots from [Pension Forecast](domain.pension-forecast.md#pension-forecast). |
| Debts | The [outstanding debt](domain.md#outstanding-debt) and its change, from [Repayment Plan](domain.repayment-plan.md#repayment-plan). |
| Net worth without the house | The assets and the debts. |
| [Balance sheet](domain.md#balance-sheet) | One line per group of assets and per running loan, with its value and a note on its latest change. |
| Debt-free year | The [debt-free](domain.md#debt-free) month of Repayment Plan, under the [picked repayment strategy](context.md#picked-repayment-strategy). |

The house is in no figure, because Finance holds no value for it. The mortgage is a
[loan](domain.loan.md#loan) and counts among the debts. Net worth can therefore be below
zero while the house is worth more than the mortgage.

Invocation semantics: query/composition-oriented. Wealth asks it for every figure.

Its rules are on [the invariants page](domain.net-worth.invariants.md#net-worth). What the
screens promise with these figures is in the [requirements](requirements.wealth.md#wealth).
