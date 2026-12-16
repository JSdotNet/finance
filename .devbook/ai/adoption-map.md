# AI Adoption Map

```meta
rating: trial
index: root
type: adoption-map
```

How this repository is built with AI, organized by the seven-stage delivery path and the three
layers beneath it. Finance is the devbook trial's domain variant, on delivery profile C.
It retired the change lane on 2026-12-15. The practices live one chapter each in the usage files below. The tools are
registered in `.devbook/tech/tooling.md`, and the scheduled usages run on its
[Claude Desktop Scheduled Tasks](../tech/tooling.md#claude-desktop-scheduled-tasks).

## Usage files

| File | Covers |
| --- | --- |
| `01-decide-specify.md` | Backlog plans, the domain path, design tokens, chapter review, and the retired change lane |
| `02-code-verify.md` | The two flows, profile C, the spec check, procedures, QA, and the gate |
| `03-upkeep-harness.md` | The scheduled routines and the worktree each session runs in |

## The path

```mermaid
graph LR
  decide --> specify --> code --> verify --> pr --> integrate --> release --> operate
  operate --> decide
  subgraph layers["Layers"]
    thread
    upkeep
    harness
  end
  plans["Backlog Plan Entries · adopted"]
  path["Domain Path · candidate"]
  lane["OpenSpec Change Lane · retired"]
  tokens["Design Artifacts as Token Source · trial"]
  review["Chapter Review in Backlog · trial"]
  fspec["Devbook Changes through flow-spec · adopted"]
  fcode["Code Changes through flow-code · trial"]
  profile["Delivery Profile C · trial"]
  speccheck["Spec Check against Code · candidate"]
  procs["Repository Procedures · candidate"]
  qa["QA through Aspire with Playwright Evidence · candidate"]
  journeys["Scenario Journeys · candidate"]
  pv["Personal Validation Gate · adopted"]
  routines["Scheduled Routines · trial"]
  worktree["Session per Worktree · adopted"]
  decide --- plans
  specify --- plans
  specify --- path
  code --- path
  specify --- lane
  specify --- tokens
  specify --- review
  specify --- fspec
  code --- fcode
  verify --- fcode
  specify --- profile
  code --- profile
  verify --- profile
  verify --- speccheck
  thread --- speccheck
  code --- procs
  verify --- procs
  verify --- qa
  verify --- journeys
  verify --- pv
  upkeep --- routines
  harness --- worktree
  plans -->|one entry per worktree| fspec
  plans -->|one entry per worktree| fcode
  fspec -->|the drafted chapters| pv
  fcode -->|the verified change| pv
  classDef candidate fill:#e6e6e6,stroke:#7a7a7a,color:#333;
  classDef trial fill:#fff1c2,stroke:#b8901a,color:#333;
  classDef adopted fill:#cfeccf,stroke:#3d8b3d,color:#333;
  classDef hold fill:#fde0c2,stroke:#b8701a,color:#333;
  classDef retired fill:#f3d1d1,stroke:#a33,color:#333;
  class path,speccheck,procs,qa,journeys candidate;
  class lane retired;
  class tokens,review,fcode,profile,routines trial;
  class plans,fspec,pv,worktree adopted;
```

Fifteen usages are recorded. Four are `adopted`, and each has merged pull requests behind it:

- Backlog plans carried four plans into `main`, one worktree per entry.
- `flow-spec` carried every devbook change since #11.
- The Personal Validation gate held every flow run; no draft was self-approved.
- Every session works in its own worktree.

Five are `trial`: the design tokens, chapter review in Backlog, `flow-code` on configuration
changes, profile C, and the routines, whose `prose-check` job has landed two pull requests.

Five are `candidate`, waiting on an application: the domain path, the spec check, the
procedures, QA through Aspire, and the scenario journeys.

One is `retired`: the change lane, which no change ever used. Features are written into
`domain/` through `flow-spec` instead.

`integrate`, `release`, and `operate` are empty. Finance has no application to merge, ship, or
watch, and that is the finding, not a gap to fill with a tool name.

## Rating ladder

`candidate` → `trial` → `adopted` → `hold` → `retired`, per `devbook-ai.md`. Promote a
chapter when its **Adopted by** line says the team actually works this way, and record what
is dropped as `retired` rather than deleting it.

## Reading and extending

A file groups chapters and places none; a chapter's place is its `stage` and `layer` fields. A new
or moved usage updates the table and the picture in the same change, per `devbook-ai.md`.
