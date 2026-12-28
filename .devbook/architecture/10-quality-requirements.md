# 10. Quality Requirements

```meta
related: [.devbook/architecture/01-introduction-and-goals.md#quality-goals]
```

These scenarios make the quality goals from chapter 1 testable. The targets are first guesses
and get revisited once real data exists.

## Quality Scenarios

```meta
```

| # | Goal | Scenario | Target |
| --- | --- | --- | --- |
| Q1 | Availability | The PC has no network. ME starts Finance and edits records. | Every workflow on local records succeeds. A fetch from an online source says it could not connect, and changes nothing. |
| Q2 | Durability | The process is killed in the middle of a save. | After a restart either every file of that save is new or every one is old, and each one parses. |
| Q3 | Durability | A file has a newer `schemaVersion` than the running build knows. | Finance refuses to load and overwrites nothing. |
| Q4 | Ownership | ME opens a file from the data folder in a text editor. | The content is readable, indented JSON. |
| Q5 | Privacy | All network traffic of Finance is inspected during normal use. | Finance contacts only the sources the user uses. It sends only what the request needs, such as the names of the crypto assets to price. |
| Q6 | Responsiveness | Finance starts with several years of personal records. | The main view is usable within about two seconds. |
| Q7 | Responsiveness | ME saves a change. | The UI confirms the save within about 200 ms, whatever OneDrive's state. |
| Q8 | Testability | A developer runs the end-to-end suite. | The AppHost starts Finance against a test data folder, and Playwright drives it with no manual step. |
| Q9 | Isolation | Tests and development runs execute. | The real data folder is never read or written, and no real source is called. |
| Q10 | Privacy | Application Insights is on, and every use case runs with made-up amounts and names. | None of them appears in what leaves the PC. |
| Q11 | Availability | An online source is down or slow during a refresh or an import. | Every record stays as it was, a message says why, and other work goes on. |
| Q12 | Privacy | An agent calls each MCP tool. | No answer holds a bank line, and nothing changes before the user confirms. |
