# Savings Goal

```meta
type: model
```

> The structure of the [Savings Goal](domain.savings-goal.md#savings-goal) aggregate. The aggregates and services
> around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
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

    SavingsGoal "1" *-- "0..1" GoalTarget : owns
    SavingsGoal --> GoalKind
    SavingsGoal --> GoalState
```

## Relationship notes

- A savings goal owns at most one [Goal Target](domain.savings-goal.md#goal-target).
- A goal names its linked [Account](model.account.md) by id. The goal's money is the
  balance of that account, so the goal stores no saved amount.
- [Goal Status](domain.savings-goal.md#goal-status) is not in the diagram. It is a result
  of [Goal Progress](domain.goal-progress.md#goal-progress), and not a field of the goal.
