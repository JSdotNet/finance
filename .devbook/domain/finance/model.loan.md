# Loan

```meta
type: model
```

> The structure of the [Loan](domain.loan.md#loan) aggregate. The aggregates and services
> around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class Loan {
        <<aggregate>>
        +LoanId id
        +String name
        +String lender
        +InterestRate rate
        +Money monthlyPayment
        +String counterparty
        +CostCategoryId costCategory
        +endDate() YearMonth
        +outstanding() Money
        +state() LoanState
    }
    class LoanBalance {
        <<value object>>
        +YearMonth month
        +Money amount
    }
    class InterestRate {
        <<value object>>
    }
    class LoanState {
        <<enumeration>>
        Running
        PaidOff
    }

    Loan "1" *-- "1..*" LoanBalance : owns
    Loan --> InterestRate
    Loan ..> LoanState : derives
```

## Relationship notes

- A loan owns its [Loan Balances](domain.loan.md#loan-balance), one per month.
- Its outstanding balance and its [Loan State](domain.loan.md#loan-state) are methods,
  because they follow from the latest balance. Its end date is a method, because it follows
  from its own schedule.
- A loan names the [Cost Category](../banking/domain.cost-category.md#cost-category) of
  Banking its payment counts in by id, and holds the counterparty as the bank names it.
- A loan holds no forecast. [Repayment Plan](domain.repayment-plan.md#repayment-plan) reads
  the loans and works out one forecast per
  [Repayment Strategy](domain.repayment-plan.md#repayment-strategy).
