# Crypto

```meta
type: features
```

## Crypto

```meta
type: feature
related: [.devbook/domain/finance/requirements.crypto.md#crypto, .devbook/domain/finance/domain.crypto-holding.md#crypto-holding, .devbook/domain/finance/domain.crypto-portfolio.md#crypto-portfolio, .devbook/domain/finance/domain.price-refresh.md#price-refresh, .devbook/domain/finance/scenarios.md#a-price-refresh-fails]
demo: [.devbook/design/finance-app.demo.html#crypto]
```

```mermaid
flowchart LR
    H[Keep the holdings] --> R[Refresh the prices]
    R -->|prices arrive| V[Values are updated]
    R -->|no answer| E[Error, nothing changed]
    V --> T[Compare with own targets]
    E --> T
```

The person holds crypto assets at several platforms. Finance lists each holding with its
amount and its value, and adds the values up per platform and per year. It sets each
holding against a target price the person chose.

The person refreshes the prices when they want current values. A refresh that fails leaves
every value as it was. The targets are the person's own estimates: Finance predicts no price
and places no order.

### Portfolio value

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#crypto]
```

The page opens with the value of all holdings together, and how that value changed on the
year before.

### Holdings and targets

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#crypto/holdings]
```

A table lists the holdings per platform: the asset, the amount, and the value. Beside them
stand the person's target price, the value at that target, and the multiple between the
two values. A note says when the values were last entered, and that the targets are the
person's own.

### If targets are hit

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#crypto]
```

The page adds up what the holdings come to at the person's target prices, and shows that
total as a multiple of today's value.

### By platform

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#crypto/platforms]
```

Each platform shows the value of its holdings and its share of the portfolio.

### Year on year

```meta
type: sub-feature
demo: [.devbook/design/finance-app.demo.html#crypto/yoy]
```

The portfolio value of each year stands side by side, so the person sees how it moved.

### Interest and card cashback

```meta
type: sub-feature
related: [.devbook/domain/finance/domain.md#cashback]
demo: [.devbook/design/finance-app.demo.html#crypto]
```

Some platforms pay interest on a balance, and some pay cashback on their payment card. The
page shows what each comes to per year.

### Price refresh

```meta
type: sub-feature
related: [.devbook/architecture/08-crosscutting-concepts.md#external-integration, .devbook/design/interaction-guidelines.md#error-states]
demo: [.devbook/design/finance-app.demo.html#crypto/refresh, .devbook/design/finance-app.demo.html#crypto/refresh-error?flags=refresh-failed, .devbook/design/finance-app.demo.html#walkthrough/a-price-refresh-fails]
```

The person asks for current prices with one action. When the price service answers, the
values follow the new prices. When it does not, an error names what failed, gives the day of
the last entry, and says that nothing was changed. The person can try again.
