# Model

```meta
type: model
```

> Structural view of the domain model for this bounded context: aggregates, entities, value
> objects, and their relationships. [domain.md](domain.md) and the pages it lists describe
> each of them in prose.
>
> From Investments on, this page draws aggregates and domain services only. The structure of
> each of those aggregates is on its own model page, linked from the notes.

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
        +Money balance
        +Buffer buffer
        +filled() Percentage
    }
    class Buffer {
        <<value object>>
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
    class SavingsGoal {
        <<aggregate>>
        +GoalId id
        +String name
        +GoalKind kind
        +YearMonth targetDate
        +Money monthlyAmount
        +AccountId linkedAccount
        +GoalState state
    }
    class GoalTarget {
        <<value object>>
    }
    class GoalKind {
        <<enumeration>>
        Target
        Ongoing
        MonthlyPot
    }
    class GoalState {
        <<enumeration>>
        Draft
        Active
    }
    class GoalStatus {
        <<enumeration>>
        NotLinked
        Funded
        OnTrack
        Behind
    }
    class GoalProgress {
        <<domain service>>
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
    Account "1" *-- "0..1" Buffer : owns
    SavingsGoal "1" *-- "0..1" GoalTarget : owns
    SavingsGoal --> GoalKind
    SavingsGoal --> GoalState
    SavingsGoal ..> Account : linked, by id
    GoalProgress ..> SavingsGoal : reads every goal
    GoalProgress ..> Account : reads the balance
    GoalProgress ..> Month : reads the room and the fixed costs
    GoalProgress ..> GoalStatus : derives
    MonthlyChecklist ..> GoalProgress : asks for the amount assigned
```

## Investments and crypto

```mermaid
classDiagram
    class InvestPlan {
        <<aggregate>>
    }
    class InvestmentAccount {
        <<aggregate>>
    }
    class InvestmentForecast {
        <<domain service>>
    }
    class CryptoHolding {
        <<aggregate>>
    }
    class CryptoPortfolio {
        <<domain service>>
    }
    class PriceRefresh {
        <<domain service>>
    }
    class Month {
        <<aggregate>>
    }
    class Account {
        <<aggregate>>
    }

    InvestmentForecast ..> InvestPlan : reads the plan
    InvestmentForecast ..> InvestmentAccount : reads the imported values
    InvestmentForecast ..> Month : reads the net income
    CryptoPortfolio ..> CryptoHolding : reads every holding
    CryptoPortfolio ..> Account : reads the card cashback
    PriceRefresh ..> CryptoHolding : adds a valuation
```

- [Invest Plan](model.invest-plan.md), [Investment Account](model.investment-account.md),
  and [Crypto Holding](model.crypto-holding.md) each have a model page with their structure.
- [Investment Forecast](domain.investment-forecast.md#investment-forecast) reads the plan,
  the accounts, and the months, and records nothing.
- The invest plan and the investment accounts hold no reference to each other. The forecast
  is what brings them together.
- [Crypto Portfolio](domain.crypto-portfolio.md#crypto-portfolio) reads the holdings and
  records nothing. [Price Refresh](domain.price-refresh.md#price-refresh) is the one service
  that changes a holding: it adds a valuation.
- Investing and crypto share no aggregate. Each holds its own platforms by name.

## Net pay and pension

```mermaid
classDiagram
    class TaxYear {
        <<aggregate>>
    }
    class PayEstimate {
        <<domain service>>
    }
    class PensionEntitlement {
        <<aggregate>>
    }
    class PensionForecast {
        <<domain service>>
    }
    class AnnuityRoom {
        <<aggregate>>
    }
    class AnnuityDeduction {
        <<domain service>>
    }
    class InvestmentAccount {
        <<aggregate>>
    }
    class Month {
        <<aggregate>>
    }

    PayEstimate ..> TaxYear : reads the rules of one year
    PayEstimate ..> Month : reads the net income of today
    PensionForecast ..> PensionEntitlement : reads every entitlement
    PensionForecast ..> Month : reads the net income of today
    PensionForecast ..> InvestmentAccount : reads the pension annuity
    PensionForecast ..> AnnuityRoom : reads the planned deposit
    AnnuityRoom ..> TaxYear : same year, by id
    AnnuityDeduction ..> AnnuityRoom : reads this year and earlier years
    AnnuityDeduction ..> TaxYear : reads the rules of one year
    AnnuityDeduction ..> PayEstimate : asks for the taxable wage
```

- [Tax Year](model.tax-year.md), [Pension Entitlement](model.pension-entitlement.md), and
  [Annuity Room](model.annuity-room.md) each have a model page with their structure.
- [Pension Forecast](domain.pension-forecast.md#pension-forecast) and
  [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) read and record
  nothing.
- An annuity room and its tax year share a year. Neither holds the other.
- A pension annuity is an [Investment Account](model.investment-account.md) of the kind
  Pension annuity. Pension reads it by its id.
- [Pay Estimate](domain.pay-estimate.md#pay-estimate) reads one tax year and records
  nothing. Its [Pay Scenario](domain.pay-estimate.md#pay-scenario) is a value the person
  gives, not an aggregate.

## Energy

```mermaid
classDiagram
    class EnergyUsage {
        <<aggregate>>
    }
    class ChargingProfile {
        <<aggregate>>
    }
    class EnergySummary {
        <<domain service>>
    }
    class ChargingComparison {
        <<domain service>>
    }
    class Subscription {
        <<aggregate>>
    }
    class TaxYear {
        <<aggregate>>
    }
    class YearSummary {
        <<domain service>>
    }
    class MonthlyChecklist {
        <<domain service>>
    }

    EnergySummary ..> Subscription : reads the energy contract
    EnergySummary ..> EnergyUsage : reads every contract year
    EnergySummary ..> YearSummary : asks for energy and water per year
    MonthlyChecklist ..> EnergySummary : asks for the contract status
    ChargingComparison ..> ChargingProfile : reads the profile
    ChargingComparison ..> TaxYear : reads the energy rule
```

- [Energy Usage](model.energy-usage.md) and [Charging Profile](model.charging-profile.md)
  each have a model page with their structure.
- [Energy Summary](domain.energy-summary.md#energy-summary) and
  [Charging Comparison](domain.charging-comparison.md#charging-comparison) read and record
  nothing.
- The energy contract is a [Subscription](domain.subscription.md#subscription) with the
  contract kind Energy contract. Energy holds no contract of its own.
- Energy usage and the charging profile hold no reference to each other. The comparison
  works with example prices, and not with the usage of the home.

## Inflation

```mermaid
classDiagram
    class PriceIndex {
        <<aggregate>>
    }
    class PurchasingPower {
        <<domain service>>
    }
    class YearSummary {
        <<domain service>>
    }
    class Month {
        <<aggregate>>
    }

    PurchasingPower ..> PriceIndex : reads the yearly rates
    PurchasingPower ..> YearSummary : asks for income and fixed costs per year
    YearSummary ..> Month : reads the months of a year
```

- [Price Index](model.price-index.md) has a model page with its structure.
- [Purchasing Power](domain.purchasing-power.md#purchasing-power) reads and records nothing.
- The price index and the months hold no reference to each other. A year is what they share.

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
- [Savings Goal](domain.savings-goal.md#savings-goal) owns its target and names its linked
  [Account](domain.account.md#account) by id. The goal's money is the account's balance, so
  the goal stores no saved amount.
- [Goal Progress](domain.goal-progress.md#goal-progress) reads goals, accounts, and months,
  and records nothing. A goal's status is its result, not a field of the goal.
- An account owns its buffer. An account without one appears in no buffer table.
- The diagram lists the values of an enum only where there are few. The other values are on
  the enum's own chapter.
