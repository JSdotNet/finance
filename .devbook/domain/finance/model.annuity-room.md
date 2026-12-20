# Annuity Room

```meta
type: model
```

> The structure of the [Annuity Room](domain.annuity-room.md#annuity-room) aggregate. The
> aggregates and services around it are on [model.md](model.md).

## Model diagram

```mermaid
classDiagram
    class AnnuityRoom {
        <<aggregate>>
        +Year deductionYear
        +SchemeKind scheme
        +Money incomeOfYearBefore
        +Money factorA
        +Money premiumsPaid
        +Money statementAmount
        +Money plannedDeposit
        +premiumBase(taxYear) Money
        +room(taxYear) Money
        +left(taxYear, deposited) Money
    }
    class SchemeKind {
        <<enumeration>>
        OldPensionRules
        NewPensionLaw
        PremiumRisingWithAge
    }
    class TaxYear {
        <<aggregate>>
    }

    AnnuityRoom --> SchemeKind
    AnnuityRoom ..> TaxYear : same year, by id
```

## Relationship notes

- An annuity room is identified by its deduction year, and reads the
  [Tax Year](domain.tax-year.md#tax-year) of that same year for its shares and maximums.
- Factor A, the premiums paid, and the statement amount are each used by one
  [Scheme Kind](domain.annuity-room.md#scheme-kind). A room holds the one its scheme needs.
- The premium base, the room, and the room left are methods, because they follow from the
  recorded figures and the tax year.
- A room holds no deposit. What was deposited in a year comes from the bank transactions,
  through [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction), and the room
  left takes it as input.
- The scheme kind, factor A, and the premiums paid come from the imported pension overview.
- The rooms of earlier years stay on record.
  [Annuity Deduction](domain.annuity-deduction.md#annuity-deduction) reads them for the
  reserve room.
