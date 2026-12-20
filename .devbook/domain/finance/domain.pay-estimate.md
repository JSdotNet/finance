# Pay Estimate

```meta
type: domain
```

## Pay Estimate

```meta
type: domain-service
aliases: [PayEstimate, Net pay calculator]
related: [.devbook/domain/finance/domain.pay-estimate.invariants.md#pay-estimate, .devbook/domain/finance/domain.tax-year.md#tax-year, .devbook/domain/finance/features.net-pay.md#net-pay, .devbook/domain/finance/tax-years.md, .devbook/domain/finance/domain.md#money]
```

```mermaid
flowchart LR
    S[Pay scenario] --> B[Bijtelling]
    Y[Tax year] --> B
    S --> W[Taxable wage]
    B --> W
    W --> T[Tax, less the tax credits]
    Y --> T
    T --> N[Net pay per month]
    N --> C[Net cost of the car]
```

Pay Estimate works out what a gross salary leaves net under the rules of one
[tax year](domain.tax-year.md#tax-year), with and without a lease car. The rules sit on the
tax year and the choices in the [Pay Scenario](#pay-scenario), so the sum belongs to
neither.

It records nothing. Its result is an estimate and not a payslip. An estimate made with a
provisional tax year is provisional too.

| It derives | From |
|---|---|
| [Bijtelling](domain.md#bijtelling) | The lease car with its month of first admission, and the tax year's [Bijtelling Rules](domain.tax-year.md#bijtelling-rule). |
| [Taxable wage](domain.md#taxable-wage) | The gross salary, the bijtelling less the own contribution, and the pension contribution. |
| Holiday pay | The gross salary and the tax year's holiday pay minimum. |
| Tax | The taxable wage of the year, through the box 1 brackets, less the tax credits. |
| Net pay per month | With the lease car and without it. |
| Extra tax and net cost of the car | The two estimates side by side. |
| [Marginal rate](domain.md#marginal-rate) | The bracket the taxable wage of the year ends in. |

**Outside the estimate**

| Left out | What happens instead |
|---|---|
| The special rate on holiday pay | It is withholding only. The estimate works with the tax of the whole year. |
| Deductions that depend on the employer | The payslip shows them. The estimate knows only the pension contribution the person gives. |
| Other income and deductions of the tax return | The estimate measures the general tax credit on the wage alone. |
| Private use of at most 500 km, and a car used for part of a year | The estimate counts a full year of bijtelling. |
| The old-car rule, hydrogen cars, and cars with solar cells | The estimate knows an electric car and a fuel or hybrid car. |
| The cap on statutory holiday pay | The estimate takes the minimum share over the whole salary. |

Each of these is a rule of the tax year, listed with its source on
[Tax Years](tax-years.md#company-car-2026).

Invocation semantics: query/composition-oriented. Net pay asks it on every change of the
scenario.

Its rules are on [the invariants page](domain.pay-estimate.invariants.md#pay-estimate). What
the screens promise with these figures is in the
[requirements](requirements.net-pay.md#net-pay).

### Pay Scenario

```meta
type: value-object
aliases: [PayScenario, Scenario]
```

The what-if the person looks at. It holds a gross salary per month, the employee's pension
contribution per month, and a [Lease Car](#lease-car) or none. Two are equal when all three
are equal.

The gross salary the person gives as their payslip states it is also their
[gross pay](domain.md#gross-pay), which Finance keeps.

### Lease Car

```meta
type: value-object
aliases: [LeaseCar, Company car, Car]
related: [.devbook/domain/finance/domain.md#catalogue-value, .devbook/domain/finance/domain.md#first-admission, .devbook/domain/finance/domain.md#own-contribution]
```

A car the employer provides, which the person also drives privately. It holds the
[Drive Type](#drive-type), the [catalogue value](domain.md#catalogue-value), the month of
[first admission](domain.md#first-admission), and the
[own contribution](domain.md#own-contribution) per month. Two are equal when all four are
equal.

### Drive Type

```meta
type: enum
aliases: [DriveType, Car choice]
```

| Value | Meaning |
|---|---|
| Electric | A zero-emission car, which a tax year can give a reduced bijtelling rate. |
| Fuel or hybrid | Every other car. It takes the general rate. |
