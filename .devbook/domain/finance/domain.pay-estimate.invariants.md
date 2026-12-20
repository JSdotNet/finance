# Invariants

```meta
type: invariants
```

> What the Pay Estimate service on [domain.pay-estimate.md](domain.pay-estimate.md) enforces.
> Each invariant is one claim and where it is enforced. Every rate, cap, and term comes from
> the tax year, and its value and source are on [Tax Years](tax-years.md).

## Pay Estimate

```meta
type: invariants
related: [.devbook/domain/finance/domain.pay-estimate.md#pay-estimate]
```

> The invariants of the Pay Estimate domain service.

### Invariant: An estimate uses the rules of one tax year

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#tax-year]
```

Every rate, cap, and tax credit in one estimate comes from the same tax year.

Enforced at: Estimate()

### Invariant: An estimate of a provisional tax year is provisional

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.invariants.md#invariant-a-tax-year-is-provisional-while-one-of-its-figures-is, .devbook/domain/finance/tax-years.md]
```

An estimate made with the rules of a provisional tax year is itself provisional.

Enforced at: Estimate()

### Invariant: A lease car holds its month of first admission

```meta
type: invariant
related: [.devbook/domain/finance/domain.pay-estimate.md#lease-car, .devbook/domain/finance/domain.md#first-admission]
```

A lease car always holds a month of first admission, because the bijtelling rate and the cap
follow from it and from the tax year.

Enforced at: constructor (Lease Car)

### Invariant: An electric car takes the reduced rate up to the cap

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#bijtelling-rule, .devbook/domain/finance/tax-years.md]
```

The bijtelling per year of an electric car equals its catalogue value up to the cap times
the reduced rate, plus the rest times the general rate, as the tax year gives them for the
car's year of first admission.

Enforced at: Estimate()

### Invariant: A fuel or hybrid car takes the general rate

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#bijtelling-rule, .devbook/domain/finance/tax-years.md]
```

The bijtelling per year of a fuel or hybrid car equals its whole catalogue value times the
general rate the tax year gives for the car's first admission.

Enforced at: Estimate()

### Invariant: The rate of first admission holds for a fixed term

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#first-admission, .devbook/domain/finance/tax-years.md]
```

A car keeps the reduced rate of its first admission for the term the tax year gives, counted
from the first day of the month after first admission, and then takes the rate the tax year
gives for a car past that term.

Enforced at: Estimate()

### Invariant: The own contribution lowers the bijtelling and not the tax

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#own-contribution, .devbook/domain/finance/tax-years.md]
```

The taxable bijtelling of a year equals the bijtelling less the own contribution of that
year, and is not below zero.

Enforced at: Estimate()

### Invariant: A month carries a twelfth of the yearly bijtelling

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The bijtelling of a month equals one twelfth of the bijtelling of the year.

Enforced at: Estimate()

### Invariant: The taxable wage follows the order of the payslip

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#taxable-wage, .devbook/domain/finance/tax-years.md]
```

The taxable wage equals the gross wage plus the taxable bijtelling, less the employee's
pension contribution.

Enforced at: Estimate()

### Invariant: The bijtelling is not paid out

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#bijtelling, .devbook/domain/finance/tax-years.md]
```

The bijtelling adds to the taxable wage and adds nothing to the net pay.

Enforced at: Estimate()

### Invariant: The taxable wage of a year includes the holiday pay

```meta
type: invariant
```

The taxable wage of a year equals twelve months of taxable wage plus the holiday pay.

Enforced at: Estimate()

### Invariant: The holiday pay is the statutory minimum over the gross salary

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The holiday pay in an estimate equals the holiday pay minimum of the tax year times twelve
months of gross salary.

Enforced at: open

### Invariant: The tax runs through the brackets, less the tax credits

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.invariants.md#invariant-box-1-tax-runs-through-every-bracket, .devbook/domain/finance/domain.tax-year.invariants.md#invariant-a-tax-credit-follows-its-steps]
```

The tax on a taxable wage of a year equals the box 1 tax of the tax year over that wage, less
the general tax credit and the labour tax credit for it.

Enforced at: Estimate()

### Invariant: The extra tax of a car is the difference between two estimates

```meta
type: invariant
```

The extra tax from the bijtelling equals the tax on the taxable wage with the car less the
tax on the taxable wage without it.

Enforced at: Estimate()

### Invariant: The net cost of the car is the extra tax plus the own contribution

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#own-contribution, .devbook/domain/finance/tax-years.md]
```

The net cost of the car per month equals the extra tax from the bijtelling per month plus
the own contribution per month.

Enforced at: Estimate()

### Invariant: Net pay is what the wage leaves after the withholdings

```meta
type: invariant
related: [.devbook/domain/finance/tax-years.md]
```

The net pay equals the gross wage less the employee's pension contribution, the tax, and the
own contribution.

Enforced at: Estimate()

### Invariant: The marginal rate is the rate of the last bracket reached

```meta
type: invariant
related: [.devbook/domain/finance/domain.md#marginal-rate, .devbook/domain/finance/domain.tax-year.md#box-1-bracket]
```

The marginal rate of an estimate is the rate of the box 1 bracket in which its taxable wage
of the year ends.

Enforced at: Estimate()

### Invariant: A month carries a twelfth of the tax on twelve months of wage

```meta
type: invariant
```

The tax of a month equals one twelfth of the tax on twelve months of taxable wage, with the
holiday pay left out.

Enforced at: open

### Invariant: The bijtelling counts as wage for both tax credits

```meta
type: invariant
related: [.devbook/domain/finance/domain.tax-year.md#tax-credit]
```

The income both tax credits are measured on in an estimate is the taxable wage of the year,
the taxable bijtelling included.

Enforced at: open
