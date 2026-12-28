# Price Refresh

```meta
type: domain
```

## Price Refresh

```meta
type: domain-service
aliases: [PriceRefresh, Refresh prices]
related: [.devbook/domain/finance/domain.price-refresh.invariants.md#price-refresh, .devbook/domain/finance/domain.crypto-holding.md#crypto-holding, .devbook/domain/finance/features.crypto.md#price-refresh, .devbook/architecture/05-building-block-view.md#integration-seam, .devbook/architecture/08-crosscutting-concepts.md#external-integration]
```

```mermaid
flowchart LR
    R[Refresh prices] --> S{Price service answers?}
    S -->|yes| V[New valuation per priced holding]
    S -->|no| E[Error, no valuation added]
```

Price Refresh revalues the [crypto holdings](domain.crypto-holding.md#crypto-holding) from
current prices. It asks the price service for the assets the person holds, and adds a
[Holding Valuation](domain.crypto-holding.md#holding-valuation) of the source Refreshed to
each holding it got a price for. One refresh spans every holding and reaches outside the
model, so it does not belong on a single holding.

The price service is an outside source. Its answer reaches the model through the adapter of
the [Integration Seam](../../architecture/05-building-block-view.md#integration-seam), under the
rules of
[External Integration](../../architecture/08-crosscutting-concepts.md#external-integration).

Invocation semantics: command-invoked. The person starts it from Crypto, and nothing starts
it on a schedule.

Its rules are on [the invariants page](domain.price-refresh.invariants.md#price-refresh).
What the person sees of a refresh is in the [requirements](requirements.crypto.md#crypto).
