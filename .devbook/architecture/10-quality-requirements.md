# 10. Quality Requirements

```meta
related: [.devbook/architecture/01-introduction-and-goals.md#quality-goals]
```

These scenarios make the quality goals from chapter 1 testable. The targets are first guesses
and get revisited once real data exists.

The Goal column gives the number of the [goal](01-introduction-and-goals.md#quality-goals).
Responsiveness follows from goal 1, because a local record needs no wait. Isolation protects goals 2
and 3 while Finance is developed and tested.

## Quality Scenarios

```meta
```

| # | Goal | Scenario | Target |
| --- | --- | --- | --- |
| Q1 | 1 Availability | The PC has no network. The user starts Finance and edits records. | Every workflow on local records succeeds. A fetch from an online source says it could not connect, and changes nothing. |
| Q2 | 2 Durability | The process is killed in the middle of a save. | After a restart either every file of that save is new or every one is old, and each one parses. |
| Q3 | 2 Durability | A file has a newer `schemaVersion` than the running build knows. | Finance refuses to load and overwrites nothing. |
| Q4 | 2 Ownership | The user opens a file from the data folder in a text editor. | The content is readable, indented JSON. |
| Q5 | 3 Privacy | All network traffic of Finance is inspected during normal use. | Finance contacts only the sources the user uses, and sends only what the request needs. |
| Q6 | 1 Responsiveness | Finance starts with several years of personal records. | The main view is usable within about two seconds. |
| Q7 | 1 Responsiveness | The user edits a record, and the edit settles. | The edit shows at once. The indicator reaches Saved within about 200 ms, whatever OneDrive's state, or Failed within about 5 seconds. |
| Q8 | 4 Testability | A developer runs the end-to-end suite. | The AppHost starts Finance against a test data folder, and Playwright drives it with no manual step. |
| Q9 | 2, 3 Isolation | Tests and development runs execute. | The real data folder is never read or written, and no real source is called. |
| Q10 | 3 Privacy | Application Insights is on, and every use case runs with made-up amounts and names. | None of them appears in what leaves the PC. |
| Q11 | 1 Availability | An online source is down or slow during a refresh or an import. | Every record stays as it was, a message says why, and other work goes on. |
| Q12 | 3 Privacy | An agent calls each MCP tool. | No answer holds a bank line, and nothing changes before the user confirms. |
| Q13 | 5 Low cost | Finance is installed and used on a PC with OneDrive. | Nothing else has to be hosted, paid for, or kept running. |
| Q14 | 2 Durability | The PC is offline, and a data file is an online-only placeholder. | Finance names the file, loads no records, and overwrites nothing. |

Two PCs on one data folder have no scenario, because Finance does not support that.
[Risk R1](11-risks-and-technical-debt.md#risks) covers it.
