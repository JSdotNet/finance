# Model

```meta
type: model
```

> Structural view of the domain model for this bounded context, at the level of aggregates
> and domain services. [domain.md](domain.md) and the pages it lists describe each of them
> in prose.
>
> Each section draws the aggregates and services of a group of subjects, and what reads
> what. The structure of one aggregate is on its own model page, linked from the notes.

## Months, subscriptions, debts and savings goals

```mermaid
classDiagram
    class Month {
        <<aggregate>>
    }
    class Account {
        <<aggregate>>
    }
    class Subscription {
        <<aggregate>>
    }
    class Loan {
        <<aggregate>>
    }
    class SavingsGoal {
        <<aggregate>>
    }
    class YearSummary {
        <<domain service>>
    }
    class MonthlyChecklist {
        <<domain service>>
    }
    class SubscriptionSummary {
        <<domain service>>
    }
    class RepaymentPlan {
        <<domain service>>
    }
    class GoalProgress {
        <<domain service>>
    }
    class MonthFigures {
        <<domain service>>
    }

    YearSummary ..> Month : reads the months of a year
    YearSummary ..> MonthFigures : asks for the figures of each month
    MonthlyChecklist ..> Month : reads an open month
    MonthlyChecklist ..> MonthFigures : asks for the amounts of its steps
    Subscription ..> Account : paid from, by id
    SavingsGoal ..> Account : linked, by id
    SubscriptionSummary ..> Subscription : reads every subscription
    SubscriptionSummary ..> Account : reads the cashback
    RepaymentPlan ..> Loan : reads every loan
    GoalProgress ..> SavingsGoal : reads every goal
    GoalProgress ..> Account : reads the balance
    GoalProgress ..> MonthFigures : asks for the room and the fixed costs
    MonthlyChecklist ..> SubscriptionSummary : asks for the needs-action count
    MonthlyChecklist ..> GoalProgress : asks for the amount assigned
```

- [Month](model.month.md), [Account](model.account.md),
  [Subscription](model.subscription.md), [Loan](model.loan.md), and
  [Savings Goal](model.savings-goal.md) each have a model page with their structure.
- [Year Summary](domain.year-summary.md#year-summary),
  [Subscription Summary](domain.subscription-summary.md#subscription-summary),
  [Repayment Plan](domain.repayment-plan.md#repayment-plan), and
  [Goal Progress](domain.goal-progress.md#goal-progress) read and record nothing, so each
  dependency runs one way.
- [Monthly Checklist](domain.monthly-checklist.md#monthly-checklist) reads an open month,
  and asks the summary services for the figures of its steps.
- A month holds no figure. [Month Figures](domain.month-figures.md#month-figures) works them
  out, as the next section shows.
- A subscription and a savings goal name an account by id. An account knows nothing of
  either.
- A loan stands alone. No other aggregate refers to it.

## Budget, month figures and Banking

```mermaid
classDiagram
    class Budget {
        <<aggregate, Budgeting>>
    }
    class Month {
        <<aggregate>>
    }
    class Subscription {
        <<aggregate>>
    }
    class Loan {
        <<aggregate>>
    }
    class Account {
        <<aggregate>>
    }
    class MonthFigures {
        <<domain service>>
    }
    class Transaction {
        <<aggregate, Banking>>
    }
    class CostCategory {
        <<aggregate, Banking>>
    }
    class BankAccount {
        <<aggregate, Banking>>
    }
    class PaymentMatch {
        <<domain service, Banking>>
    }

    Budget ..> CostCategory : monthly amount per category, by id
    Subscription ..> CostCategory : counts in, by id
    Loan ..> CostCategory : counts in, by id
    Account ..> BankAccount : by id
    MonthFigures ..> Month : works out the figures of
    MonthFigures ..> Budget : reads the budget amount of the month
    MonthFigures ..> Transaction : reads the categorised transactions of a month
    MonthFigures ..> Subscription : reads the active subscriptions
    MonthFigures ..> Loan : reads the running loans
    MonthFigures ..> PaymentMatch : asks which transactions pay a subscription or loan
```

- [Budget](../budgeting/model.budget.md) is Budgeting's. Finance reads the budget of a year
  through its anti-corruption layer and changes none.
- [Transaction](../banking/model.transaction.md),
  [Cost Category](../banking/model.cost-category.md), Bank Account, and Payment Match are
  [Banking](../banking/model.md)'s. Finance reads them through its anti-corruption layer and
  changes none.
- A subscription and a loan each name a cost category by id, as a budget line of Budgeting
  does. An account names a bank account by id. Banking knows nothing of any of them.
- [Month Figures](domain.month-figures.md#month-figures) works out the figures of a month:
  the fixed cost per category, the financial room, and the difference with the budget. It
  records nothing of its own.
- A transaction holds no month and no subscription or loan. Which month it counts in is its
  booking date. Which payment it makes is asked of Payment Match, by counterparty and cost
  category.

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
    class MonthFigures {
        <<domain service>>
    }
    class Transaction {
        <<aggregate, Banking>>
    }

    PayEstimate ..> TaxYear : reads the rules of one year
    PayEstimate ..> MonthFigures : asks for the net income of today
    PensionForecast ..> PensionEntitlement : reads every entitlement
    PensionForecast ..> MonthFigures : asks for the net income of today
    PensionForecast ..> InvestmentAccount : reads the pension annuity
    PensionForecast ..> AnnuityRoom : reads the planned deposit
    AnnuityRoom ..> TaxYear : same year, by id
    AnnuityDeduction ..> AnnuityRoom : reads this year and earlier years
    AnnuityDeduction ..> TaxYear : reads the rules of one year
    AnnuityDeduction ..> PayEstimate : asks for the taxable wage
    AnnuityDeduction ..> Transaction : reads the deposits of a year
```

- [Tax Year](model.tax-year.md), [Pension Entitlement](model.pension-entitlement.md), and
  [Annuity Room](model.annuity-room.md) each have a model page with their structure.
- [Pension Forecast](domain.pension-forecast.md#pension-forecast) and
  [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) read and record
  nothing.
- An annuity room and its tax year share a year. Neither holds the other.
- An annuity room holds no deposit. Annuity Deduction reads the deposits of a year from
  Banking's [transactions](../banking/model.transaction.md) in the cost category with the
  role Pension deposit.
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

## Overview, wealth and planning

```mermaid
classDiagram
    class NetWorth {
        <<domain service>>
    }
    class Deadlines {
        <<domain service>>
    }
    class InvestmentForecast {
        <<domain service>>
    }
    class CryptoPortfolio {
        <<domain service>>
    }
    class GoalProgress {
        <<domain service>>
    }
    class Account {
        <<aggregate>>
    }
    class PensionForecast {
        <<domain service>>
    }
    class RepaymentPlan {
        <<domain service>>
    }
    class SubscriptionSummary {
        <<domain service>>
    }
    class EnergySummary {
        <<domain service>>
    }
    class AnnuityDeduction {
        <<domain service>>
    }
    class PurchasingPower {
        <<domain service>>
    }

    NetWorth ..> InvestmentForecast : asks for the value
    NetWorth ..> CryptoPortfolio : asks for the portfolio value
    NetWorth ..> Account : reads the balances
    NetWorth ..> PensionForecast : asks for the pension pots
    NetWorth ..> RepaymentPlan : asks for the outstanding debt
    Deadlines ..> SubscriptionSummary : asks for contract ends
    Deadlines ..> EnergySummary : asks for the contract status
    Deadlines ..> AnnuityDeduction : asks for the deposit deadline
    Deadlines ..> RepaymentPlan : asks for the payoff months
    Deadlines ..> GoalProgress : asks for the reach months
    Deadlines ..> PurchasingPower : asks for the raise that holds purchasing power
```

- [Net Worth](domain.net-worth.md#net-worth) and [Deadlines](domain.deadlines.md#deadlines)
  own no aggregate. Each asks the service of a subject for a figure that service already
  derives.
- Neither is asked by another service, so the dependency runs one way: from the overview
  pages to the subjects.
- Both read and record nothing.

## Relationship notes

- Every amount in a diagram is a [Money](domain.md#money). No diagram draws a line to it,
  because every class would have one.
- Aggregates refer to each other by id only. Another aggregate that needs a month holds its
  [Year Month](domain.md#year-month), and not the month itself.
- A domain service reads aggregates and asks other services. One changes an aggregate:
  [Price Refresh](domain.price-refresh.md#price-refresh) adds a valuation.
- An aggregate of Banking is named by id and read through the anti-corruption layer. A
  diagram marks it with Banking.
- A figure that is derived is a method on its model page, and not a field.
- A model page lists the values of an enum only where there are few. The other values are on
  the enum's own chapter.
