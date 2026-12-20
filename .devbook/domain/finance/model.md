# Model

```meta
type: model
```

> Structural view of the domain model for this bounded context: aggregates, entities, value
> objects, and their relationships. [domain.md](domain.md) and the pages it lists describe
> each of them in prose.

## Model diagram

```mermaid
classDiagram
    class Month {
        <<aggregate>>
        +YearMonth id
        +Money netIncome
        +Money livingBudget
        +Money investTransfer
        +MonthState state
        +fixedCosts() Money
        +financialRoom() Money
    }
    class ExtraIncome {
        <<value object>>
        +ExtraIncomeKind kind
        +Money amount
    }
    class FixedCost {
        <<value object>>
        +CostCategory category
        +Money amount
    }
    class MonthState {
        <<enumeration>>
        Forecast
        Open
        Closed
    }
    class ExtraIncomeKind {
        <<enumeration>>
        HolidayPay
        TaxRefund
    }
    class CostCategory {
        <<enumeration>>
    }
    class Money {
        <<value object>>
    }
    class YearMonth {
        <<value object>>
    }
    class YearSummary {
        <<domain service>>
    }
    class MonthlyChecklist {
        <<domain service>>
    }
    class Account {
        <<aggregate>>
        +AccountId id
        +String name
    }
    class Subscription {
        <<aggregate>>
        +SubscriptionId id
        +String name
        +SubscriptionType type
        +ContractKind kind
        +AccountId paidFrom
        +SubscriptionState state
        +change() Percentage
        +status(day) SubscriptionStatus
        +needsAction(day) Boolean
    }
    class ContractTerm {
        <<value object>>
        +Date endDate
        +Renewal renewal
    }
    class YearlyPrice {
        <<value object>>
        +Year year
        +Money perMonth
    }
    class SubscriptionState {
        <<enumeration>>
        Draft
        Active
        Cancelled
    }
    class SubscriptionStatus {
        <<enumeration>>
    }
    class SubscriptionType {
        <<enumeration>>
    }
    class ContractKind {
        <<enumeration>>
    }
    class SubscriptionSummary {
        <<domain service>>
    }
    class Loan {
        <<aggregate>>
        +LoanId id
        +String name
        +String lender
        +InterestRate rate
        +Money monthlyPayment
        +YearMonth endDate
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
    class RepaymentPlan {
        <<domain service>>
    }
    class RepaymentStrategy {
        <<enumeration>>
        RegularSchedule
        Snowball
    }

    Month "1" *-- "0..*" ExtraIncome : owns
    Month "1" *-- "0..*" FixedCost : owns
    Month --> YearMonth : identified by
    Month --> MonthState
    ExtraIncome --> ExtraIncomeKind
    FixedCost --> CostCategory
    YearSummary ..> Month : reads the months of a year
    MonthlyChecklist ..> Month : reads the open month
    Subscription "1" *-- "0..1" ContractTerm : owns
    Subscription "1" *-- "0..*" YearlyPrice : owns
    Subscription --> SubscriptionState
    Subscription --> SubscriptionType
    Subscription --> ContractKind
    Subscription ..> SubscriptionStatus : derives
    Subscription ..> Account : paid from, by id
    SubscriptionSummary ..> Subscription : reads every subscription
    SubscriptionSummary ..> Account : reads the cashback
    MonthlyChecklist ..> SubscriptionSummary : asks for the needs-action count
    Loan "1" *-- "1..*" LoanBalance : owns
    Loan --> InterestRate
    Loan ..> LoanState : derives
    RepaymentPlan ..> Loan : reads every loan
    RepaymentPlan --> RepaymentStrategy : forecasts per
```

## Relationship notes

- Every amount in the diagram is a [Money](domain.md#money). The diagram draws no line to it,
  because every class would have one.
- [Month](domain.month.md#month) owns its extra income and its fixed costs. They have no
  identity of their own and never outlive the month.
- A month holds at most one fixed cost per [Cost Category](domain.md#cost-category), and any
  number of extra incomes.
- Aggregates refer to each other by id only. Another aggregate that needs a month holds its
  [Year Month](domain.md#year-month), never the month itself.
- [Year Summary](domain.year-summary.md#year-summary) and
  [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) read months and record
  nothing, so the dependency runs one way.
- Fixed costs and financial room are methods in the diagram because they are derived, never
  stored. The same holds for a subscription's change, status, and need for action.
- [Subscription](domain.subscription.md#subscription) owns its contract term and its yearly
  prices. It holds one yearly price per year it has a price for.
- A subscription names the [Account](domain.account.md#account) it is paid from by id. An
  account knows nothing of the subscriptions paid from it.
- [Subscription Summary](domain.subscription-summary.md#subscription-summary) reads the
  subscriptions and records nothing.
  [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) asks it how many
  subscriptions need action.
- [Loan](domain.loan.md#loan) owns its balances, one per month. Its outstanding balance and
  its state are methods because they follow from the latest balance.
- [Repayment Plan](domain.repayment-plan.md#repayment-plan) reads the loans and records
  nothing. It works out one forecast per
  [Repayment Strategy](domain.repayment-plan.md#repayment-strategy).
- The diagram lists the values of an enum only where there are few. The other values are on
  the enum's own chapter.
