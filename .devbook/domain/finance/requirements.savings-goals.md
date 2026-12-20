# Savings goals

```meta
type: requirements
```

## Savings goals

```meta
type: requirements
related: [.devbook/domain/finance/features.savings-goals.md#savings-goals]
```

> What the [Savings goals](features.savings-goals.md#savings-goals) feature promises. The
> words are those of [Savings Goal](domain.savings-goal.md#savings-goal), and the sums behind
> the figures are invariants of
> [Goal Progress](domain.goal-progress.invariants.md#goal-progress).

### Requirement: A goal shows where it stands

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#goals, .devbook/domain/finance/domain.savings-goal.md#savings-goal]
```

The system SHALL show each active goal with its name, its status, its saved amount, its target when it has one, and its monthly amount when it has one.

#### Scenario: A linked goal with a target

- **Given** an active goal with a target, a monthly amount and a linked account
- **When** I open Savings goals
- **Then** the goal shows its name, status, saved amount, target and monthly amount

### Requirement: A goal names its kind when it has no end target

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#goals, .devbook/domain/finance/domain.savings-goal.md#goal-kind]
```

The system SHALL say on an ongoing goal that it has no end target, and on a monthly pot that it starts again each month.

#### Scenario: An ongoing goal

- **Given** an active goal of the kind Ongoing
- **When** I open Savings goals
- **Then** the goal shows its saved amount and says it has no end target

#### Scenario: A monthly pot

- **Given** an active goal of the kind Monthly pot
- **When** I open Savings goals
- **Then** the goal says it is a monthly pot that starts again each month

### Requirement: A goal that reached its target is funded

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#goals, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-a-goal-is-funded-once-the-target-is-saved]
```

The system SHALL show a linked goal as Funded when its saved amount has reached its target.

#### Scenario: The saved amount equals the target

- **Given** a linked goal whose saved amount equals its target
- **When** I open Savings goals
- **Then** the goal shows the status Funded

### Requirement: A goal without an account is not linked

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#linked-sub-account, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-a-goal-without-an-account-is-not-linked]
```

The system SHALL show a goal without a linked account as Not linked, with no saved amount and the offer to link a sub-account.

#### Scenario: A goal with a monthly amount and no account

- **Given** an active goal with a monthly amount and no linked account
- **When** I open Savings goals
- **Then** the goal shows the status Not linked and no saved amount
- **And** it offers to link a sub-account

### Requirement: The person links a sub-account to a goal

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#linked-sub-account, .devbook/domain/finance/domain.account.md#account]
```

The system SHALL let the person link one of their accounts to a goal that is not linked.

#### Scenario: Linking a sub-account

- **Given** a goal with the status Not linked
- **When** I link one of my accounts to it
- **Then** the goal shows the balance of that account as its saved amount

### Requirement: A goal shows what is still to go

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#pace-of-a-goal, .devbook/domain/finance/domain.goal-progress.md#goal-progress]
```

The system SHALL show for a linked goal with a target and a monthly amount the amount still to go and the month it reaches its target.

#### Scenario: A goal on its way

- **Given** a linked goal with a monthly amount and a saved amount below its target
- **When** I open Savings goals
- **Then** the goal shows the amount to go and the month it reaches its target

### Requirement: A goal that is behind gets a suggestion

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#pace-of-a-goal, .devbook/domain/finance/domain.savings-goal.md#goal-status, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-the-suggested-monthly-amount-is-the-needed-monthly-amount]
```

The system SHALL suggest its needed monthly amount for a goal that is behind, with the month the goal reaches its target at that amount.

#### Scenario: A goal that is behind

- **Given** a goal with the status Behind
- **When** I open Savings goals
- **Then** the goal shows its needed monthly amount as the suggestion and the month it would reach its target

### Requirement: A goal is behind when it needs more than its monthly amount

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#pace-of-a-goal, .devbook/domain/finance/domain.savings-goal.md#goal-status, .devbook/domain/finance/domain.goal-progress.invariants.md#invariant-a-goal-is-behind-when-it-needs-more-than-its-monthly-amount]
```

The system SHALL show a linked goal below its target as Behind when its needed monthly amount is above its monthly amount, and as On track otherwise.

#### Scenario: The monthly amount falls short

- **Given** a linked goal whose needed monthly amount is above its monthly amount
- **When** I open Savings goals
- **Then** the goal shows the status Behind

#### Scenario: The monthly amount covers the need

- **Given** a linked goal whose monthly amount equals its needed monthly amount
- **When** I open Savings goals
- **Then** the goal shows the status On track

### Requirement: A target in months shows what it comes to

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#target-in-months-of-fixed-costs, .devbook/domain/finance/domain.savings-goal.md#goal-target]
```

The system SHALL show for a target set in months of fixed costs the number of months and the amount it comes to.

#### Scenario: A target of some months of fixed costs

- **Given** a goal whose target is a number of months of fixed costs
- **When** I open Savings goals
- **Then** the goal shows that number of months and the target as an amount

### Requirement: The page sets the assigned amount beside the room

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#room-and-assigned-amount, .devbook/domain/finance/domain.md#assigned-to-goals, .devbook/domain/finance/domain.md#financial-room]
```

The system SHALL show on Savings goals the financial room per month beside the amount assigned to goals.

#### Scenario: Goals with a monthly amount

Proved by: scenarios.md#the-savings-goals-are-at-hand-for-the-financial-room

### Requirement: The checklist carries the room to assign

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#room-and-assigned-amount, .devbook/domain/finance/domain.monthly-checklist.md#monthly-checklist]
```

The system SHALL list on the Monthly checklist a step that shows the financial room and the amount assigned to goals, and links to Savings goals.

#### Scenario: The step of an open month

- **Given** an open month and an active goal with a monthly amount
- **When** I open the Monthly page
- **Then** the checklist lists a step with the financial room and the amount assigned to goals

#### Scenario: From the step to the goals

- **Given** the checklist step for assigning the financial room
- **When** I follow its link
- **Then** Savings goals opens

### Requirement: A new goal starts in a form

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#new-goal, .devbook/domain/finance/domain.savings-goal.md#goal-state]
```

The system SHALL open a form for a draft goal when the person chooses New goal, with name, target amount, target date, and the account to save from.

#### Scenario: The person starts a goal

- **Given** the Savings goals page
- **When** I choose New goal
- **Then** a form asks for the name, target amount, target date and account to save from

### Requirement: The form shows what a new goal needs

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#new-goal, .devbook/domain/finance/domain.goal-progress.md#goal-progress]
```

The system SHALL show on the new-goal form the monthly amount the goal needs and its share of the financial room.

#### Scenario: A target amount and a target date

- **Given** a draft goal with a target amount and a target date
- **When** I look at the new-goal form
- **Then** it shows the needed monthly amount and its share of the financial room

### Requirement: Done adds the goal

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#new-goal, .devbook/domain/finance/domain.savings-goal.md#goal-state]
```

The system SHALL add a draft goal to the goals, linked to the account picked to save from, when the person chooses Done.

#### Scenario: The person finishes a goal

- **Given** a draft goal with a name, a target amount, a target date and an account to save from
- **When** I choose Done
- **Then** the goal stands among the goals, linked to that account

### Requirement: Discard removes the draft

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#new-goal, .devbook/domain/finance/domain.savings-goal.md#goal-state]
```

The system SHALL remove a draft goal when the person chooses Discard goal.

#### Scenario: The person discards a goal

- **Given** a draft goal on the new-goal form
- **When** I choose Discard goal
- **Then** the form closes and the goals do not list it

### Requirement: The account buffers are listed

```meta
type: requirement
related: [.devbook/domain/finance/features.savings-goals.md#account-buffers, .devbook/domain/finance/domain.account.md#buffer]
```

The system SHALL list every account that has a buffer with its balance, its buffer, and how far the buffer is filled.

#### Scenario: An account below its buffer

- **Given** an account whose balance is below its buffer
- **When** I open Savings goals
- **Then** its row shows the balance, the buffer and a buffer that is partly filled

#### Scenario: An account without a buffer

- **Given** an account with no buffer
- **When** I open Savings goals
- **Then** the buffer table leaves that account out
