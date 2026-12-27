# Bank Connections History

```meta
related: [".devbook/architecture/adr/0020-bank-connections.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-12-24 | Drops the section that compared this record with a default. | The owner wants this repository to hold its decisions itself, with no reference to another one for them. |
| 2026-12-24 | Renumbered from 0012. | The numbers up to 0019 follow the organization's records. |
| 2026-12-23 | Proposed: the adapters are folders of `Finance.Banking`, and the setup calls are never retried automatically. | One project per module, per [Solution Structure](../0004-solution-structure.md), and bunq's low limit on setup calls. |
| 2026-12-21 | Proposed: bunq through its REST API with a wildcard personal API key, fetched on the person's command, secrets per PC under DPAPI; RegioBank through a CSV file the person picks. | The owner chose bunq's API and RegioBank's CSV as the first sources for the new Banking context. |
